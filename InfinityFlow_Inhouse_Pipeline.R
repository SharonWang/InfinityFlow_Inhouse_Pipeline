# InfinityFlow Inhouse Pipeline
# Source this file once to load all seven functions and cell_qc_palettes.
# Dependencies are checked when functions are called; sourcing performs no analysis.
# See README.md and FUNCTIONS.md for setup, inputs, outputs and examples.


# ============================================================
# Saved palettes
# ============================================================

# Reusable named colors from the supplied QC script.
# Source this file to load cell_qc_palettes; no packages are required.
# Biological-group colors remain study-specific (qc_cell_number(colours = ...)).
cell_qc_palettes <- list(
    well_type = c(Antibody = "#8C96C6", Isotype = "#69A9A4"),
    qc_status = c(Failed = "#D87A91", Passed = "#69A9A4"),
    accents = c(threshold = "#B74758", axis_text = "#333333")
)

# ============================================================
# theme_cell
# ============================================================

#' Cell-style plotting theme
#'
#' @description Apply the supplied classic theme with centered titles, dark axis
#'   text, bold x-axis and facet labels, and a title-free legend above the plot.
#' @param base_size Positive finite numeric scalar. Base text size in points;
#'   default 14. Title size is base_size + 1; subtitle size is base_size - 1.
#' @return A ggplot2 theme object that can be added to a ggplot. No files are
#'   written and no global theme settings are modified.
#' @examples
#' ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
#'   ggplot2::geom_point() + theme_cell()
theme_cell <- function(base_size = 14) {
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    stopifnot(is.numeric(base_size), length(base_size) == 1L,
              is.finite(base_size), base_size > 0)
    ggplot2::theme_classic(base_size = base_size) +
        ggplot2::theme(
            plot.title = ggplot2::element_text(face = "bold", hjust = 0.5, size = base_size + 1),
            plot.subtitle = ggplot2::element_text(hjust = 0.5, size = base_size - 1),
            axis.text = ggplot2::element_text(colour = "#333333"),
            axis.title = ggplot2::element_text(colour = "#333333"),
            axis.text.x = ggplot2::element_text(face = "bold"),
            axis.line = ggplot2::element_line(linewidth = 0.5),
            strip.background = ggplot2::element_blank(),
            strip.text = ggplot2::element_text(face = "bold"),
            legend.position = "top",
            legend.title = ggplot2::element_blank()
        )
}

# ============================================================
# get_well_annotation
# ============================================================

