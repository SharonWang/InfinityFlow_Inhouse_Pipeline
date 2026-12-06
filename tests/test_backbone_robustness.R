# Compare identical/reordered and partially overlapping model runs on the QC4 fixture.
test_backbone_robustness <- function(recovery, raw, bgc, annotation, background, group_qc) {
    stopifnot(is.function(qc_backbone_robustness))
    n <- nrow(raw)
    reverse <- n:1
    screened <- recovery
    screened$Predicted_metadata <- recovery$Predicted_metadata[reverse, , drop = FALSE]
    screened$pred_idx <- recovery$pred_idx[reverse]
    screened_raw <- raw[reverse, , drop = FALSE]
    screened_bgc <- bgc[reverse, , drop = FALSE]
    compare <- function(screen = screened, sr = screened_raw, sb = screened_bgc,
                        test_min = 3L, common_min = 3L, bgqc = background,
                        ann = annotation, stability_cutoff = .5, full = recovery) {
        qc_backbone_robustness(full, screen, raw, bgc, sr, sb, ann,
            bgqc, group_qc, group1 = "Lung", group2 = "Spleen",
            min_test_cells = test_min, min_common_cells = common_min,
            bgc_stability_cutoff = stability_cutoff, residual_cor_cutoff = 1, verbose = FALSE)
    }
    qc <- compare()
    stopifnot(qc$Cell_overlap_summary$Identical_training_split,
        qc$Cell_overlap_summary$Identical_prediction_cells,
        qc$Cell_overlap_summary$N_Common_predicted == n,
        all(qc$Correction_validation$Validation_pass),
        all(abs(qc$Prediction_comparison$Spearman - 1) < 1e-10),
        all(abs(qc$Prediction_comparison$R2 - 1) < 1e-10),
        all(abs(qc$Stability_QC$BGC_model_cor - 1) < 1e-10),
        qc$Target_QC$Robustness_class == "Robust across models",
        qc$Target_QC$Conservative_feature, qc$Target_QC$Robust_tissue_candidate,
        identical(qc$Feature_sets$Robust, "CD3"))
    # Prediction row reordering is safe only when each model's metadata agrees.
    stopifnot(inherits(try(compare(screen = recovery), silent = TRUE), "try-error"))
    leaking <- screened
    leaking$Input_metadata$Training[match(screened$Predicted_metadata$EventKey[1],
        leaking$Input_metadata$EventKey)] <- TRUE
    stopifnot(inherits(try(compare(screen = leaking), silent = TRUE), "try-error"))
    unlisted <- screened
    missing_id <- screened$Predicted_metadata$EventKey[1]
    replacement_id <- max(unlisted$Input_metadata$EventKey) + 1L
    unlisted$Input_metadata$EventKey[unlisted$Input_metadata$EventKey == missing_id] <- replacement_id
    full_unlisted <- recovery
    full_unlisted$Input_metadata <- unlisted$Input_metadata
    # Both runs must declare their common cells as testing, not merely non-training.
    not_testing <- screened
    not_testing$Input_metadata$Testing[match(missing_id, not_testing$Input_metadata$EventKey)] <- FALSE
    stopifnot(inherits(try(compare(screen = unlisted, full = full_unlisted), silent = TRUE), "try-error"),
        inherits(try(compare(screen = not_testing), silent = TRUE), "try-error"),
        inherits(try(compare(stability_cutoff = 2), silent = TRUE), "try-error"))
    controls_only <- try(compare(ann = annotation[2, , drop = FALSE]), silent = TRUE)
    stopifnot(inherits(controls_only, "try-error"),
        grepl("at least one antibody", as.character(controls_only), fixed = TRUE))
    different_training <- screened
    first_training <- which(different_training$Input_metadata$Training)[1]
    different_training$Input_metadata$Training[first_training] <- FALSE
    different_training$Input_metadata$Testing[first_training] <- TRUE
    changed <- suppressWarnings(compare(screen = different_training))
    stopifnot(!changed$Cell_overlap_summary$Identical_training_split)
    # A second run may predict fewer cells; refit its correction on that run's rows.
    keep <- seq_len(n) %% 3L != 0L
    partial <- screened
    partial$Predicted_metadata <- screened$Predicted_metadata[keep, , drop = FALSE]
    partial$pred_idx <- screened$pred_idx[keep]
    partial$Input_metadata$Predicted <- partial$Input_metadata$EventKey %in%
        partial$Predicted_metadata$EventKey
    partial_raw <- screened_raw[keep, , drop = FALSE]
    partial_bgc <- partial_raw
    fit <- stats::lm.fit(cbind(1, partial_raw[, "iso.fcs"]), partial_raw[, "ab.fcs"])
    partial_bgc[, "ab.fcs"] <- (partial_raw[, "ab.fcs"] - fit$coefficients[1] -
        fit$coefficients[2] * partial_raw[, "iso.fcs"]) / sqrt(1 + fit$coefficients[2]^2)
    overlap <- compare(screen = partial, sr = partial_raw, sb = partial_bgc)
    stopifnot(overlap$Cell_overlap_summary$N_Common_predicted == sum(keep),
        overlap$Cell_overlap_summary$Common_pct_screened == 100,
        !overlap$Cell_overlap_summary$Identical_prediction_cells)
    wrong <- screened_bgc
    wrong[, "ab.fcs"] <- wrong[, "ab.fcs"] + .1
    invisible(capture.output(bad <- try(compare(sb = wrong), silent = TRUE)))
    stopifnot(inherits(bad, "try-error"))
    low <- compare(test_min = 1000L, common_min = 1000L)
    stopifnot(low$Target_QC$Robustness_class == "Insufficient validation",
        is.null(low$plots$Prediction_accuracy), is.null(low$plots$Cell_stability),
        is.null(low$plots$Measured_concordance))
    missing_staining <- background
    missing_staining$Background_QC <- background$Background_QC[
        background$Background_QC$Group != "Lung", , drop = FALSE]
    incomplete <- compare(bgqc = missing_staining)
    stopifnot(!incomplete$Target_QC$Staining_assessable,
        !incomplete$Target_QC$Conservative_feature)
    duplicate_staining <- background
    duplicate_staining$Background_QC <- rbind(background$Background_QC,
        background$Background_QC[background$Background_QC$Group == "Lung", , drop = FALSE])
    stopifnot(inherits(try(compare(bgqc = duplicate_staining), silent = TRUE), "try-error"))
    for (result in list(qc, changed, overlap, low, incomplete)) {
        for (p in result$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    }
    cat("PASS: full/screened cell matching, leakage rejection, correction checks and backbone robustness\n")
}
