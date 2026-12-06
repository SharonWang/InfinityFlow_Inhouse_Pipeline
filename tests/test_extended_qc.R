# Synthetic QC2--QC4 checks. Called by tests/run_tests.R after sourcing the pipeline.
test_extended_qc <- function() {
    stopifnot(is.function(qc_missing_antibodies), is.function(qc_isotype_availability),
        is.function(qc_fluorescence))
    annotation <- data.frame(Plate = "PlateA", Well = sprintf("A%02d", 1:8),
        WellID = sprintf("PlateA_A%02d", 1:8),
        Marker = c("CD3", "CD3", "CD4", "CD8", "IgG1 isotype", rep("Blank", 3)),
        Clone = c("C1", "C2", "C3", "C4", "Control", rep(NA_character_, 3)),
        Type = c(rep("Antibody", 4), "Isotype", rep("Blank", 3)),
        Isotype = c("IgG1", "IgG1", "IgG1", "IgG2", "IgG1", rep(NA_character_, 3)))
    annotation$Infinity_target <- paste0(c(rep("Ab_", 4), "Isotype_", rep("Blank_", 3)), annotation$WellID)
    annotation$Infinity_isotype <- c(rep(annotation$Infinity_target[5], 3), NA,
        annotation$Infinity_target[5], rep(NA_character_, 3))
    annotation$Isotype_WellID <- c(rep(annotation$WellID[5], 3), NA,
        annotation$WellID[5], rep(NA_character_, 3))
    annotation$Isotype_match_status <- c(rep("Matched", 3), "No matching isotype",
        "Self-reference", rep("Not applicable", 3))
    annotation$Filename <- paste0(annotation$WellID, ".fcs")
    metadata <- data.frame()
    frames <- list()
    add_file <- function(well, group, n, offset) {
        id <- paste0("file", length(frames) + 1L)
        x <- seq_len(n) + offset
        mat <- cbind("PE-A" = x, "FITC-A" = 2 * x, "APC-A" = rev(x))
        frames[[id]] <<- flowCore::flowFrame(mat)
        row <- data.frame(FileID = id, WellID = annotation$WellID[well],
            Tissue = group, N_Events = n, Read_status = "Success", QC_status = "Pass")
        for (channel in colnames(mat)) row[[paste0("Median_", channel)]] <- median(mat[, channel])
        metadata <<- rbind(metadata, row)
    }
    add_file(1, "Lung", 60, 100)
    add_file(1, "Lung", 20, 1000)
    add_file(1, "Spleen", 70, 200)
    add_file(2, "Lung", 20, 100)
    for (group in c("Lung", "Spleen")) add_file(4, group, 80, 100)
    add_file(5, "Lung", 60, 10)
    add_file(5, "Spleen", 10, 1000)
    for (well in 6:8) for (group in c("Lung", "Spleen")) add_file(well, group, 60, well * 10)
    counts <- suppressWarnings(qc_cell_number(metadata, annotation,
        expected_groups = c("Lung", "Spleen"), verbose = FALSE))
    missing <- qc_missing_antibodies(counts, verbose = FALSE)
    stopifnot(nrow(missing$Missing_antibodies) == 1L,
        missing$Missing_antibodies$WellID == annotation$WellID[3],
        nrow(missing$Partially_missing_antibodies) == 1L,
        missing$Antibody_group_QC$Availability_status[
            missing$Antibody_group_QC$WellID == annotation$WellID[2] &
            missing$Antibody_group_QC$Group == "Lung"] == "Available",
        nrow(missing$Duplicated_marker_coverage) == 1L)
    isotype <- qc_isotype_availability(counts, annotation, verbose = FALSE)
    stopifnot(isotype$Overall_summary$N_Antibodies_lost_due_to_isotype == 2L,
        nrow(isotype$Antibodies_without_exact_isotype) == 1L,
        nrow(isotype$Low_cell_isotype_groups) == 1L,
        !isotype$Isotype_overview$Control_QC_pass)
    relaxed <- qc_isotype_availability(counts, annotation,
        min_isotype_cells = 5L, verbose = FALSE)
    stopifnot(sum(relaxed$Antibody_isotype_QC$Combined_QC_pass) == 1L,
        sum(relaxed$Antibody_isotype_QC$Lost_due_to_isotype) == 1L)
    pooled <- qc_fluorescence(counts, relaxed, frames,
        min_correlation_wells = 3L, min_correlation_cells = 10L, verbose = FALSE)
    approx <- qc_fluorescence(counts, relaxed,
        min_correlation_wells = 3L, verbose = FALSE)
    select_row <- function(x) x[x$WellID == annotation$WellID[1] &
        x$Group == "Lung" & x$Channel == "PE-A", , drop = FALSE]
    exact_median <- median(c(flowCore::exprs(frames[[1]])[, "PE-A"],
        flowCore::exprs(frames[[2]])[, "PE-A"]))
    stopifnot(select_row(pooled$Well_expression)$Median_expression == exact_median,
        select_row(approx$Well_expression)$Median_expression != exact_median,
        nrow(pooled$Blank_cell_correlations) == 12L,
        nrow(approx$Blank_cell_correlations) == 0L,
        all(pooled$Blank_well_correlations$Background_associated),
        all(abs(pooled$Blank_cell_correlations$Rho) > .99))
    adj <- pooled$Isotype_adjusted_expression
    stopifnot(isTRUE(all.equal(adj$Adjusted_asinh,
        ifelse(adj$Has_usable_isotype, asinh(adj$Antibody_median / 150) -
            asinh(adj$Isotype_median / 150), NA_real_))),
        all(!adj$Has_usable_isotype[adj$WellID == annotation$WellID[4]]),
        nrow(pooled$Reversed_markers) == 1L)
    # Classify present-but-unusable exports separately from missing exports.
    for (status in c("Read failed", "Empty", "Technical QC failed")) {
        altered <- counts
        i <- with(altered$Well_group_counts,
            which(WellID == annotation$WellID[2] & Group == "Lung"))
        altered$Well_group_counts$N_FCS_readable[i] <- if (status == "Read failed") 0L else 1L
        altered$Well_group_counts$N_Events_observed[i] <- if (status == "Technical QC failed") 20L else 0L
        altered$Well_group_counts$N_Events_usable[i] <- 0L
        report <- qc_missing_antibodies(altered, verbose = FALSE)
        row <- report$Antibody_group_QC
        stopifnot(row$Availability_status[row$WellID == annotation$WellID[2] & row$Group == "Lung"] == status)
    }
    # A malformed isotype self-reference invalidates its associated antibodies.
    bad_annotation <- annotation
    bad_annotation$Infinity_isotype[5] <- "invalid"
    bad <- qc_isotype_availability(counts, bad_annotation, verbose = FALSE)
    stopifnot(bad$Isotype_overview$Control_QC_status == "Invalid control annotation",
        all(!bad$Antibody_isotype_QC$Exact_isotype_match))
    # Entirely absent control and blank types must produce useful empty reports.
    absent_annotation <- annotation[1:4, , drop = FALSE]
    absent_metadata <- metadata[metadata$WellID %in% absent_annotation$WellID, , drop = FALSE]
    absent_counts <- suppressWarnings(qc_cell_number(absent_metadata, absent_annotation,
        expected_groups = c("Lung", "Spleen"), verbose = FALSE))
    absent_isotypes <- qc_isotype_availability(absent_counts, absent_annotation, verbose = FALSE)
    absent_signal <- qc_fluorescence(absent_counts, absent_isotypes, verbose = FALSE)
    stopifnot(nrow(absent_isotypes$Isotype_overview) == 0L,
        all(!absent_signal$Isotype_adjusted_expression$Has_usable_isotype),
        all(is.na(absent_signal$Blank_well_correlations$Rho)),
        is.null(absent_signal$plots$Isotype_background))
    # One- and three-group workflows skip the specifically two-group comparison.
    single_counts <- suppressWarnings(qc_cell_number(metadata, annotation,
        expected_groups = "Lung", verbose = FALSE))
    single_iso <- qc_isotype_availability(single_counts, annotation, verbose = FALSE)
    single_signal <- qc_fluorescence(single_counts, single_iso, verbose = FALSE)
    third <- metadata[metadata$Tissue == "Lung", , drop = FALSE]
    third$Tissue <- "Third"
    third$FileID <- paste0(third$FileID, "_third")
    three_counts <- suppressWarnings(qc_cell_number(rbind(metadata, third), annotation,
        expected_groups = c("Lung", "Spleen", "Third"), verbose = FALSE))
    three_iso <- qc_isotype_availability(three_counts, annotation, verbose = FALSE)
    three_signal <- qc_fluorescence(three_counts, three_iso, verbose = FALSE)
    stopifnot(is.null(single_signal$Group_comparison), is.null(three_signal$Group_comparison),
        all(is.na(single_signal$Blank_well_correlations$Rho)))
    for (result in list(missing, isotype, relaxed, pooled, approx,
        absent_isotypes, absent_signal, single_signal, three_signal)) {
        for (p in result$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    }
    selection <- test_final_qc(counts, missing, relaxed, pooled, annotation, metadata)
    test_merge_backbone(selection, frames)
    cat("PASS: QC2 coverage, QC3 isotype thresholds, QC4 pooled/metadata medians, correlations, adjustment, and plots\n")
}
