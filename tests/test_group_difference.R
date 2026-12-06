# Construct known group effects while preserving the prior fixture's event identities.
test_group_difference <- function(recovery, xp, pred, annotation) {
    stopifnot(is.function(qc_group_difference), is.function(plot_tissue_signature_candidates))
    meta <- recovery$Input_metadata
    idx <- recovery$pred_idx
    group2 <- as.character(meta$Group) == "Spleen"
    antibody <- meta$Merged_filename == "ab.fcs"
    base <- xp[, "PE-A"]
    shifted <- xp
    shifted[group2 & antibody, "PE-A"] <- shifted[group2 & antibody, "PE-A"] + 1000
    scaled <- shifted
    scaled[, "PE-A"] <- asinh(shifted[, "PE-A"] / 150)
    raw <- pred
    raw[, "PE-A"] <- scaled[idx, "PE-A"]
    raw[, "ab.fcs"] <- asinh((base[idx] + ifelse(group2[idx], 1000, 0)) / 150)
    raw[, "iso.fcs"] <- asinh(base[idx] / 150)
    fit <- stats::lm.fit(cbind(1, raw[, "iso.fcs"]), raw[, "ab.fcs"])
    bgc <- raw
    bgc[, "ab.fcs"] <- (raw[, "ab.fcs"] - fit$coefficients[1] -
        fit$coefficients[2] * raw[, "iso.fcs"]) / sqrt(1 + fit$coefficients[2]^2)
    accuracy <- qc_prediction_accuracy(recovery, raw, scaled, annotation,
        min_test_cells = 3L, verbose = FALSE)
    background <- qc_background_correction(recovery, accuracy, shifted, raw, bgc, annotation,
        min_measured_cells = 3L, min_predicted_cells = 3L, verbose = FALSE)
    compare <- function(corrected = bgc, bgqc = background, first = "Lung", second = "Spleen",
                        minimum = 3L) {
        qc_group_difference(recovery, accuracy, bgqc, shifted, raw, corrected, annotation,
            group1 = first, group2 = second, min_test_cells = minimum,
            min_isotype_cells = minimum, verbose = FALSE)
    }
    qc <- compare()
    result <- qc$Group_difference_QC
    stopifnot(nrow(result) == 1L, result$Raw_concordance == "Concordant",
        result$Population_bgc_concordance == "Concordant",
        result$Prediction_pass_both, result$Tissue_difference_supported,
        abs(result$Raw_difference_error) < 1e-10,
        abs(result$Measured_rank_effect - result$Predicted_rank_effect) < 1e-10,
        result$Population_bgc_std > 0, nrow(qc$Supported_tissue_differences) == 1L)
    inverse <- compare(first = "Spleen", second = "Lung")
    stopifnot(abs(inverse$Group_difference_QC$Population_bgc_std + result$Population_bgc_std) < 1e-10,
        inverse$Group_difference_QC$Raw_concordance == "Concordant")
    no_key <- bgc[, setdiff(colnames(bgc), "EventKey"), drop = FALSE]
    fallback <- compare(corrected = no_key)
    stopifnot(!fallback$Settings$BGC_eventkey_checked,
        fallback$Group_difference_QC$BGC_alignment_pass)
    stale_fallback <- suppressWarnings(compare(corrected = no_key[nrow(no_key):1, ]))
    stopifnot(!stale_fallback$Group_difference_QC$BGC_alignment_pass,
        stale_fallback$Group_difference_QC$Population_bgc_concordance == "Not assessable",
        !stale_fallback$Group_difference_QC$Tissue_difference_supported)
    unverified_background <- background
    unverified_background$Correction_validation$Correction_validation_pass <- NA
    unverified <- suppressWarnings(compare(corrected = no_key, bgqc = unverified_background))
    stopifnot(!unverified$Group_difference_QC$BGC_alignment_pass,
        unverified$Group_difference_QC$Population_bgc_concordance == "Not assessable")
    stopifnot(inherits(try(compare(corrected = bgc[nrow(bgc):1, ]), silent = TRUE), "try-error"),
        inherits(try(compare(first = "Lung", second = "Lung"), silent = TRUE), "try-error"))
    controls_only <- try(qc_group_difference(recovery, accuracy, background, shifted,
        raw, bgc, annotation[2, , drop = FALSE], group1 = "Lung", group2 = "Spleen",
        min_test_cells = 3L, min_isotype_cells = 3L, verbose = FALSE), silent = TRUE)
    stopifnot(inherits(controls_only, "try-error"),
        grepl("at least one antibody", as.character(controls_only), fixed = TRUE))
    low <- compare(minimum = 1000L)
    stopifnot(low$Group_difference_QC$Raw_concordance == "Insufficient cells",
        is.null(suppressMessages(plot_tissue_signature_candidates(low))))
    p <- plot_tissue_signature_candidates(qc, top_n = 1L)
    stopifnot(nrow(p$data) == 1L, p$data$Enriched_group == "Spleen")
    stopifnot(inherits(try(plot_tissue_signature_candidates(qc, top_n = -1L),
        silent = TRUE), "try-error"))
    # top_n is per enriched group, and positive effects are always group2 minus group1.
    ranked <- qc
    ranked$Supported_tissue_differences <- data.frame(Target = c("A", "B", "C", "D"),
        Population_bgc_std = c(-3, -1, 2, 4))
    ranked_plot <- plot_tissue_signature_candidates(ranked, top_n = 1L)
    stopifnot(setequal(as.character(ranked_plot$data$Target), c("A", "D")))
    for (x in list(qc, inverse, fallback, stale_fallback, unverified, low)) {
        for (plot in x$plots) if (!is.null(plot)) suppressWarnings(ggplot2::ggplot_build(plot))
    }
    suppressWarnings(ggplot2::ggplot_build(p))
    suppressWarnings(ggplot2::ggplot_build(ranked_plot))
    test_backbone_robustness(recovery, raw, bgc, annotation, background, qc)
    cat("PASS: tissue-effect signs, concordance, BGC alignment fallback and ranked candidate plots\n")
}
