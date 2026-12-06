# Post-InfinityFlow QC uses synthetic aligned matrices; no model fitting is needed.
test_prediction_qc <- function() {
    stopifnot(is.function(qc_cell_recovery), is.function(qc_prediction_accuracy),
        is.function(plot_prediction_targets))
    metadata <- data.frame(EventKey = 1:48, Tissue = rep(rep(c("Lung", "Spleen"), each = 12), 2),
        Merged_filename = rep(c("ab.fcs", "iso.fcs"), each = 24),
        WellID = rep(c("PlateA_A01", "PlateA_A02"), each = 24),
        Infinity_target = rep(c("CD3", "IgG1"), each = 24), Infinity_isotype = "IgG1",
        Type = rep(c("Antibody", "Isotype"), each = 24))
    order <- 48:1
    value <- rep(1:12, 4)[order]
    xp <- cbind(EventKey = metadata$EventKey[order], "PE-A" = value * 100,
        CFSE = ifelse(metadata$Tissue[order] == "Lung", 100, 1000))
    scaled <- xp
    scaled[, "PE-A"] <- value / 10
    train <- as.integer(value %% 2 == 1)
    idx <- which(train == 0)
    pred <- cbind(scaled[idx, , drop = FALSE], "ab.fcs" = scaled[idx, "PE-A"],
        "iso.fcs" = scaled[idx, "PE-A"])
    ann <- data.frame(Infinity_target = c("CD3", "IgG1"), Infinity_isotype = "IgG1",
        row.names = c("ab.fcs", "iso.fcs"))
    recover <- function(p = pred, select = idx, m = metadata, x = xp, xs = scaled,
                        training = train, full = TRUE, bgc = pred) {
        qc_cell_recovery(x, metadata$Merged_filename[match(x[, "EventKey"], metadata$EventKey)],
            training, select, m, p, Pred_bgc = bgc, xp_scaled = xs,
            expected_groups = c("Lung", "Spleen"), min_test_cells = 3L,
            require_all_input = full, verbose = FALSE)
    }
    recovered <- recover()
    logical_selection <- recover(select = seq_len(nrow(xp)) %in% idx, m = metadata[48:1, ])
    stopifnot(identical(as.numeric(recovered$Predicted_metadata$EventKey), as.numeric(pred[, "EventKey"])),
        identical(recovered$Predicted_metadata$EventKey, logical_selection$Predicted_metadata$EventKey),
        recovered$Overall_summary$N_Input_cells == 48L,
        recovered$Overall_summary$N_Predicted_cells == 24L,
        recovered$Overall_summary$All_training_splits_pass,
        recovered$Overall_summary$Scaled_alignment_checked,
        recovered$Overall_summary$BGC_alignment_checked)
    thresholds <- c("ab.fcs" = .7, "iso.fcs" = .7)
    accuracy <- qc_prediction_accuracy(recovered, pred, scaled, ann,
        min_test_cells = 3L, positivity_thresholds = thresholds,
        min_auc_class_cells = 3L, verbose = FALSE)
    metrics <- accuracy$Prediction_QC
    stopifnot(nrow(metrics) == 6L, all(metrics$QC_pass),
        all(abs(metrics$Pearson - 1) < 1e-10), all(abs(metrics$Spearman - 1) < 1e-10),
        all(abs(metrics$R2 - 1) < 1e-10), all(metrics$RMSE == 0),
        all(metrics$MAE == 0), all(metrics$Bias == 0), all(metrics$SD_ratio == 1),
        all(metrics$AUC == 1), nrow(accuracy$Heldout_expression) == 24L)
    no_support <- qc_prediction_accuracy(recovered, pred, scaled, ann,
        min_test_cells = 1000L, verbose = FALSE)
    stopifnot(is.null(no_support$plots$Prediction_accuracy),
        is.null(no_support$plots$Variance_preservation),
        is.null(no_support$plots$Measured_vs_predicted),
        all(no_support$Prediction_QC$QC_status == "Insufficient test cells"))
    scatter <- plot_prediction_targets(accuracy, targets = c("IgG1", "CD3"),
        point_size = .7, point_alpha = .4)
    stopifnot(identical(levels(scatter$data$Target), c("IgG1", "CD3")),
        inherits(try(plot_prediction_targets(accuracy, "Unknown"), silent = TRUE), "try-error"))
    # Row-order changes must be rejected rather than matching measurements to wrong cells.
    stopifnot(inherits(try(recover(p = pred[nrow(pred):1, ]), silent = TRUE), "try-error"),
        inherits(try(recover(xs = scaled[nrow(scaled):1, ]), silent = TRUE), "try-error"),
        inherits(try(recover(select = c(idx[-1], idx[2])), silent = TRUE), "try-error"))
    constant <- pred
    constant[, "ab.fcs"] <- .7
    constant_qc <- qc_prediction_accuracy(recovered, constant, scaled, ann,
        min_test_cells = 3L, positivity_thresholds = thresholds,
        min_auc_class_cells = 3L, verbose = FALSE)
    ab <- constant_qc$Prediction_QC[constant_qc$Prediction_QC$Target == "CD3", ]
    stopifnot(all(ab$QC_status == "Undefined metrics"), all(is.na(ab$Spearman)),
        all(ab$SD_ratio == 0), all(ab$AUC == .5), all(is.finite(ab$R2)))
    biased <- pred
    biased[, "ab.fcs"] <- biased[, "ab.fcs"] + 1
    biased_qc <- qc_prediction_accuracy(recovered, biased, scaled, ann,
        min_test_cells = 3L, verbose = FALSE)
    ab <- biased_qc$Prediction_QC[biased_qc$Prediction_QC$Target == "CD3", ]
    stopifnot(all(ab$QC_status == "Low predictive accuracy"), all(ab$R2 < 0),
        all(abs(ab$Bias - 1) < 1e-10))
    nonfinite <- pred
    first_ab <- which(recovered$Predicted_metadata$Merged_filename == "ab.fcs")[1]
    nonfinite[first_ab, "ab.fcs"] <- NA_real_
    nonfinite_qc <- qc_prediction_accuracy(recovered, nonfinite, scaled, ann,
        min_test_cells = 3L, verbose = FALSE)
    stopifnot(sum(nonfinite_qc$Prediction_QC$N_Nonfinite) == 2L)
    # Predict no cells from one well/group: retain a zero-cell metric row.
    keep <- !(recovered$Predicted_metadata$Merged_filename == "ab.fcs" &
        recovered$Predicted_metadata$Group == "Lung")
    partial <- pred[keep, , drop = FALSE]
    partial_recovery <- recover(p = partial, select = idx[keep], bgc = partial)
    partial_qc <- qc_prediction_accuracy(partial_recovery, partial, scaled, ann,
        min_test_cells = 3L, verbose = FALSE)
    stopifnot(any(partial_recovery$Well_group_summary$QC_status == "No prediction cells"),
        partial_qc$Prediction_QC$QC_status[partial_qc$Prediction_QC$Target == "CD3" &
            partial_qc$Prediction_QC$Group == "Lung"] == "No test cells")
    # Support controlled input downsampling while retaining original-cell reports.
    input_keep <- metadata$Merged_filename[order] == "iso.fcs"
    smaller_x <- xp[input_keep, , drop = FALSE]
    smaller_scaled <- scaled[input_keep, , drop = FALSE]
    smaller_train <- train[input_keep]
    smaller_idx <- which(smaller_train == 0)
    smaller_pred <- pred[pred[, "EventKey"] %in% smaller_x[, "EventKey"], , drop = FALSE]
    subset_recovery <- recover(p = smaller_pred, select = smaller_idx, x = smaller_x,
        xs = smaller_scaled, training = smaller_train, full = FALSE, bgc = smaller_pred)
    stopifnot(subset_recovery$Overall_summary$Input_recovery_pct == 50,
        all(subset_recovery$Well_group_summary$QC_status[
            subset_recovery$Well_group_summary$Type == "Antibody"] == "No input cells"))
    for (result in list(recovered, accuracy, constant_qc, biased_qc, nonfinite_qc,
        partial_recovery, partial_qc, subset_recovery, no_support)) {
        for (p in result$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    }
    suppressWarnings(ggplot2::ggplot_build(scatter))
    test_background_qc(recovered, xp, scaled, pred, ann)
    cat("PASS: post-InfinityFlow identity/recovery, held-out metrics/AUC, missing groups and target plots\n")
}
