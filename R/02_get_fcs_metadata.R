#' Discover FCS files and parse study metadata
#'
#' @description Requires stringr. Expected filename:
#'   export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs. Names are standardized in memory;
#'   files are never renamed. Use matching plate IDs in the workbook and filenames. This
#'   discovers files without reading FCS events. IDs may change if the discovered file set
#'   changes.
#' @param folder_dir Character scalar. Existing root directory containing exported FCS files.
#' @param recursive Logical scalar. Search subdirectories; default TRUE.
#' @param tissue_patterns NULL (default), or named character vector of regular expressions.
#'   Names become Tissue labels. Patterns match standardized relative folders and filename
#'   stems, ignoring case; ambiguous or absent matches become NA.
#' @param celltype_patterns NULL (default), or named regular expressions assigned to CellType
#'   using the same rules as tissue_patterns.
#' @param cell_type NULL (default), or a single constant CellType label for all files. Cannot be
#'   combined with celltype_patterns.
#' @param index_base Integer scalar, 0 or 1. Base of numeric row/column indices when deriving
#'   wells; default 1. Explicit WellIndex coordinates such as A01 take precedence.
#' @param verbose Logical scalar. Print discovery, exclusion and biological annotation
#'   summaries; default TRUE.
#' @return A data.frame with one row per retained file and FileID row names. FileID values are
#'   sequential FCS_000001-style IDs for this discovery run. Columns: Plate, RowIndex, ColIndex,
#'   WellIndex, Well, WellID, Sample, Tissue, CellType, standardized Filename,
#'   Filename_original, Folder, Relative_folder, Relative_path, absolute Filepath,
#'   File_size_bytes, File_size_MB and Date_modified. The Excluded_files attribute records
#'   rejected filenames, paths and reasons.
#' @examples
#' \dontrun{
#' FCS_metadata <- get_fcs_metadata("data/fcs", tissue_patterns = c(Lung = "Lung", Spleen = "Spleen"), cell_type = "Immune")
#' attr(FCS_metadata, "Excluded_files")
#' }
get_fcs_metadata <- function(
    folder_dir,
    recursive = TRUE,
    tissue_patterns = NULL,
    celltype_patterns = NULL,
    cell_type = NULL,
    index_base = 1L,
    verbose = TRUE
) {
    if (!requireNamespace("stringr", quietly = TRUE)) {
        stop("The stringr package is required.")
    }
    if (!dir.exists(folder_dir)) {
        stop("Directory does not exist: ", folder_dir)
    }
    stopifnot(index_base %in% c(0L, 1L))
    folder_dir <- normalizePath(
        folder_dir,
        winslash = "/",
        mustWork = TRUE
    )
    # --------------------------------------------------------
    # 1. Discover all FCS files
    # --------------------------------------------------------
    fcs_files <- list.files(
        path = folder_dir,
        pattern = "\\.fcs$",
        full.names = TRUE,
        recursive = recursive,
        ignore.case = TRUE
    )
    if (!length(fcs_files)) {
        stop("No FCS files found in: ", folder_dir)
    }
    fcs_files <- sort(
        unique(
            normalizePath(
                fcs_files,
                winslash = "/",
                mustWork = TRUE
            )
        )
    )
    n_total_files <- length(fcs_files)
    # --------------------------------------------------------
    # 2. Helper function: standardize names
    # --------------------------------------------------------
    standardize_name <- function(x) {
        x <- trimws(x)
        x <- gsub(
            "[^A-Za-z0-9_]+",
            "_",
            x
        )
        x <- gsub("_+", "_", x)
        x <- gsub("^_+|_+$", "", x)
        x
    }
    Filename_original <- basename(fcs_files)
    Filename_stem <- sub(
        "\\.fcs$",
        "",
        Filename_original,
        ignore.case = TRUE
    )
    Filename_stem <- standardize_name(
        Filename_stem
    )
    Filename <- paste0(
        Filename_stem,
        ".fcs"
    )
    # --------------------------------------------------------
    # 3. Parse filename
    #
    # export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs
    # --------------------------------------------------------
    filename_pattern <- paste0(
        "(?i)^export_",
        "(.+?)_",                    # Plate
        "([A-Z]|[0-9]+)_",          # RowIndex
        "([0-9]+)_",                # ColIndex
        "([A-Z][0-9]+|[0-9]+)_",   # WellIndex
        "(.+)$"                     # Sample
    )
    filename_parts <- stringr::str_match(
        Filename_stem,
        filename_pattern
    )
    valid_files <- !is.na(
        filename_parts[, 1]
    )
    # --------------------------------------------------------
    # 4. Report files with invalid filenames
    # --------------------------------------------------------
    Excluded_files <- data.frame(
        Filename_original =
            Filename_original[!valid_files],
        Filename =
            Filename[!valid_files],
        Folder =
            basename(
                dirname(fcs_files[!valid_files])
            ),
        Filepath =
            fcs_files[!valid_files],
        Reason = rep(
            "Filename does not match required format",
            sum(!valid_files)
        ),
        stringsAsFactors = FALSE
    )
    if (nrow(Excluded_files) > 0) {
        warning(
            nrow(Excluded_files),
            " FCS files excluded due to invalid filenames.",
            call. = FALSE
        )
        if (verbose) {
            cat("\n")
            cat("========================================\n")
            cat("Excluded FCS files\n")
            cat("========================================\n")
            print(
                Excluded_files[, c(
                    "Filename_original",
                    "Folder",
                    "Reason"
                )],
                row.names = FALSE
            )
            cat("========================================\n\n")
        }
    }
    # --------------------------------------------------------
    # 5. Retain only valid FCS files
    # --------------------------------------------------------
    fcs_files <- fcs_files[valid_files]
    Filename_original <-
        Filename_original[valid_files]
    Filename <- Filename[valid_files]
    Filename_stem <- Filename_stem[valid_files]
    filename_parts <- filename_parts[
        valid_files,
        ,
        drop = FALSE
    ]
    n_files <- length(fcs_files)
    if (!n_files) {
        warning(
            "No FCS files match the required filename format.",
            call. = FALSE
        )
    }
    file_info <- file.info(fcs_files)
    # --------------------------------------------------------
    # 6. Extract metadata from filenames
    # --------------------------------------------------------
    Plate <- filename_parts[, 2]
    RowIndex <- filename_parts[, 3]
    ColIndex <- suppressWarnings(
        as.integer(filename_parts[, 4])
    )
    WellIndex <- filename_parts[, 5]
    Sample <- filename_parts[, 6]
    # --------------------------------------------------------
    # 7. Generate standardized Well coordinates
    # --------------------------------------------------------
    Well <- rep(
        NA_character_,
        n_files
    )
    # WellIndex contains coordinates such as A1 or A01
    coordinate_idx <- which(
        grepl(
            "^[A-Za-z][0-9]+$",
            WellIndex
        )
    )
    if (length(coordinate_idx)) {
        well_row <- toupper(
            sub(
                "[0-9]+$",
                "",
                WellIndex[coordinate_idx]
            )
        )
        well_col <- as.integer(
            sub(
                "^[A-Za-z]+",
                "",
                WellIndex[coordinate_idx]
            )
        )
        valid <- !is.na(well_col) &
            well_col >= 1L
        Well[coordinate_idx[valid]] <- paste0(
            well_row[valid],
            sprintf("%02d", well_col[valid])
        )
    }
    # Otherwise derive Well from RowIndex and ColIndex
    derive_idx <- which(
        is.na(Well) &
        !is.na(RowIndex) &
        !is.na(ColIndex)
    )
    if (length(derive_idx)) {
        row_values <- toupper(
            RowIndex[derive_idx]
        )
        numeric_row <- grepl(
            "^[0-9]+$",
            row_values
        )
        row_numbers <-
            as.integer(row_values[numeric_row]) -
            index_base + 1L
        row_letters <- rep(
            NA_character_,
            length(row_numbers)
        )
        valid_rows <- !is.na(row_numbers) &
            row_numbers >= 1L &
            row_numbers <= length(LETTERS)
        row_letters[valid_rows] <-
            LETTERS[row_numbers[valid_rows]]
        row_values[numeric_row] <- row_letters
        col_values <-
            ColIndex[derive_idx] -
            index_base + 1L
        valid <- !is.na(row_values) &
            !is.na(col_values) &
            col_values >= 1L
        Well[derive_idx[valid]] <- paste0(
            row_values[valid],
            sprintf("%02d", col_values[valid])
        )
    }
    # --------------------------------------------------------
    # 8. Generate WellID
    # --------------------------------------------------------
    WellID <- ifelse(
        !is.na(Plate) & !is.na(Well),
        paste(Plate, Well, sep = "_"),
        NA_character_
    )
    # --------------------------------------------------------
    # 9. Extract folder information
    # --------------------------------------------------------
    root_prefix <- paste0(
        sub("/+$", "", folder_dir),
        "/"
    )
    relative_paths <- substring(
        fcs_files,
        nchar(root_prefix) + 1L
    )
    relative_folders <- dirname(
        relative_paths
    )
    annotation_text <- paste(
        standardize_name(relative_folders),
        Filename_stem,
        sep = "_"
    )
    if (!n_files) {
        annotation_text <- character()
    }
    # --------------------------------------------------------
    # 10. Helper function: assign annotations
    # --------------------------------------------------------
    assign_annotation <- function(x, patterns) {
        result <- rep(
            NA_character_,
            length(x)
        )
        if (is.null(patterns)) {
            return(result)
        }
        if (
            is.null(names(patterns)) ||
            anyNA(names(patterns)) ||
            any(!nzchar(names(patterns)))
        ) {
            stop("Patterns must be a named vector.")
        }
        n_matches <- integer(length(x))
        for (i in seq_along(patterns)) {
            matched <- grepl(
                patterns[i],
                x,
                ignore.case = TRUE,
                perl = TRUE
            )
            result[matched] <-
                names(patterns)[i]
            n_matches[matched] <-
                n_matches[matched] + 1L
        }
        # Ambiguous annotations remain NA
        result[n_matches > 1L] <-
            NA_character_
        if (any(n_matches > 1L)) {
            warning(
                sum(n_matches > 1L),
                " files match multiple annotation patterns.",
                call. = FALSE
            )
        }
        result
    }
    # --------------------------------------------------------
    # 11. Assign Tissue and CellType
    # --------------------------------------------------------
    Tissue <- assign_annotation(
        annotation_text,
        tissue_patterns
    )
    CellType <- assign_annotation(
        annotation_text,
        celltype_patterns
    )
    if (!is.null(cell_type)) {
        stopifnot(
            length(cell_type) == 1L,
            is.null(celltype_patterns)
        )
        CellType <- rep(
            cell_type,
            n_files
        )
    }
    # --------------------------------------------------------
    # 12. Construct FCS_metadata
    # --------------------------------------------------------
    FCS_metadata <- data.frame(
        FileID = sprintf(
            "FCS_%06d",
            seq_len(n_files)
        ),
        Plate = Plate,
        RowIndex = RowIndex,
        ColIndex = ColIndex,
        WellIndex = WellIndex,
        Well = Well,
        WellID = WellID,
        Sample = Sample,
        Tissue = Tissue,
        CellType = CellType,
        Filename = Filename,
        Filename_original = Filename_original,
        Folder = basename(
            dirname(fcs_files)
        ),
        Relative_folder = relative_folders,
        Relative_path = relative_paths,
        Filepath = fcs_files,
        File_size_bytes = file_info$size,
        File_size_MB = round(
            file_info$size / 1024^2,
            3
        ),
        Date_modified = file_info$mtime,
        stringsAsFactors = FALSE
    )
    # Also exclude files for which a valid Well cannot
    # be constructed from the parsed filename.
    invalid_well <- is.na(FCS_metadata$Well)
    if (any(invalid_well)) {
        Excluded_files <- rbind(
            Excluded_files,
            data.frame(
                Filename_original =
                    FCS_metadata$Filename_original[invalid_well],
                Filename =
                    FCS_metadata$Filename[invalid_well],
                Folder =
                    FCS_metadata$Folder[invalid_well],
                Filepath =
                    FCS_metadata$Filepath[invalid_well],
                Reason =
                    "Invalid well coordinates",
                stringsAsFactors = FALSE
            )
        )
        FCS_metadata <- FCS_metadata[
            !invalid_well,
            ,
            drop = FALSE
        ]
        warning(
            sum(invalid_well),
            " additional FCS files excluded due to invalid wells.",
            call. = FALSE
        )
    }
    # --------------------------------------------------------
    # 13. Assign unique FileIDs
    # --------------------------------------------------------
    FCS_metadata$FileID <- sprintf(
        "FCS_%06d",
        seq_len(nrow(FCS_metadata))
    )
    rownames(FCS_metadata) <-
        FCS_metadata$FileID
    stopifnot(
        !anyDuplicated(FCS_metadata$FileID),
        !anyDuplicated(FCS_metadata$Filepath),
        !anyNA(FCS_metadata$Plate),
        !anyNA(FCS_metadata$Well),
        !anyNA(FCS_metadata$WellID)
    )
    # --------------------------------------------------------
    # 14. Store excluded files as an attribute
    # --------------------------------------------------------
    attr(
        FCS_metadata,
        "Excluded_files"
    ) <- Excluded_files
    # --------------------------------------------------------
    # 15. Summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("FCS metadata summary\n")
        cat("========================================\n")
        cat(
            "Root directory:",
            folder_dir,
            "\n"
        )
        cat(
            "Total FCS files discovered:",
            n_total_files,
            "\n"
        )
        cat(
            "FCS files retained:",
            nrow(FCS_metadata),
            "\n"
        )
        cat(
            "FCS files excluded:",
            nrow(Excluded_files),
            "\n"
        )
        cat(
            "Retention (%):",
            round(
                100 * nrow(FCS_metadata) /
                    n_total_files,
                2
            ),
            "\n"
        )
        cat(
            "Number of plates:",
            length(unique(FCS_metadata$Plate)),
            "\n"
        )
        cat(
            "Number of unique wells:",
            length(unique(FCS_metadata$WellID)),
            "\n"
        )
        cat("\nFiles per plate:\n")
        print(
            table(
                FCS_metadata$Plate,
                useNA = "ifany"
            )
        )
        cat("\nFiles per tissue:\n")
        print(
            table(
                FCS_metadata$Tissue,
                useNA = "ifany"
            )
        )
        cat("\nFiles per cell type:\n")
        print(
            table(
                FCS_metadata$CellType,
                useNA = "ifany"
            )
        )
        cat("\nMissing biological annotations:\n")
        print(
            colSums(
                is.na(
                    FCS_metadata[, c(
                        "Tissue",
                        "CellType"
                    ), drop = FALSE]
                )
            )
        )
        if (nrow(Excluded_files) > 0) {
            cat("\nExcluded files by reason:\n")
            print(
                table(Excluded_files$Reason)
            )
        }
        cat("========================================\n")
    }
    return(FCS_metadata)
}