#' Read a LEGENDScreen plate layout
#'
#' @description Requires readxl and stringr. Each plate must contain exactly the expected wells.
#'   Blank and isotype wells are classified from Marker text. Antibodies match isotypes by exact
#'   Isotype text across all selected plates; ambiguous matches are left unmatched. Isotypes
#'   reference themselves. Duplicate markers are retained. Reads only; no files are written.
#' @param layout_file Character scalar. Path to an existing Excel workbook.
#' @param plate_sheets NULL (default) to discover sheets matching Plate N - List; otherwise a
#'   named character vector mapping plate IDs (e.g. PlateA) to workbook sheet names. Plate
#'   numbers 1--26 map to PlateA--PlateZ.
#' @param cell_range Character scalar. Excel range containing a header and four columns: Well,
#'   Marker, Clone, Isotype. Default "A1:D97".
#' @param n_rows Integer scalar from 1 to 26. Number of plate rows; default 8.
#' @param n_cols Positive integer scalar. Number of plate columns; default 12.
#' @param verbose Logical scalar. Print plate, isotype and duplicate-marker summaries; default
#'   TRUE.
#' @return A data.frame with one row per well, ordered by Plate and Well, and WellID row names.
#'   Columns include plate coordinates, Marker, Clone, Type, Isotype, Infinity_target,
#'   Infinity_isotype, isotype-match fields, duplicate-marker counts, merged Filename and
#'   Source_sheet. Attributes: Unmatched_isotypes (unmatched antibody rows), Duplicated_markers
#'   (all duplicated-marker antibody rows), Duplicated_marker_summary (marker counts, clones,
#'   wells and targets), Plate_summary (counts by type), Annotation_summary (overall counts),
#'   Isotype_controls (control rows), Layout_file (absolute input path), and Plate_sheets
#'   (selected mapping).
#' @examples
#' \dontrun{
#' Well_annotation <- get_well_annotation("data/LEGENDScreen.xlsx")
#' attr(Well_annotation, "Annotation_summary")
#' }
get_well_annotation <- function(
    layout_file,
    plate_sheets = NULL,
    cell_range = "A1:D97",
    n_rows = 8L,
    n_cols = 12L,
    verbose = TRUE
) {
    # --------------------------------------------------------
    # 1. Check requirements
    # --------------------------------------------------------
    if (!requireNamespace("readxl", quietly = TRUE)) {
        stop("The readxl package is required.")
    }
    if (!requireNamespace("stringr", quietly = TRUE)) {
        stop("The stringr package is required.")
    }
    if (!file.exists(layout_file)) {
        stop("Layout file not found: ", layout_file)
    }
    stopifnot(
        n_rows >= 1L,
        n_rows <= 26L,
        n_cols >= 1L
    )
    # --------------------------------------------------------
    # 2. Identify Excel sheets
    # --------------------------------------------------------
    available_sheets <- readxl::excel_sheets(
        layout_file
    )
    # Automatically identify plate list sheets
    # if plate_sheets is not specified
    if (is.null(plate_sheets)) {
        sheet_pattern <- paste0(
            "(?i)^Plate\\s*",
            "([0-9]+)\\s*-\\s*List\\s*$"
        )
        sheet_matches <- stringr::str_match(
            trimws(available_sheets),
            sheet_pattern
        )
        valid_sheets <- !is.na(
            sheet_matches[, 1]
        )
        if (!any(valid_sheets)) {
            stop("No LEGENDScreen plate list sheets found.")
        }
        plate_numbers <- as.integer(
            sheet_matches[valid_sheets, 2]
        )
        selected_sheets <-
            available_sheets[valid_sheets]
        stopifnot(
            !anyDuplicated(plate_numbers),
            all(plate_numbers %in% seq_along(LETTERS))
        )
        plate_sheets <- setNames(
            selected_sheets,
            paste0(
                "Plate",
                LETTERS[plate_numbers]
            )
        )
        plate_sheets <- plate_sheets[
            order(plate_numbers)
        ]
    }
    stopifnot(
        length(plate_sheets) > 0,
        !is.null(names(plate_sheets)),
        !anyNA(names(plate_sheets)),
        all(nzchar(names(plate_sheets))),
        !anyDuplicated(names(plate_sheets)),
        !anyDuplicated(unname(plate_sheets)),
        all(plate_sheets %in% available_sheets)
    )
    if (verbose) {
        message("LEGENDScreen plate sheets:")
        print(plate_sheets)
    }
    # --------------------------------------------------------
    # 3. Define expected well coordinates
    # --------------------------------------------------------
    expected_wells <- as.vector(
        outer(
            LETTERS[seq_len(n_rows)],
            sprintf("%02d", seq_len(n_cols)),
            paste0
        )
    )
    # --------------------------------------------------------
    # 4. Helper function: read individual plate
    # --------------------------------------------------------
    read_plate <- function(sheet, plate) {
        df <- readxl::read_excel(
            path = layout_file,
            sheet = sheet,
            range = cell_range,
            col_types = "text"
        )
        if (ncol(df) != 4L) {
            stop(
                "Expected four columns in sheet: ",
                sheet
            )
        }
        df <- as.data.frame(
            df,
            stringsAsFactors = FALSE
        )
        colnames(df) <- c(
            "Well",
            "Marker",
            "Clone",
            "Isotype"
        )
        # Clean whitespace while retaining original
        # biological names and antibody clone information
        df[] <- lapply(
            df,
            function(x) {
                x <- stringr::str_squish(
                    as.character(x)
                )
                x[!is.na(x) & x == ""] <-
                    NA_character_
                x
            }
        )
        # Retain rows containing well coordinates
        df$Well <- toupper(df$Well)
        valid_well <- !is.na(df$Well) &
            grepl(
                "^[A-Z][0-9]+$",
                df$Well
            )
        df <- df[
            valid_well,
            ,
            drop = FALSE
        ]
        # Standardize well coordinates: A1 -> A01
        df$Well <- sprintf(
            "%s%02d",
            sub("[0-9]+$", "", df$Well),
            as.integer(
                sub("^[A-Z]+", "", df$Well)
            )
        )
        # ----------------------------------------------------
        # Validate plate coordinates
        # ----------------------------------------------------
        if (anyDuplicated(df$Well)) {
            stop(
                "Duplicated wells in sheet: ",
                sheet
            )
        }
        missing_wells <- setdiff(
            expected_wells,
            df$Well
        )
        unexpected_wells <- setdiff(
            df$Well,
            expected_wells
        )
        if (
            length(missing_wells) ||
            length(unexpected_wells)
        ) {
            stop(
                "Unexpected plate layout in ", sheet,
                "\nMissing wells: ",
                paste(
                    missing_wells,
                    collapse = ", "
                ),
                "\nUnexpected wells: ",
                paste(
                    unexpected_wells,
                    collapse = ", "
                )
            )
        }
        if (anyNA(df$Marker)) {
            stop(
                "Missing marker annotation in ", sheet,
                ": ",
                paste(
                    df$Well[is.na(df$Marker)],
                    collapse = ", "
                )
            )
        }
        # ----------------------------------------------------
        # Classify wells
        # ----------------------------------------------------
        df$Type <- ifelse(
            tolower(df$Marker) == "blank",
            "Blank",
            ifelse(
                grepl(
                    "isotype",
                    df$Marker,
                    ignore.case = TRUE
                ),
                "Isotype",
                "Antibody"
            )
        )
        # ----------------------------------------------------
        # Add plate and well identifiers
        # ----------------------------------------------------
        df$Plate <- plate
        df$WellID <- paste(
            df$Plate,
            df$Well,
            sep = "_"
        )
        df$Filename <- paste0(
            df$WellID,
            ".fcs"
        )
        df$Source_sheet <- sheet
        return(df)
    }
    # --------------------------------------------------------
    # 5. Combine all plates
    # --------------------------------------------------------
    plate_list <- lapply(
        seq_along(plate_sheets),
        function(i) {
            read_plate(
                sheet = unname(plate_sheets[i]),
                plate = names(plate_sheets)[i]
            )
        }
    )
    Well_annotation <- do.call(
        rbind,
        plate_list
    )
    stopifnot(
        !anyDuplicated(Well_annotation$WellID)
    )
    # --------------------------------------------------------
    # 6. Generate unique InfinityFlow target identifiers
    # --------------------------------------------------------
    target_prefix <- ifelse(
        Well_annotation$Type == "Antibody",
        "Ab_",
        ifelse(
            Well_annotation$Type == "Isotype",
            "Isotype_",
            "Blank_"
        )
    )
    Well_annotation$Infinity_target <- paste0(
        target_prefix,
        Well_annotation$WellID
    )
    # --------------------------------------------------------
    # 7. Identify isotype-control wells
    # --------------------------------------------------------
    isotype_controls <- Well_annotation[
        Well_annotation$Type == "Isotype",
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 8. Match antibodies to exact isotype controls
    # --------------------------------------------------------
    n_wells <- nrow(Well_annotation)
    matched_index <- rep(
        NA_integer_,
        n_wells
    )
    Match_status <- rep(
        "Not applicable",
        n_wells
    )
    antibody_idx <- which(
        Well_annotation$Type == "Antibody"
    )
    # Match isotypes using the exact manufacturer annotation.
    # Do not substitute a different species, IgG subclass
    # or light-chain type.
    for (i in antibody_idx) {
        current_isotype <-
            Well_annotation$Isotype[i]
        if (is.na(current_isotype)) {
            Match_status[i] <-
                "Missing isotype"
            next
        }
        matched <- which(
            !is.na(isotype_controls$Isotype) &
            isotype_controls$Isotype ==
                current_isotype
        )
        if (length(matched) == 1L) {
            matched_index[i] <- matched
            Match_status[i] <- "Matched"
        } else if (length(matched) == 0L) {
            Match_status[i] <-
                "No matching isotype"
        } else {
            Match_status[i] <-
                "Multiple matching isotypes"
        }
    }
    # --------------------------------------------------------
    # 9. Add matched isotype annotation
    # --------------------------------------------------------
    Well_annotation$Isotype_WellID <-
        isotype_controls$WellID[matched_index]
    Well_annotation$Isotype_Marker <-
        isotype_controls$Marker[matched_index]
    Well_annotation$Isotype_Clone <-
        isotype_controls$Clone[matched_index]
    Well_annotation$Infinity_isotype <-
        isotype_controls$Infinity_target[matched_index]
    # --------------------------------------------------------
    # Isotype controls reference themselves
    # --------------------------------------------------------
    control_idx <- which(
        Well_annotation$Type == "Isotype"
    )
    Well_annotation$Infinity_isotype[control_idx] <-
        Well_annotation$Infinity_target[control_idx]
    Well_annotation$Isotype_WellID[control_idx] <-
        Well_annotation$WellID[control_idx]
    Well_annotation$Isotype_Marker[control_idx] <-
        Well_annotation$Marker[control_idx]
    Well_annotation$Isotype_Clone[control_idx] <-
        Well_annotation$Clone[control_idx]
    Match_status[control_idx] <-
        "Self-reference"
    # Blank wells retain NA as their Infinity_isotype
    Well_annotation$Has_Matched_Isotype <-
        !is.na(
            Well_annotation$Infinity_isotype
        )
    Well_annotation$Isotype_match_status <-
        Match_status
    # --------------------------------------------------------
    # 10. Identify duplicated biological markers
    # --------------------------------------------------------
    antibody_annotation <- Well_annotation[
        Well_annotation$Type == "Antibody",
        ,
        drop = FALSE
    ]
    # Standardize marker names for duplicate detection.
    # Ignore case and extra whitespace.
    # Preserve original biological names.
    marker_key <- tolower(
        stringr::str_squish(
            antibody_annotation$Marker
        )
    )
    marker_counts <- table(marker_key)
    duplicated_keys <- names(
        marker_counts[marker_counts > 1L]
    )
    # Number of antibody wells targeting each marker
    Well_annotation$N_Antibodies <- NA_integer_
    Well_annotation$N_Antibodies[
        Well_annotation$Type == "Antibody"
    ] <- as.integer(
        marker_counts[marker_key]
    )
    # Flag duplicated biological markers
    Well_annotation$Duplicated_marker <-
        !is.na(Well_annotation$N_Antibodies) &
        Well_annotation$N_Antibodies > 1L
    # --------------------------------------------------------
    # 11. Organize final annotation
    # --------------------------------------------------------
    Well_annotation <- Well_annotation[, c(
        "Infinity_target",
        "Infinity_isotype",
        "Marker",
        "Clone",
        "Plate",
        "Well",
        "WellID",
        "Type",
        "Isotype",
        "Isotype_WellID",
        "Isotype_Marker",
        "Isotype_Clone",
        "Has_Matched_Isotype",
        "Isotype_match_status",
        "N_Antibodies",
        "Duplicated_marker",
        "Filename",
        "Source_sheet"
    )]
    Well_annotation <- Well_annotation[
        order(
            Well_annotation$Plate,
            Well_annotation$Well
        ),
        ,
        drop = FALSE
    ]
    rownames(Well_annotation) <-
        Well_annotation$WellID
    # --------------------------------------------------------
    # 12. Validate the final annotation
    # --------------------------------------------------------
    stopifnot(
        nrow(Well_annotation) > 0,
        !anyNA(
            Well_annotation$WellID
        ),
        !anyNA(
            Well_annotation$Infinity_target
        ),
        !anyDuplicated(
            Well_annotation$WellID
        ),
        !anyDuplicated(
            Well_annotation$Infinity_target
        ),
        !anyDuplicated(
            Well_annotation$Filename
        ),
        all(
            na.omit(
                Well_annotation$Infinity_isotype
            ) %in%
                Well_annotation$Infinity_target
        )
    )
    # Confirm all assigned isotypes point to Isotype wells
    assigned_isotypes <- na.omit(
        Well_annotation$Infinity_isotype
    )
    isotype_targets <- Well_annotation$Infinity_target[
        Well_annotation$Type == "Isotype"
    ]
    stopifnot(
        all(
            assigned_isotypes %in%
                isotype_targets
        )
    )
    # --------------------------------------------------------
    # 13. Generate unmatched isotype report
    # --------------------------------------------------------
    Unmatched_isotypes <- Well_annotation[
        Well_annotation$Type == "Antibody" &
        !Well_annotation$Has_Matched_Isotype,
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 14. Generate duplicated marker report
    # --------------------------------------------------------
    Duplicated_markers <- Well_annotation[
        Well_annotation$Duplicated_marker,
        ,
        drop = FALSE
    ]
    Duplicated_markers <- Duplicated_markers[
        order(
            tolower(Duplicated_markers$Marker),
            Duplicated_markers$Clone,
            Duplicated_markers$Plate,
            Duplicated_markers$Well
        ),
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 15. Generate duplicated marker summary
    # --------------------------------------------------------
    Duplicated_marker_summary <- data.frame(
        Marker = character(),
        N_Antibodies = integer(),
        N_Clones = integer(),
        Clones = character(),
        Wells = character(),
        Infinity_targets = character(),
        stringsAsFactors = FALSE
    )
    if (length(duplicated_keys) > 0L) {
        duplicate_summary_list <- lapply(
            duplicated_keys,
            function(key) {
                idx <- antibody_annotation[
                    marker_key == key,
                    ,
                    drop = FALSE
                ]
                clones <- sort(
                    unique(
                        na.omit(idx$Clone)
                    )
                )
                data.frame(
                    Marker = idx$Marker[1],
                    N_Antibodies = nrow(idx),
                    N_Clones = length(clones),
                    Clones = paste(
                        clones,
                        collapse = "; "
                    ),
                    Wells = paste(
                        idx$WellID,
                        collapse = "; "
                    ),
                    Infinity_targets = paste(
                        idx$Infinity_target,
                        collapse = "; "
                    ),
                    stringsAsFactors = FALSE
                )
            }
        )
        Duplicated_marker_summary <- do.call(
            rbind,
            duplicate_summary_list
        )
        Duplicated_marker_summary <-
            Duplicated_marker_summary[
                order(
                    -Duplicated_marker_summary$N_Antibodies,
                    Duplicated_marker_summary$Marker
                ),
                ,
                drop = FALSE
            ]
        rownames(Duplicated_marker_summary) <- NULL
    }
    # --------------------------------------------------------
    # 16. Generate plate composition summary
    # --------------------------------------------------------
    Plate_summary <- as.data.frame.matrix(
        table(
            Well_annotation$Plate,
            factor(
                Well_annotation$Type,
                levels = c(
                    "Antibody",
                    "Isotype",
                    "Blank"
                )
            )
        )
    )
    Plate_summary$Total <- rowSums(
        Plate_summary
    )
    Plate_summary$Plate <- rownames(
        Plate_summary
    )
    Plate_summary <- Plate_summary[, c(
        "Plate",
        "Antibody",
        "Isotype",
        "Blank",
        "Total"
    )]
    rownames(Plate_summary) <- NULL
    # --------------------------------------------------------
    # 17. Generate overall annotation summary
    # --------------------------------------------------------
    Annotation_summary <- data.frame(
        N_Plates = length(
            unique(Well_annotation$Plate)
        ),
        N_Wells = nrow(
            Well_annotation
        ),
        N_Antibody_wells = sum(
            Well_annotation$Type == "Antibody"
        ),
        N_Unique_markers = length(
            marker_counts
        ),
        N_Isotype_wells = sum(
            Well_annotation$Type == "Isotype"
        ),
        N_Blank_wells = sum(
            Well_annotation$Type == "Blank"
        ),
        N_Matched_antibodies = sum(
            Well_annotation$Type == "Antibody" &
            Well_annotation$Has_Matched_Isotype
        ),
        N_Unmatched_antibodies = nrow(
            Unmatched_isotypes
        ),
        N_Duplicated_markers = length(
            duplicated_keys
        ),
        N_Duplicated_antibody_wells = nrow(
            Duplicated_markers
        ),
        N_Additional_antibody_wells =
            nrow(Duplicated_markers) -
            length(duplicated_keys)
    )
    # --------------------------------------------------------
    # 18. Store supplementary reports as attributes
    # --------------------------------------------------------
    attr(
        Well_annotation,
        "Unmatched_isotypes"
    ) <- Unmatched_isotypes
    attr(
        Well_annotation,
        "Duplicated_markers"
    ) <- Duplicated_markers
    attr(
        Well_annotation,
        "Duplicated_marker_summary"
    ) <- Duplicated_marker_summary
    attr(
        Well_annotation,
        "Plate_summary"
    ) <- Plate_summary
    attr(
        Well_annotation,
        "Annotation_summary"
    ) <- Annotation_summary
    attr(
        Well_annotation,
        "Isotype_controls"
    ) <- Well_annotation[
        Well_annotation$Type == "Isotype",
        ,
        drop = FALSE
    ]
    attr(
        Well_annotation,
        "Layout_file"
    ) <- normalizePath(
        layout_file,
        winslash = "/",
        mustWork = TRUE
    )
    attr(
        Well_annotation,
        "Plate_sheets"
    ) <- plate_sheets
    # --------------------------------------------------------
    # 19. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("LEGENDScreen Well Annotation\n")
        cat("========================================\n")
        cat(
            "Number of plates:",
            Annotation_summary$N_Plates,
            "\n"
        )
        cat(
            "Total wells:",
            Annotation_summary$N_Wells,
            "\n"
        )
        cat(
            "Antibody wells:",
            Annotation_summary$N_Antibody_wells,
            "\n"
        )
        cat(
            "Unique biological markers:",
            Annotation_summary$N_Unique_markers,
            "\n"
        )
        cat(
            "Isotype wells:",
            Annotation_summary$N_Isotype_wells,
            "\n"
        )
        cat(
            "Blank wells:",
            Annotation_summary$N_Blank_wells,
            "\n"
        )
        cat(
            "Antibodies with matched isotypes:",
            Annotation_summary$N_Matched_antibodies,
            "\n"
        )
        cat(
            "Antibodies without matched isotypes:",
            Annotation_summary$N_Unmatched_antibodies,
            "\n"
        )
        cat(
            "Duplicated biological markers:",
            Annotation_summary$N_Duplicated_markers,
            "\n"
        )
        cat(
            "Antibody wells targeting duplicated markers:",
            Annotation_summary$N_Duplicated_antibody_wells,
            "\n"
        )
        cat(
            "Additional antibody wells due to duplication:",
            Annotation_summary$N_Additional_antibody_wells,
            "\n"
        )
        # ----------------------------------------------------
        # Plate composition
        # ----------------------------------------------------
        cat("\n")
        cat("----------------------------------------\n")
        cat("Plate composition\n")
        cat("----------------------------------------\n")
        print(
            Plate_summary,
            row.names = FALSE
        )
        # ----------------------------------------------------
        # Isotype controls
        # ----------------------------------------------------
        cat("\n")
        cat("----------------------------------------\n")
        cat("Isotype controls\n")
        cat("----------------------------------------\n")
        print(
            Well_annotation[
                Well_annotation$Type == "Isotype",
                c(
                    "Plate",
                    "Well",
                    "Marker",
                    "Clone",
                    "Isotype",
                    "Infinity_target"
                ),
                drop = FALSE
            ],
            row.names = FALSE
        )
        # ----------------------------------------------------
        # Unmatched isotypes
        # ----------------------------------------------------
        if (nrow(Unmatched_isotypes) > 0L) {
            cat("\n")
            cat("----------------------------------------\n")
            cat("Antibodies without matched isotypes\n")
            cat("----------------------------------------\n")
            print(
                Unmatched_isotypes[, c(
                    "Plate",
                    "Well",
                    "Marker",
                    "Clone",
                    "Isotype",
                    "Isotype_match_status"
                )],
                row.names = FALSE
            )
        } else {
            cat(
                "\nAll antibodies have matched isotypes.\n"
            )
        }
        # ----------------------------------------------------
        # Duplicated biological markers: summary
        # ----------------------------------------------------
        if (nrow(Duplicated_marker_summary) > 0L) {
            cat("\n")
            cat("----------------------------------------\n")
            cat("Duplicated biological marker summary\n")
            cat("----------------------------------------\n")
            print(
                Duplicated_marker_summary[, c(
                    "Marker",
                    "N_Antibodies",
                    "N_Clones",
                    "Clones",
                    "Wells"
                )],
                row.names = FALSE
            )
            # ------------------------------------------------
            # Duplicated biological markers: individual wells
            # ------------------------------------------------
            cat("\n")
            cat("----------------------------------------\n")
            cat("Duplicated biological marker details\n")
            cat("----------------------------------------\n")
            print(
                Duplicated_markers[, c(
                    "Marker",
                    "Clone",
                    "Plate",
                    "Well",
                    "Isotype",
                    "Infinity_target",
                    "N_Antibodies"
                )],
                row.names = FALSE
            )
            cat(
                "\nAll duplicated markers and antibody clones",
                "are retained for subsequent analysis.\n"
            )
        } else {
            cat(
                "\nNo duplicated biological markers found.\n"
            )
        }
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 20. Return Well_annotation
    # --------------------------------------------------------
    return(Well_annotation)
}

# ============================================================
# get_fcs_metadata
# ============================================================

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

# ============================================================
# get_fcs_data
# ============================================================

#' Import original FCS events with a read log
#'
#' @description Requires flowCore. Imports with transformation = FALSE, truncate_max_range =
#'   FALSE, alter.names = FALSE and min.limit = NULL. Warnings are recorded; failed reads also
#'   trigger a summary warning. No compensation or downstream transformations are applied here.
#'   Reads only; no files are written.
#' @param FCS_metadata Nonempty data.frame with unique, nonmissing FileID values and unique
#'   Filepath values identifying FCS inputs.
#' @param ignore_text_offset Logical scalar passed to flowCore::read.FCS(ignore.text.offset);
#'   default FALSE. Set TRUE only when deliberately accepting inconsistent TEXT offsets.
#' @param verbose Logical scalar. Print progress and import summary; default TRUE.
#' @return A named list of flowCore flowFrame objects in metadata order, keyed by FileID. Failed
#'   reads retain NULL entries; empty files retain empty flowFrames. Attributes: Read_log
#'   (FileID, Filepath, Read_status, Read_error, Read_warning), Failed_files, Empty_files,
#'   Warning_files (subsets of the log), and Read_settings (reader options). Read_status is
#'   Success, Empty or Failed.
#' @examples
#' \dontrun{
#' FCS_data <- get_fcs_data(FCS_metadata)
#' attr(FCS_data, "Read_log")
#' }
get_fcs_data <- function(
    FCS_metadata,
    ignore_text_offset = FALSE,
    verbose = TRUE
) {
    # --------------------------------------------------------
    # 1. Check requirements
    # --------------------------------------------------------
    if (!requireNamespace("flowCore", quietly = TRUE)) {
        stop("The flowCore package is required.")
    }
    required_columns <- c(
        "FileID",
        "Filepath"
    )
    missing_columns <- setdiff(
        required_columns,
        colnames(FCS_metadata)
    )
    if (length(missing_columns)) {
        stop(
            "Missing metadata columns: ",
            paste(missing_columns, collapse = ", ")
        )
    }
    stopifnot(
        nrow(FCS_metadata) > 0L,
        !anyNA(FCS_metadata$FileID),
        !anyDuplicated(FCS_metadata$FileID),
        !anyDuplicated(FCS_metadata$Filepath)
    )
    n_files <- nrow(FCS_metadata)
    # --------------------------------------------------------
    # 2. Initialize output objects
    # --------------------------------------------------------
    FCS_data <- setNames(
        vector("list", n_files),
        FCS_metadata$FileID
    )
    Read_log <- data.frame(
        FileID = FCS_metadata$FileID,
        Filepath = FCS_metadata$Filepath,
        Read_status = rep(
            "Not read",
            n_files
        ),
        Read_error = rep(
            NA_character_,
            n_files
        ),
        Read_warning = rep(
            NA_character_,
            n_files
        ),
        stringsAsFactors = FALSE
    )
    # --------------------------------------------------------
    # 3. Read individual FCS files
    # --------------------------------------------------------
    for (i in seq_len(n_files)) {
        file_id <- FCS_metadata$FileID[i]
        filepath <- FCS_metadata$Filepath[i]
        if (verbose &&
            (
                i == 1L ||
                i %% 20L == 0L ||
                i == n_files
            )
        ) {
            message(
                "[", i, "/", n_files, "] ",
                file_id, ": ",
                basename(filepath)
            )
        }
        current_warnings <- character()
        current_error <- NA_character_
        ff <- tryCatch(
            withCallingHandlers(
                flowCore::read.FCS(
                    filename = filepath,
                    transformation = FALSE,
                    truncate_max_range = FALSE,
                    alter.names = FALSE,
                    min.limit = NULL,
                    ignore.text.offset =
                        ignore_text_offset
                ),
                warning = function(w) {
                    current_warnings <<- c(
                        current_warnings,
                        conditionMessage(w)
                    )
                    invokeRestart("muffleWarning")
                }
            ),
            error = function(e) {
                current_error <<-
                    conditionMessage(e)
                NULL
            }
        )
        # Preserve list entries even when reading fails
        FCS_data[file_id] <- list(ff)
        # ----------------------------------------------------
        # Record reading status
        # ----------------------------------------------------
        if (is.null(ff)) {
            Read_log$Read_status[i] <- "Failed"
            Read_log$Read_error[i] <-
                current_error
        } else if (nrow(flowCore::exprs(ff)) == 0L) {
            Read_log$Read_status[i] <- "Empty"
        } else {
            Read_log$Read_status[i] <- "Success"
        }
        if (length(current_warnings)) {
            Read_log$Read_warning[i] <- paste(
                unique(current_warnings),
                collapse = "; "
            )
        }
    }
    # --------------------------------------------------------
    # 4. Generate read reports
    # --------------------------------------------------------
    Failed_files <- Read_log[
        Read_log$Read_status == "Failed",
        ,
        drop = FALSE
    ]
    Empty_files <- Read_log[
        Read_log$Read_status == "Empty",
        ,
        drop = FALSE
    ]
    Warning_files <- Read_log[
        !is.na(Read_log$Read_warning),
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 5. Store reports
    # --------------------------------------------------------
    attr(FCS_data, "Read_log") <- Read_log
    attr(FCS_data, "Failed_files") <- Failed_files
    attr(FCS_data, "Empty_files") <- Empty_files
    attr(FCS_data, "Warning_files") <- Warning_files
    attr(FCS_data, "Read_settings") <- list(
        transformation = FALSE,
        truncate_max_range = FALSE,
        alter.names = FALSE,
        min.limit = NULL,
        ignore.text.offset = ignore_text_offset
    )
    # --------------------------------------------------------
    # 6. Summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("FCS data import summary\n")
        cat("========================================\n")
        cat("Total files:", n_files, "\n")
        cat(
            "Successfully read:",
            sum(Read_log$Read_status == "Success"),
            "\n"
        )
        cat(
            "Empty files:",
            nrow(Empty_files),
            "\n"
        )
        cat(
            "Failed files:",
            nrow(Failed_files),
            "\n"
        )
        cat(
            "Files with warnings:",
            nrow(Warning_files),
            "\n"
        )
        cat(
            "Object size:",
            format(
                object.size(FCS_data),
                units = "auto"
            ),
            "\n"
        )
        if (nrow(Failed_files)) {
            cat("\nFailed FCS files:\n")
            print(
                Failed_files[, c(
                    "FileID",
                    "Read_error"
                )],
                row.names = FALSE
            )
        }
        if (nrow(Empty_files)) {
            cat("\nEmpty FCS files:\n")
            print(
                Empty_files[, c(
                    "FileID",
                    "Filepath"
                )],
                row.names = FALSE
            )
        }
        cat("========================================\n")
    }
    if (nrow(Failed_files)) {
        warning(
            nrow(Failed_files),
            " FCS files could not be read.",
            call. = FALSE
        )
    }
    return(FCS_data)
}

# ============================================================
# get_fcs_qc
# ============================================================

#' Extract technical FCS QC and channel medians
#'
#' @details For reruns with a different channel universe, start with freshly
#'   discovered metadata to avoid retaining obsolete Median_* columns.
#' @description Requires flowCore. Later status rules override earlier ones: nonfinite
#'   measurements, channel mismatch, duplicated channels, empty, then read failed. Negative
#'   values, constant channels and channel-order differences are reported but do not alone fail
#'   QC. Medians use finite values; missing channels, failed/empty files and duplicated-channel
#'   files have NA medians. No channels are reordered and no events are changed. No files are
#'   written.
#' @param FCS_metadata Nonempty data.frame with unique FileID values present in FCS_data and its
#'   Read_log attribute.
#' @param FCS_data Named list returned by get_fcs_data(), including NULL failed-read slots and
#'   its Read_log attribute.
#' @param reference_file_id NULL (default) selects the first readable nonempty file, or a
#'   character scalar FileID identifying a readable nonempty reference for channel comparison.
#' @param verbose Logical scalar. Print QC counts and median-expression summary; default TRUE.
#' @return The metadata data.frame with read log columns, N_Events, N_Channels,
#'   nonfinite/negative/constant-channel counts, channel-match flags, missing/extra channels,
#'   spillover and acquisition keyword fields, QC_status, and Median_<channel> columns.
#'   Attributes: FCS_QC (technical metrics), Failed_QC (non-Pass rows), Reference_channels,
#'   Reference_file_id, and Median_expression (FileID-indexed data.frame). Existing QC columns
#'   are replaced when rerun.
#' @examples
#' \dontrun{
#' FCS_metadata <- get_fcs_qc(FCS_metadata, FCS_data)
#' attr(FCS_metadata, "Failed_QC")
#' attr(FCS_metadata, "Median_expression")
#' }
get_fcs_qc <- function(
    FCS_metadata,
    FCS_data,
    reference_file_id = NULL,
    verbose = TRUE
) {
    if (!requireNamespace("flowCore", quietly = TRUE)) stop("The flowCore package is required.")

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    stopifnot(
        "FileID" %in% colnames(FCS_metadata),
        !anyDuplicated(FCS_metadata$FileID),
        !anyDuplicated(names(FCS_data)),
        all(
            FCS_metadata$FileID %in%
                names(FCS_data)
        )
    )
    Read_log <- attr(
        FCS_data,
        "Read_log"
    )
    if (is.null(Read_log)) {
        stop("Read_log is missing from FCS_data.")
    }
    stopifnot(
        !anyDuplicated(Read_log$FileID),
        all(
            FCS_metadata$FileID %in%
                Read_log$FileID
        )
    )
    # --------------------------------------------------------
    # 2. Identify readable nonempty files
    # --------------------------------------------------------
    valid_file_ids <- FCS_metadata$FileID[
        vapply(
            FCS_data[FCS_metadata$FileID],
            function(ff) {
                !is.null(ff) &&
                    nrow(flowCore::exprs(ff)) > 0L
            },
            logical(1)
        )
    ]
    # --------------------------------------------------------
    # 3. Define reference channels
    # --------------------------------------------------------
    reference_channels <- character()
    if (length(valid_file_ids)) {
        if (is.null(reference_file_id)) {
            reference_file_id <-
                valid_file_ids[1]
        }
        if (!reference_file_id %in% valid_file_ids) {
            stop(
                "Invalid reference_file_id: ",
                reference_file_id
            )
        }
        reference_channels <- colnames(
            flowCore::exprs(
                FCS_data[[reference_file_id]]
            )
        )
    }
    # --------------------------------------------------------
    # 4. Helper function: extract scalar FCS keyword
    # --------------------------------------------------------
    get_keyword <- function(
        keywords,
        keys
    ) {
        keyword_names <- toupper(
            trimws(names(keywords))
        )
        # Ignore an optional leading "$"
        keyword_names <- sub(
            "^\\$",
            "",
            keyword_names
        )
        keys <- sub(
            "^\\$",
            "",
            toupper(keys)
        )
        for (key in keys) {
            idx <- which(
                keyword_names == key
            )
            if (length(idx)) {
                value <- keywords[[idx[1]]]
                if (
                    is.atomic(value) &&
                    length(value) == 1L &&
                    !is.na(value)
                ) {
                    return(
                        as.character(value)
                    )
                }
            }
        }
        NA_character_
    }
    # --------------------------------------------------------
    # 5. Extract QC from individual flowFrames
    # --------------------------------------------------------
    extract_qc <- function(file_id) {
        ff <- FCS_data[[file_id]]
        qc <- data.frame(
            FileID = file_id,
            N_Events = NA_integer_,
            N_Channels = NA_integer_,
            N_Nonfinite = NA_real_,
            N_Nonfinite_cells = NA_integer_,
            N_Negative = NA_real_,
            N_Constant_channels = NA_integer_,
            Constant_channels = NA_character_,
            Channels_match = NA,
            Channel_order_match = NA,
            Duplicated_channels = NA,
            Missing_channels = NA_character_,
            Extra_channels = NA_character_,
            Has_spillover = NA,
            Compensation_keyword = NA_character_,
            Transformation_keyword = NA_character_,
            Acquisition_GUID = NA_character_,
            Acquisition_date = NA_character_,
            Instrument = NA_character_,
            stringsAsFactors = FALSE
        )
        # Return NA values when file reading failed
        if (is.null(ff)) {
            return(qc)
        }
        # ----------------------------------------------------
        # Expression matrix QC
        # ----------------------------------------------------
        mat <- flowCore::exprs(ff)
        channels <- colnames(mat)
        qc$N_Events <- nrow(mat)
        qc$N_Channels <- ncol(mat)
        qc$N_Nonfinite <- sum(
            !is.finite(mat)
        )
        qc$N_Nonfinite_cells <- sum(
            rowSums(
                !is.finite(mat)
            ) > 0L
        )
        qc$N_Negative <- sum(
            mat < 0,
            na.rm = TRUE
        )
        qc$Duplicated_channels <-
            anyDuplicated(channels) > 0L
        # ----------------------------------------------------
        # Constant-channel QC
        # ----------------------------------------------------
        if (nrow(mat) > 0L) {
            constant_channels <- vapply(
                seq_len(ncol(mat)),
                function(j) {
                    values <- mat[, j]
                    values <- values[
                        is.finite(values)
                    ]
                    length(
                        unique(values)
                    ) <= 1L
                },
                logical(1)
            )
            qc$N_Constant_channels <- sum(
                constant_channels
            )
            qc$Constant_channels <- paste(
                channels[constant_channels],
                collapse = "; "
            )
        }
        # ----------------------------------------------------
        # Channel consistency
        # ----------------------------------------------------
        if (length(reference_channels)) {
            qc$Channels_match <- setequal(
                channels,
                reference_channels
            ) &&
                !qc$Duplicated_channels
            qc$Channel_order_match <- identical(
                channels,
                reference_channels
            )
            qc$Missing_channels <- paste(
                setdiff(
                    reference_channels,
                    channels
                ),
                collapse = "; "
            )
            qc$Extra_channels <- paste(
                setdiff(
                    channels,
                    reference_channels
                ),
                collapse = "; "
            )
        }
        # ----------------------------------------------------
        # Original FCS keywords
        # ----------------------------------------------------
        keywords <- flowCore::keyword(ff)
        keyword_names <- toupper(
            trimws(names(keywords))
        )
        keyword_names <- sub(
            "^\\$",
            "",
            keyword_names
        )
        qc$Has_spillover <- any(
            keyword_names %in% c(
                "SPILL",
                "SPILLOVER",
                "COMP"
            )
        )
        qc$Compensation_keyword <- get_keyword(
            keywords,
            c(
                "APPLY COMPENSATION",
                "APPLY_COMPENSATION",
                "COMPENSATED",
                "COMPENSATION"
            )
        )
        qc$Transformation_keyword <- get_keyword(
            keywords,
            c("TRANSFORMATION")
        )
        qc$Acquisition_GUID <- get_keyword(
            keywords,
            c(
                "GUID",
                "ACQUISITION GUID",
                "ACQUISITION_GUID"
            )
        )
        qc$Acquisition_date <- get_keyword(
            keywords,
            c("DATE")
        )
        qc$Instrument <- get_keyword(
            keywords,
            c("CYT")
        )
        return(qc)
    }
    # --------------------------------------------------------
    # 6. Extract QC for all files
    # --------------------------------------------------------
    QC_list <- lapply(
        FCS_metadata$FileID,
        extract_qc
    )
    FCS_QC <- do.call(
        rbind,
        QC_list
    )
    # Add reading information
    read_idx <- match(
        FCS_QC$FileID,
        Read_log$FileID
    )
    FCS_QC$Read_status <-
        Read_log$Read_status[read_idx]
    FCS_QC$Read_error <-
        Read_log$Read_error[read_idx]
    FCS_QC$Read_warning <-
        Read_log$Read_warning[read_idx]
    # --------------------------------------------------------
    # 7. Assign preliminary technical QC status
    # --------------------------------------------------------
    FCS_QC$QC_status <- "Pass"
    FCS_QC$QC_status[
        which(FCS_QC$N_Nonfinite > 0L)
    ] <- "Nonfinite measurements"
    FCS_QC$QC_status[
        which(!FCS_QC$Channels_match)
    ] <- "Channel mismatch"
    FCS_QC$QC_status[
        which(FCS_QC$Duplicated_channels)
    ] <- "Duplicated channels"
    FCS_QC$QC_status[
        which(FCS_QC$N_Events == 0L)
    ] <- "Empty"
    FCS_QC$QC_status[
        FCS_QC$Read_status == "Failed"
    ] <- "Read failed"
    # --------------------------------------------------------
    # 8. Add QC to FCS_metadata
    # --------------------------------------------------------
    qc_idx <- match(
        FCS_metadata$FileID,
        FCS_QC$FileID
    )
    stopifnot(
        !anyNA(qc_idx)
    )
    qc_columns <- setdiff(
        colnames(FCS_QC),
        "FileID"
    )
    # Replace existing QC columns if function is rerun
    FCS_metadata[qc_columns] <-
        FCS_QC[
            qc_idx,
            qc_columns,
            drop = FALSE
        ]
        # --------------------------------------------------------
    # 8.2. Extract median expression for all FCS channels
    # --------------------------------------------------------
    # Identify all channels across readable FCS files
    all_channels <- unique(
        unlist(
            lapply(
                FCS_data[FCS_metadata$FileID],
                function(ff) {
                    if (is.null(ff)) {
                        return(character())
                    }
                    colnames(
                        flowCore::exprs(ff)
                    )
                }
            ),
            use.names = FALSE
        )
    )
    # Helper function to calculate median expression
    extract_median_expression <- function(file_id) {
        ff <- FCS_data[[file_id]]
        median_values <- setNames(
            rep(NA_real_, length(all_channels)),
            all_channels
        )
        # Failed or empty FCS files
        if (is.null(ff)) {
            return(median_values)
        }
        mat <- flowCore::exprs(ff)
        if (nrow(mat) == 0L) {
            return(median_values)
        }
        if (anyDuplicated(colnames(mat))) {
            return(median_values)
        }
        # Calculate median for each available channel
        available_channels <- intersect(
            all_channels,
            colnames(mat)
        )
        median_values[available_channels] <- vapply(
            available_channels,
            function(channel) {
                values <- mat[, channel]
                values <- values[
                    is.finite(values)
                ]
                if (!length(values)) {
                    return(NA_real_)
                }
                median(values)
            },
            numeric(1)
        )
        return(median_values)
    }
    # Calculate median expression for all FCS files
    if (length(all_channels) > 0L) {
        Median_expression <- do.call(
            rbind,
            lapply(
                FCS_metadata$FileID,
                extract_median_expression
            )
        )
        rownames(Median_expression) <-
            FCS_metadata$FileID
        # Add a prefix to distinguish median expression columns
        colnames(Median_expression) <- paste0(
            "Median_",
            all_channels
        )
        Median_expression <- as.data.frame(
            Median_expression,
            check.names = FALSE
        )
        # Confirm identical file order
        stopifnot(
            identical(
                rownames(Median_expression),
                as.character(FCS_metadata$FileID)
            )
        )
        # Add median expression to FCS_metadata
        # Replace existing columns if the function is rerun
        FCS_metadata[colnames(Median_expression)] <-
            Median_expression
    } else {
        Median_expression <- data.frame(
            row.names = FCS_metadata$FileID
        )
    }
    # Store median expression as a separate accessible table
    attr(
        FCS_metadata,
        "Median_expression"
    ) <- Median_expression
    if (verbose) {
        message(
            "Median expression extracted for ",
            length(all_channels),
            " channels."
        )
    }
    # --------------------------------------------------------
    # 9. Generate QC reports
    # --------------------------------------------------------
    Failed_QC <- FCS_metadata[
        FCS_metadata$QC_status != "Pass",
        ,
        drop = FALSE
    ]
    attr(
        FCS_metadata,
        "FCS_QC"
    ) <- FCS_QC
    attr(
        FCS_metadata,
        "Failed_QC"
    ) <- Failed_QC
    attr(
        FCS_metadata,
        "Reference_channels"
    ) <- reference_channels
    attr(
        FCS_metadata,
        "Reference_file_id"
    ) <- reference_file_id
    # --------------------------------------------------------
    # 10. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("FCS quality control summary\n")
        cat("========================================\n")
        cat(
            "Total FCS files:",
            nrow(FCS_metadata),
            "\n"
        )
        cat(
            "Successfully loaded events:",
            sum(
                FCS_metadata$N_Events,
                na.rm = TRUE
            ),
            "\n"
        )
        cat(
            "Reference channels:",
            length(reference_channels),
            "\n"
        )
        cat("\nRead status:\n")
        print(
            table(
                FCS_metadata$Read_status,
                useNA = "ifany"
            )
        )
        cat("\nQC status:\n")
        print(
            table(
                FCS_metadata$QC_status,
                useNA = "ifany"
            )
        )
        cat("\nNumber of events per file:\n")
        print(
            summary(
                FCS_metadata$N_Events
            )
        )
        cat("\nNumber of channels per file:\n")
        print(
            table(
                FCS_metadata$N_Channels,
                useNA = "ifany"
            )
        )
        cat("\nCompensation keywords:\n")
        print(
            table(
                FCS_metadata$Compensation_keyword,
                useNA = "ifany"
            )
        )
        if (nrow(Failed_QC)) {
            cat("\nFiles failing technical QC:\n")
            print(
                Failed_QC[, c(
                    "FileID",
                    "N_Events",
                    "N_Channels",
                    "QC_status"
                )],
                row.names = FALSE
            )
        }
        cat("========================================\n")
    }
    return(FCS_metadata)
}

# ============================================================
# annotate_fcs_metadata
# ============================================================

#' Match FCS metadata to annotated wells
#'
#' @description Matches by WellID without expanding file rows. Annotation columns are added or
#'   replaced, so the function may be rerun. Unmatched annotation values are NA. Expected well
#'   reports describe the full input before optional file exclusion. No files are read or
#'   written.
#' @param FCS_metadata Data.frame with WellID and unique, nonmissing FileID columns. Multiple
#'   files may share a WellID.
#' @param Well_annotation Data.frame from get_well_annotation(), with unique nonmissing WellID,
#'   Filename, Type and well annotations.
#' @param exclude_unmatched Logical scalar. Remove files without matching WellID after recording
#'   them in reports; default FALSE.
#' @param verbose Logical scalar. Print matching and missing-well summaries; default TRUE.
#' @return A data.frame keyed by FileID with Has_Well_annotation and matching annotation fields.
#'   Original Filename is preserved; the annotation Filename becomes Merged_filename.
#'   Attributes: Annotation_summary (file and well counts), Unmatched_FCS (unmatched input
#'   rows), Well_without_FCS (all missing expected wells), Missing_antibodies, Missing_isotypes
#'   and Missing_blanks (type-specific missing wells).
#' @examples
#' \dontrun{
#' FCS_metadata <- annotate_fcs_metadata(FCS_metadata, Well_annotation)
#' attr(FCS_metadata, "Annotation_summary")
#' attr(FCS_metadata, "Missing_antibodies")
#' }
annotate_fcs_metadata <- function(
    FCS_metadata,
    Well_annotation,
    exclude_unmatched = FALSE,
    verbose = TRUE
) {
    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    stopifnot(
        "WellID" %in% colnames(FCS_metadata),
        "WellID" %in% colnames(Well_annotation),
        "FileID" %in% colnames(FCS_metadata),
        !anyNA(FCS_metadata$FileID),
        !anyDuplicated(FCS_metadata$FileID),
        !anyNA(Well_annotation$WellID),
        !anyDuplicated(Well_annotation$WellID)
    )
    # --------------------------------------------------------
    # 2. Identify annotation columns
    # --------------------------------------------------------
    # Plate, Well and WellID already exist in FCS_metadata.
    # Filename in Well_annotation refers to the future
    # merged FCS file, not the original FCS filename.
    annotation_columns <- setdiff(
        colnames(Well_annotation),
        c(
            "Plate",
            "Well",
            "WellID",
            "Filename"
        )
    )
    annotation_data <- Well_annotation[
        ,
        annotation_columns,
        drop = FALSE
    ]
    annotation_data$Merged_filename <-
        Well_annotation$Filename
    # --------------------------------------------------------
    # 3. Match FCS files to antibody wells
    # --------------------------------------------------------
    matched_idx <- match(
        FCS_metadata$WellID,
        Well_annotation$WellID
    )
    FCS_metadata$Has_Well_annotation <-
        !is.na(matched_idx)
    # Add or replace annotation columns
    # This allows the function to be rerun safely.
    FCS_metadata[colnames(annotation_data)] <-
        annotation_data[
            matched_idx,
            ,
            drop = FALSE
        ]
    # --------------------------------------------------------
    # 4. Report unmatched FCS files
    # --------------------------------------------------------
    Unmatched_FCS <- FCS_metadata[
        !FCS_metadata$Has_Well_annotation,
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 5. Report manufacturer wells without FCS files
    # --------------------------------------------------------
    Well_without_FCS <- Well_annotation[
        !Well_annotation$WellID %in%
            FCS_metadata$WellID,
        ,
        drop = FALSE
    ]
    Missing_antibodies <- Well_without_FCS[
        Well_without_FCS$Type == "Antibody",
        ,
        drop = FALSE
    ]
    Missing_isotypes <- Well_without_FCS[
        Well_without_FCS$Type == "Isotype",
        ,
        drop = FALSE
    ]
    Missing_blanks <- Well_without_FCS[
        Well_without_FCS$Type == "Blank",
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 6. Optionally exclude unmatched FCS files
    # --------------------------------------------------------
    if (exclude_unmatched) {
        FCS_metadata <- FCS_metadata[
            FCS_metadata$Has_Well_annotation,
            ,
            drop = FALSE
        ]
    }
    # --------------------------------------------------------
    # 7. Reorganize metadata columns
    # --------------------------------------------------------
    first_columns <- c(
        "FileID",
        "Plate",
        "Well",
        "WellID",
        "Marker",
        "Clone",
        "Type",
        "Isotype",
        "Infinity_target",
        "Infinity_isotype",
        "Isotype_WellID",
        "Isotype_Marker",
        "Isotype_Clone",
        "Has_Matched_Isotype",
        "Isotype_match_status",
        "N_Antibodies",
        "Duplicated_marker",
        "Sample",
        "Tissue",
        "CellType",
        "N_Events",
        "N_Channels",
        "Read_status",
        "QC_status",
        "Has_Well_annotation",
        "Filename",
        "Merged_filename"
    )
    first_columns <- intersect(
        first_columns,
        colnames(FCS_metadata)
    )
    remaining_columns <- setdiff(
        colnames(FCS_metadata),
        first_columns
    )
    FCS_metadata <- FCS_metadata[
        ,
        c(first_columns, remaining_columns),
        drop = FALSE
    ]
    rownames(FCS_metadata) <-
        FCS_metadata$FileID
    # --------------------------------------------------------
    # 8. Generate annotation summary
    # --------------------------------------------------------
    Annotation_summary <- data.frame(
        N_FCS = nrow(FCS_metadata) +
            if (exclude_unmatched) {
                nrow(Unmatched_FCS)
            } else {
                0L
            },
        N_FCS_annotated = sum(
            FCS_metadata$Has_Well_annotation
        ),
        N_FCS_unmatched = nrow(
            Unmatched_FCS
        ),
        N_FCS_retained = nrow(
            FCS_metadata
        ),
        N_Expected_wells = nrow(
            Well_annotation
        ),
        N_Observed_wells = length(
            unique(
                FCS_metadata$WellID[
                    FCS_metadata$Has_Well_annotation
                ]
            )
        ),
        N_Missing_wells = nrow(
            Well_without_FCS
        ),
        N_Missing_antibodies = nrow(
            Missing_antibodies
        ),
        N_Missing_isotypes = nrow(
            Missing_isotypes
        ),
        N_Missing_blanks = nrow(
            Missing_blanks
        )
    )
    # --------------------------------------------------------
    # 9. Store supplementary reports
    # --------------------------------------------------------
    attr(
        FCS_metadata,
        "Annotation_summary"
    ) <- Annotation_summary
    attr(
        FCS_metadata,
        "Unmatched_FCS"
    ) <- Unmatched_FCS
    attr(
        FCS_metadata,
        "Well_without_FCS"
    ) <- Well_without_FCS
    attr(
        FCS_metadata,
        "Missing_antibodies"
    ) <- Missing_antibodies
    attr(
        FCS_metadata,
        "Missing_isotypes"
    ) <- Missing_isotypes
    attr(
        FCS_metadata,
        "Missing_blanks"
    ) <- Missing_blanks
    # --------------------------------------------------------
    # 10. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("FCS metadata annotation summary\n")
        cat("========================================\n")
        print(
            t(Annotation_summary),
            quote = FALSE
        )
        cat("\nFCS files per well type:\n")
        print(
            table(
                FCS_metadata$Type,
                useNA = "ifany"
            )
        )
        if ("Tissue" %in% colnames(FCS_metadata)) {
            cat("\nFCS files per tissue and well type:\n")
            print(
                table(
                    FCS_metadata$Tissue,
                    FCS_metadata$Type,
                    useNA = "ifany"
                )
            )
        }
        if (nrow(Unmatched_FCS) > 0L) {
            cat("\nUnmatched FCS files:\n")
            print(
                Unmatched_FCS[
                    ,
                    intersect(
                        c(
                            "FileID",
                            "Plate",
                            "Well",
                            "Filename",
                            "Tissue"
                        ),
                        colnames(Unmatched_FCS)
                    ),
                    drop = FALSE
                ],
                row.names = FALSE
            )
        }
        if (nrow(Missing_antibodies) > 0L) {
            cat("\nMissing antibody wells:\n")
            print(
                Missing_antibodies[, c(
                    "Plate",
                    "Well",
                    "Marker",
                    "Clone",
                    "Isotype"
                )],
                row.names = FALSE
            )
        }
        if (nrow(Missing_isotypes) > 0L) {
            cat("\nMissing isotype-control wells:\n")
            print(
                Missing_isotypes[, c(
                    "Plate",
                    "Well",
                    "Marker",
                    "Clone",
                    "Isotype"
                )],
                row.names = FALSE
            )
        }
        cat("========================================\n")
    }
    stopifnot(
        !anyDuplicated(FCS_metadata$FileID)
    )
    return(FCS_metadata)
}

# ============================================================
# qc_cell_number
# ============================================================

#' Summarize cell counts and retention across biological groups
#'
#' @description Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales; source theme_cell()
#'   first. Only annotated files in expected groups with Success read status, accepted technical
#'   QC and positive finite events contribute usable counts. Multiple exports per well/group are
#'   summed with a warning: confirm populations do not overlap. A well passes only if every
#'   expected group passes. Missing combinations have zero counts. No metadata rows or events
#'   are deleted and no files are written.
#' @param FCS_metadata Nonempty data.frame containing unique nonmissing FileID, WellID, numeric
#'   nonnegative integer N_Events (missing/nonfinite allowed but unusable), Read_status,
#'   QC_status and all group_cols.
#' @param Well_annotation Nonempty data.frame with unique nonmissing WellID and Plate, Well,
#'   Marker, Clone, Type. Type must be Antibody, Isotype or Blank.
#' @param group_cols Nonempty character vector of metadata columns defining biological groups;
#'   default "Tissue". Reserved QC and well columns cannot be used.
#' @param expected_groups NULL (default) infers observed groups and warns that fully missing
#'   groups cannot be detected. For one group column, supply a character vector; otherwise
#'   supply a data.frame of expected combinations with columns matching group_cols. Row order
#'   sets plot order.
#' @param min_cells Positive integer scalar. Minimum usable events per antibody well per group;
#'   default 50.
#' @param min_isotype_cells Positive integer scalar. Minimum usable events per isotype well per
#'   group; default 50. Blank wells require at least one usable event.
#' @param cell_cutoffs Numeric vector of positive integer thresholds for sensitivity summaries;
#'   default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200). Both configured minima are added
#'   automatically.
#' @param colours NULL (default) uses the Dark 3 HCL palette, or a uniquely named character
#'   vector of group colors. Names match group labels; multiple group columns are joined with "
#'   | ". Unspecified groups keep default colors.
#' @param pass_status Character vector of accepted technical QC_status labels; default "Pass".
#' @param show_points Logical scalar. Add reproducibly jittered points to the cell-count plot;
#'   default TRUE.
#' @param verbose Logical scalar. Print group, file and retention summaries; default TRUE.
#' @return A named list: Group_summary (counts and medians by group/type); File_QC (file
#'   readability/usability and usable events); Well_group_counts (complete expected
#'   well-by-group grid, counts, threshold and Cell_QC_status/pass); Well_counts (per-well
#'   counts, all-group pass flag and min/max balance); Well_counts_wide (N_<group> columns
#'   joined to per-well summaries); Cutoff_summary (retained/excluded wells by type/threshold);
#'   Group_cutoff_summary (retention by group/type/threshold); Low_cell_groups;
#'   Failed_cell_wells; Multiple_exports (well/group rows with multiple files); Unannotated_FCS;
#'   Unexpected_group_FCS; plots (Cell_counts, Cell_cutoff, Group_cutoff, Group_balance and
#'   Pairwise_counts ggplots; the latter is NULL unless exactly two groups); Settings (group
#'   columns, expected-group table, minima, cutoffs, resolved colors and accepted QC statuses).
#' @examples
#' \dontrun{
#' Cell_QC <- qc_cell_number(FCS_metadata, Well_annotation, expected_groups = c("Lung", "Spleen"))
#' Cell_QC$Group_summary
#' print(Cell_QC$plots$Cell_counts)
#' }
qc_cell_number <- function(
    FCS_metadata,
    Well_annotation,
    group_cols = "Tissue",
    expected_groups = NULL,
    min_cells = 50L,
    min_isotype_cells = 50L,
    cell_cutoffs = c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200),
    colours = NULL,
    pass_status = "Pass",
    show_points = TRUE,
    verbose = TRUE
) {
    # Resolve dependencies locally; callers do not need library() calls.
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("scales", quietly = TRUE)) stop("The scales package is required.")
    if (!requireNamespace("purrr", quietly = TRUE)) stop("The purrr package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    required_fcs_cols <- c(
        "FileID",
        "WellID",
        "N_Events",
        "Read_status",
        "QC_status",
        group_cols
    )
    required_well_cols <- c(
        "WellID",
        "Plate",
        "Well",
        "Marker",
        "Clone",
        "Type"
    )
    missing_fcs_cols <- setdiff(
        required_fcs_cols,
        colnames(FCS_metadata)
    )
    missing_well_cols <- setdiff(
        required_well_cols,
        colnames(Well_annotation)
    )
    if (length(missing_fcs_cols)) {
        stop(
            "Missing FCS_metadata columns: ",
            paste(missing_fcs_cols, collapse = ", ")
        )
    }
    if (length(missing_well_cols)) {
        stop(
            "Missing Well_annotation columns: ",
            paste(missing_well_cols, collapse = ", ")
        )
    }
    stopifnot(
        nrow(FCS_metadata) > 0L,
        nrow(Well_annotation) > 0L,
        !anyNA(FCS_metadata$FileID),
        !anyDuplicated(FCS_metadata$FileID),
        !anyNA(Well_annotation$WellID),
        !anyDuplicated(Well_annotation$WellID),
        length(group_cols) > 0L,
        !anyDuplicated(group_cols),
        !any(group_cols %in% c(
            "Group", "WellID", "FileID",
            "Plate", "Well", "Type", "Marker",
            "Clone", "N_Events", "QC_status",
            "Read_status"
        )),
        is.numeric(FCS_metadata$N_Events),
        all(
            Well_annotation$Type %in%
                c("Antibody", "Isotype", "Blank")
        )
    )
    valid_count <- function(x) {
        is.numeric(x) &&
            length(x) == 1L &&
            is.finite(x) &&
            x >= 1 &&
            x == floor(x)
    }
    stopifnot(
        valid_count(min_cells),
        valid_count(min_isotype_cells),
        is.numeric(cell_cutoffs),
        all(is.finite(cell_cutoffs)),
        all(cell_cutoffs >= 1),
        all(cell_cutoffs == floor(cell_cutoffs))
    )
    if (any(
        is.finite(FCS_metadata$N_Events) &
        (
            FCS_metadata$N_Events < 0 |
            FCS_metadata$N_Events !=
                floor(FCS_metadata$N_Events)
        )
    )) {
        stop("N_Events must contain nonnegative integer counts.")
    }
    TYPE_ORDER <- c(
        "Antibody",
        "Isotype",
        "Blank"
    )
    cell_cutoffs <- sort(
        unique(c(
            cell_cutoffs,
            min_cells,
            min_isotype_cells
        ))
    )
    # --------------------------------------------------------
    # 2. Prepare metadata
    # --------------------------------------------------------
    clean_group <- function(x) {
        dplyr::na_if(
            trimws(as.character(x)),
            ""
        )
    }
    fcs <- tibble::as_tibble(FCS_metadata) %>%
        dplyr::mutate(
            dplyr::across(
                dplyr::all_of(group_cols),
                clean_group
            )
        )
    anno <- tibble::as_tibble(Well_annotation) %>%
        dplyr::select(
            WellID,
            Plate,
            Well,
            Marker,
            Clone,
            Type
        )
    # --------------------------------------------------------
    # 3. Define expected biological groups
    # --------------------------------------------------------
    if (is.null(expected_groups)) {
        groups <- fcs %>%
            dplyr::select(dplyr::all_of(group_cols)) %>%
            tidyr::drop_na() %>%
            dplyr::distinct()
        warning(
            "Expected groups inferred from available FCS files. ",
            "Completely missing groups cannot be detected.",
            call. = FALSE
        )
    } else if (
        is.atomic(expected_groups) &&
        length(group_cols) == 1L
    ) {
        groups <- tibble::as_tibble(
            setNames(
                list(as.character(expected_groups)),
                group_cols
            )
        )
    } else {
        groups <- tibble::as_tibble(expected_groups) %>%
            dplyr::select(dplyr::all_of(group_cols))
    }
    groups <- groups %>%
        dplyr::mutate(
            dplyr::across(
                dplyr::everything(),
                clean_group
            )
        ) %>%
        dplyr::distinct()
    stopifnot(
        nrow(groups) > 0L,
        !anyNA(groups)
    )
    groups$Group <- do.call(
        paste,
        c(
            as.list(groups),
            sep = " | "
        )
    )
    stopifnot(
        !anyDuplicated(groups$Group)
    )
    GROUP_ORDER <- groups$Group
    # --------------------------------------------------------
    # 4. Define group colours
    # --------------------------------------------------------
    group_colours <- setNames(
        grDevices::hcl.colors(
            length(GROUP_ORDER),
            palette = "Dark 3"
        ),
        GROUP_ORDER
    )
    if (!is.null(colours)) {
        stopifnot(
            !is.null(names(colours)),
            !anyDuplicated(names(colours))
        )
        shared_groups <- intersect(
            names(colours),
            GROUP_ORDER
        )
        group_colours[shared_groups] <-
            colours[shared_groups]
    }
    # --------------------------------------------------------
    # 5. Assign file-level usability
    # --------------------------------------------------------
    File_QC <- fcs %>%
        dplyr::select(
            -dplyr::any_of(c(
                "Group",
                "File_usable",
                "File_readable",
                "Usable_events",
                "Has_Well_annotation",
                "Has_expected_group"
            ))
        ) %>%
        dplyr::left_join(
            groups,
            by = group_cols,
            na_matches = "never"
        ) %>%
        dplyr::mutate(
            Has_Well_annotation =
                WellID %in% anno$WellID,
            Has_expected_group =
                !is.na(Group),
            File_readable =
                Read_status %in%
                    c("Success", "Empty"),
            File_usable =
                Has_Well_annotation &
                Has_expected_group &
                Read_status %in% "Success" &
                QC_status %in% pass_status &
                is.finite(N_Events) &
                N_Events > 0,
            Usable_events = dplyr::if_else(
                File_usable,
                as.numeric(N_Events),
                0
            )
        )
    # --------------------------------------------------------
    # 6. Count cells per well and group
    # --------------------------------------------------------
    Observed_counts <- File_QC %>%
        dplyr::filter(
            Has_Well_annotation,
            Has_expected_group
        ) %>%
        dplyr::group_by(
            WellID,
            Group
        ) %>%
        dplyr::summarise(
            N_FCS = dplyr::n(),
            N_FCS_readable = sum(
                File_readable
            ),
            N_FCS_usable = sum(
                File_usable
            ),
            N_Events_observed = sum(
                N_Events[
                    File_readable &
                    is.finite(N_Events)
                ],
                na.rm = TRUE
            ),
            N_Events_usable = sum(
                Usable_events
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 7. Complete missing wells and groups
    # --------------------------------------------------------
    Well_group_counts <- tidyr::expand_grid(
        WellID = anno$WellID,
        Group = GROUP_ORDER
    ) %>%
        dplyr::left_join(
            Observed_counts,
            by = c(
                "WellID",
                "Group"
            )
        ) %>%
        dplyr::mutate(
            dplyr::across(
                c(
                    N_FCS,
                    N_FCS_readable,
                    N_FCS_usable,
                    N_Events_observed,
                    N_Events_usable
                ),
                ~ tidyr::replace_na(.x, 0)
            )
        ) %>%
        dplyr::left_join(
            anno,
            by = "WellID"
        ) %>%
        dplyr::left_join(
            groups,
            by = "Group"
        ) %>%
        dplyr::mutate(
            Required_min_cells = dplyr::case_when(
                Type == "Antibody" ~
                    as.numeric(min_cells),
                Type == "Isotype" ~
                    as.numeric(min_isotype_cells),
                TRUE ~ 1
            ),
            Cell_QC_status = dplyr::case_when(
                N_FCS == 0 ~
                    "Missing FCS",
                N_FCS_readable == 0 ~
                    "Read failed",
                N_FCS_readable == N_FCS &
                    N_Events_observed == 0 ~
                    "Empty",
                N_Events_usable == 0 ~
                    "Technical QC failed",
                N_Events_usable <
                    Required_min_cells ~
                    "Low cell number",
                TRUE ~
                    "Pass"
            ),
            Cell_QC_pass =
                Cell_QC_status == "Pass"
        ) %>%
        dplyr::arrange(
            Plate,
            Well,
            Group
        )
    # --------------------------------------------------------
    # 8. Summary per biological group
    # --------------------------------------------------------
    Group_summary <- Well_group_counts %>%
        dplyr::group_by(
            Group,
            Type
        ) %>%
        dplyr::summarise(
            N_Expected_wells = dplyr::n(),
            N_Wells_with_FCS = sum(
                N_FCS > 0
            ),
            N_Usable_wells = sum(
                N_Events_usable > 0
            ),
            N_Pass = sum(
                Cell_QC_pass
            ),
            N_Missing = sum(
                Cell_QC_status == "Missing FCS"
            ),
            N_Empty = sum(
                Cell_QC_status == "Empty"
            ),
            N_Low_cells = sum(
                Cell_QC_status == "Low cell number"
            ),
            N_Technical_failed = sum(
                Cell_QC_status %in% c(
                    "Read failed",
                    "Technical QC failed"
                )
            ),
            Total_cells = sum(
                N_Events_usable
            ),
            Median_cells_all_wells = median(
                N_Events_usable
            ),
            Median_cells_nonempty = if (
                any(N_Events_usable > 0)
            ) {
                median(
                    N_Events_usable[
                        N_Events_usable > 0
                    ]
                )
            } else {
                NA_real_
            },
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 9. Summarize cell counts per physical well
    # --------------------------------------------------------
    Well_counts <- Well_group_counts %>%
        dplyr::group_by(
            WellID,
            Plate,
            Well,
            Marker,
            Clone,
            Type
        ) %>%
        dplyr::summarise(
            N_Expected_groups = dplyr::n(),
            N_Groups_with_FCS = sum(
                N_FCS > 0
            ),
            N_Groups_usable = sum(
                N_Events_usable > 0
            ),
            N_Groups_pass = sum(
                Cell_QC_pass
            ),
            N_Events_total = sum(
                N_Events_usable
            ),
            Min_group_events = min(
                N_Events_usable
            ),
            Max_group_events = max(
                N_Events_usable
            ),
            Median_group_events = median(
                N_Events_usable
            ),
            Cell_QC_pass = all(
                Cell_QC_pass
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Group_balance = dplyr::if_else(
                Max_group_events > 0,
                Min_group_events /
                    Max_group_events,
                NA_real_
            )
        )
    # --------------------------------------------------------
    # 10. Generate wide-format cell-count table
    # --------------------------------------------------------
    Well_counts_wide <- Well_group_counts %>%
        dplyr::select(
            WellID,
            Group,
            N_Events_usable
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = N_Events_usable,
            names_prefix = "N_",
            values_fill = 0
        ) %>%
        dplyr::left_join(
            Well_counts,
            by = "WellID"
        ) %>%
        dplyr::relocate(
            WellID,
            Plate,
            Well,
            Marker,
            Clone,
            Type
        ) %>%
        dplyr::arrange(
            Plate,
            Well
        )
    # --------------------------------------------------------
    # 11. Evaluate different minimum-cell-number cutoffs
    # --------------------------------------------------------
    Cutoff_summary <- purrr::map_dfr(
        cell_cutoffs,
        function(cutoff) {
            Well_counts %>%
                dplyr::filter(
                    Type %in%
                        c("Antibody", "Isotype")
                ) %>%
                dplyr::group_by(Type) %>%
                dplyr::summarise(
                    Min_cells_per_group = cutoff,
                    N_Total_wells = dplyr::n(),
                    N_Retained = sum(
                        Min_group_events >= cutoff
                    ),
                    N_Excluded = sum(
                        Min_group_events < cutoff
                    ),
                    Retention_pct =
                        100 * N_Retained /
                        N_Total_wells,
                    .groups = "drop"
                )
        }
    )
    # Cutoff sensitivity separately for each group
    Group_cutoff_summary <- purrr::map_dfr(
        cell_cutoffs,
        function(cutoff) {
            Well_group_counts %>%
                dplyr::filter(
                    Type %in%
                        c("Antibody", "Isotype")
                ) %>%
                dplyr::group_by(
                    Group,
                    Type
                ) %>%
                dplyr::summarise(
                    Min_cells_per_group = cutoff,
                    N_Total_wells = dplyr::n(),
                    N_Retained = sum(
                        N_Events_usable >= cutoff
                    ),
                    Retention_pct =
                        100 * N_Retained /
                        N_Total_wells,
                    .groups = "drop"
                )
        }
    )
    # --------------------------------------------------------
    # 12. Generate supplementary QC tables
    # --------------------------------------------------------
    Low_cell_groups <- Well_group_counts %>%
        dplyr::filter(
            Cell_QC_status == "Low cell number"
        )
    Failed_cell_wells <- Well_counts_wide %>%
        dplyr::filter(!Cell_QC_pass)
    Multiple_exports <- Well_group_counts %>%
        dplyr::filter(N_FCS > 1)
    Unannotated_FCS <- File_QC %>%
        dplyr::filter(!Has_Well_annotation)
    Unexpected_group_FCS <- File_QC %>%
        dplyr::filter(!Has_expected_group)
    # --------------------------------------------------------
    # 13. Prepare plotting data
    # --------------------------------------------------------
    plot_df <- Well_group_counts %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Type = factor(
                Type,
                levels = TYPE_ORDER
            )
        )
    threshold_df <- tibble::tibble(
        Type = factor(
            c("Antibody", "Isotype"),
            levels = TYPE_ORDER
        ),
        Cutoff = c(
            min_cells,
            min_isotype_cells
        )
    )
    # --------------------------------------------------------
    # 14. Plot 1: cell-number distribution
    # --------------------------------------------------------
    p_cell_counts <- ggplot2::ggplot(
        plot_df,
        ggplot2::aes(
            x = Group,
            y = N_Events_usable,
            fill = Group
        )
    ) +
        ggplot2::geom_violin(
            trim = TRUE,
            scale = "width",
            alpha = 0.7,
            linewidth = 0.4
        ) +
        ggplot2::geom_boxplot(
            width = 0.15,
            fill = "white",
            outlier.shape = NA,
            linewidth = 0.4
        ) +
        ggplot2::geom_hline(
            data = threshold_df,
            ggplot2::aes(yintercept = Cutoff),
            colour = "#B74758",
            linetype = "dashed",
            linewidth = 0.5
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_y"
        ) +
        ggplot2::scale_fill_manual(
            values = group_colours
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Usable cells per well",
            title = "Cell-number QC",
            subtitle = paste0(
                "Antibody cutoff = ", min_cells,
                "; Isotype cutoff = ",
                min_isotype_cells
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    if (show_points) {
        p_cell_counts <- p_cell_counts +
            ggplot2::geom_point(
                position = ggplot2::position_jitter(
                    width = 0.12,
                    height = 0,
                    seed = 1234
                ),
                size = 1,
                alpha = 0.45
            )
    }
    # --------------------------------------------------------
    # 15. Plot 2: cell-number cutoff sensitivity
    # --------------------------------------------------------
    p_cell_cutoff <- ggplot2::ggplot(
        Cutoff_summary %>%
            dplyr::mutate(
                Type = factor(
                    Type,
                    levels = TYPE_ORDER
                )
            ),
        ggplot2::aes(
            x = Min_cells_per_group,
            y = N_Retained,
            colour = Type
        )
    ) +
        ggplot2::geom_line(linewidth = 0.8) +
        ggplot2::geom_point(size = 2.5) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Retained),
            vjust = -0.8,
            size = 3
        ) +
        ggplot2::geom_vline(
            data = threshold_df,
            ggplot2::aes(xintercept = Cutoff),
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_y"
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                Antibody = "#8C96C6",
                Isotype = "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            breaks = cell_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.15)
            )
        ) +
        ggplot2::labs(
            x = "Minimum cells per group",
            y = "Number of retained wells",
            title = "Cell-number cutoff sensitivity"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none",
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # --------------------------------------------------------
    # 16. Plot 3: retention percentage per group
    # --------------------------------------------------------
    p_group_cutoff <- ggplot2::ggplot(
        Group_cutoff_summary %>%
            dplyr::mutate(
                Type = factor(
                    Type,
                    levels = TYPE_ORDER
                ),
                Group = factor(
                    Group,
                    levels = GROUP_ORDER
                )
            ),
        ggplot2::aes(
            x = Min_cells_per_group,
            y = Retention_pct,
            colour = Group,
            group = Group
        )
    ) +
        ggplot2::geom_line(linewidth = 0.8) +
        ggplot2::geom_point(size = 2.2) +
        ggplot2::geom_vline(
            data = threshold_df,
            ggplot2::aes(xintercept = Cutoff),
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::facet_wrap(~ Type) +
        ggplot2::scale_colour_manual(
            values = group_colours
        ) +
        ggplot2::scale_x_continuous(
            breaks = cell_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, 100),
            breaks = seq(0, 100, 20),
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = "Minimum cells per group",
            y = "Retained wells (%)",
            title = "Group-specific well retention"
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # --------------------------------------------------------
    # 17. Plot 4: cell-number imbalance
    # --------------------------------------------------------
    p_group_balance <- Well_counts %>%
        dplyr::filter(
            Type != "Blank",
            Max_group_events > 0
        ) %>%
        dplyr::mutate(
            Type = factor(
                Type,
                levels = TYPE_ORDER
            )
        ) %>%
        ggplot2::ggplot(
            ggplot2::aes(
                x = Min_group_events,
                y = Group_balance,
                colour = Type
            )
        ) +
        ggplot2::geom_point(
            size = 2,
            alpha = 0.65
        ) +
        ggplot2::geom_vline(
            data = threshold_df,
            ggplot2::aes(xintercept = Cutoff),
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_x"
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                Antibody = "#8C96C6",
                Isotype = "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            limits = c(0, NA)
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, 1),
            breaks = seq(0, 1, 0.2)
        ) +
        ggplot2::labs(
            x = "Cells in the smallest group",
            y = "Minimum / maximum cell count",
            title = "Cell-number imbalance"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 18. Plot 5: pairwise cell-count comparison
    #     Only generated when there are exactly two groups
    # --------------------------------------------------------
    p_pairwise_counts <- NULL
    if (length(GROUP_ORDER) == 2L) {
        x_col <- paste0(
            "N_",
            GROUP_ORDER[1]
        )
        y_col <- paste0(
            "N_",
            GROUP_ORDER[2]
        )
        p_pairwise_counts <- Well_counts_wide %>%
            dplyr::filter(Type != "Blank") %>%
            dplyr::mutate(
                Type = factor(
                    Type,
                    levels = TYPE_ORDER
                ),
                Cell_QC_pass = factor(
                    Cell_QC_pass,
                    levels = c(FALSE, TRUE),
                    labels = c(
                        "Failed",
                        "Passed"
                    )
                )
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = .data[[x_col]],
                    y = .data[[y_col]],
                    colour = Cell_QC_pass
                )
            ) +
            ggplot2::geom_abline(
                slope = 1,
                intercept = 0,
                colour = "grey80"
            ) +
            ggplot2::geom_point(
                size = 2,
                alpha = 0.7
            ) +
            ggplot2::geom_vline(
                data = threshold_df,
                ggplot2::aes(xintercept = Cutoff),
                linetype = "dashed",
                colour = "grey50"
            ) +
            ggplot2::geom_hline(
                data = threshold_df,
                ggplot2::aes(yintercept = Cutoff),
                linetype = "dashed",
                colour = "grey50"
            ) +
            ggplot2::facet_wrap(
                ~ Type,
                scales = "free"
            ) +
            ggplot2::scale_colour_manual(
                values = c(
                    Failed = "#D87A91",
                    Passed = "#69A9A4"
                )
            ) +
            ggplot2::scale_x_continuous(
                limits = c(0, NA),
                trans = scales::pseudo_log_trans(
                    sigma = 10,
                    base = 10
                )
            ) +
            ggplot2::scale_y_continuous(
                limits = c(0, NA),
                trans = scales::pseudo_log_trans(
                    sigma = 10,
                    base = 10
                )
            ) +
            ggplot2::labs(
                x = paste0(
                    GROUP_ORDER[1],
                    " cells per well"
                ),
                y = paste0(
                    GROUP_ORDER[2],
                    " cells per well"
                ),
                title = "Pairwise cell-number comparison",
                subtitle = "Pseudo-log axes retain zero-cell wells"
            ) +
            theme_cell()
    }
    # --------------------------------------------------------
    # 19. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC1: Cell-number QC\n")
        cat("========================================\n")
        cat(
            "Expected biological groups:",
            paste(GROUP_ORDER, collapse = ", "),
            "\n"
        )
        cat(
            "Expected wells:",
            nrow(anno),
            "\n"
        )
        cat(
            "Total FCS files:",
            nrow(File_QC),
            "\n"
        )
        cat(
            "Usable FCS files:",
            sum(File_QC$File_usable),
            "\n"
        )
        cat(
            "Total usable cells:",
            sum(File_QC$Usable_events),
            "\n"
        )
        cat(
            "Antibody cutoff:",
            min_cells,
            "cells per group\n"
        )
        cat(
            "Isotype cutoff:",
            min_isotype_cells,
            "cells per group\n"
        )
        cat("\nCell-number summary:\n")
        print(
            as.data.frame(Group_summary),
            row.names = FALSE
        )
        cat("\nWells passing cell-number QC:\n")
        print(
            Well_counts %>%
                dplyr::count(
                    Type,
                    Cell_QC_pass
                ) %>%
                as.data.frame(),
            row.names = FALSE
        )
        cat(
            "\nWell/group combinations with multiple exports:",
            nrow(Multiple_exports),
            "\n"
        )
        cat(
            "FCS files without well annotation:",
            nrow(Unannotated_FCS),
            "\n"
        )
        cat(
            "FCS files without expected group annotation:",
            nrow(Unexpected_group_FCS),
            "\n"
        )
        cat("========================================\n")
    }
    if (nrow(Multiple_exports) > 0L) {
        warning(
            "Multiple exports occur within the same well/group. ",
            "Cell counts were summed. Confirm that the exports ",
            "represent nonoverlapping cell populations.",
            call. = FALSE
        )
    }
    # --------------------------------------------------------
    # 20. Return QC results
    # --------------------------------------------------------
    return(list(
        Group_summary =
            Group_summary,
        File_QC =
            File_QC,
        Well_group_counts =
            Well_group_counts,
        Well_counts =
            Well_counts,
        Well_counts_wide =
            Well_counts_wide,
        Cutoff_summary =
            Cutoff_summary,
        Group_cutoff_summary =
            Group_cutoff_summary,
        Low_cell_groups =
            Low_cell_groups,
        Failed_cell_wells =
            Failed_cell_wells,
        Multiple_exports =
            Multiple_exports,
        Unannotated_FCS =
            Unannotated_FCS,
        Unexpected_group_FCS =
            Unexpected_group_FCS,
        plots = list(
            Cell_counts =
                p_cell_counts,
            Cell_cutoff =
                p_cell_cutoff,
            Group_cutoff =
                p_group_cutoff,
            Group_balance =
                p_group_balance,
            Pairwise_counts =
                p_pairwise_counts
        ),
        Settings = list(
            group_cols = group_cols,
            expected_groups = groups,
            min_cells = min_cells,
            min_isotype_cells =
                min_isotype_cells,
            cell_cutoffs = cell_cutoffs,
            colours = group_colours,
            pass_status = pass_status
        )
    ))
}
