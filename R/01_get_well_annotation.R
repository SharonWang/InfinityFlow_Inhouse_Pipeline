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
