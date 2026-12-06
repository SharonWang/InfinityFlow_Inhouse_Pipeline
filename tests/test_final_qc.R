# QC5/QC6 integration checks using the QC2--QC4 synthetic fixture.
test_final_qc <- function(counts, missing, isotypes, fluorescence, annotation, metadata) {
    stopifnot("use_marker_names" %in% names(formals(qc_antibody_selection)))
    plate <- qc_plate_layout(counts, missing, isotypes, fluorescence, verbose = FALSE)
    stopifnot(nrow(plate$Plate_well_QC) == nrow(annotation),
        nrow(plate$Plate_group_QC) == 2L * nrow(annotation),
        plate$Overall_summary$N_Antibodies_eligible == 1L,
        plate$Overall_summary$N_Isotypes_eligible == 1L,
        all(is.na(plate$Plate_group_QC$Adjusted_asinh_plot[
            !plate$Plate_group_QC$Pair_group_pass])))
    unlabeled <- qc_plate_layout(counts, missing, isotypes, fluorescence,
        plates = "PlateA", show_marker = FALSE, show_values = FALSE,
        adjusted_only_pass = FALSE, verbose = FALSE)
    stopifnot(all(unlabeled$plots$Plate_cell_counts$data$Plot_label == ""))
    stopifnot(inherits(try(qc_plate_layout(counts, missing, isotypes, fluorescence,
        plates = "Unknown", verbose = FALSE), silent = TRUE), "try-error"))
    selection <- qc_antibody_selection(counts, isotypes, annotation,
        Fluorescence_QC = fluorescence, cell_cutoffs = c(50, 70, 71),
        isotype_cutoffs = c(5, 10, 11), verbose = FALSE)
    stopifnot(nrow(selection$Selected_antibodies) == 1L,
        nrow(selection$Selected_isotypes) == 1L,
        selection$Selection_summary$N_Merged_FCS == 2L,
        nrow(selection$Merge_manifest) == 5L,
        selection$Selection_summary$N_Events_selected == 220L,
        all(selection$Event_count_validation$Counts_match),
        !any(selection$Selected_well_annotation$Type == "Blank"),
        identical(names(selection$targets), rownames(selection$Infinity_annotation)),
        identical(names(selection$targets), names(selection$isotypes)),
        all(selection$isotypes %in% selection$targets),
        selection$Selected_isotypes$Infinity_target == selection$Selected_isotypes$Infinity_isotype)
    mapping <- selection$Target_name_mapping
    stopifnot(identical(mapping$Infinity_target[1:5], c("CD3_C1", "CD3_C2", "CD4", "CD8", "IgG1")),
        identical(mapping$Infinity_target_original, annotation$Infinity_target),
        identical(match(mapping$Infinity_isotype, mapping$Infinity_target),
            match(annotation$Infinity_isotype, annotation$Infinity_target)),
        all(selection$FCS_metadata_selected$Infinity_target ==
            unname(selection$targets[selection$FCS_metadata_selected$Merged_filename])),
        all(selection$Merge_manifest$Infinity_isotype ==
            unname(selection$isotypes[selection$Merge_manifest$Merged_filename])),
        nrow(selection$Well_annotation_named) == nrow(annotation),
        nrow(selection$Selection_steps) == 3L)
    legacy <- qc_antibody_selection(counts, isotypes, annotation, use_marker_names = FALSE,
        show_marker = FALSE, show_values = FALSE, cell_cutoffs = 50,
        isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(identical(legacy$Target_name_mapping$Infinity_target, annotation$Infinity_target),
        all(legacy$plots$Final_plate_selection$data$Label == ""))
    by_well <- qc_antibody_selection(counts, isotypes, annotation,
        append_clone_to_duplicates = FALSE, cell_cutoffs = 50,
        isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(identical(by_well$Target_name_mapping$Infinity_target[1:2],
        c("CD3_PlateA_A01", "CD3_PlateA_A02")))
    # Same-clone duplicates remain distinct and preserve their physical control links.
    same_clone <- annotation
    same_clone$Clone[2] <- same_clone$Clone[1]
    collision <- qc_antibody_selection(counts, isotypes, same_clone,
        cell_cutoffs = 50, isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(identical(collision$Target_name_mapping$Infinity_target[1:2],
        c("CD3_C1_PlateA_A01", "CD3_C1_PlateA_A02")))
    # Greek transliteration and species abbreviation work without native-locale warnings.
    named_annotation <- annotation
    named_annotation$Marker[1] <- paste0("TCR", intToUtf8(c(0x03B1, 0x03B2)))
    named_annotation$Isotype[c(1:3, 5)] <- paste0("Mouse IgG1, ", intToUtf8(0x03BA))
    named_isotypes <- qc_isotype_availability(counts, named_annotation,
        min_isotype_cells = 5L, verbose = FALSE)
    named <- qc_antibody_selection(counts, named_isotypes, named_annotation,
        cell_cutoffs = 50, isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(named$Target_name_mapping$Infinity_target[1] == "TCRalphabeta",
        named$Selected_isotypes$Infinity_target == "mIgG1_kappa")
    # Current annotation is authoritative even if QC1 carries older descriptive fields.
    stale_counts <- counts
    for (column in c("Plate", "Well", "Marker", "Clone", "Type", "Isotype",
        "Isotype_WellID", "Infinity_target", "Infinity_isotype",
        "Infinity_target_original", "Infinity_isotype_original")) {
        stale_counts$File_QC[[column]] <- "stale"
    }
    refreshed <- qc_antibody_selection(stale_counts, isotypes, annotation,
        cell_cutoffs = 50, isotype_cutoffs = 5, verbose = FALSE)
    selected_file_rows <- refreshed$FCS_metadata_selected
    current_rows <- refreshed$Selected_well_annotation[
        match(selected_file_rows$WellID, refreshed$Selected_well_annotation$WellID), ]
    for (column in c("Plate", "Well", "Marker", "Clone", "Type", "Isotype",
        "Isotype_WellID", "Infinity_target", "Infinity_isotype")) {
        stopifnot(identical(selected_file_rows[[column]], current_rows[[column]]))
    }
    joint <- selection$Joint_cutoff_summary
    stopifnot(joint$N_Antibodies_selected[joint$Min_cells_per_group == 70 &
        joint$Min_isotype_cells_per_group == 10] == 1L,
        all(joint$N_Antibodies_selected[joint$Min_cells_per_group == 71] == 0L),
        all(joint$N_Antibodies_selected[joint$Min_isotype_cells_per_group == 11] == 0L))
    # Fluorescence flags describe signal; they do not alter the selected wells.
    no_signal <- qc_antibody_selection(counts, isotypes, annotation,
        cell_cutoffs = 50, isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(identical(selection$Selected_antibodies$WellID, no_signal$Selected_antibodies$WellID))
    # Excluding a required control cascades to its antibodies; empty selection is valid.
    excluded <- suppressWarnings(qc_antibody_selection(counts, isotypes, annotation,
        exclude_well_ids = annotation$WellID[5], cell_cutoffs = 50,
        isotype_cutoffs = 5, verbose = FALSE))
    total <- suppressWarnings(qc_antibody_selection(counts, isotypes, annotation,
        min_total_cells = 71L, cell_cutoffs = 50, isotype_cutoffs = 5, verbose = FALSE))
    stopifnot(nrow(excluded$Infinity_annotation) == 0L,
        nrow(excluded$FCS_metadata_selected) == 0L,
        nrow(total$Selected_antibodies) == 0L,
        inherits(try(qc_antibody_selection(counts, isotypes, annotation,
            exclude_well_ids = "Unknown", verbose = FALSE), silent = TRUE), "try-error"))
    # Duplicate biological markers stay distinct; their shared control is selected once.
    extra <- metadata[metadata$WellID == annotation$WellID[2], , drop = FALSE]
    extra$FileID <- "extra_duplicate_clone"
    extra$Tissue <- "Spleen"
    duplicate_counts <- suppressWarnings(qc_cell_number(rbind(metadata, extra), annotation,
        expected_groups = c("Lung", "Spleen"), min_cells = 20L,
        min_isotype_cells = 5L, verbose = FALSE))
    duplicate_isotype <- qc_isotype_availability(duplicate_counts, annotation, verbose = FALSE)
    duplicates <- qc_antibody_selection(duplicate_counts, duplicate_isotype, annotation,
        cell_cutoffs = 20, isotype_cutoffs = 5, verbose = FALSE)
    stopifnot(nrow(duplicates$Selected_antibodies) == 2L,
        nrow(duplicates$Selected_isotypes) == 1L,
        length(unique(duplicates$Selected_antibodies$Infinity_target)) == 2L,
        nrow(duplicates$Selected_markers) == 1L)
    for (result in list(plate, unlabeled, selection, no_signal, excluded, total, duplicates,
        legacy, by_well, collision, named, refreshed)) {
        for (p in result$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    }
    cat("PASS: QC5 plate maps, QC6 selection/thresholds/exclusions, shared controls, manifests and plots\n")
    invisible(selection)
}
