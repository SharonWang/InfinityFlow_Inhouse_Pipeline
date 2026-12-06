# Run from the repository root: Rscript --vanilla tests/run_tests.R
# Set TMP/TEMP to a writable D: folder before starting R on Windows.
if (dir.exists("../R_library")) .libPaths(c(normalizePath("../R_library"), .libPaths()))
source_warnings <- character()
withCallingHandlers(source("InfinityFlow_Inhouse_Pipeline.R"), warning = function(w) {
    source_warnings <<- c(source_warnings, conditionMessage(w))
    invokeRestart("muffleWarning")
})
stopifnot(length(source_warnings) == 0L)
source("tests/test_extended_qc.R")
source("tests/test_final_qc.R")
source("tests/test_merge_backbone.R")
source("tests/test_prediction_qc.R")
source("tests/test_background_qc.R")
source("tests/test_group_difference.R")
source("tests/test_backbone_robustness.R")
source("tests/test_de_heatmap.R")
stopifnot(is.list(cell_qc_palettes))
stopifnot(exists("get_fcs_metadata"), exists("theme_cell"))
work <- tempfile("infinityflow_", tmpdir = tempdir())
dir.create(work)
run_tests <- function() {
    on.exit(unlink(work, recursive = TRUE), add = TRUE)
    test_de_heatmap()
    test_prediction_qc()
    test_extended_qc()
    # Small complete Excel plate: duplicate marker, isotype match, blank.
    layout <- data.frame(Well = c("A1", "A2", "A3", "A4"),
        Marker = c("CD3", "CD3", "IgG isotype", "Blank"),
        Clone = c("C1", "C2", "Control", NA),
        Isotype = c("IgG1", "IgG1", "IgG1", NA))
    workbook <- file.path(work, "layout.xlsx")
    openxlsx::write.xlsx(list("Plate 1 - List" = layout), workbook)
    wells <- get_well_annotation(workbook, cell_range = "A1:D5",
        n_rows = 1L, n_cols = 4L, verbose = FALSE)
    stopifnot(nrow(wells) == 4L, all(wells$Has_Matched_Isotype[1:3]),
        all(wells$Duplicated_marker[1:2]),
        all(wells$Infinity_isotype[1:3] == "Isotype_PlateA_A03"),
        nrow(attr(wells, "Duplicated_marker_summary")) == 1L)
    # Incomplete plate must be rejected rather than silently dropping a well.
    bad_layout <- try(get_well_annotation(workbook, cell_range = "A1:D5",
        n_rows = 1L, n_cols = 5L, verbose = FALSE), silent = TRUE)
    stopifnot(inherits(bad_layout, "try-error"))
    m <- matrix(seq_len(120), ncol = 2,
                dimnames = list(NULL, c("FSC-A", "FL1-A")))
    flowCore::write.FCS(flowCore::flowFrame(m),
        file.path(work, "export_PlateA_1_1_A01_Lung.fcs"))
    # Deliberately corrupt but correctly named FCS: import must preserve its slot.
    writeLines("invalid FCS", file.path(work, "export_PlateA_1_2_A02_Lung.fcs"))
    writeLines("excluded", file.path(work, "unrecognized.fcs"))
    meta <- suppressWarnings(get_fcs_metadata(work,
        tissue_patterns = c(Lung = "Lung"), cell_type = "Immune", verbose = FALSE))
    stopifnot(nrow(meta) == 2L, identical(meta$Well, c("A01", "A02")),
        all(meta$Tissue == "Lung"), nrow(attr(meta, "Excluded_files")) == 1L)
    dat <- suppressWarnings(get_fcs_data(meta, verbose = FALSE))
    stopifnot(identical(names(dat), meta$FileID), is.null(dat[[2]]),
        identical(attr(dat, "Read_log")$Read_status, c("Success", "Failed")))
    meta <- get_fcs_qc(meta, dat, verbose = FALSE)
    stopifnot(meta$N_Events[1] == 60, meta$QC_status[1] == "Pass",
        meta$QC_status[2] == "Read failed", meta[["Median_FL1-A"]][1] == median(m[, 2]))
    # Technical failures must not be mistaken for usable positive-count files.
    changed <- m
    colnames(changed)[2] <- "Other-channel"
    nonfinite <- m
    nonfinite[1, 2] <- Inf
    empty <- flowCore::flowFrame(m)
    flowCore::exprs(empty) <- m[FALSE, , drop = FALSE]
    technical <- list(reference = flowCore::flowFrame(m),
        mismatch = flowCore::flowFrame(changed),
        nonfinite = flowCore::flowFrame(nonfinite),
        empty = empty)
    attr(technical, "Read_log") <- data.frame(FileID = names(technical),
        Read_status = c("Success", "Success", "Success", "Empty"),
        Read_error = NA_character_, Read_warning = NA_character_)
    technical_qc <- get_fcs_qc(data.frame(FileID = names(technical)),
        technical, verbose = FALSE)
    stopifnot(identical(technical_qc$QC_status,
        c("Pass", "Channel mismatch", "Nonfinite measurements", "Empty")),
        technical_qc$N_Nonfinite_cells[3] == 1L)
    anno <- data.frame(Plate = "PlateA", Well = c("A01", "A02", "A03"),
        WellID = paste0("PlateA_A0", 1:3), Marker = c("CD3", "IgG", "Blank"),
        Clone = c("Clone1", "Control", NA), Type = c("Antibody", "Isotype", "Blank"),
        Filename = paste0("PlateA_A0", 1:3, ".fcs"))
    joined <- annotate_fcs_metadata(meta, anno, verbose = FALSE)
    stopifnot(nrow(joined) == 2L, all(joined$Has_Well_annotation),
        identical(joined$Filename, meta$Filename),
        nrow(attr(joined, "Missing_blanks")) == 1L)
    qc <- qc_cell_number(joined, anno, expected_groups = c("Lung", "Spleen"),
        colours = c(Lung = "#69A9A4"), verbose = FALSE)
    stopifnot(nrow(qc$Well_group_counts) == 6L,
        all(qc$Well_group_counts$N_Events_usable[qc$Well_group_counts$Group == "Spleen"] == 0),
        sum(qc$Well_group_counts$Cell_QC_pass) == 1L,
        all(!qc$Well_counts$Cell_QC_pass),
        qc$Settings$colours[["Lung"]] == "#69A9A4")
    stopifnot(inherits(theme_cell(), "theme"))
    # Force ggplot to evaluate every layer rather than only creating plot objects.
    for (p in qc$plots) if (!is.null(p)) suppressWarnings(ggplot2::ggplot_build(p))
    # Multiple exports are summed; a well must pass in every expected group.
    extra <- joined[1, , drop = FALSE]
    extra$FileID <- "replicate_export"
    extra$N_Events <- 20
    multi <- suppressWarnings(qc_cell_number(rbind(joined, extra), anno,
        expected_groups = "Lung", min_cells = 75L, verbose = FALSE))
    stopifnot(multi$Well_counts$N_Events_total[1] == 80,
        multi$Well_counts$Cell_QC_pass[1], nrow(multi$Multiple_exports) == 1L,
        is.null(multi$plots$Pairwise_counts))
    # The single file must work when copied away from the repository.
    standalone <- file.path(work, "pipeline.R")
    file.copy("InfinityFlow_Inhouse_Pipeline.R", standalone)
    env <- new.env()
    local({
        original <- getwd()
        on.exit(setwd(original))
        setwd(work)
        sys.source("pipeline.R", envir = env)
    })
    stopifnot(all(vapply(c("theme_cell", "get_well_annotation", "get_fcs_metadata",
        "get_fcs_data", "get_fcs_qc", "annotate_fcs_metadata", "qc_cell_number",
        "qc_missing_antibodies", "qc_isotype_availability", "qc_fluorescence",
        "qc_plate_layout", "qc_antibody_selection", "merge_fcs_for_infinityflow",
        "get_backbone_specification", "qc_cell_recovery", "qc_prediction_accuracy",
        "plot_prediction_targets", "qc_background_correction", "plot_background_targets",
        "qc_group_difference", "plot_tissue_signature_candidates", "qc_backbone_robustness",
        "limma_protein_pairwise", "plot_DE_heatmap"),
        function(name) is.function(env[[name]]), logical(1))),
        is.list(env$cell_qc_palettes))
    # Check each function's own Roxygen block against its formal parameters.
    lines <- readLines("InfinityFlow_Inhouse_Pipeline.R")
    for (i in grep("^[A-Za-z_]+ <- function", lines)) {
        name <- sub(" <- function.*", "", lines[i])
        start <- i - 1L
        while (start > 1L && startsWith(lines[start - 1L], "#'")) start <- start - 1L
        doc <- lines[start:(i - 1L)]
        params <- sub("^#' @param ([^ ]+).*", "\\1", grep("^#' @param ", doc, value = TRUE))
        stopifnot(setequal(params, names(formals(get(name)))))
    }
    cat("PASS: Excel layout/isotypes/duplicates, metadata, FCS import/QC, annotation, missing groups, summed exports, plots, and Roxygen parameters\n")
}
run_tests()
