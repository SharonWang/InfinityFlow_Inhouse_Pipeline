# Background diagnostics operate on the aligned synthetic held-out cells.
test_background_qc <- function(recovery, xp, scaled, pred, annotation) {
    stopifnot(is.function(qc_background_correction), is.function(plot_background_targets))
    n <- nrow(pred)
    iso <- seq_len(n)
    residual <- rep(c(-1, 1, 1, -1), length.out = n)
    raw <- pred
    raw[, "iso.fcs"] <- iso
    raw[, "ab.fcs"] <- 3 + 2 * iso + residual
    bgc <- raw
    bgc[, "ab.fcs"] <- residual / sqrt(5)
    accuracy <- qc_prediction_accuracy(recovery, raw, scaled, annotation,
        min_test_cells = 3L, verbose = FALSE)
    evaluate <- function(corrected = bgc, measured_min = 3L, predicted_min = 3L,
                         validate = TRUE) {
        qc_background_correction(recovery, accuracy, xp, raw, corrected, annotation,
            min_measured_cells = measured_min, min_predicted_cells = predicted_min,
            validate_correction = validate, verbose = FALSE)
    }
    qc <- evaluate()
    stopifnot(nrow(qc$Background_QC) == 3L,
        qc$Correction_validation$Correction_validation_pass,
        abs(qc$Correction_validation$Correction_slope - 2) < 1e-10,
        abs(qc$Correction_validation$Correction_intercept - 3) < 1e-10,
        qc$Settings$BGC_eventkey_checked,
        all(qc$Measured_staining_QC$Staining_AUC == .5),
        all(qc$Measured_staining_QC$Median_signal_above_isotype == 0),
        all(qc$Background_QC$SD_retained < 1))
    without_key <- evaluate(corrected = bgc[, setdiff(colnames(bgc), "EventKey"), drop = FALSE])
    stopifnot(!without_key$Settings$BGC_eventkey_checked,
        without_key$Correction_validation$Correction_validation_pass)
    unvalidated <- evaluate(validate = FALSE)
    stopifnot(is.na(unvalidated$Correction_validation$Correction_validation_pass))
    low_measured <- evaluate(measured_min = 100000L)
    low_predicted <- evaluate(predicted_min = 100000L)
    stopifnot(is.null(low_measured$plots$Measured_staining),
        is.null(low_measured$plots$Signal_vs_background),
        is.null(low_predicted$plots$Background_correction))
    all_missing <- bgc
    all_missing[, "ab.fcs"] <- NA_real_
    missing_qc <- evaluate(corrected = all_missing, validate = FALSE)
    stopifnot(all(missing_qc$Background_QC$N_Predicted == 0L),
        is.null(missing_qc$plots$Background_correction),
        is.null(missing_qc$plots$Variance_retained))
    wrong <- bgc
    wrong[, "ab.fcs"] <- wrong[, "ab.fcs"] + .1
    invisible(capture.output(bad <- try(evaluate(corrected = wrong), silent = TRUE)))
    stopifnot(inherits(bad, "try-error"))
    scatter <- plot_background_targets(qc, recovery, raw, bgc, "CD3",
        max_cells_per_group = 4L, seed = 17L)
    same <- plot_background_targets(qc, recovery, raw, bgc, "CD3",
        max_cells_per_group = 4L, seed = 17L)
    stopifnot(identical(scatter$data, same$data), nrow(scatter$data) == 16L,
        identical(levels(scatter$data$Correction), c("Before", "After")),
        inherits(try(plot_background_targets(qc, recovery, raw, bgc,
            "Unknown"), silent = TRUE), "try-error"))
    stopifnot(inherits(try(plot_background_targets(qc, recovery, raw, bgc[n:1, ],
        "CD3"), silent = TRUE), "try-error"))
    nonfinite <- bgc
    nonfinite[1, "ab.fcs"] <- NA_real_
    paired <- plot_background_targets(qc, recovery, raw, nonfinite, "CD3")
    stopifnot(nrow(paired$data) == 2L * (n - 1L),
        sum(paired$data$Correction == "Before") == sum(paired$data$Correction == "After"))
    for (result in list(qc, without_key, unvalidated, low_measured, low_predicted, missing_qc)) {
        for (p in result$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    }
    suppressWarnings(ggplot2::ggplot_build(scatter))
    test_group_difference(recovery, xp, pred, annotation)
    cat("PASS: background-correction formula, event alignment, staining separation and target sampling plots\n")
}
