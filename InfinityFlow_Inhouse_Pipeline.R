# InfinityFlow Inhouse Pipeline
# Source this file once to load all twenty-four functions and cell_qc_palettes.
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

# QC2--QC4 categorical palettes and fluorescence scales.
cell_qc_palettes$antibody_availability <- c(
    "Available" = "#83B6A3",
    "Missing FCS" = "#D5D8DB",
    "Read failed" = "#AD5665",
    "Empty" = "#B9C7D9",
    "Technical QC failed" = "#E5B479"
)

cell_qc_palettes$antibody_coverage <- c(
    "Complete" = "#83B6A3",
    "Partially missing" = "#E5B479",
    "Completely missing" = "#D5D8DB",
    "Unusable group" = "#D88999"
)

cell_qc_palettes$marker_coverage <- c(
    "Fully available" = "#83B6A3",
    "Available with incomplete antibodies" = "#B9D8C9",
    "No fully available antibody" = "#E5B479",
    "No usable antibody" = "#D88999",
    "Completely missing marker" = "#D5D8DB"
)

cell_qc_palettes$isotype_status <- c(
    "Pass" = "#83B6A3",
    "Missing FCS" = "#D5D8DB",
    "Missing group" = "#E5B479",
    "Read failed" = "#AD5665",
    "Empty" = "#B9C7D9",
    "Technical QC failed" = "#BE7183",
    "Low cell number" = "#D88999",
    "Invalid control annotation" = "#8C7EB5",
    "No exact isotype match" = "#B0A0CB"
)

cell_qc_palettes$isotype_impact <- c(
    "Retained" = "#69A9A4",
    "Lost due to isotype" = "#D87A91",
    "Antibody cell QC failed" = "#D5D8DB"
)

cell_qc_palettes$background_correlation <- c(low = "#69A9A4", mid = "#FFFFFF", high = "#D87A91", missing = "#D5D8DB")

cell_qc_palettes$adjustment_direction <- c("Direction reversed" = "#D87A91", "Direction retained" = "#69A9A4", "Zero difference" = "#D5D8DB")

cell_qc_palettes$isotype_cutoff <- c("Antibody cell QC" = "#8C96C6", "Antibody + isotype QC" = "#69A9A4")

# QC5/QC6 plate scales and final-selection palettes.
cell_qc_palettes$plate_type <- c(
    "Antibody" = "#8C96C6",
    "Isotype" = "#69A9A4",
    "Blank" = "#E5E7EB"
)

cell_qc_palettes$plate_status <- c(
    "Pass" = "#83B6A3",
    "Eligible" = "#83B6A3",
    "Missing FCS" = "#D5D8DB",
    "Missing group" = "#E5B479",
    "Read failed" = "#AD5665",
    "Empty" = "#B9C7D9",
    "Technical QC failed" = "#BE7183",
    "Low cell number" = "#D88999",
    "No exact isotype match" = "#B0A0CB",
    "Isotype QC failed" = "#8C7EB5",
    "Invalid control annotation" = "#705E9D",
    "Isotype not required" = "#AFC7CF",
    "Blank control" = "#F0F0F0"
)

cell_qc_palettes$plate_coverage <- c(
    "Complete" = "#83B6A3",
    "Partially missing" = "#E5B479",
    "Completely missing" = "#D5D8DB",
    "Unusable group" = "#D88999",
    "Isotype control" = "#AFC7CF",
    "Blank control" = "#F0F0F0"
)

cell_qc_palettes$selection_status <- c(
    "Selected" = "#83B6A3",
    "Missing FCS" = "#D5D8DB",
    "Missing group" = "#E5B479",
    "Read failed" = "#AD5665",
    "Empty" = "#B9C7D9",
    "Technical QC failed" = "#BE7183",
    "Low cell number" = "#D88999",
    "Low total cell number" = "#C76A78",
    "No exact isotype match" = "#B0A0CB",
    "Isotype QC failed" = "#8C7EB5",
    "Invalid control annotation" = "#705E9D",
    "Manually excluded" = "#777777",
    "Not selected" = "#BDBDBD",
    "Isotype not required" = "#AFC7CF",
    "Blank control" = "#F0F0F0"
)

cell_qc_palettes$plate_heatmap <- c("#F7FCFD", "#E0ECF4", "#BFD3E6", "#9EBCDA", "#8C96C6", "#8C6BB1", "#88419D", "#810F7C")

cell_qc_palettes$selection_cutoff <- c("Antibody well QC" = "#8C96C6", "Antibody + isotype QC" = "#69A9A4")

cell_qc_palettes$selection_steps <- c("Expected antibodies" = "#D5D8DB", "Antibody well QC" = "#8C96C6", "Antibody + isotype QC" = "#69A9A4")

cell_qc_palettes$marker_selection <- c("All antibodies retained" = "#69A9A4", "Partially retained" = "#B9D8C9", "Not retained" = "#D87A91")

# Post-InfinityFlow prediction QC colors.
cell_qc_palettes$prediction_status <- c(
    "Pass" = "#69A9A4",
    "Low correlation" = "#D87A91",
    "Low predictive accuracy" = "#D5A54E",
    "Undefined metrics" = "#8C96C6",
    "Insufficient test cells" = "#D5D8DB",
    "No test cells" = "#777777"
)
cell_qc_palettes$prediction_accents <- c(reference = "#999999", secondary_reference = "#777777", support_threshold = "#D95F5F")

# Post-InfinityFlow background-comparison colors.
cell_qc_palettes$background_before_after <- c(Before = "#8C96C6", After = "#69A9A4")
cell_qc_palettes$background_accents <- c(reference = "#999999", residual = "#D87A91", paired_line = "#BDBDBD")

# Post-InfinityFlow tissue-concordance colors.
cell_qc_palettes$tissue_concordance <- c(
    "Concordant" = "#69A9A4",
    "Direction reversed" = "#D87A91",
    "Both near zero" = "#D5D8DB",
    "Measured difference only" = "#8C96C6",
    "Predicted difference only" = "#D5A54E",
    "Insufficient cells" = "#BDBDBD",
    "Not assessable" = "#777777"
)
cell_qc_palettes$tissue_rank_support <- c("TRUE" = "#69A9A4", "FALSE" = "#D5D8DB")

# Full/screened backbone model-comparison palettes.
cell_qc_palettes$backbone_models <- c(
    "Full" = "#8C96C6",
    "Screened" = "#69A9A4"
)

cell_qc_palettes$backbone_direction <- c(
    "Concordant" = "#69A9A4",
    "Direction reversed" = "#D87A91",
    "Both near zero" = "#D5D8DB",
    "Full difference only" = "#8C96C6",
    "Screened difference only" = "#D5A54E",
    "Insufficient common cells" = "#BDBDBD",
    "Not assessable" = "#777777"
)

cell_qc_palettes$backbone_robustness <- c(
    "Robust across models" = "#69A9A4",
    "Screened model supported" = "#8C96C6",
    "Full model dependent" = "#D87A91",
    "Corrected expression unstable" = "#D5A54E",
    "Insufficient validation" = "#D5D8DB",
    "Limited prediction support" = "#999999"
)

cell_qc_palettes$backbone_screened_support <- c("TRUE" = "#69A9A4", "FALSE" = "#D87A91")

# Differential-expression heatmap gradient (BuPu, first eight colors).
cell_qc_palettes$de_heatmap <- c("#F7FCFD", "#E0ECF4", "#BFD3E6", "#9EBCDA", "#8C96C6", "#8C6BB1", "#88419D", "#810F7C")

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

# ============================================================
# QC2: antibody and marker availability
# ============================================================

#' QC2: antibody and marker availability
#'
#' @description Requires dplyr, tidyr, stringr and ggplot2. Evaluates antibody availability
#'   independently of minimum cell thresholds: any positive usable count is Available, including
#'   low-cell wells. Missing FCS, failed reads, empty exports and technical failures remain
#'   distinct. Marker names are grouped ignoring case and repeated whitespace; individual wells
#'   and clones are retained. Coverage is complete only when every expected group has usable
#'   cells. No input objects are modified and no files are written.
#' @param Cell_number_QC List returned by qc_cell_number(), including the complete
#'   Well_group_counts grid, Well_counts and Settings$expected_groups. Counts must describe all
#'   expected groups for every antibody well.
#' @param show_clone Logical scalar; default TRUE. Include clone names in missing-antibody plot
#'   labels.
#' @param verbose Logical scalar; default TRUE. Print overall, group, plate and marker coverage
#'   reports.
#' @return A named list containing:
#' \describe{
#' \item{Overall_summary}{One-row antibody-well coverage totals and complete-coverage
#'   percentage.}
#' \item{Coverage_summary}{Expected, observed, usable and unavailable antibody counts and
#'   percentages by group.}
#' \item{Plate_coverage}{Complete and incomplete antibody counts by plate.}
#' \item{Antibody_group_QC}{One row per antibody well/group with Availability_status, Has_FCS
#'   and Has_usable_cells.}
#' \item{Antibody_coverage}{Per-well coverage status, group counts, event totals, group-name
#'   reports and wide group-specific event/status columns.}
#' \item{Missing_antibodies}{Antibody wells without any FCS in any expected group.}
#' \item{Partially_missing_antibodies}{Antibody wells missing FCS in some expected groups.}
#' \item{Missing_antibody_groups}{Individual antibody/group combinations with no FCS.}
#' \item{Unusable_antibody_groups}{Antibody/group combinations with exports but no usable
#'   cells.}
#' \item{Unusable_antibodies}{Wells with at least one existing but unusable group export.}
#' \item{Incomplete_antibodies}{All wells without complete usable coverage.}
#' \item{Available_antibodies}{Wells with usable cells in every expected group, regardless of
#'   cell-count cutoff.}
#' \item{Marker_coverage}{Per-biological-marker coverage across all associated antibody wells
#'   and clones.}
#' \item{Marker_coverage_summary}{Counts of biological markers in each availability category.}
#' \item{Missing_markers}{Biological markers for which every associated antibody well lacks
#'   FCS.}
#' \item{Markers_without_complete_antibody}{Markers with no antibody well usable across all
#'   expected groups.}
#' \item{Duplicated_marker_coverage}{Marker coverage rows with more than one antibody well.}
#' \item{plots}{Named ggplot list: Antibody_coverage, Plate_coverage, Missing_antibodies and
#'   Marker_coverage. Missing_antibodies is NULL when coverage is complete.}
#' \item{Settings}{Expected group order, show_clone and status_colours.}
#' }
#' @examples
#' \dontrun{
#' Missing_QC <- qc_missing_antibodies(Cell_QC)
#' Missing_QC$Missing_markers
#' print(Missing_QC$plots$Antibody_coverage)
#' }
qc_missing_antibodies <- function(
    Cell_number_QC,
    show_clone = TRUE,
    verbose = TRUE
) {
    # Local dependency resolution keeps source() sufficient for callers.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("stringr", quietly = TRUE)) stop("The stringr package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    stopifnot(
        !is.null(Cell_number_QC$Well_group_counts),
        !is.null(Cell_number_QC$Well_counts),
        !is.null(Cell_number_QC$Settings$expected_groups)
    )
    required_cols <- c(
        "WellID",
        "Plate",
        "Well",
        "Marker",
        "Clone",
        "Type",
        "Group",
        "N_FCS",
        "N_FCS_readable",
        "N_FCS_usable",
        "N_Events_observed",
        "N_Events_usable"
    )
    missing_cols <- setdiff(
        required_cols,
        colnames(Cell_number_QC$Well_group_counts)
    )
    if (length(missing_cols)) {
        stop(
            "Missing columns: ",
            paste(missing_cols, collapse = ", ")
        )
    }
    GROUP_ORDER <-
        Cell_number_QC$Settings$expected_groups$Group
    stopifnot(
        length(GROUP_ORDER) > 0L,
        !anyNA(GROUP_ORDER),
        !anyDuplicated(GROUP_ORDER)
    )
    # --------------------------------------------------------
    # 2. Define QC status and colours
    # --------------------------------------------------------
    STATUS_ORDER <- c(
        "Available",
        "Missing FCS",
        "Read failed",
        "Empty",
        "Technical QC failed"
    )
    STATUS_COLORS <- c(
        "Available"           = "#83B6A3",
        "Missing FCS"         = "#D5D8DB",
        "Read failed"         = "#AD5665",
        "Empty"               = "#B9C7D9",
        "Technical QC failed" = "#E5B479"
    )
    COVERAGE_COLORS <- c(
        "Complete"           = "#83B6A3",
        "Partially missing"  = "#E5B479",
        "Completely missing" = "#D5D8DB",
        "Unusable group"     = "#D88999"
    )
    # --------------------------------------------------------
    # 3. Extract antibody wells only
    # --------------------------------------------------------
    Antibody_group_QC <- Cell_number_QC$Well_group_counts %>%
        dplyr::filter(
            Type == "Antibody"
        ) %>%
        dplyr::mutate(
            Availability_status = dplyr::case_when(
                N_FCS == 0 ~
                    "Missing FCS",
                N_FCS_readable == 0 ~
                    "Read failed",
                N_FCS_readable == N_FCS &
                    N_Events_observed == 0 ~
                    "Empty",
                N_Events_usable == 0 ~
                    "Technical QC failed",
                TRUE ~
                    "Available"
            ),
            Has_FCS =
                N_FCS > 0,
            Has_usable_cells =
                N_Events_usable > 0
        ) %>%
        dplyr::arrange(
            Plate,
            Well,
            Group
        )
    if (!nrow(Antibody_group_QC)) {
        stop("No antibody wells found.")
    }
    stopifnot(
        !anyDuplicated(
            Antibody_group_QC[, c("WellID", "Group")]
        ),
        all(
            Antibody_group_QC %>%
                dplyr::count(WellID) %>%
                dplyr::pull(n) == length(GROUP_ORDER)
        )
    )
    # --------------------------------------------------------
    # 4. Summarize availability per antibody well
    # --------------------------------------------------------
    Antibody_coverage <- Antibody_group_QC %>%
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
                Has_FCS
            ),
            N_Groups_available = sum(
                Has_usable_cells
            ),
            N_Missing_groups = sum(
                Availability_status == "Missing FCS"
            ),
            N_Read_failed_groups = sum(
                Availability_status == "Read failed"
            ),
            N_Empty_groups = sum(
                Availability_status == "Empty"
            ),
            N_Technical_failed_groups = sum(
                Availability_status == "Technical QC failed"
            ),
            N_FCS = sum(
                N_FCS
            ),
            N_FCS_usable = sum(
                N_FCS_usable
            ),
            N_Events_total = sum(
                N_Events_usable
            ),
            Min_group_events = min(
                N_Events_usable
            ),
            Missing_groups = paste(
                Group[!Has_FCS],
                collapse = "; "
            ),
            Unusable_groups = paste(
                Group[Has_FCS & !Has_usable_cells],
                collapse = "; "
            ),
            Available_groups = paste(
                Group[Has_usable_cells],
                collapse = "; "
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Coverage_status = dplyr::case_when(
                N_Groups_with_FCS == 0 ~
                    "Completely missing",
                N_Groups_with_FCS <
                    N_Expected_groups ~
                    "Partially missing",
                N_Groups_available <
                    N_Expected_groups ~
                    "Unusable group",
                TRUE ~
                    "Complete"
            ),
            Complete_coverage =
                Coverage_status == "Complete",
            Coverage_pct =
                100 * N_Groups_with_FCS /
                N_Expected_groups,
            Usable_coverage_pct =
                100 * N_Groups_available /
                N_Expected_groups
        )
    # --------------------------------------------------------
    # 5. Add group-specific cell counts and statuses
    # --------------------------------------------------------
    Antibody_group_wide <- Antibody_group_QC %>%
        dplyr::select(
            WellID,
            Group,
            N_Events_usable,
            Availability_status
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = c(
                N_Events_usable,
                Availability_status
            ),
            names_glue = "{Group}_{.value}"
        )
    Antibody_coverage <- Antibody_coverage %>%
        dplyr::left_join(
            Antibody_group_wide,
            by = "WellID"
        ) %>%
        dplyr::arrange(
            Plate,
            Well
        )
    # --------------------------------------------------------
    # 6. Completely missing antibodies
    # --------------------------------------------------------
    Missing_antibodies <- Antibody_coverage %>%
        dplyr::filter(
            Coverage_status == "Completely missing"
        )
    # --------------------------------------------------------
    # 7. Partially missing antibodies
    # --------------------------------------------------------
    Partially_missing_antibodies <- Antibody_coverage %>%
        dplyr::filter(
            Coverage_status == "Partially missing"
        )
    Missing_antibody_groups <- Antibody_group_QC %>%
        dplyr::filter(
            Availability_status == "Missing FCS"
        )
    # --------------------------------------------------------
    # 8. Existing but unusable antibody exports
    # --------------------------------------------------------
    Unusable_antibody_groups <- Antibody_group_QC %>%
        dplyr::filter(
            Has_FCS,
            !Has_usable_cells
        )
    Unusable_antibodies <- Antibody_coverage %>%
        dplyr::filter(
            N_Groups_with_FCS >
                N_Groups_available
        )
    # All antibodies without complete usable coverage
    Incomplete_antibodies <- Antibody_coverage %>%
        dplyr::filter(
            !Complete_coverage
        )
    Available_antibodies <- Antibody_coverage %>%
        dplyr::filter(
            Complete_coverage
        )
    # --------------------------------------------------------
    # 9. Summarize coverage per biological group
    # --------------------------------------------------------
    Coverage_summary <- Antibody_group_QC %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Expected_antibodies = dplyr::n(),
            N_With_FCS = sum(
                Has_FCS
            ),
            N_Available = sum(
                Has_usable_cells
            ),
            N_Missing = sum(
                Availability_status == "Missing FCS"
            ),
            N_Read_failed = sum(
                Availability_status == "Read failed"
            ),
            N_Empty = sum(
                Availability_status == "Empty"
            ),
            N_Technical_failed = sum(
                Availability_status == "Technical QC failed"
            ),
            Coverage_pct =
                100 * N_With_FCS /
                N_Expected_antibodies,
            Usable_coverage_pct =
                100 * N_Available /
                N_Expected_antibodies,
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        ) %>%
        dplyr::arrange(Group)
    # --------------------------------------------------------
    # 10. Summarize overall antibody coverage
    # --------------------------------------------------------
    Overall_summary <- Antibody_coverage %>%
        dplyr::summarise(
            N_Expected_antibodies = dplyr::n(),
            N_Completely_missing =
                sum(
                    Coverage_status == "Completely missing"
                ),
            N_Partially_missing =
                sum(
                    Coverage_status == "Partially missing"
                ),
            N_With_unusable_groups =
                sum(
                    Coverage_status == "Unusable group"
                ),
            N_Complete =
                sum(Complete_coverage),
            Complete_coverage_pct =
                100 * N_Complete /
                N_Expected_antibodies
        )
    # --------------------------------------------------------
    # 11. Summarize coverage per plate
    # --------------------------------------------------------
    Plate_coverage <- Antibody_coverage %>%
        dplyr::group_by(Plate) %>%
        dplyr::summarise(
            N_Expected_antibodies = dplyr::n(),
            N_Completely_missing = sum(
                Coverage_status == "Completely missing"
            ),
            N_Partially_missing = sum(
                Coverage_status == "Partially missing"
            ),
            N_With_unusable_groups = sum(
                Coverage_status == "Unusable group"
            ),
            N_Complete = sum(
                Complete_coverage
            ),
            Complete_coverage_pct =
                100 * N_Complete /
                N_Expected_antibodies,
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 12. Biological marker-level coverage
    #
    # Multiple antibody clones may target the same marker.
    # Losing one clone does not necessarily mean losing
    # the entire biological marker.
    # --------------------------------------------------------
    Marker_coverage <- Antibody_coverage %>%
        dplyr::mutate(
            Marker_key = tolower(
                stringr::str_squish(Marker)
            )
        ) %>%
        dplyr::group_by(Marker_key) %>%
        dplyr::summarise(
            Marker = dplyr::first(Marker),
            N_Antibody_wells = dplyr::n(),
            N_Clones = dplyr::n_distinct(
                Clone,
                na.rm = TRUE
            ),
            N_Wells_with_FCS = sum(
                N_Groups_with_FCS > 0
            ),
            N_Wells_with_usable_cells = sum(
                N_Groups_available > 0
            ),
            N_Wells_complete = sum(
                Complete_coverage
            ),
            N_Wells_incomplete = sum(
                !Complete_coverage
            ),
            Clones = paste(
                unique(na.omit(Clone)),
                collapse = "; "
            ),
            All_wells = paste(
                WellID,
                collapse = "; "
            ),
            Available_wells = paste(
                WellID[Complete_coverage],
                collapse = "; "
            ),
            Missing_wells = paste(
                WellID[N_Groups_with_FCS == 0],
                collapse = "; "
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Marker_status = dplyr::case_when(
                N_Wells_with_FCS == 0 ~
                    "Completely missing marker",
                N_Wells_with_usable_cells == 0 ~
                    "No usable antibody",
                N_Wells_complete == 0 ~
                    "No fully available antibody",
                N_Wells_complete <
                    N_Antibody_wells ~
                    "Available with incomplete antibodies",
                TRUE ~
                    "Fully available"
            )
        ) %>%
        dplyr::select(-Marker_key) %>%
        dplyr::arrange(Marker)
    Missing_markers <- Marker_coverage %>%
        dplyr::filter(
            Marker_status == "Completely missing marker"
        )
    Markers_without_complete_antibody <- Marker_coverage %>%
        dplyr::filter(
            N_Wells_complete == 0
        )
    Duplicated_marker_coverage <- Marker_coverage %>%
        dplyr::filter(
            N_Antibody_wells > 1
        )
    # --------------------------------------------------------
    # 13. Plot 1: antibody availability per biological group
    # --------------------------------------------------------
    Coverage_plot_data <- Antibody_group_QC %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Availability_status = factor(
                Availability_status,
                levels = STATUS_ORDER
            )
        ) %>%
        dplyr::count(
            Group,
            Availability_status,
            name = "N_Antibodies",
            .drop = FALSE
        )
    p_antibody_coverage <- ggplot2::ggplot(
        Coverage_plot_data,
        ggplot2::aes(
            x = Group,
            y = N_Antibodies,
            fill = Availability_status
        )
    ) +
        ggplot2::geom_col(
            width = 0.65,
            colour = "white",
            linewidth = 0.4
        ) +
        ggplot2::geom_text(
            ggplot2::aes(
                label = ifelse(
                    N_Antibodies > 0,
                    N_Antibodies,
                    ""
                )
            ),
            position = ggplot2::position_stack(
                vjust = 0.5
            ),
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = STATUS_COLORS,
            drop = FALSE
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Number of antibody wells",
            title = "Antibody availability"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "right"
        )
    # --------------------------------------------------------
    # 14. Plot 2: overall antibody coverage per plate
    # --------------------------------------------------------
    Plate_plot_data <- Antibody_coverage %>%
        dplyr::mutate(
            Coverage_status = factor(
                Coverage_status,
                levels = names(COVERAGE_COLORS)
            )
        ) %>%
        dplyr::count(
            Plate,
            Coverage_status,
            name = "N_Antibodies"
        )
    p_plate_coverage <- ggplot2::ggplot(
        Plate_plot_data,
        ggplot2::aes(
            x = Plate,
            y = N_Antibodies,
            fill = Coverage_status
        )
    ) +
        ggplot2::geom_col(
            width = 0.65,
            colour = "white",
            linewidth = 0.4
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Antibodies),
            position = ggplot2::position_stack(
                vjust = 0.5
            ),
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = COVERAGE_COLORS,
            drop = FALSE
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Number of antibody wells",
            title = "Antibody coverage across plates"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "right"
        )
    # --------------------------------------------------------
    # 15. Plot 3: missing and unusable antibody heatmap
    # --------------------------------------------------------
    Missing_plot_data <- Antibody_group_QC %>%
        dplyr::filter(
            WellID %in%
                Incomplete_antibodies$WellID
        ) %>%
        dplyr::mutate(
            Label = if (show_clone) {
                paste0(
                    WellID,
                    " | ",
                    Marker,
                    ifelse(
                        is.na(Clone),
                        "",
                        paste0(" (", Clone, ")")
                    )
                )
            } else {
                paste0(
                    WellID,
                    " | ",
                    Marker
                )
            },
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Availability_status = factor(
                Availability_status,
                levels = STATUS_ORDER
            )
        ) %>%
        dplyr::arrange(
            Plate,
            Well
        )
    p_missing_antibodies <- NULL
    if (nrow(Missing_plot_data) > 0L) {
        Missing_plot_data$Label <- factor(
            Missing_plot_data$Label,
            levels = rev(
                unique(Missing_plot_data$Label)
            )
        )
        p_missing_antibodies <- ggplot2::ggplot(
            Missing_plot_data,
            ggplot2::aes(
                x = Group,
                y = Label,
                fill = Availability_status
            )
        ) +
            ggplot2::geom_tile(
                colour = "white",
                linewidth = 0.6,
                width = 0.95,
                height = 0.95
            ) +
            ggplot2::geom_text(
                ggplot2::aes(
                    label = dplyr::case_when(
                        Availability_status == "Missing FCS" ~
                            "Missing",
                        Availability_status == "Read failed" ~
                            "Failed",
                        Availability_status == "Empty" ~
                            "0",
                        Availability_status == "Technical QC failed" ~
                            "QC fail",
                        TRUE ~
                            as.character(N_Events_usable)
                    )
                ),
                size = 3
            ) +
            ggplot2::scale_fill_manual(
                values = STATUS_COLORS,
                drop = FALSE
            ) +
            ggplot2::scale_x_discrete(
                position = "top"
            ) +
            ggplot2::labs(
                x = NULL,
                y = NULL,
                title = "Missing and unusable antibodies",
                subtitle = paste0(
                    nrow(Incomplete_antibodies),
                    " antibody wells with incomplete coverage"
                )
            ) +
            theme_cell() +
            ggplot2::theme(
                axis.line = ggplot2::element_blank(),
                axis.ticks = ggplot2::element_blank(),
                axis.text.y = ggplot2::element_text(
                    size = 9
                ),
                legend.position = "right"
            )
    }
    # --------------------------------------------------------
    # 16. Plot 4: biological marker coverage
    # --------------------------------------------------------
    MARKER_STATUS_ORDER <- c(
        "Fully available",
        "Available with incomplete antibodies",
        "No fully available antibody",
        "No usable antibody",
        "Completely missing marker"
    )
    MARKER_COLORS <- c(
        "Fully available" =
            "#83B6A3",
        "Available with incomplete antibodies" =
            "#B9D8C9",
        "No fully available antibody" =
            "#E5B479",
        "No usable antibody" =
            "#D88999",
        "Completely missing marker" =
            "#D5D8DB"
    )
    Marker_coverage_summary <- Marker_coverage %>%
        dplyr::mutate(
            Marker_status = factor(
                Marker_status,
                levels = MARKER_STATUS_ORDER
            )
        ) %>%
        dplyr::count(
            Marker_status,
            name = "N_Markers",
            .drop = FALSE
        )
    p_marker_coverage <- ggplot2::ggplot(
        Marker_coverage_summary,
        ggplot2::aes(
            x = Marker_status,
            y = N_Markers,
            fill = Marker_status
        )
    ) +
        ggplot2::geom_col(
            width = 0.65,
            linewidth = 0.3
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Markers),
            hjust = -0.2,
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = MARKER_COLORS
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.15)
            )
        ) +
        ggplot2::coord_flip() +
        ggplot2::labs(
            x = NULL,
            y = "Number of biological markers",
            title = "Biological marker coverage"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 17. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC2: Missing antibody QC\n")
        cat("========================================\n")
        cat("\nOverall antibody coverage:\n")
        print(
            as.data.frame(Overall_summary),
            row.names = FALSE
        )
        cat("\nGroup-specific antibody coverage:\n")
        print(
            as.data.frame(Coverage_summary),
            row.names = FALSE
        )
        cat("\nPlate-specific antibody coverage:\n")
        print(
            as.data.frame(Plate_coverage),
            row.names = FALSE
        )
        cat("\nBiological marker coverage:\n")
        print(
            as.data.frame(Marker_coverage_summary),
            row.names = FALSE
        )
        cat(
            "\nCompletely missing antibody wells:",
            nrow(Missing_antibodies),
            "\n"
        )
        cat(
            "Partially missing antibody wells:",
            nrow(Partially_missing_antibodies),
            "\n"
        )
        cat(
            "Antibody wells with existing but unusable exports:",
            nrow(Unusable_antibodies),
            "\n"
        )
        cat(
            "Antibody wells with complete usable coverage:",
            nrow(Available_antibodies),
            "\n"
        )
        cat(
            "Completely missing biological markers:",
            nrow(Missing_markers),
            "\n"
        )
        cat(
            "Markers without a fully available antibody:",
            nrow(Markers_without_complete_antibody),
            "\n"
        )
        if (nrow(Missing_antibodies) > 0L) {
            cat("\nCompletely missing antibodies:\n")
            print(
                Missing_antibodies %>%
                    dplyr::select(
                        Plate,
                        Well,
                        Marker,
                        Clone,
                        Missing_groups
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        if (nrow(Partially_missing_antibodies) > 0L) {
            cat("\nPartially missing antibodies:\n")
            print(
                Partially_missing_antibodies %>%
                    dplyr::select(
                        Plate,
                        Well,
                        Marker,
                        Clone,
                        Missing_groups,
                        Available_groups
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        if (nrow(Missing_markers) > 0L) {
            cat("\nCompletely missing biological markers:\n")
            print(
                Missing_markers %>%
                    dplyr::select(
                        Marker,
                        Clones,
                        All_wells
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 18. Return all QC results
    # --------------------------------------------------------
    return(list(
        Overall_summary =
            Overall_summary,
        Coverage_summary =
            Coverage_summary,
        Plate_coverage =
            Plate_coverage,
        Antibody_group_QC =
            Antibody_group_QC,
        Antibody_coverage =
            Antibody_coverage,
        Missing_antibodies =
            Missing_antibodies,
        Partially_missing_antibodies =
            Partially_missing_antibodies,
        Missing_antibody_groups =
            Missing_antibody_groups,
        Unusable_antibody_groups =
            Unusable_antibody_groups,
        Unusable_antibodies =
            Unusable_antibodies,
        Incomplete_antibodies =
            Incomplete_antibodies,
        Available_antibodies =
            Available_antibodies,
        Marker_coverage =
            Marker_coverage,
        Marker_coverage_summary =
            Marker_coverage_summary,
        Missing_markers =
            Missing_markers,
        Markers_without_complete_antibody =
            Markers_without_complete_antibody,
        Duplicated_marker_coverage =
            Duplicated_marker_coverage,
        plots = list(
            Antibody_coverage =
                p_antibody_coverage,
            Plate_coverage =
                p_plate_coverage,
            Missing_antibodies =
                p_missing_antibodies,
            Marker_coverage =
                p_marker_coverage
        ),
        Settings = list(
            expected_groups =
                GROUP_ORDER,
            show_clone =
                show_clone,
            status_colours =
                STATUS_COLORS
        )
    ))
}


# ============================================================
# QC3: matched-isotype availability and retention
# ============================================================

#' QC3: matched-isotype availability and retention
#'
#' @description Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales. Re-evaluates antibody
#'   and isotype cell thresholds without rerunning QC1. Isotypes must reference themselves and
#'   have a nonblank Isotype annotation. Antibody-to-control links require exact Isotype text,
#'   Infinity target and well mapping. A control must pass in every expected group; an antibody
#'   passes combined QC only if its own cell QC and its exact control both pass. No input
#'   objects are modified and no files are written.
#' @param Cell_number_QC List from qc_cell_number(), containing Well_group_counts and Settings.
#'   The well/group grid must match Well_annotation exactly.
#' @param Well_annotation Data.frame from get_well_annotation(). Required columns: WellID,
#'   Plate, Well, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype,
#'   Isotype_WellID and Isotype_match_status. WellID and Infinity_target must be unique and
#'   nonmissing.
#' @param min_cells NULL (default) inherits the QC1 antibody threshold; otherwise a positive
#'   integer scalar specifying minimum usable antibody events per group.
#' @param min_isotype_cells NULL (default) inherits the QC1 isotype threshold; otherwise a
#'   positive integer scalar specifying minimum usable isotype events per group.
#' @param isotype_cutoffs Numeric vector of positive integer thresholds for isotype sensitivity
#'   analysis. Default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200); the configured
#'   min_isotype_cells is always included.
#' @param colours NULL (default) inherits QC1 group colours. Otherwise a uniquely named
#'   character vector matching expected group labels. Unspecified groups retain Dark 3 HCL
#'   colours.
#' @param show_clone Logical scalar; default TRUE. Include clone names in isotype plot labels.
#' @param verbose Logical scalar; default TRUE. Print isotype status, antibody losses and cutoff
#'   summaries.
#' @return A named list containing:
#' \describe{
#' \item{Overall_summary}{One-row isotype availability, antibody cell-pass, loss and
#'   combined-retention counts.}
#' \item{Group_summary}{Isotype count, missing/low-cell/pass counts, total cells and median
#'   cells by group.}
#' \item{Isotype_overview}{Per-control annotations, self-reference validity, own/control QC,
#'   wide group counts/statuses and impact on associated antibodies.}
#' \item{Isotype_group_QC}{Per-control/group counts, cell QC and all-group control
#'   validity/status.}
#' \item{Isotype_impact}{Associated, lost and retained antibody counts and marker names for each
#'   exactly matched control.}
#' \item{Antibody_isotype_QC}{Per-antibody own QC, exact-match flag, matched control
#'   counts/status, Combined_QC_pass/status and Lost_due_to_isotype.}
#' \item{Missing_isotypes}{Controls with no FCS in any group.}
#' \item{Partially_missing_isotypes}{Controls with exports in some but not all expected groups.}
#' \item{Missing_isotype_groups}{Control/group rows without FCS.}
#' \item{Low_cell_isotype_groups}{Control/group rows below the current isotype cell threshold.}
#' \item{Failed_isotypes}{Controls failing cell QC or reference-annotation validation.}
#' \item{Available_isotypes}{Valid controls passing in every group.}
#' \item{Antibodies_without_exact_isotype}{Antibodies without a valid exact control mapping.}
#' \item{Antibodies_lost_due_to_isotype}{Antibodies passing their own cell QC but failing
#'   matched-isotype requirements.}
#' \item{Antibodies_with_failed_matched_isotype}{Own-cell-pass antibodies with an exact match
#'   whose control fails QC.}
#' \item{Cutoff_summary}{Isotype and antibody retention across isotype cutoffs while holding the
#'   antibody threshold fixed.}
#' \item{plots}{Named ggplot list: Isotype_counts, Isotype_availability, Isotype_impact,
#'   Isotype_cutoff and Isotype_retention. Control-specific plots may be NULL when there are no
#'   controls.}
#' \item{Settings}{Expected group labels, effective antibody/isotype thresholds, cutoff vector,
#'   resolved colours and show_clone.}
#' }
#' @examples
#' \dontrun{
#' Isotype_QC <- qc_isotype_availability(Cell_QC, Well_annotation)
#' Isotype_QC$Antibodies_lost_due_to_isotype
#' print(Isotype_QC$plots$Isotype_cutoff)
#' }
qc_isotype_availability <- function(
    Cell_number_QC,
    Well_annotation,
    min_cells = NULL,
    min_isotype_cells = NULL,
    isotype_cutoffs = c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200),
    colours = NULL,
    show_clone = TRUE,
    verbose = TRUE
) {
    # Local dependency resolution keeps source() sufficient for callers.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("purrr", quietly = TRUE)) stop("The purrr package is required.")
    if (!requireNamespace("scales", quietly = TRUE)) stop("The scales package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    stopifnot(
        !is.null(Cell_number_QC$Well_group_counts),
        !is.null(Cell_number_QC$Settings$expected_groups)
    )
    required_cols <- c(
        "WellID",
        "Plate",
        "Well",
        "Marker",
        "Clone",
        "Type",
        "Isotype",
        "Infinity_target",
        "Infinity_isotype",
        "Isotype_WellID",
        "Isotype_match_status"
    )
    missing_cols <- setdiff(
        required_cols,
        colnames(Well_annotation)
    )
    if (length(missing_cols)) {
        stop(
            "Missing Well_annotation columns: ",
            paste(missing_cols, collapse = ", ")
        )
    }
    stopifnot(
        !anyNA(Well_annotation$WellID),
        !anyDuplicated(Well_annotation$WellID),
        !anyNA(Well_annotation$Infinity_target),
        !anyDuplicated(Well_annotation$Infinity_target),
        all(
            Well_annotation$Type %in%
                c("Antibody", "Isotype", "Blank")
        )
    )
    # --------------------------------------------------------
    # 2. Inherit settings from QC1
    # --------------------------------------------------------
    GROUP_ORDER <-
        Cell_number_QC$Settings$expected_groups$Group
    if (is.null(min_cells)) {
        min_cells <-
            Cell_number_QC$Settings$min_cells
    }
    if (is.null(min_isotype_cells)) {
        min_isotype_cells <-
            Cell_number_QC$Settings$min_isotype_cells
    }
    if (is.null(colours)) {
        colours <-
            Cell_number_QC$Settings$colours
    }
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
        length(GROUP_ORDER) > 0L,
        !anyNA(GROUP_ORDER),
        !anyDuplicated(GROUP_ORDER),
        all(is.finite(isotype_cutoffs)),
        all(isotype_cutoffs >= 1),
        all(isotype_cutoffs == floor(isotype_cutoffs))
    )
    isotype_cutoffs <- sort(
        unique(c(
            isotype_cutoffs,
            min_isotype_cells
        ))
    )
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
    # 3. Define QC colours
    # --------------------------------------------------------
    STATUS_COLORS <- c(
        "Pass"                       = "#83B6A3",
        "Missing FCS"                = "#D5D8DB",
        "Missing group"              = "#E5B479",
        "Read failed"                = "#AD5665",
        "Empty"                      = "#B9C7D9",
        "Technical QC failed"        = "#BE7183",
        "Low cell number"            = "#D88999",
        "Invalid control annotation" = "#8C7EB5",
        "No exact isotype match"     = "#B0A0CB"
    )
    # --------------------------------------------------------
    # 4. Retrieve well/group cell counts from QC1
    # --------------------------------------------------------
    Well_group_counts <-
        Cell_number_QC$Well_group_counts
    required_count_cols <- c(
        "WellID",
        "Group",
        "Type",
        "N_FCS",
        "N_FCS_readable",
        "N_Events_observed",
        "N_Events_usable"
    )
    stopifnot(
        all(
            required_count_cols %in%
                colnames(Well_group_counts)
        ),
        setequal(
            Well_group_counts$WellID,
            Well_annotation$WellID
        ),
        setequal(
            Well_group_counts$Group,
            GROUP_ORDER
        ),
        !anyDuplicated(
            Well_group_counts[, c("WellID", "Group")]
        ),
        all(
            Well_group_counts %>%
                dplyr::count(WellID) %>%
                dplyr::pull(n) == length(GROUP_ORDER)
        ),
        all(is.finite(Well_group_counts$N_Events_usable)),
        all(Well_group_counts$N_Events_usable >= 0)
    )
    # --------------------------------------------------------
    # 5. Re-evaluate cell QC using current thresholds
    #
    # This allows thresholds to be changed without
    # rerunning QC1.
    # --------------------------------------------------------
    Well_group_QC <- Well_group_counts %>%
        dplyr::filter(
            Type %in% c("Antibody", "Isotype")
        ) %>%
        dplyr::mutate(
            Required_min_cells = dplyr::if_else(
                Type == "Antibody",
                as.numeric(min_cells),
                as.numeric(min_isotype_cells)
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
        )
    # --------------------------------------------------------
    # 6. Summarize QC across all groups for each well
    # --------------------------------------------------------
    Well_cell_summary <- Well_group_QC %>%
        dplyr::group_by(WellID) %>%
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
            N_Missing_groups = sum(
                Cell_QC_status == "Missing FCS"
            ),
            N_Read_failed_groups = sum(
                Cell_QC_status == "Read failed"
            ),
            N_Empty_groups = sum(
                Cell_QC_status == "Empty"
            ),
            N_Technical_failed_groups = sum(
                Cell_QC_status == "Technical QC failed"
            ),
            N_Low_cell_groups = sum(
                Cell_QC_status == "Low cell number"
            ),
            N_FCS_total = sum(N_FCS),
            N_Events_total = sum(
                N_Events_usable
            ),
            Min_group_events = min(
                N_Events_usable
            ),
            Max_group_events = max(
                N_Events_usable
            ),
            Missing_groups = paste(
                Group[Cell_QC_status == "Missing FCS"],
                collapse = "; "
            ),
            Failed_groups = paste(
                Group[!Cell_QC_pass],
                collapse = "; "
            ),
            Own_QC_pass = all(
                Cell_QC_pass
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Own_QC_status = dplyr::case_when(
                N_FCS_total == 0 ~
                    "Missing FCS",
                N_Missing_groups > 0 ~
                    "Missing group",
                N_Read_failed_groups > 0 ~
                    "Read failed",
                N_Empty_groups > 0 ~
                    "Empty",
                N_Technical_failed_groups > 0 ~
                    "Technical QC failed",
                N_Low_cell_groups > 0 ~
                    "Low cell number",
                TRUE ~
                    "Pass"
            )
        )
    Well_QC <- Well_annotation %>%
        tibble::as_tibble() %>%
        dplyr::filter(
            Type %in% c("Antibody", "Isotype")
        ) %>%
        dplyr::left_join(
            Well_cell_summary,
            by = "WellID"
        )
    stopifnot(
        !anyNA(Well_QC$Own_QC_pass)
    )
    # --------------------------------------------------------
    # 7. Extract all isotype controls
    # --------------------------------------------------------
    Isotype_controls <- Well_QC %>%
        dplyr::filter(
            Type == "Isotype"
        ) %>%
        dplyr::mutate(
            Valid_reference =
                !is.na(Isotype) &
                nzchar(trimws(Isotype)) &
                !is.na(Infinity_isotype) &
                Infinity_isotype == Infinity_target &
                !is.na(Isotype_WellID) &
                Isotype_WellID == WellID,
            Valid_reference = dplyr::coalesce(
                Valid_reference,
                FALSE
            ),
            Control_QC_pass =
                Own_QC_pass &
                Valid_reference,
            Control_QC_status = dplyr::if_else(
                Valid_reference,
                Own_QC_status,
                "Invalid control annotation"
            )
        )
    # --------------------------------------------------------
    # 8. Generate group-specific isotype QC
    # --------------------------------------------------------
    Isotype_group_QC <- Well_group_QC %>%
        dplyr::filter(
            Type == "Isotype"
        ) %>%
        dplyr::left_join(
            Isotype_controls %>%
                dplyr::select(
                    WellID,
                    Isotype,
                    Infinity_target,
                    Valid_reference,
                    Control_QC_pass,
                    Control_QC_status
                ),
            by = "WellID"
        ) %>%
        dplyr::arrange(
            Plate,
            Well,
            Group
        )
    # --------------------------------------------------------
    # 9. Generate wide-format isotype cell-count table
    # --------------------------------------------------------
    Isotype_counts_wide <- Isotype_group_QC %>%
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
        )
    Isotype_status_wide <- Isotype_group_QC %>%
        dplyr::select(
            WellID,
            Group,
            Cell_QC_status
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = Cell_QC_status,
            names_prefix = "Status_"
        )
    Isotype_overview <- Isotype_controls %>%
        dplyr::left_join(
            Isotype_counts_wide,
            by = "WellID"
        ) %>%
        dplyr::left_join(
            Isotype_status_wide,
            by = "WellID"
        )
    # --------------------------------------------------------
    # 10. Match each antibody to its exact isotype
    # --------------------------------------------------------
    Antibody_isotype_QC <- Well_QC %>%
        dplyr::filter(
            Type == "Antibody"
        )
    matched_idx <- match(
        Antibody_isotype_QC$Infinity_isotype,
        Isotype_controls$Infinity_target
    )
    # Confirm the assigned control matches both the
    # manufacturer isotype and physical isotype well.
    Exact_isotype_match <-
        !is.na(matched_idx) &
        !is.na(Antibody_isotype_QC$Isotype) &
        !is.na(
            Isotype_controls$Isotype[matched_idx]
        ) &
        Antibody_isotype_QC$Isotype ==
            Isotype_controls$Isotype[matched_idx] &
        !is.na(
            Antibody_isotype_QC$Isotype_WellID
        ) &
        Antibody_isotype_QC$Isotype_WellID ==
            Isotype_controls$WellID[matched_idx] &
        Isotype_controls$Valid_reference[matched_idx]
    Exact_isotype_match[
        is.na(Exact_isotype_match)
    ] <- FALSE
    Antibody_isotype_QC$Exact_isotype_match <-
        Exact_isotype_match
    # --------------------------------------------------------
    # 11. Extract QC information for matched controls
    # --------------------------------------------------------
    Antibody_isotype_QC$Isotype_min_group_events <-
        Isotype_controls$Min_group_events[
            matched_idx
        ]
    Antibody_isotype_QC$Isotype_total_events <-
        Isotype_controls$N_Events_total[
            matched_idx
        ]
    Antibody_isotype_QC$Isotype_missing_groups <-
        Isotype_controls$Missing_groups[
            matched_idx
        ]
    Antibody_isotype_QC$Isotype_failed_groups <-
        Isotype_controls$Failed_groups[
            matched_idx
        ]
    Antibody_isotype_QC$Isotype_QC_status <- ifelse(
        Exact_isotype_match,
        Isotype_controls$Control_QC_status[
            matched_idx
        ],
        "No exact isotype match"
    )
    # Remove control measurements for invalid matches
    Antibody_isotype_QC$Isotype_min_group_events[
        !Exact_isotype_match
    ] <- NA_real_
    Antibody_isotype_QC$Isotype_total_events[
        !Exact_isotype_match
    ] <- NA_real_
    Antibody_isotype_QC$Isotype_missing_groups[
        !Exact_isotype_match
    ] <- NA_character_
    Antibody_isotype_QC$Isotype_failed_groups[
        !Exact_isotype_match
    ] <- NA_character_
    # --------------------------------------------------------
    # 12. Evaluate combined antibody/isotype QC
    # --------------------------------------------------------
    Antibody_isotype_QC <- Antibody_isotype_QC %>%
        dplyr::mutate(
            Isotype_QC_pass =
                Exact_isotype_match &
                Isotype_QC_status %in% "Pass",
            Combined_QC_pass =
                Own_QC_pass &
                Isotype_QC_pass,
            Lost_due_to_isotype =
                Own_QC_pass &
                !Isotype_QC_pass,
            Combined_QC_status = dplyr::case_when(
                !Own_QC_pass ~
                    "Antibody cell QC failed",
                !Exact_isotype_match ~
                    "No exact isotype match",
                !Isotype_QC_pass ~
                    "Matched isotype failed QC",
                TRUE ~
                    "Pass"
            )
        )
    # --------------------------------------------------------
    # 13. Determine the impact of each isotype control
    # --------------------------------------------------------
    Isotype_impact <- Antibody_isotype_QC %>%
        dplyr::filter(
            Exact_isotype_match
        ) %>%
        dplyr::group_by(
            Isotype_WellID
        ) %>%
        dplyr::summarise(
            N_Associated_antibodies = dplyr::n(),
            N_Antibodies_cell_pass = sum(
                Own_QC_pass
            ),
            N_Antibodies_cell_failed = sum(
                !Own_QC_pass
            ),
            N_Antibodies_lost = sum(
                Lost_due_to_isotype
            ),
            N_Antibodies_retained = sum(
                Combined_QC_pass
            ),
            Associated_markers = paste(
                unique(Marker),
                collapse = "; "
            ),
            Lost_markers = paste(
                unique(Marker[Lost_due_to_isotype]),
                collapse = "; "
            ),
            .groups = "drop"
        )
    Isotype_overview <- Isotype_overview %>%
        dplyr::left_join(
            Isotype_impact,
            by = c(
                "WellID" = "Isotype_WellID"
            )
        ) %>%
        dplyr::mutate(
            dplyr::across(
                dplyr::starts_with("N_Antibodies"),
                ~ tidyr::replace_na(.x, 0L)
            ),
            N_Associated_antibodies = tidyr::replace_na(
                N_Associated_antibodies,
                0L
            ),
            Associated_markers = tidyr::replace_na(
                Associated_markers,
                ""
            ),
            Lost_markers = tidyr::replace_na(
                Lost_markers,
                ""
            )
        ) %>%
        dplyr::arrange(
            dplyr::desc(N_Antibodies_lost),
            Plate,
            Well
        )
    # --------------------------------------------------------
    # 14. Generate missing and failed isotype reports
    # --------------------------------------------------------
    Missing_isotypes <- Isotype_overview %>%
        dplyr::filter(
            N_FCS_total == 0
        )
    Partially_missing_isotypes <- Isotype_overview %>%
        dplyr::filter(
            N_Groups_with_FCS > 0,
            N_Missing_groups > 0
        )
    Missing_isotype_groups <- Isotype_group_QC %>%
        dplyr::filter(
            Cell_QC_status == "Missing FCS"
        )
    Low_cell_isotype_groups <- Isotype_group_QC %>%
        dplyr::filter(
            Cell_QC_status == "Low cell number"
        )
    Failed_isotypes <- Isotype_overview %>%
        dplyr::filter(
            !Control_QC_pass
        )
    Available_isotypes <- Isotype_overview %>%
        dplyr::filter(
            Control_QC_pass
        )
    Antibodies_without_exact_isotype <-
        Antibody_isotype_QC %>%
        dplyr::filter(
            !Exact_isotype_match
        )
    Antibodies_lost_due_to_isotype <-
        Antibody_isotype_QC %>%
        dplyr::filter(
            Lost_due_to_isotype
        )
    Antibodies_with_failed_matched_isotype <-
        Antibody_isotype_QC %>%
        dplyr::filter(
            Exact_isotype_match,
            Own_QC_pass,
            !Isotype_QC_pass
        )
    # --------------------------------------------------------
    # 15. Overall isotype QC summary
    # --------------------------------------------------------
    Overall_summary <- tibble::tibble(
        N_Expected_isotypes =
            nrow(Isotype_overview),
        N_Isotypes_with_FCS =
            sum(Isotype_overview$N_FCS_total > 0),
        N_Missing_isotypes =
            nrow(Missing_isotypes),
        N_Partially_missing_isotypes =
            nrow(Partially_missing_isotypes),
        N_Isotypes_pass =
            sum(Isotype_overview$Control_QC_pass),
        N_Isotypes_failed =
            sum(!Isotype_overview$Control_QC_pass),
        N_Expected_antibodies =
            nrow(Antibody_isotype_QC),
        N_Antibodies_cell_pass =
            sum(Antibody_isotype_QC$Own_QC_pass),
        N_Antibodies_without_exact_isotype =
            nrow(Antibodies_without_exact_isotype),
        N_Cell_pass_without_exact_isotype =
            sum(
                Antibody_isotype_QC$Own_QC_pass &
                !Antibody_isotype_QC$Exact_isotype_match
            ),
        N_Cell_pass_with_failed_isotype =
            nrow(Antibodies_with_failed_matched_isotype),
        N_Antibodies_lost_due_to_isotype =
            nrow(Antibodies_lost_due_to_isotype),
        N_Antibodies_combined_pass =
            sum(Antibody_isotype_QC$Combined_QC_pass)
    )
    # --------------------------------------------------------
    # 16. Group-specific isotype availability summary
    # --------------------------------------------------------
    Group_summary <- Isotype_group_QC %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Expected_isotypes = dplyr::n(),
            N_With_FCS = sum(
                N_FCS > 0
            ),
            N_With_usable_cells = sum(
                N_Events_usable > 0
            ),
            N_Missing = sum(
                Cell_QC_status == "Missing FCS"
            ),
            N_Low_cells = sum(
                Cell_QC_status == "Low cell number"
            ),
            N_Pass = sum(
                Cell_QC_pass & Valid_reference
            ),
            Total_cells = sum(
                N_Events_usable
            ),
            Median_cells = median(
                N_Events_usable
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        ) %>%
        dplyr::arrange(Group)
    # --------------------------------------------------------
    # 17. Evaluate different isotype cell-number thresholds
    #
    # Keep antibody cell-number threshold fixed.
    # --------------------------------------------------------
    Cutoff_summary <- purrr::map_dfr(
        isotype_cutoffs,
        function(cutoff) {
            control_pass <-
                Isotype_controls$Valid_reference &
                Isotype_controls$Min_group_events >=
                    cutoff
            antibody_isotype_pass <-
                Antibody_isotype_QC$Exact_isotype_match &
                dplyr::coalesce(
                    Antibody_isotype_QC$Isotype_min_group_events >=
                        cutoff,
                    FALSE
                )
            antibody_retained <-
                Antibody_isotype_QC$Own_QC_pass &
                antibody_isotype_pass
            n_antibody_cell_pass <- sum(
                Antibody_isotype_QC$Own_QC_pass
            )
            n_retained <- sum(
                antibody_retained
            )
            tibble::tibble(
                Min_antibody_cells = min_cells,
                Min_isotype_cells = cutoff,
                N_Isotypes_pass = sum(
                    control_pass
                ),
                N_Antibodies_cell_pass =
                    n_antibody_cell_pass,
                N_Antibodies_retained =
                    n_retained,
                N_Antibodies_lost =
                    n_antibody_cell_pass -
                    n_retained,
                N_Isotypes_required = dplyr::n_distinct(
                    Antibody_isotype_QC$Infinity_isotype[
                        antibody_retained
                    ]
                ),
                Retention_pct = if (
                    n_antibody_cell_pass > 0
                ) {
                    100 * n_retained /
                        n_antibody_cell_pass
                } else {
                    NA_real_
                }
            )
        }
    )
    # Confirm sensitivity calculations agree with current QC
    stopifnot(
        sum(Antibody_isotype_QC$Combined_QC_pass) ==
            Cutoff_summary$N_Antibodies_retained[
                Cutoff_summary$Min_isotype_cells ==
                    min_isotype_cells
            ],
        sum(Antibody_isotype_QC$Own_QC_pass) ==
            sum(Antibody_isotype_QC$Combined_QC_pass) +
            sum(Antibody_isotype_QC$Lost_due_to_isotype)
    )
    # --------------------------------------------------------
    # 18. Prepare plot labels
    # --------------------------------------------------------
    Isotype_labels <- Isotype_overview %>%
        dplyr::mutate(
            Label = if (show_clone) {
                paste0(
                    Isotype,
                    ifelse(
                        is.na(Clone),
                        "",
                        paste0(" (", Clone, ")")
                    ),
                    " | ",
                    WellID
                )
            } else {
                paste0(
                    Isotype,
                    " | ",
                    WellID
                )
            }
        ) %>%
        dplyr::select(
            WellID,
            Label
        )
    LABEL_ORDER <- rev(
        Isotype_labels$Label
    )
    plot_group_df <- Isotype_group_QC %>%
        dplyr::left_join(
            Isotype_labels,
            by = "WellID"
        ) %>%
        dplyr::mutate(
            Label = factor(
                Label,
                levels = LABEL_ORDER
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    # --------------------------------------------------------
    # 19. Plot 1: cell numbers per isotype and group
    # --------------------------------------------------------
    p_isotype_counts <- NULL
    if (nrow(plot_group_df) > 0L) {
        p_isotype_counts <- ggplot2::ggplot(
            plot_group_df,
            ggplot2::aes(
                x = N_Events_usable,
                y = Label,
                fill = Group
            )
        ) +
            ggplot2::geom_col(
                width = 0.65,
                colour = "#333333",
                linewidth = 0.25
            ) +
            ggplot2::geom_vline(
                xintercept = min_isotype_cells,
                colour = "#B74758",
                linetype = "dashed",
                linewidth = 0.5
            ) +
            ggplot2::geom_text(
                ggplot2::aes(label = N_Events_usable),
                hjust = -0.15,
                size = 3.3
            ) +
            ggplot2::facet_wrap(
                ~ Group,
                nrow = 1,
                scales = "free_x"
            ) +
            ggplot2::scale_fill_manual(
                values = group_colours
            ) +
            ggplot2::scale_x_continuous(
                limits = c(0, NA),
                expand = ggplot2::expansion(
                    mult = c(0, 0.18)
                )
            ) +
            ggplot2::labs(
                x = "Usable cells per isotype well",
                y = NULL,
                title = "Isotype-control cell numbers",
                subtitle = paste0(
                    "Minimum ",
                    min_isotype_cells,
                    " cells per group"
                )
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none",
                axis.text.y = ggplot2::element_text(size = 9)
            )
    }
    # --------------------------------------------------------
    # 20. Plot 2: isotype availability heatmap
    # --------------------------------------------------------
    p_isotype_availability <- NULL
    if (nrow(plot_group_df) > 0L) {
        p_isotype_availability <- plot_group_df %>%
            dplyr::mutate(
                Plot_status = dplyr::if_else(
                    Valid_reference,
                    Cell_QC_status,
                    "Invalid control annotation"
                ),
                Tile_label = dplyr::case_when(
                    Plot_status == "Missing FCS" ~
                        "Missing",
                    Plot_status == "Read failed" ~
                        "Failed",
                    Plot_status == "Technical QC failed" ~
                        "QC fail",
                    Plot_status == "Invalid control annotation" ~
                        "Invalid",
                    TRUE ~
                        as.character(N_Events_usable)
                )
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Group,
                    y = Label,
                    fill = Plot_status
                )
            ) +
            ggplot2::geom_tile(
                colour = "white",
                linewidth = 0.7,
                width = 0.95,
                height = 0.95
            ) +
            ggplot2::geom_text(
                ggplot2::aes(label = Tile_label),
                size = 3.5
            ) +
            ggplot2::scale_fill_manual(
                values = STATUS_COLORS
            ) +
            ggplot2::scale_x_discrete(
                position = "top"
            ) +
            ggplot2::labs(
                x = NULL,
                y = NULL,
                title = "Isotype-control availability"
            ) +
            theme_cell() +
            ggplot2::theme(
                axis.line = ggplot2::element_blank(),
                axis.ticks = ggplot2::element_blank(),
                legend.position = "right",
                axis.text.y = ggplot2::element_text(size = 9)
            )
    }
    # --------------------------------------------------------
    # 21. Plot 3: impact on antibody retention
    # --------------------------------------------------------
    IMPACT_COLORS <- c(
        "Retained" =
            "#69A9A4",
        "Lost due to isotype" =
            "#D87A91",
        "Antibody cell QC failed" =
            "#D5D8DB"
    )
    Impact_plot_data <- Isotype_overview %>%
        dplyr::left_join(
            Isotype_labels,
            by = "WellID"
        ) %>%
        dplyr::select(
            WellID,
            Label,
            N_Antibodies_retained,
            N_Antibodies_lost,
            N_Antibodies_cell_failed
        ) %>%
        tidyr::pivot_longer(
            cols = dplyr::starts_with("N_Antibodies"),
            names_to = "Outcome",
            values_to = "N_Antibodies"
        ) %>%
        dplyr::mutate(
            Outcome = dplyr::recode(
                Outcome,
                N_Antibodies_retained =
                    "Retained",
                N_Antibodies_lost =
                    "Lost due to isotype",
                N_Antibodies_cell_failed =
                    "Antibody cell QC failed"
            ),
            Outcome = factor(
                Outcome,
                levels = names(IMPACT_COLORS)
            ),
            Label = factor(
                Label,
                levels = LABEL_ORDER
            )
        )
    p_isotype_impact <- NULL
    if (nrow(Impact_plot_data) > 0L) {
        p_isotype_impact <- ggplot2::ggplot(
            Impact_plot_data,
            ggplot2::aes(
                x = N_Antibodies,
                y = Label,
                fill = Outcome
            )
        ) +
            ggplot2::geom_col(
                width = 0.7,
                colour = "white",
                linewidth = 0.3
            ) +
            ggplot2::geom_text(
                ggplot2::aes(
                    label = ifelse(
                        N_Antibodies > 0,
                        N_Antibodies,
                        ""
                    )
                ),
                position = ggplot2::position_stack(
                    vjust = 0.5
                ),
                size = 3.3
            ) +
            ggplot2::scale_fill_manual(
                values = IMPACT_COLORS
            ) +
            ggplot2::scale_x_continuous(
                limits = c(0, NA),
                expand = ggplot2::expansion(
                    mult = c(0, 0.05)
                )
            ) +
            ggplot2::labs(
                x = "Number of associated antibody wells",
                y = NULL,
                title = "Impact of isotype availability",
                subtitle = "Antibodies with exact manufacturer isotype matches"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "top",
                axis.text.y = ggplot2::element_text(size = 9)
            )
    }
    # --------------------------------------------------------
    # 22. Plot 4: isotype threshold sensitivity
    # --------------------------------------------------------
    p_isotype_cutoff <- Cutoff_summary %>%
        dplyr::select(
            Min_isotype_cells,
            N_Antibodies_cell_pass,
            N_Antibodies_retained
        ) %>%
        tidyr::pivot_longer(
            cols = -Min_isotype_cells,
            names_to = "Category",
            values_to = "N_Antibodies"
        ) %>%
        dplyr::mutate(
            Category = dplyr::recode(
                Category,
                N_Antibodies_cell_pass =
                    "Antibody cell QC",
                N_Antibodies_retained =
                    "Antibody + isotype QC"
            )
        ) %>%
        ggplot2::ggplot(
            ggplot2::aes(
                x = Min_isotype_cells,
                y = N_Antibodies,
                colour = Category
            )
        ) +
        ggplot2::geom_line(linewidth = 0.8) +
        ggplot2::geom_point(size = 2.5) +
        ggplot2::geom_text(
            data = function(x) {
                dplyr::filter(
                    x,
                    Category == "Antibody + isotype QC"
                )
            },
            ggplot2::aes(label = N_Antibodies),
            vjust = -0.8,
            size = 3,
            show.legend = FALSE
        ) +
        ggplot2::geom_vline(
            xintercept = min_isotype_cells,
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                "Antibody cell QC" =
                    "#8C96C6",
                "Antibody + isotype QC" =
                    "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            breaks = isotype_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(
                mult = c(0, 0.15)
            )
        ) +
        ggplot2::labs(
            x = "Minimum isotype cells per group",
            y = "Number of retained antibodies",
            title = "Isotype cell-number cutoff sensitivity",
            subtitle = paste0(
                "Antibody cutoff fixed at ",
                min_cells,
                " cells per group"
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # --------------------------------------------------------
    # 23. Plot 5: number of retained isotype controls
    # --------------------------------------------------------
    p_isotype_retention <- ggplot2::ggplot(
        Cutoff_summary,
        ggplot2::aes(
            x = Min_isotype_cells,
            y = N_Isotypes_pass
        )
    ) +
        ggplot2::geom_line(
            colour = "#69A9A4",
            linewidth = 0.8
        ) +
        ggplot2::geom_point(
            colour = "#69A9A4",
            size = 2.5
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Isotypes_pass),
            vjust = -0.8,
            size = 3.5
        ) +
        ggplot2::geom_vline(
            xintercept = min_isotype_cells,
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::scale_x_continuous(
            breaks = isotype_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            breaks = scales::breaks_width(1),
            expand = ggplot2::expansion(
                mult = c(0, 0.15)
            )
        ) +
        ggplot2::labs(
            x = "Minimum isotype cells per group",
            y = "Number of usable isotype controls",
            title = "Isotype-control retention"
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # --------------------------------------------------------
    # 24. Print QC summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC3: Isotype availability\n")
        cat("========================================\n")
        cat(
            "Biological groups:",
            paste(GROUP_ORDER, collapse = ", "),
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
        cat("\nOverall summary:\n")
        print(
            t(as.data.frame(Overall_summary)),
            quote = FALSE
        )
        cat("\nGroup-specific isotype availability:\n")
        print(
            as.data.frame(Group_summary),
            row.names = FALSE
        )
        cat("\nIsotype-control overview:\n")
        overview_cols <- c(
            "WellID",
            "Isotype",
            "Clone",
            paste0("N_", GROUP_ORDER),
            "Control_QC_status",
            "N_Associated_antibodies",
            "N_Antibodies_lost",
            "N_Antibodies_retained"
        )
        print(
            Isotype_overview %>%
                dplyr::select(
                    dplyr::any_of(overview_cols)
                ) %>%
                as.data.frame(),
            row.names = FALSE
        )
        if (nrow(Missing_isotypes) > 0L) {
            cat("\nCompletely missing isotype controls:\n")
            print(
                Missing_isotypes %>%
                    dplyr::select(
                        WellID,
                        Isotype,
                        Clone,
                        N_Associated_antibodies,
                        N_Antibodies_lost
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        if (nrow(Failed_isotypes) > 0L) {
            cat("\nIsotype controls failing QC:\n")
            print(
                Failed_isotypes %>%
                    dplyr::select(
                        WellID,
                        Isotype,
                        Clone,
                        Min_group_events,
                        Failed_groups,
                        Control_QC_status,
                        N_Antibodies_lost
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        if (nrow(Antibodies_without_exact_isotype) > 0L) {
            cat("\nAntibodies without exact isotype matches:\n")
            print(
                Antibodies_without_exact_isotype %>%
                    dplyr::select(
                        WellID,
                        Marker,
                        Clone,
                        Isotype,
                        Isotype_match_status,
                        Own_QC_pass
                    ) %>%
                    as.data.frame(),
                row.names = FALSE
            )
        }
        cat("\nIsotype cutoff sensitivity:\n")
        print(
            as.data.frame(Cutoff_summary),
            row.names = FALSE
        )
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 25. Return all QC results
    # --------------------------------------------------------
    return(list(
        Overall_summary =
            Overall_summary,
        Group_summary =
            Group_summary,
        Isotype_overview =
            Isotype_overview,
        Isotype_group_QC =
            Isotype_group_QC,
        Isotype_impact =
            Isotype_impact,
        Antibody_isotype_QC =
            Antibody_isotype_QC,
        Missing_isotypes =
            Missing_isotypes,
        Partially_missing_isotypes =
            Partially_missing_isotypes,
        Missing_isotype_groups =
            Missing_isotype_groups,
        Low_cell_isotype_groups =
            Low_cell_isotype_groups,
        Failed_isotypes =
            Failed_isotypes,
        Available_isotypes =
            Available_isotypes,
        Antibodies_without_exact_isotype =
            Antibodies_without_exact_isotype,
        Antibodies_lost_due_to_isotype =
            Antibodies_lost_due_to_isotype,
        Antibodies_with_failed_matched_isotype =
            Antibodies_with_failed_matched_isotype,
        Cutoff_summary =
            Cutoff_summary,
        plots = list(
            Isotype_counts =
                p_isotype_counts,
            Isotype_availability =
                p_isotype_availability,
            Isotype_impact =
                p_isotype_impact,
            Isotype_cutoff =
                p_isotype_cutoff,
            Isotype_retention =
                p_isotype_retention
        ),
        Settings = list(
            expected_groups = GROUP_ORDER,
            min_cells = min_cells,
            min_isotype_cells = min_isotype_cells,
            isotype_cutoffs = isotype_cutoffs,
            colours = group_colours,
            show_clone = show_clone
        )
    ))
}


# ============================================================
# QC4: fluorescence background and isotype adjustment
# ============================================================

#' QC4: fluorescence background and isotype adjustment
#'
#' @description Requires dplyr, tidyr, tibble, purrr, ggplot2, ggridges and flowCore when
#'   FCS_data is supplied. Uses technically usable files, retaining low-cell wells for
#'   descriptive QC. Metadata-only medians are unweighted medians of file medians and may differ
#'   from pooled-cell medians. Ridgelines represent distributions of well medians, not
#'   individual-cell distributions; singleton groups are points and no density is fitted.
#'   Across-blank-well and within-blank-well Spearman associations are descriptive threshold
#'   flags, not significance tests. Isotype-adjusted arcsinh expression is asinh(antibody
#'   median/cofactor) minus asinh(isotype median/cofactor); it is not the arcsinh of a raw
#'   difference. Pair_group_pass is per-group cell adequacy; Combined_QC_pass additionally
#'   requires all-group QC3 retention. Two-group differences use the second expected group minus
#'   the first. No files are written and original flowFrames are unchanged.
#' @param Cell_number_QC List from qc_cell_number(), including File_QC with File_usable, FileID,
#'   Group, WellID, N_Events and Median_<channel> columns, Well_group_counts and Settings. At
#'   least one technically usable FCS file is required.
#' @param Isotype_QC List from qc_isotype_availability(), including Antibody_isotype_QC,
#'   Isotype_overview and Settings. Expected groups must agree with QC1; effective cell
#'   thresholds are inherited from this object.
#' @param FCS_data NULL (default) summarizes the available per-file median columns without
#'   accessing events. Supply the FileID-named flowFrame list from get_fcs_data() for exact
#'   pooled-cell medians, within-well IQRs and cellular blank-well correlations. Events and
#'   channels must agree with QC1 metadata.
#' @param exploratory_channel Character scalar naming the channel used for background and
#'   isotype comparisons; default "PE-A".
#' @param channels NULL (default) selects all Median_<channel> metadata columns. Otherwise a
#'   character vector of at least two available channel names including exploratory_channel.
#'   Selected channels must also exist in every supplied usable flowFrame.
#' @param cofactor Positive finite numeric scalar; default 150. Transform well medians using
#'   asinh(median / cofactor). Applied only to returned summaries; original events are
#'   unchanged.
#' @param background_cor_cutoff Numeric scalar from 0 to 1; default 0.7. Flag background
#'   associations when the absolute Spearman correlation meets this threshold.
#' @param min_correlation_wells Integer scalar at least 3; default 5. Minimum finite blank-well
#'   pairs for across-well correlation and minimum evaluable wells for a within-well summary
#'   flag.
#' @param min_correlation_cells Integer scalar at least 3; default 30. Minimum paired finite
#'   cells for each within-blank-well Spearman correlation; used only with FCS_data.
#' @param colours NULL (default) inherits QC1 group colours; otherwise a uniquely named vector
#'   of group colours. Unspecified groups keep Dark 3 HCL colours.
#' @param show_points Logical scalar; default TRUE. Add jittered points to the isotype-adjusted
#'   signal plot.
#' @param ridge_scale Positive numeric scalar; default 0.90. Maximum displayed ridge height,
#'   normalized within each channel.
#' @param ridge_alpha Numeric scalar from 0 to 1; default 0.40. Ridgeline fill opacity.
#' @param ridge_bw_adjust Positive numeric scalar; default 0.8. Multiplier for a common density
#'   bandwidth calculated per channel across groups and well types.
#' @param ridge_ncol Positive integer scalar; default 4. Number of columns in the all-channel
#'   ridgeline facets.
#' @param ridge_show_median Logical scalar; default TRUE. Draw median ticks for group/type
#'   distributions.
#' @param ridge_type_order Character vector containing Blank, Isotype and Antibody exactly once;
#'   default c("Blank", "Isotype", "Antibody"). Sets vertical ridge order.
#' @param verbose Logical scalar; default TRUE. Print progress, fluorescence summaries,
#'   associations and ridgeline sample sizes.
#' @return A named list containing:
#' \describe{
#' \item{Overall_summary}{One-row median method, usable-file/well/channel counts, control
#'   availability and direction-reversal totals.}
#' \item{Well_expression}{One row per usable well/group/channel: counts, raw and arcsinh median,
#'   median method, finite-cell count, cellular IQR and constant-channel flag. Cellular
#'   diagnostics are NA in metadata-only mode.}
#' \item{Exploratory_expression}{Well_expression restricted to the exploratory channel.}
#' \item{Fluorescence_summary}{Exploratory-channel well counts, cell totals, medians and
#'   between-well IQRs by group/type.}
#' \item{Channel_summary}{Group/type/channel medians, between-well IQRs, median cellular IQR and
#'   constant-channel counts.}
#' \item{Blank_expression}{Exploratory-channel rows for usable blank wells.}
#' \item{Isotype_expression}{Exploratory-channel control rows joined to QC3 annotations,
#'   validity and impact counts.}
#' \item{Antibody_expression}{Exploratory-channel rows for usable antibody wells.}
#' \item{Blank_well_correlations}{Across-well Spearman correlations between exploratory and
#'   other channel medians, finite pair counts and association flags by group/channel.}
#' \item{Blank_cell_correlations}{Per-blank-well/group/channel cellular Spearman correlations
#'   and paired-cell counts; empty in metadata-only mode.}
#' \item{Blank_cell_cor_summary}{Group/channel summaries of cellular blank-well correlations,
#'   evaluable-well counts, median rho and absolute rho, IQR, high-correlation fraction and
#'   flags.}
#' \item{Background_correlations}{Combined across-well and within-well summaries with Analysis,
#'   N_Wells, Rho and Background_associated.}
#' \item{Background_associated_channels}{Rows of Background_correlations meeting association
#'   criteria.}
#' \item{Isotype_adjusted_expression}{Per-antibody/group raw and arcsinh antibody/control
#'   medians, differences, cell counts, exact-match/usable-control flags, Pair_group_pass and
#'   Expression_status.}
#' \item{Adjusted_expression_summary}{Group counts of matched controls, adequate pairs, finite
#'   adjusted signals and above/below-isotype signals, plus median adjusted arcsinh expression.}
#' \item{Group_comparison}{For exactly two groups, per-antibody raw/adjusted second-minus-first
#'   differences, control differences, pass flags and direction changes; NULL otherwise.}
#' \item{Reversed_markers}{Both-group-pass, combined-QC-pass antibody wells reversing direction
#'   after adjustment; NULL unless exactly two groups.}
#' \item{Ridgeline_summary}{Group/type/channel well support, finite counts, median arcsinh
#'   signal and density-support flags; 2--4 finite wells is low density support; fewer than two has no fitted density.}
#' \item{plots}{Named ggplot list: Exploratory_fluorescence, All_channels, Isotype_background,
#'   Background_correlations, Blank_cell_correlations, Isotype_adjusted_signal and
#'   Raw_vs_adjusted. Plots without evaluable data may be NULL.}
#' \item{Settings}{Effective exploratory/selected channels, cofactor, expected groups, inherited
#'   cell thresholds, correlation cutoffs, use_pooled_cells, resolved colours and all ridge
#'   settings.}
#' }
#' @examples
#' \dontrun{
#' Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC, FCS_data = FCS_data, exploratory_channel = "PE-A")
#' Fluorescence_QC$Background_associated_channels
#' print(Fluorescence_QC$plots$All_channels)
#' }
qc_fluorescence <- function(
    Cell_number_QC,
    Isotype_QC,
    FCS_data = NULL,
    exploratory_channel = "PE-A",
    channels = NULL,
    cofactor = 150,
    background_cor_cutoff = 0.7,
    min_correlation_wells = 5L,
    min_correlation_cells = 30L,
    colours = NULL,
    show_points = TRUE,
    # Ridgeline plotting parameters
    ridge_scale = 0.90,
    ridge_alpha = 0.40,
    ridge_bw_adjust = 0.8,
    ridge_ncol = 4L,
    ridge_show_median = TRUE,
    ridge_type_order = c("Blank", "Isotype", "Antibody"),
    verbose = TRUE
) {
    # Local dependency resolution keeps source() sufficient for callers.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("purrr", quietly = TRUE)) stop("The purrr package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    if (!requireNamespace("ggridges", quietly = TRUE)) {
        stop("The ggridges package is required.")
    }
    if (
        !is.null(FCS_data) &&
        !requireNamespace("flowCore", quietly = TRUE)
    ) {
        stop("The flowCore package is required.")
    }
    stopifnot(
        !is.null(Cell_number_QC$File_QC),
        !is.null(Cell_number_QC$Well_group_counts),
        !is.null(Cell_number_QC$Settings),
        !is.null(Isotype_QC$Antibody_isotype_QC),
        !is.null(Isotype_QC$Isotype_overview),
        length(cofactor) == 1L,
        is.finite(cofactor),
        cofactor > 0,
        background_cor_cutoff >= 0,
        background_cor_cutoff <= 1,
        min_correlation_wells >= 3L,
        min_correlation_cells >= 3L,
        ridge_scale > 0,
        ridge_alpha >= 0,
        ridge_alpha <= 1,
        ridge_bw_adjust > 0,
        ridge_ncol >= 1L,
        !anyDuplicated(ridge_type_order),
        setequal(
            ridge_type_order,
            c("Blank", "Isotype", "Antibody")
        )
    )
    GROUP_ORDER <-
        Cell_number_QC$Settings$expected_groups$Group
    TYPE_ORDER <- c(
        "Blank",
        "Isotype",
        "Antibody"
    )
    min_cells <-
        Isotype_QC$Settings$min_cells
    min_isotype_cells <-
        Isotype_QC$Settings$min_isotype_cells
    stopifnot(
        length(GROUP_ORDER) > 0L,
        !anyNA(GROUP_ORDER),
        !anyDuplicated(GROUP_ORDER),
        setequal(
            GROUP_ORDER,
            Isotype_QC$Settings$expected_groups
        )
    )
    use_pooled_cells <- !is.null(FCS_data)
    # --------------------------------------------------------
    # 2. Define group colours
    # --------------------------------------------------------
    if (is.null(colours)) {
        colours <-
            Cell_number_QC$Settings$colours
    }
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
    # 3. ASCII-safe plotting labels
    #
    # Only modify graphical labels.
    # Preserve original antibody and isotype annotations.
    # --------------------------------------------------------
    label_fun <- function(x) {
        if (exists(
            "clean_plot_label",
            mode = "function"
        )) {
            return(clean_plot_label(x))
        }
        x <- enc2utf8(as.character(x))
        # Construct Unicode lookup names at runtime so source() also works
        # without encoding warnings under Windows native non-UTF-8 locales.
        replacements <- setNames(
            c("alpha", "beta", "gamma", "delta", "epsilon", "kappa", "lambda",
              "mu", "theta", "sigma", "omega", "-", "-", "-"),
            vapply(c(0x03B1, 0x03B2, 0x03B3, 0x03B4, 0x03B5, 0x03BA,
                     0x03BB, 0x03BC, 0x03B8, 0x03C3, 0x03C9, 0x2013,
                     0x2014, 0x2212), intToUtf8, character(1))
        )
        for (i in seq_along(replacements)) {
            x <- gsub(
                names(replacements)[i],
                unname(replacements[i]),
                x,
                fixed = TRUE
            )
        }
        return(x)
    }
    # --------------------------------------------------------
    # 4. Identify available acquisition channels
    # --------------------------------------------------------
    median_columns <- grep(
        "^Median_",
        colnames(Cell_number_QC$File_QC),
        value = TRUE
    )
    available_channels <- sub(
        "^Median_",
        "",
        median_columns
    )
    if (is.null(channels)) {
        channels <- available_channels
    }
    channels <- unique(as.character(channels))
    stopifnot(
        length(channels) >= 2L,
        exploratory_channel %in% channels,
        all(channels %in% available_channels)
    )
    correlation_channels <- setdiff(
        channels,
        exploratory_channel
    )
    median_columns <- paste0(
        "Median_",
        channels
    )
    # --------------------------------------------------------
    # 5. Retrieve technically usable FCS files
    #
    # Retain low-cell-number wells for descriptive QC.
    # --------------------------------------------------------
    File_QC <- Cell_number_QC$File_QC %>%
        dplyr::filter(
            File_usable,
            Group %in% GROUP_ORDER
        )
    stopifnot(
        nrow(File_QC) > 0L,
        !anyDuplicated(File_QC$FileID)
    )
    Well_group_annotation <-
        Cell_number_QC$Well_group_counts %>%
        dplyr::select(
            WellID,
            Group,
            Plate,
            Well,
            Marker,
            Clone,
            Type,
            N_Events_usable
        )
    stopifnot(
        !anyDuplicated(
            Well_group_annotation[, c(
                "WellID",
                "Group"
            )]
        )
    )
    if (use_pooled_cells) {
        stopifnot(
            !anyDuplicated(names(FCS_data)),
            all(File_QC$FileID %in% names(FCS_data))
        )
    }
    # --------------------------------------------------------
    # 6. Statistical helper functions
    # --------------------------------------------------------
    safe_median <- function(x) {
        x <- x[is.finite(x)]
        if (!length(x)) {
            return(NA_real_)
        }
        median(x)
    }
    safe_iqr <- function(x) {
        x <- x[is.finite(x)]
        if (!length(x)) {
            return(NA_real_)
        }
        stats::IQR(x)
    }
    safe_cor <- function(
        x,
        y,
        min_n = 5L
    ) {
        valid <- is.finite(x) &
            is.finite(y)
        x <- x[valid]
        y <- y[valid]
        n <- length(x)
        rho <- NA_real_
        if (
            n >= min_n &&
            length(unique(x)) > 1L &&
            length(unique(y)) > 1L
        ) {
            rho <- stats::cor(
                x,
                y,
                method = "spearman"
            )
        }
        c(
            N = n,
            Rho = rho
        )
    }
    empty_cell_cor <- tibble::tibble(
        WellID = character(),
        Group = character(),
        Channel = character(),
        N_Cells = integer(),
        Rho = numeric()
    )
    # --------------------------------------------------------
    # 7. Internal reusable ridgeline plotting function
    #
    # X = arcsinh-transformed median fluorescence
    # Y = Blank / Isotype / Antibody
    # Fill = biological group
    #
    # Common bandwidth across all distributions within
    # the same channel.
    # --------------------------------------------------------
    plot_ridgeline <- function(
        data,
        selected_channels,
        plot_title,
        xlab,
        ncol = ridge_ncol
    ) {
        plot_df <- data %>%
            dplyr::filter(
                Channel %in% selected_channels,
                Group %in% GROUP_ORDER,
                Type %in% ridge_type_order,
                is.finite(Median_asinh)
            ) %>%
            dplyr::mutate(
                Channel = factor(
                    Channel,
                    levels = selected_channels
                ),
                Group = factor(
                    Group,
                    levels = GROUP_ORDER
                ),
                Type = factor(
                    Type,
                    levels = ridge_type_order
                ),
                Baseline = as.numeric(Type)
            )
        if (!nrow(plot_df)) {
            return(NULL)
        }
        # ----------------------------------------------------
        # Calculate densities per channel
        # ----------------------------------------------------
        Density_df <- plot_df %>%
            dplyr::group_split(
                Channel,
                .keep = TRUE
            ) %>%
            purrr::map_dfr(function(channel_df) {
                all_values <-
                    channel_df$Median_asinh
                if (length(all_values) < 2L) {
                    return(tibble::tibble(
                        Channel = character(),
                        Group = character(),
                        Type = character(),
                        Baseline = numeric(),
                        Expression = numeric(),
                        Density = numeric(),
                        N_Wells = integer()
                    ))
                }
                bandwidth <- stats::bw.nrd0(
                    all_values
                ) * ridge_bw_adjust
                if (
                    !is.finite(bandwidth) ||
                    bandwidth <= 0
                ) {
                    bandwidth <- 0.1
                }
                x_min <- min(all_values) -
                    3 * bandwidth
                x_max <- max(all_values) +
                    3 * bandwidth
                channel_df %>%
                    dplyr::group_by(
                        Channel,
                        Group,
                        Type,
                        Baseline
                    ) %>%
                    dplyr::group_modify(function(.x, .y) {
                        values <- .x$Median_asinh
                        # Density requires at least
                        # two observations
                        if (length(values) < 2L) {
                            return(tibble::tibble(
                                Expression = numeric(),
                                Density = numeric(),
                                N_Wells = integer()
                            ))
                        }
                        d <- stats::density(
                            values,
                            bw = bandwidth,
                            from = x_min,
                            to = x_max,
                            n = 512
                        )
                        tibble::tibble(
                            Expression = d$x,
                            Density = d$y,
                            N_Wells = length(values)
                        )
                    }) %>%
                    dplyr::ungroup()
            })
        # ----------------------------------------------------
        # Normalize ridge heights within each channel
        #
        # Use a common maximum density so that relative
        # peak heights remain comparable within a channel.
        # ----------------------------------------------------
        if (nrow(Density_df) > 0L) {
            Density_df <- Density_df %>%
                dplyr::mutate(
                    Channel = factor(
                        Channel,
                        levels = selected_channels
                    ),
                    Group = factor(
                        Group,
                        levels = GROUP_ORDER
                    ),
                    Type = factor(
                        Type,
                        levels = ridge_type_order
                    )
                ) %>%
                dplyr::group_by(Channel) %>%
                dplyr::mutate(
                    Ridge_height =
                        Density /
                        max(Density) *
                        ridge_scale
                ) %>%
                dplyr::ungroup()
        }
        # ----------------------------------------------------
        # Median fluorescence of each distribution
        # ----------------------------------------------------
        Median_df <- plot_df %>%
            dplyr::group_by(
                Channel,
                Group,
                Type,
                Baseline
            ) %>%
            dplyr::summarise(
                Median = median(
                    Median_asinh
                ),
                N_Wells = dplyr::n(),
                .groups = "drop"
            )
        # ----------------------------------------------------
        # Base plot
        #
        # geom_blank preserves panels containing only
        # singleton observations.
        # ----------------------------------------------------
        p <- ggplot2::ggplot() +
            ggplot2::geom_blank(
                data = plot_df,
                ggplot2::aes(
                    x = Median_asinh,
                    y = Baseline
                )
            )
        if (nrow(Density_df) > 0L) {
            p <- p +
                ggridges::geom_ridgeline(
                    data = Density_df,
                    ggplot2::aes(
                        x = Expression,
                        y = Baseline,
                        height = Ridge_height,
                        fill = Group,
                        colour = Group,
                        group = interaction(
                            Type,
                            Group
                        )
                    ),
                    stat = "identity",
                    position = "identity",
                    scale = 1,
                    alpha = ridge_alpha,
                    linewidth = 0.45
                )
        }
        # ----------------------------------------------------
        # Median indicators
        # ----------------------------------------------------
        if (ridge_show_median) {
            p <- p +
                ggplot2::geom_segment(
                    data = Median_df,
                    ggplot2::aes(
                        x = Median,
                        xend = Median,
                        y = Baseline,
                        yend = Baseline + 0.15,
                        colour = Group
                    ),
                    linewidth = 0.8,
                    show.legend = FALSE
                )
        }
        # ----------------------------------------------------
        # Show individual points for singleton groups
        # ----------------------------------------------------
        Singleton_df <- Median_df %>%
            dplyr::filter(N_Wells == 1L)
        if (nrow(Singleton_df) > 0L) {
            p <- p +
                ggplot2::geom_point(
                    data = Singleton_df,
                    ggplot2::aes(
                        x = Median,
                        y = Baseline,
                        colour = Group
                    ),
                    size = 2
                )
        }
        # ----------------------------------------------------
        # Plot formatting
        # ----------------------------------------------------
        p <- p +
            ggplot2::scale_fill_manual(
                values = group_colours,
                breaks = GROUP_ORDER
            ) +
            ggplot2::scale_colour_manual(
                values = group_colours,
                breaks = GROUP_ORDER
            ) +
            ggplot2::scale_y_continuous(
                breaks = seq_along(
                    ridge_type_order
                ),
                labels = ridge_type_order,
                limits = c(
                    0.85,
                    length(ridge_type_order) +
                        max(ridge_scale, 0.15) +
                        0.1
                ),
                expand = ggplot2::expansion(
                    mult = 0
                )
            ) +
            ggplot2::scale_x_continuous(
                expand = ggplot2::expansion(
                    mult = c(0.02, 0.02)
                )
            ) +
            ggplot2::labs(
                x = xlab,
                y = NULL,
                title = plot_title,
                fill = NULL,
                colour = NULL
            ) +
            theme_cell() +
            ggplot2::theme(
                axis.line.y = ggplot2::element_blank(),
                axis.ticks.y = ggplot2::element_blank(),
                axis.text.y = ggplot2::element_text(
                    face = "bold"
                ),
                panel.grid.major.x = ggplot2::element_line(
                    colour = "#E8E8E8",
                    linewidth = 0.3
                ),
                panel.grid.major.y = ggplot2::element_blank(),
                legend.position = "top",
                legend.title = ggplot2::element_blank(),
                panel.spacing = grid::unit(
                    1,
                    "lines"
                )
            )
        # ----------------------------------------------------
        # Facet by acquisition channel only
        # ----------------------------------------------------
        if (length(selected_channels) > 1L) {
            p <- p +
                ggplot2::facet_wrap(
                    ~ Channel,
                    scales = "free_x",
                    ncol = ncol,
                    labeller = ggplot2::labeller(
                        Channel = label_fun
                    )
                ) +
                ggplot2::theme(
                    strip.text = ggplot2::element_text(
                        face = "bold",
                        size = 10
                    ),
                    axis.text.x = ggplot2::element_text(
                        size = 8
                    ),
                    axis.text.y = ggplot2::element_text(
                        size = 9
                    )
                )
        }
        return(p)
    }
    # --------------------------------------------------------
    # 8. Split FCS exports by well and biological group
    # --------------------------------------------------------
    File_groups <- File_QC %>%
        dplyr::group_by(
            WellID,
            Group
        ) %>%
        dplyr::group_split(
            .keep = TRUE
        )
    Expression_list <- vector(
        "list",
        length(File_groups)
    )
    Blank_cell_cor_list <- vector(
        "list",
        length(File_groups)
    )
    # --------------------------------------------------------
    # 9. Calculate fluorescence per well/group
    # --------------------------------------------------------
    for (i in seq_along(File_groups)) {
        df <- File_groups[[i]]
        well_id <- df$WellID[1]
        group_id <- df$Group[1]
        annotation_idx <- which(
            Well_group_annotation$WellID == well_id &
            Well_group_annotation$Group == group_id
        )
        stopifnot(
            length(annotation_idx) == 1L
        )
        well_type <-
            Well_group_annotation$Type[annotation_idx]
        expected_n <-
            Well_group_annotation$N_Events_usable[
                annotation_idx
            ]
        stopifnot(
            sum(df$N_Events) == expected_n
        )
        if (verbose &&
            (
                i == 1L ||
                i %% 50L == 0L ||
                i == length(File_groups)
            )
        ) {
            message(
                "[", i, "/", length(File_groups), "] ",
                well_id, " | ", group_id
            )
        }
        # ----------------------------------------------------
        # Exact pooled-cell calculation
        # ----------------------------------------------------
        if (use_pooled_cells) {
            matrices <- lapply(
                seq_len(nrow(df)),
                function(j) {
                    file_id <- df$FileID[j]
                    ff <- FCS_data[[file_id]]
                    if (is.null(ff)) {
                        stop(
                            "Missing flowFrame: ",
                            file_id
                        )
                    }
                    mat <- flowCore::exprs(ff)
                    stopifnot(
                        nrow(mat) == df$N_Events[j],
                        !anyDuplicated(colnames(mat)),
                        all(channels %in% colnames(mat))
                    )
                    mat[
                        ,
                        channels,
                        drop = FALSE
                    ]
                }
            )
            pooled_mat <- do.call(
                rbind,
                matrices
            )
            stopifnot(
                nrow(pooled_mat) == expected_n
            )
            median_values <- vapply(
                channels,
                function(channel) {
                    safe_median(
                        pooled_mat[, channel]
                    )
                },
                numeric(1)
            )
            iqr_values <- vapply(
                channels,
                function(channel) {
                    safe_iqr(
                        pooled_mat[, channel]
                    )
                },
                numeric(1)
            )
            finite_cells <- vapply(
                channels,
                function(channel) {
                    sum(
                        is.finite(
                            pooled_mat[, channel]
                        )
                    )
                },
                numeric(1)
            )
            constant_channel <- vapply(
                channels,
                function(channel) {
                    x <- pooled_mat[, channel]
                    x <- x[is.finite(x)]
                    if (length(x) < 2L) {
                        return(NA)
                    }
                    length(unique(x)) == 1L
                },
                logical(1)
            )
            median_method <- "Pooled-cell median"
            # ------------------------------------------------
            # Within-well cellular correlations
            # Only blank wells are used
            # ------------------------------------------------
            if (well_type == "Blank") {
                Blank_cell_cor_list[[i]] <- purrr::map_dfr(
                    correlation_channels,
                    function(channel) {
                        result <- safe_cor(
                            x = pooled_mat[
                                ,
                                exploratory_channel
                            ],
                            y = pooled_mat[
                                ,
                                channel
                            ],
                            min_n =
                                min_correlation_cells
                        )
                        tibble::tibble(
                            WellID = well_id,
                            Group = group_id,
                            Channel = channel,
                            N_Cells = as.integer(
                                result["N"]
                            ),
                            Rho = unname(
                                result["Rho"]
                            )
                        )
                    }
                )
            }
        } else {
            # ------------------------------------------------
            # Metadata-only calculation
            #
            # Median of FCS medians when multiple
            # source exports are available.
            # ------------------------------------------------
            median_values <- vapply(
                median_columns,
                function(column) {
                    safe_median(
                        df[[column]]
                    )
                },
                numeric(1)
            )
            iqr_values <- rep(
                NA_real_,
                length(channels)
            )
            finite_cells <- rep(
                NA_real_,
                length(channels)
            )
            constant_channel <- rep(
                NA,
                length(channels)
            )
            median_method <- if (nrow(df) == 1L) {
                "Single-FCS median"
            } else {
                "Median of FCS medians"
            }
        }
        Expression_list[[i]] <- tibble::tibble(
            WellID = well_id,
            Group = group_id,
            Channel = channels,
            N_FCS = nrow(df),
            N_Cells = expected_n,
            N_Finite_cells = unname(
                finite_cells
            ),
            Median_expression = unname(
                median_values
            ),
            IQR_cell_expression = unname(
                iqr_values
            ),
            Constant_channel = unname(
                constant_channel
            ),
            Median_method = median_method
        )
    }
    # --------------------------------------------------------
    # 10. Combine fluorescence results
    # --------------------------------------------------------
    Well_expression <- dplyr::bind_rows(
        Expression_list
    ) %>%
        dplyr::left_join(
            Well_group_annotation %>%
                dplyr::select(-N_Events_usable),
            by = c(
                "WellID",
                "Group"
            )
        ) %>%
        dplyr::mutate(
            Median_asinh = asinh(
                Median_expression / cofactor
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Type = factor(
                Type,
                levels = TYPE_ORDER
            ),
            Channel = factor(
                Channel,
                levels = channels
            )
        ) %>%
        dplyr::relocate(
            WellID,
            Plate,
            Well,
            Marker,
            Clone,
            Type,
            Group,
            Channel
        )
    Blank_cell_correlations <- dplyr::bind_rows(
        empty_cell_cor,
        dplyr::bind_rows(Blank_cell_cor_list)
    )
    # --------------------------------------------------------
    # 11. Extract exploratory fluorescence
    # --------------------------------------------------------
    Exploratory_expression <- Well_expression %>%
        dplyr::filter(
            Channel == exploratory_channel
        ) %>%
        dplyr::mutate(
            Group = as.character(Group),
            Type = as.character(Type)
        )
    Blank_expression <- Exploratory_expression %>%
        dplyr::filter(Type == "Blank")
    Isotype_expression <- Exploratory_expression %>%
        dplyr::filter(Type == "Isotype")
    Antibody_expression <- Exploratory_expression %>%
        dplyr::filter(Type == "Antibody")
    # --------------------------------------------------------
    # 12. Overall exploratory fluorescence summary
    # --------------------------------------------------------
    Fluorescence_summary <- Exploratory_expression %>%
        dplyr::group_by(
            Group,
            Type
        ) %>%
        dplyr::summarise(
            N_Wells = dplyr::n_distinct(WellID),
            Total_cells = sum(N_Cells),
            N_Finite_wells = sum(
                is.finite(Median_expression)
            ),
            # Calculate IQR before overwriting median columns
            IQR_expression = safe_iqr(
                Median_expression
            ),
            IQR_asinh = safe_iqr(
                Median_asinh
            ),
            Median_expression = safe_median(
                Median_expression
            ),
            Median_asinh = safe_median(
                Median_asinh
            ),
            .groups = "drop"
        ) %>%
        dplyr::relocate(
            Median_expression,
            IQR_expression,
            Median_asinh,
            IQR_asinh,
            .after = N_Finite_wells
        )
    # --------------------------------------------------------
    # 13. Overall channel expression and stability
    # --------------------------------------------------------
    Channel_summary <- Well_expression %>%
        dplyr::group_by(
            Group,
            Type,
            Channel
        ) %>%
        dplyr::summarise(
            N_Wells = dplyr::n_distinct(WellID),
            N_Finite_wells = sum(
                is.finite(Median_expression)
            ),
            Between_well_IQR = safe_iqr(
                Median_expression
            ),
            Between_well_IQR_asinh = safe_iqr(
                Median_asinh
            ),
            Median_expression = safe_median(
                Median_expression
            ),
            Median_asinh = safe_median(
                Median_asinh
            ),
            Median_within_well_IQR = safe_median(
                IQR_cell_expression
            ),
            N_Wells_constant = if (
                all(is.na(Constant_channel))
            ) {
                NA_integer_
            } else {
                sum(
                    Constant_channel,
                    na.rm = TRUE
                )
            },
            .groups = "drop"
        ) %>%
        dplyr::relocate(
            Median_expression,
            Between_well_IQR,
            Median_asinh,
            Between_well_IQR_asinh,
            .after = N_Finite_wells
        )
    # --------------------------------------------------------
    # 14. Blank-well PE correlations across wells
    #
    # One observation = one blank-well median
    # --------------------------------------------------------
    Blank_channel_expression <- Well_expression %>%
        dplyr::filter(
            Type == "Blank"
        ) %>%
        dplyr::mutate(
            Group = as.character(Group),
            Channel = as.character(Channel)
        )
    Blank_PE_reference <- Blank_expression %>%
        dplyr::select(
            WellID,
            Group,
            PE_reference = Median_expression
        )
    Blank_well_correlations <- tidyr::expand_grid(
        Group = GROUP_ORDER,
        Channel = correlation_channels
    ) %>%
        purrr::pmap_dfr(function(Group, Channel) {
            df <- Blank_channel_expression %>%
                dplyr::filter(
                    .data$Group == .env$Group,
                    .data$Channel == .env$Channel
                ) %>%
                dplyr::left_join(
                    Blank_PE_reference,
                    by = c(
                        "WellID",
                        "Group"
                    )
                )
            result <- safe_cor(
                x = df$PE_reference,
                y = df$Median_expression,
                min_n = min_correlation_wells
            )
            tibble::tibble(
                Group = Group,
                Channel = Channel,
                N_Wells = as.integer(
                    result["N"]
                ),
                Rho = unname(
                    result["Rho"]
                )
            )
        }) %>%
        dplyr::mutate(
            Background_associated =
                !is.na(Rho) &
                abs(Rho) >= background_cor_cutoff
        )
    # --------------------------------------------------------
    # 15. Within-well cellular correlation summary
    #
    # Each correlation is first calculated independently
    # within one blank well and biological group.
    # --------------------------------------------------------
    Blank_cell_cor_summary <- Blank_cell_correlations %>%
        dplyr::group_by(
            Group,
            Channel
        ) %>%
        dplyr::summarise(
            N_Wells_evaluated = dplyr::n(),
            N_Wells = sum(
                is.finite(Rho)
            ),
            Median_cells_per_well = safe_median(
                N_Cells[is.finite(Rho)]
            ),
            Median_rho = safe_median(
                Rho
            ),
            Median_abs_rho = safe_median(
                abs(Rho)
            ),
            IQR_rho = safe_iqr(
                Rho
            ),
            Fraction_high_correlation = if (
                any(is.finite(Rho))
            ) {
                mean(
                    abs(
                        Rho[is.finite(Rho)]
                    ) >= background_cor_cutoff
                )
            } else {
                NA_real_
            },
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Background_associated =
                N_Wells >= min_correlation_wells &
                !is.na(Median_rho) &
                abs(Median_rho) >=
                    background_cor_cutoff
        )
    # --------------------------------------------------------
    # 16. Combine background correlation reports
    # --------------------------------------------------------
    Background_correlations <- dplyr::bind_rows(
        Blank_well_correlations %>%
            dplyr::transmute(
                Group,
                Channel,
                Analysis = "Across blank wells",
                N_Wells,
                Rho,
                Background_associated
            ),
        Blank_cell_cor_summary %>%
            dplyr::transmute(
                Group,
                Channel,
                Analysis = "Within blank wells",
                N_Wells,
                Rho = Median_rho,
                Background_associated
            )
    )
    Background_associated_channels <-
        Background_correlations %>%
        dplyr::filter(
            Background_associated
        ) %>%
        dplyr::arrange(
            Group,
            Analysis,
            dplyr::desc(abs(Rho))
        )
    # --------------------------------------------------------
    # 17. Retrieve exact antibody/isotype relationships
    # --------------------------------------------------------
    Antibody_mapping <-
        Isotype_QC$Antibody_isotype_QC %>%
        dplyr::select(
            WellID,
            Isotype,
            Isotype_WellID,
            Infinity_target,
            Infinity_isotype,
            Exact_isotype_match,
            Own_QC_pass,
            Isotype_QC_pass,
            Combined_QC_pass
        )
    stopifnot(
        !anyDuplicated(Antibody_mapping$WellID)
    )
    # --------------------------------------------------------
    # 18. Annotate individual isotype expression
    # --------------------------------------------------------
    Isotype_expression <- Isotype_expression %>%
        dplyr::left_join(
            Isotype_QC$Isotype_overview %>%
                dplyr::select(
                    WellID,
                    Isotype,
                    Control_QC_pass,
                    Control_QC_status,
                    Valid_reference,
                    N_Associated_antibodies
                ),
            by = "WellID"
        )
    # --------------------------------------------------------
    # 19. Prepare matched isotype background
    #
    # Match controls within the same biological group.
    # --------------------------------------------------------
    Isotype_reference <- Isotype_expression %>%
        dplyr::transmute(
            Isotype_WellID = WellID,
            Group,
            Isotype_cells = N_Cells,
            Isotype_median = Median_expression,
            Isotype_asinh = Median_asinh,
            Isotype_median_method = Median_method
        )
    stopifnot(
        !anyDuplicated(
            Isotype_reference[, c(
                "Isotype_WellID",
                "Group"
            )]
        )
    )
    # --------------------------------------------------------
    # 20. Calculate isotype-adjusted antibody expression
    # --------------------------------------------------------
    Isotype_adjusted_expression <-
        Antibody_expression %>%
        dplyr::left_join(
            Antibody_mapping,
            by = "WellID"
        ) %>%
        dplyr::left_join(
            Isotype_reference,
            by = c(
                "Isotype_WellID",
                "Group"
            ),
            na_matches = "never"
        ) %>%
        dplyr::mutate(
            Has_usable_isotype =
                Exact_isotype_match %in% TRUE &
                is.finite(Isotype_asinh) &
                !is.na(Isotype_cells) &
                Isotype_cells > 0,
            Antibody_median =
                Median_expression,
            Antibody_asinh =
                Median_asinh,
            Antibody_cells =
                N_Cells,
            # Linear-scale median difference
            Adjusted_expression = dplyr::if_else(
                Has_usable_isotype,
                Antibody_median -
                    Isotype_median,
                NA_real_
            ),
            # Arcsinh-scale median difference
            Adjusted_asinh = dplyr::if_else(
                Has_usable_isotype,
                Antibody_asinh -
                    Isotype_asinh,
                NA_real_
            ),
            # Group-specific cell-number eligibility
            Pair_group_pass =
                Has_usable_isotype &
                Antibody_cells >= min_cells &
                dplyr::coalesce(
                    Isotype_cells >= min_isotype_cells,
                    FALSE
                ),
            Expression_status = dplyr::case_when(
                !Has_usable_isotype ~
                    "No usable matched isotype",
                !is.finite(Antibody_asinh) ~
                    "Invalid antibody expression",
                !Pair_group_pass ~
                    "Insufficient cells",
                Adjusted_asinh > 0 ~
                    "Above matched isotype",
                Adjusted_asinh <= 0 ~
                    "At or below matched isotype",
                TRUE ~
                    "Not evaluated"
            )
        )
    # --------------------------------------------------------
    # 21. Summarize isotype-adjusted expression
    # --------------------------------------------------------
    Adjusted_expression_summary <-
        Isotype_adjusted_expression %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Antibody_wells = dplyr::n(),
            N_With_matched_isotype = sum(
                Has_usable_isotype
            ),
            N_Passing_group_cell_QC = sum(
                Pair_group_pass
            ),
            N_Finite_adjusted_expression = sum(
                Pair_group_pass &
                is.finite(Adjusted_asinh)
            ),
            N_Above_isotype = sum(
                Pair_group_pass &
                Adjusted_asinh > 0,
                na.rm = TRUE
            ),
            N_At_or_below_isotype = sum(
                Pair_group_pass &
                Adjusted_asinh <= 0,
                na.rm = TRUE
            ),
            Median_adjusted_asinh = safe_median(
                Adjusted_asinh[
                    Pair_group_pass
                ]
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 22. Compare raw and adjusted group differences
    #
    # Only calculated for exactly two biological groups.
    # --------------------------------------------------------
    Group_comparison <- NULL
    Reversed_markers <- NULL
    if (length(GROUP_ORDER) == 2L) {
        group1 <- GROUP_ORDER[1]
        group2 <- GROUP_ORDER[2]
        Group_comparison <-
            Isotype_adjusted_expression %>%
            dplyr::filter(
                Has_usable_isotype,
                is.finite(Antibody_asinh),
                is.finite(Adjusted_asinh)
            ) %>%
            dplyr::group_by(
                WellID,
                Marker,
                Clone,
                Infinity_target,
                Isotype
            ) %>%
            dplyr::filter(
                dplyr::n_distinct(Group) == 2L
            ) %>%
            dplyr::summarise(
                Expression_group1 =
                    Antibody_asinh[
                        match(group1, Group)
                    ],
                Expression_group2 =
                    Antibody_asinh[
                        match(group2, Group)
                    ],
                Isotype_group1 =
                    Isotype_asinh[
                        match(group1, Group)
                    ],
                Isotype_group2 =
                    Isotype_asinh[
                        match(group2, Group)
                    ],
                Adjusted_group1 =
                    Adjusted_asinh[
                        match(group1, Group)
                    ],
                Adjusted_group2 =
                    Adjusted_asinh[
                        match(group2, Group)
                    ],
                Both_groups_pass = all(
                    Pair_group_pass
                ),
                Combined_QC_pass = all(
                    Combined_QC_pass %in% TRUE
                ),
                .groups = "drop"
            ) %>%
            dplyr::mutate(
                Group1 = group1,
                Group2 = group2,
                Raw_difference =
                    Expression_group2 -
                    Expression_group1,
                Isotype_difference =
                    Isotype_group2 -
                    Isotype_group1,
                Adjusted_difference =
                    Adjusted_group2 -
                    Adjusted_group1,
                Direction_reversed =
                    Raw_difference *
                    Adjusted_difference < 0,
                Difference_change =
                    Adjusted_difference -
                    Raw_difference
            )
        Reversed_markers <- Group_comparison %>%
            dplyr::filter(
                Both_groups_pass,
                Combined_QC_pass,
                Direction_reversed
            ) %>%
            dplyr::arrange(
                dplyr::desc(abs(Difference_change))
            )
    }
    # ========================================================
    # QC visualization
    # ========================================================
    # --------------------------------------------------------
    # 23. Plot 1: exploratory fluorescence
    #
    # UPDATED: ridgeline density
    #
    # Blank, Isotype and Antibody on the same expression axis
    # Biological groups overlaid within each well type
    # --------------------------------------------------------
    p_exploratory <- plot_ridgeline(
        data = Well_expression,
        selected_channels = exploratory_channel,
        plot_title =
            "Exploratory-channel fluorescence",
        xlab = paste0(
            "Median ",
            exploratory_channel,
            " fluorescence (arcsinh)"
        ),
        ncol = 1L
    )
    # --------------------------------------------------------
    # 24. Plot 2: all measured channels
    #
    # UPDATED: ridgeline density
    #
    # One facet per channel
    # Blank, Isotype and Antibody together within each facet
    # --------------------------------------------------------
    p_all_channels <- plot_ridgeline(
        data = Well_expression,
        selected_channels = channels,
        plot_title =
            "Overall channel expression",
        xlab =
            "Median channel intensity (arcsinh)",
        ncol = ridge_ncol
    )
    # --------------------------------------------------------
    # 25. Plot 3: individual isotype-control fluorescence
    # --------------------------------------------------------
    p_isotype_background <- NULL
    if (nrow(Isotype_expression) > 0L) {
        p_isotype_background <- Isotype_expression %>%
            dplyr::filter(
                is.finite(Median_asinh)
            ) %>%
            dplyr::mutate(
                Label = label_fun(
                    paste0(
                        Isotype,
                        " | ",
                        WellID
                    )
                ),
                Group = factor(
                    Group,
                    levels = GROUP_ORDER
                )
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Median_asinh,
                    y = Label,
                    colour = Group
                )
            ) +
            ggplot2::geom_point(
                position = ggplot2::position_dodge(
                    width = 0.5
                ),
                size = 3,
                alpha = 0.9
            ) +
            ggplot2::scale_colour_manual(
                values = group_colours
            ) +
            ggplot2::labs(
                x = paste0(
                    "Median ",
                    exploratory_channel,
                    " (arcsinh)"
                ),
                y = NULL,
                title =
                    "Individual isotype background"
            ) +
            theme_cell()
    }
    # --------------------------------------------------------
    # 26. Plot 4: PE background correlation heatmap
    # --------------------------------------------------------
    channel_order <- Background_correlations %>%
        dplyr::group_by(Channel) %>%
        dplyr::summarise(
            Max_abs_rho = if (
                any(is.finite(Rho))
            ) {
                max(
                    abs(Rho),
                    na.rm = TRUE
                )
            } else {
                -1
            },
            .groups = "drop"
        ) %>%
        dplyr::arrange(Max_abs_rho) %>%
        dplyr::pull(Channel)
    cor_plot_df <- Background_correlations %>%
        dplyr::mutate(
            Channel = factor(
                Channel,
                levels = channel_order
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Analysis = factor(
                Analysis,
                levels = c(
                    "Across blank wells",
                    "Within blank wells"
                )
            ),
            Tile_label = ifelse(
                is.finite(Rho),
                paste0(
                    sprintf("%.2f", Rho),
                    ifelse(
                        Background_associated,
                        "*",
                        ""
                    ),
                    "\n(n=",
                    N_Wells,
                    ")"
                ),
                paste0(
                    "NA\n(n=",
                    N_Wells,
                    ")"
                )
            )
        )
    p_background_correlations <- ggplot2::ggplot(
        cor_plot_df,
        ggplot2::aes(
            x = Group,
            y = Channel,
            fill = Rho
        )
    ) +
        ggplot2::geom_tile(
            colour = "white",
            linewidth = 0.6
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = Tile_label),
            size = 2.8,
            lineheight = 0.9
        ) +
        ggplot2::scale_fill_gradient2(
            low = "#69A9A4",
            mid = "#FFFFFF",
            high = "#D87A91",
            midpoint = 0,
            limits = c(-1, 1),
            na.value = "#D5D8DB",
            name = "Spearman rho"
        ) +
        ggplot2::scale_x_discrete(
            position = "top"
        ) +
        ggplot2::scale_y_discrete(
            labels = label_fun
        ) +
        ggplot2::facet_wrap(
            ~ Analysis
        ) +
        ggplot2::labs(
            x = NULL,
            y = NULL,
            title = paste0(
                exploratory_channel,
                " background-associated channels"
            ),
            subtitle = paste0(
                "* |rho| >= ",
                background_cor_cutoff,
                "; minimum ",
                min_correlation_wells,
                " wells"
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.line = ggplot2::element_blank(),
            axis.ticks = ggplot2::element_blank(),
            axis.text.y = ggplot2::element_text(
                size = 9
            ),
            legend.position = "right"
        )
    # --------------------------------------------------------
    # 27. Plot 5: within-well correlation distribution
    # --------------------------------------------------------
    p_blank_cell_cor <- NULL
    valid_cell_cor <- Blank_cell_correlations %>%
        dplyr::filter(
            is.finite(Rho)
        )
    if (nrow(valid_cell_cor) > 0L) {
        p_blank_cell_cor <- valid_cell_cor %>%
            dplyr::mutate(
                Channel = factor(
                    Channel,
                    levels = channel_order
                ),
                Group = factor(
                    Group,
                    levels = GROUP_ORDER
                )
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Rho,
                    y = Channel,
                    fill = Group
                )
            ) +
            ggplot2::geom_vline(
                xintercept = 0,
                colour = "grey70"
            ) +
            ggplot2::geom_vline(
                xintercept = c(
                    -background_cor_cutoff,
                    background_cor_cutoff
                ),
                linetype = "dashed",
                colour = "grey50"
            ) +
            ggplot2::geom_boxplot(
                position = ggplot2::position_dodge(
                    width = 0.75
                ),
                width = 0.65,
                outlier.shape = NA,
                linewidth = 0.35
            ) +
            ggplot2::scale_fill_manual(
                values = group_colours
            ) +
            ggplot2::scale_x_continuous(
                limits = c(-1, 1),
                breaks = seq(-1, 1, 0.5)
            ) +
            ggplot2::scale_y_discrete(
                labels = label_fun
            ) +
            ggplot2::labs(
                x =
                    "Within-well cellular Spearman rho",
                y = NULL,
                title =
                    "Blank-well cellular correlations"
            ) +
            theme_cell()
    }
    # --------------------------------------------------------
    # 28. Plot 6: isotype-adjusted expression
    # --------------------------------------------------------
    adjusted_plot_df <-
        Isotype_adjusted_expression %>%
        dplyr::filter(
            Pair_group_pass,
            is.finite(Adjusted_asinh)
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_adjusted_signal <- ggplot2::ggplot(
        adjusted_plot_df,
        ggplot2::aes(
            x = Group,
            y = Adjusted_asinh,
            fill = Group
        )
    ) +
        ggplot2::geom_hline(
            yintercept = 0,
            colour = "grey50",
            linetype = "dashed"
        ) +
        ggplot2::geom_boxplot(
            width = 0.4,
            outlier.shape = NA,
            linewidth = 0.4,
            alpha = 0.7
        ) +
        ggplot2::scale_fill_manual(
            values = group_colours
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Antibody - isotype (arcsinh)",
            title =
                "Isotype-adjusted antibody expression"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    if (show_points) {
        p_adjusted_signal <- p_adjusted_signal +
            ggplot2::geom_point(
                shape = 21,
                position = ggplot2::position_jitter(
                    width = 0.12,
                    height = 0,
                    seed = 1234
                ),
                size = 1.5,
                alpha = 0.45,
                stroke = 0.2
            )
    }
    # --------------------------------------------------------
    # 29. Plot 7: raw versus adjusted group differences
    # --------------------------------------------------------
    p_raw_vs_adjusted <- NULL
    if (!is.null(Group_comparison)) {
        comparison_plot_df <- Group_comparison %>%
            dplyr::filter(
                Both_groups_pass,
                Combined_QC_pass
            ) %>%
            dplyr::mutate(
                Direction = dplyr::case_when(
                    Direction_reversed ~
                        "Direction reversed",
                    Raw_difference == 0 |
                        Adjusted_difference == 0 ~
                        "Zero difference",
                    TRUE ~
                        "Direction retained"
                )
            )
        if (nrow(comparison_plot_df) > 0L) {
            p_raw_vs_adjusted <- ggplot2::ggplot(
                comparison_plot_df,
                ggplot2::aes(
                    x = Raw_difference,
                    y = Adjusted_difference,
                    colour = Direction
                )
            ) +
                ggplot2::geom_hline(
                    yintercept = 0,
                    colour = "grey70"
                ) +
                ggplot2::geom_vline(
                    xintercept = 0,
                    colour = "grey70"
                ) +
                ggplot2::geom_abline(
                    slope = 1,
                    intercept = 0,
                    colour = "grey50",
                    linetype = "dashed"
                ) +
                ggplot2::geom_point(
                    size = 2.2,
                    alpha = 0.7
                ) +
                ggplot2::scale_colour_manual(
                    values = c(
                        "Direction reversed" =
                            "#D87A91",
                        "Direction retained" =
                            "#69A9A4",
                        "Zero difference" =
                            "#D5D8DB"
                    )
                ) +
                ggplot2::coord_equal() +
                ggplot2::labs(
                    x = paste0(
                        "Raw difference (",
                        group2,
                        " - ",
                        group1,
                        ")"
                    ),
                    y = paste0(
                        "Adjusted difference (",
                        group2,
                        " - ",
                        group1,
                        ")"
                    ),
                    title =
                        "Effect of isotype adjustment",
                    subtitle = paste0(
                        nrow(Reversed_markers),
                        " / ",
                        nrow(comparison_plot_df),
                        " antibody wells reversed direction"
                    )
                ) +
                theme_cell()
        }
    }
    # --------------------------------------------------------
    # 30. Overall fluorescence QC summary
    # --------------------------------------------------------
    Overall_summary <- tibble::tibble(
        Median_method = if (use_pooled_cells) {
            "Pooled-cell median"
        } else {
            "Median of available FCS medians"
        },
        N_Usable_FCS = nrow(File_QC),
        N_Well_group_combinations =
            dplyr::n_distinct(
                Exploratory_expression$WellID,
                Exploratory_expression$Group
            ),
        N_Channels = length(channels),
        N_Blank_well_groups =
            nrow(Blank_expression),
        N_Isotype_well_groups =
            nrow(Isotype_expression),
        N_Antibody_well_groups =
            nrow(Antibody_expression),
        N_Background_associated_channels =
            dplyr::n_distinct(
                Background_associated_channels$Channel
            ),
        N_Antibody_groups_with_isotype = sum(
            Isotype_adjusted_expression$Has_usable_isotype
        ),
        N_Antibody_groups_passing_cell_QC = sum(
            Isotype_adjusted_expression$Pair_group_pass
        ),
        N_Direction_reversed = if (
            is.null(Reversed_markers)
        ) {
            NA_integer_
        } else {
            nrow(Reversed_markers)
        }
    )
    # --------------------------------------------------------
    # 31. Ridgeline sample-size summary
    #
    # Important because there are fewer blank and isotype
    # wells than antibody wells.
    # --------------------------------------------------------
    Ridgeline_summary <- Well_expression %>%
        dplyr::group_by(
            Channel,
            Group,
            Type
        ) %>%
        dplyr::summarise(
            N_Wells = dplyr::n_distinct(WellID),
            N_Finite_wells = sum(
                is.finite(Median_asinh)
            ),
            Median_asinh = safe_median(
                Median_asinh
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Density_available =
                N_Finite_wells >= 2L,
            Density_low_support =
                N_Finite_wells >= 2L &
                N_Finite_wells < 5L
        )
    # --------------------------------------------------------
    # 32. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC4: Fluorescence QC\n")
        cat("========================================\n")
        cat(
            "Exploratory channel:",
            exploratory_channel,
            "\n"
        )
        cat(
            "Arcsinh cofactor:",
            cofactor,
            "\n"
        )
        cat(
            "Biological groups:",
            paste(GROUP_ORDER, collapse = ", "),
            "\n"
        )
        cat("\nOverall summary:\n")
        print(
            t(as.data.frame(Overall_summary)),
            quote = FALSE
        )
        cat("\nExploratory fluorescence summary:\n")
        print(
            as.data.frame(
                Fluorescence_summary
            ),
            row.names = FALSE
        )
        cat("\nBackground-associated channels:\n")
        print(
            as.data.frame(
                Background_associated_channels
            ),
            row.names = FALSE
        )
        cat("\nIsotype-adjusted expression summary:\n")
        print(
            as.data.frame(
                Adjusted_expression_summary
            ),
            row.names = FALSE
        )
        cat("\nExploratory ridgeline sample sizes:\n")
        print(
            Ridgeline_summary %>%
                dplyr::filter(
                    Channel == exploratory_channel
                ) %>%
                as.data.frame(),
            row.names = FALSE
        )
        if (!is.null(Reversed_markers)) {
            cat(
                "\nAntibody wells reversing direction:",
                nrow(Reversed_markers),
                "\n"
            )
        }
        if (!use_pooled_cells) {
            cat(
                "\nMetadata-only mode:",
                "\nPooled-cell medians are not available.",
                "\nWithin-well cellular correlations",
                "were not calculated.\n"
            )
        }
        cat("\nRidgeline settings:\n")
        cat(
            "Ridge scale:",
            ridge_scale,
            "\n"
        )
        cat(
            "Ridge alpha:",
            ridge_alpha,
            "\n"
        )
        cat(
            "Bandwidth adjustment:",
            ridge_bw_adjust,
            "\n"
        )
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 33. Return all QC results
    # --------------------------------------------------------
    return(list(
        Overall_summary =
            Overall_summary,
        Well_expression =
            Well_expression,
        Exploratory_expression =
            Exploratory_expression,
        Fluorescence_summary =
            Fluorescence_summary,
        Channel_summary =
            Channel_summary,
        Blank_expression =
            Blank_expression,
        Isotype_expression =
            Isotype_expression,
        Antibody_expression =
            Antibody_expression,
        Blank_well_correlations =
            Blank_well_correlations,
        Blank_cell_correlations =
            Blank_cell_correlations,
        Blank_cell_cor_summary =
            Blank_cell_cor_summary,
        Background_correlations =
            Background_correlations,
        Background_associated_channels =
            Background_associated_channels,
        Isotype_adjusted_expression =
            Isotype_adjusted_expression,
        Adjusted_expression_summary =
            Adjusted_expression_summary,
        Group_comparison =
            Group_comparison,
        Reversed_markers =
            Reversed_markers,
        Ridgeline_summary =
            Ridgeline_summary,
        plots = list(
            Exploratory_fluorescence =
                p_exploratory,
            All_channels =
                p_all_channels,
            Isotype_background =
                p_isotype_background,
            Background_correlations =
                p_background_correlations,
            Blank_cell_correlations =
                p_blank_cell_cor,
            Isotype_adjusted_signal =
                p_adjusted_signal,
            Raw_vs_adjusted =
                p_raw_vs_adjusted
        ),
        Settings = list(
            exploratory_channel =
                exploratory_channel,
            channels =
                channels,
            cofactor =
                cofactor,
            expected_groups =
                GROUP_ORDER,
            min_cells =
                min_cells,
            min_isotype_cells =
                min_isotype_cells,
            background_cor_cutoff =
                background_cor_cutoff,
            min_correlation_wells =
                min_correlation_wells,
            min_correlation_cells =
                min_correlation_cells,
            use_pooled_cells =
                use_pooled_cells,
            colours =
                group_colours,
            ridge_scale =
                ridge_scale,
            ridge_alpha =
                ridge_alpha,
            ridge_bw_adjust =
                ridge_bw_adjust,
            ridge_ncol =
                ridge_ncol,
            ridge_show_median =
                ridge_show_median,
            ridge_type_order =
                ridge_type_order
        )
    ))
}

# ============================================================
# QC5: plate-layout quality control
# ============================================================

#' QC5: plate-layout quality control
#'
#' @description Requires dplyr, tidyr, ggplot2 and stringr. Joins QC1--QC4 into well/group and
#'   per-well plate tables. Uses letter-number wells such as A01, preserves their physical
#'   positions and validates unique plate coordinates. Cell and fluorescence scales are shared
#'   across displayed facets; cell-count colors use log1p. Preliminary eligibility inherits QC3
#'   across all expected groups, while adjusted fluorescence masking is group-specific. This is
#'   a descriptive QC view, not final QC6 selection; plate filtering affects this view only. No
#'   files are written and input objects are unchanged.
#' @param Cell_number_QC List from qc_cell_number(), including complete Well_group_counts and
#'   Settings$expected_groups.
#' @param Missing_antibody_QC List from qc_missing_antibodies(), including Antibody_coverage for
#'   all expected antibody wells.
#' @param Isotype_QC List from qc_isotype_availability(), including Antibody_isotype_QC,
#'   Isotype_overview and effective thresholds. Expected groups must match QC1.
#' @param Fluorescence_QC List from qc_fluorescence(), including Well_expression,
#'   Isotype_adjusted_expression and Settings. Expected groups must match QC1.
#' @param plates NULL (default) selects all plates in sorted order; otherwise a nonempty
#'   character vector of existing plate IDs in desired display order.
#' @param show_marker Logical scalar; default TRUE. Include shortened marker names in tile
#'   labels.
#' @param show_values Logical scalar; default TRUE. Include counts or fluorescence values where
#'   applicable. Set both label flags FALSE for unlabeled tiles.
#' @param marker_max_chars Integer scalar at least 4; default 12. Maximum displayed marker-label
#'   width including truncation ellipsis. Original annotations are preserved.
#' @param label_size Positive numeric scalar; default 2.5. ggplot2 tile-label text size.
#' @param tile_linewidth Nonnegative numeric scalar; default 0.5. Tile border linewidth.
#' @param adjusted_only_pass Logical scalar; default TRUE. Mask adjusted fluorescence unless the
#'   antibody/isotype pair passes group-specific cell thresholds and has finite adjusted signal.
#'   FALSE also displays available low-cell pairs.
#' @param heatmap_colours Character vector of at least two colors for sequential heatmaps.
#'   Default eight-color pale blue to purple gradient; saved as cell_qc_palettes$plate_heatmap.
#'   Diverging adjusted-expression colors are separate.
#' @param verbose Logical scalar; default TRUE. Print overall, plate and preliminary-eligibility
#'   summaries.
#' @return A named list containing:
#' \describe{
#' \item{Overall_summary}{One-row counts of displayed plates, groups, well types, missing wells,
#'   preliminary eligible wells and total usable cells.}
#' \item{Plate_summary}{Per-plate/type expected, observed, missing, all-group-pass and
#'   preliminary-eligible counts with cell summaries.}
#' \item{Plate_group_summary}{Per-plate/group/type counts of missing, empty, technically failed,
#'   low-cell and passing wells plus cell summaries.}
#' \item{Eligibility_summary}{Counts by plate, well type and Preliminary_status.}
#' \item{Plate_group_QC}{Complete displayed well/group table with Row/Column coordinates, marker
#'   labels, group QC, exploratory fluorescence (PE_* columns), isotype adjustment and
#'   preliminary eligibility.}
#' \item{Plate_well_QC}{Per-well count summaries, coverage, antibody/control QC,
#'   required-isotype flags and Preliminary_status/eligible.}
#' \item{Problematic_wells}{Nonblank wells failing preliminary eligibility, excluding passing
#'   controls that are not required.}
#' \item{Problematic_groups}{Well/group combinations failing current group-specific cell QC.}
#' \item{Eligible_wells}{Wells preliminarily eligible under QC3, including required passing
#'   isotypes.}
#' \item{plots}{Named ggplot list: Plate_annotation, Plate_cell_counts, Plate_group_QC,
#'   Plate_PE_fluorescence, Plate_adjusted_expression, Plate_coverage and Plate_eligibility.}
#' \item{Settings}{Displayed plates, expected groups, inherited antibody/isotype thresholds,
#'   exploratory channel/cofactor, label flags/size/width, adjusted_only_pass and sequential
#'   heatmap colors.}
#' }
#' @examples
#' \dontrun{
#' Plate_QC <- qc_plate_layout(Cell_QC, Missing_QC, Isotype_QC, Fluorescence_QC)
#' Plate_QC$Problematic_wells
#' print(Plate_QC$plots$Plate_eligibility)
#' }
qc_plate_layout <- function(
    Cell_number_QC,
    Missing_antibody_QC,
    Isotype_QC,
    Fluorescence_QC,
    plates = NULL,
    show_marker = TRUE,
    show_values = TRUE,
    marker_max_chars = 12L,
    label_size = 2.5,
    tile_linewidth = 0.5,
    adjusted_only_pass = TRUE,
    heatmap_colours = c(
        "#F7FCFD",
        "#E0ECF4",
        "#BFD3E6",
        "#9EBCDA",
        "#8C96C6",
        "#8C6BB1",
        "#88419D",
        "#810F7C"
    ),
    verbose = TRUE
) {
    # Resolve package functions locally; callers only need source().
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("stringr", quietly = TRUE)) stop("The stringr package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    stopifnot(
        !is.null(Cell_number_QC$Well_group_counts),
        !is.null(Missing_antibody_QC$Antibody_coverage),
        !is.null(Isotype_QC$Antibody_isotype_QC),
        !is.null(Isotype_QC$Isotype_overview),
        !is.null(Fluorescence_QC$Well_expression),
        !is.null(Fluorescence_QC$Isotype_adjusted_expression),
        length(heatmap_colours) >= 2L,
        marker_max_chars >= 4L,
        label_size > 0
    )
    GROUP_ORDER <-
        Cell_number_QC$Settings$expected_groups$Group
    min_cells <-
        Isotype_QC$Settings$min_cells
    min_isotype_cells <-
        Isotype_QC$Settings$min_isotype_cells
    exploratory_channel <-
        Fluorescence_QC$Settings$exploratory_channel
    cofactor <-
        Fluorescence_QC$Settings$cofactor
    stopifnot(
        setequal(
            GROUP_ORDER,
            Isotype_QC$Settings$expected_groups
        ),
        setequal(
            GROUP_ORDER,
            Fluorescence_QC$Settings$expected_groups
        )
    )
    # --------------------------------------------------------
    # 2. Define QC colours
    # --------------------------------------------------------
    TYPE_COLORS <- c(
        "Antibody" = "#8C96C6",
        "Isotype" = "#69A9A4",
        "Blank" = "#E5E7EB"
    )
    STATUS_COLORS <- c(
        "Pass" = "#83B6A3",
        "Eligible" = "#83B6A3",
        "Missing FCS" = "#D5D8DB",
        "Missing group" = "#E5B479",
        "Read failed" = "#AD5665",
        "Empty" = "#B9C7D9",
        "Technical QC failed" = "#BE7183",
        "Low cell number" = "#D88999",
        "No exact isotype match" = "#B0A0CB",
        "Isotype QC failed" = "#8C7EB5",
        "Invalid control annotation" = "#705E9D",
        "Isotype not required" = "#AFC7CF",
        "Blank control" = "#F0F0F0"
    )
    COVERAGE_COLORS <- c(
        "Complete" = "#83B6A3",
        "Partially missing" = "#E5B479",
        "Completely missing" = "#D5D8DB",
        "Unusable group" = "#D88999",
        "Isotype control" = "#AFC7CF",
        "Blank control" = "#F0F0F0"
    )
    # --------------------------------------------------------
    # 3. Prepare ASCII-safe plot labels
    #
    # Preserve original marker names in QC tables.
    # --------------------------------------------------------
    label_fun <- function(x) {
        if (exists(
            "clean_plot_label",
            mode = "function"
        )) {
            return(clean_plot_label(x))
        }
        x <- enc2utf8(as.character(x))
        # Build Unicode names at runtime for native Windows locales.
        replacements <- setNames(
            c("alpha", "beta", "gamma", "delta", "epsilon", "kappa", "lambda", "mu", "-", "-", "-"),
            vapply(c(0x03B1, 0x03B2, 0x03B3, 0x03B4, 0x03B5, 0x03BA, 0x03BB, 0x03BC, 0x2013, 0x2014, 0x2212),
                   intToUtf8, character(1))
        )
        for (i in seq_along(replacements)) {
            x <- gsub(
                names(replacements)[i],
                unname(replacements[i]),
                x,
                fixed = TRUE
            )
        }
        x
    }
    # --------------------------------------------------------
    # 4. Retrieve complete well/group information from QC1
    #
    # Missing well/group combinations are already present.
    # --------------------------------------------------------
    Plate_group_QC <-
        Cell_number_QC$Well_group_counts %>%
        dplyr::mutate(
            Group = as.character(Group),
            Type = as.character(Type),
            Plate = as.character(Plate),
            Well = as.character(Well)
        )
    stopifnot(
        !anyDuplicated(
            Plate_group_QC[, c("WellID", "Group")]
        ),
        all(
            grepl(
                "^[A-Z][0-9]+$",
                Plate_group_QC$Well
            )
        )
    )
    PLATE_ORDER <- sort(
        unique(Plate_group_QC$Plate)
    )
    if (!is.null(plates)) {
        stopifnot(
            length(plates) > 0L,
            all(plates %in% PLATE_ORDER)
        )
        PLATE_ORDER <- unique(
            as.character(plates)
        )
    }
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::filter(
            Plate %in% PLATE_ORDER,
            Group %in% GROUP_ORDER
        )
    # --------------------------------------------------------
    # 5. Parse physical plate positions
    # --------------------------------------------------------
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::mutate(
            Row = sub(
                "^([A-Z]).*$",
                "\\1",
                Well
            ),
            Column = as.integer(
                sub("^[A-Z]", "", Well)
            ),
            Plate = factor(
                Plate,
                levels = PLATE_ORDER
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    ROW_ORDER <- sort(
        unique(Plate_group_QC$Row)
    )
    COLUMN_ORDER <- seq.int(
        min(Plate_group_QC$Column),
        max(Plate_group_QC$Column)
    )
    # Validate that two different WellIDs cannot occupy
    # the same physical plate position.
    stopifnot(
        !anyDuplicated(
            Plate_group_QC %>%
                dplyr::distinct(
                    WellID,
                    Plate,
                    Row,
                    Column
                ) %>%
                dplyr::select(
                    Plate,
                    Row,
                    Column
                )
        )
    )
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::mutate(
            Row = factor(
                Row,
                levels = rev(ROW_ORDER)
            ),
            Marker_display = label_fun(
                dplyr::coalesce(
                    as.character(Marker),
                    Type
                )
            ),
            Marker_short = stringr::str_trunc(
                Marker_display,
                width = marker_max_chars,
                side = "right",
                ellipsis = "..."
            )
        )
    # --------------------------------------------------------
    # 6. Re-evaluate group-specific cell-number QC
    #
    # Use the current thresholds from QC3.
    # Blank wells require at least one usable cell.
    # --------------------------------------------------------
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::mutate(
            Required_min_cells = dplyr::case_when(
                Type == "Antibody" ~
                    as.numeric(min_cells),
                Type == "Isotype" ~
                    as.numeric(min_isotype_cells),
                TRUE ~ 1
            ),
            Group_QC_status = dplyr::case_when(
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
            Group_QC_pass =
                Group_QC_status == "Pass"
        )
    # --------------------------------------------------------
    # 7. Integrate exploratory-channel fluorescence from QC4
    # --------------------------------------------------------
    PE_expression <-
        Fluorescence_QC$Well_expression %>%
        dplyr::filter(
            Channel == exploratory_channel
        ) %>%
        dplyr::transmute(
            WellID,
            Group = as.character(Group),
            PE_median = Median_expression,
            PE_asinh = Median_asinh,
            PE_cell_IQR = IQR_cell_expression,
            PE_median_method = Median_method
        )
    stopifnot(
        !anyDuplicated(
            PE_expression[, c("WellID", "Group")]
        )
    )
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::mutate(
            Group = as.character(Group)
        ) %>%
        dplyr::left_join(
            PE_expression,
            by = c(
                "WellID",
                "Group"
            )
        )
    # --------------------------------------------------------
    # 8. Integrate isotype-adjusted expression from QC4
    # --------------------------------------------------------
    Adjusted_expression <-
        Fluorescence_QC$Isotype_adjusted_expression %>%
        dplyr::transmute(
            WellID,
            Group = as.character(Group),
            Isotype_WellID,
            Exact_isotype_match,
            Has_usable_isotype,
            Antibody_cells,
            Isotype_cells,
            Isotype_asinh,
            Adjusted_expression,
            Adjusted_asinh,
            Expression_status
        )
    stopifnot(
        !anyDuplicated(
            Adjusted_expression[, c("WellID", "Group")]
        )
    )
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::left_join(
            Adjusted_expression,
            by = c(
                "WellID",
                "Group"
            )
        ) %>%
        dplyr::mutate(
            # Recalculate eligibility using the
            # current QC3 thresholds.
            Pair_group_pass =
                Type == "Antibody" &
                Has_usable_isotype %in% TRUE &
                dplyr::coalesce(
                    Antibody_cells >= min_cells,
                    FALSE
                ) &
                dplyr::coalesce(
                    Isotype_cells >= min_isotype_cells,
                    FALSE
                ) &
                is.finite(Adjusted_asinh),
            Adjusted_asinh_plot = dplyr::case_when(
                Type != "Antibody" ~
                    NA_real_,
                adjusted_only_pass &
                    !Pair_group_pass ~
                    NA_real_,
                TRUE ~
                    Adjusted_asinh
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    # --------------------------------------------------------
    # 9. Summarize across all groups per physical well
    # --------------------------------------------------------
    Plate_well_QC <- Plate_group_QC %>%
        dplyr::group_by(
            WellID,
            Plate,
            Well,
            Row,
            Column,
            Marker,
            Clone,
            Type,
            Marker_display,
            Marker_short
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
                Group_QC_pass
            ),
            N_FCS_total = sum(
                N_FCS
            ),
            N_Cells_total = sum(
                N_Events_usable
            ),
            Min_group_events = min(
                N_Events_usable
            ),
            Max_group_events = max(
                N_Events_usable
            ),
            All_groups_pass = all(
                Group_QC_pass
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
    # 10. Integrate missing-antibody coverage from QC2
    # --------------------------------------------------------
    Antibody_coverage <-
        Missing_antibody_QC$Antibody_coverage %>%
        dplyr::select(
            WellID,
            Coverage_status,
            Missing_groups,
            Unusable_groups,
            Available_groups
        )
    stopifnot(
        !anyDuplicated(Antibody_coverage$WellID)
    )
    Plate_well_QC <- Plate_well_QC %>%
        dplyr::left_join(
            Antibody_coverage,
            by = "WellID"
        ) %>%
        dplyr::mutate(
            Coverage_status = dplyr::case_when(
                Type == "Blank" ~
                    "Blank control",
                Type == "Isotype" ~
                    "Isotype control",
                TRUE ~
                    Coverage_status
            )
        )
    # --------------------------------------------------------
    # 11. Integrate antibody/isotype eligibility from QC3
    # --------------------------------------------------------
    Antibody_eligibility <-
        Isotype_QC$Antibody_isotype_QC %>%
        dplyr::transmute(
            WellID,
            Isotype,
            Infinity_target,
            Infinity_isotype,
            Isotype_WellID,
            Exact_isotype_match,
            Own_QC_status,
            Own_QC_pass,
            Isotype_QC_status,
            Isotype_QC_pass,
            Combined_QC_pass
        )
    stopifnot(
        !anyDuplicated(Antibody_eligibility$WellID)
    )
    # Identify isotype controls required by eligible
    # antibodies across the entire experiment.
    Required_isotypes <-
        Antibody_eligibility %>%
        dplyr::filter(
            Combined_QC_pass
        ) %>%
        dplyr::pull(
            Infinity_isotype
        ) %>%
        unique()
    Isotype_eligibility <-
        Isotype_QC$Isotype_overview %>%
        dplyr::transmute(
            WellID,
            Control_isotype = Isotype,
            Control_target = Infinity_target,
            Control_QC_status,
            Control_QC_pass,
            Valid_reference,
            N_Associated_antibodies,
            N_Antibodies_lost,
            N_Antibodies_retained,
            Required_isotype =
                Control_target %in%
                    Required_isotypes
        )
    stopifnot(
        !anyDuplicated(Isotype_eligibility$WellID)
    )
    Plate_well_QC <- Plate_well_QC %>%
        dplyr::left_join(
            Antibody_eligibility,
            by = "WellID"
        ) %>%
        dplyr::left_join(
            Isotype_eligibility,
            by = "WellID"
        )
    # Check consistency between QC1-QC3.
    stopifnot(
        !anyNA(
            Plate_well_QC$Own_QC_pass[
                Plate_well_QC$Type == "Antibody"
            ]
        ),
        !anyNA(
            Plate_well_QC$Control_QC_pass[
                Plate_well_QC$Type == "Isotype"
            ]
        ),
        !anyNA(
            Plate_well_QC$Coverage_status
        ),
        all(
            Plate_well_QC$All_groups_pass[
                Plate_well_QC$Type == "Antibody"
            ] ==
            Plate_well_QC$Own_QC_pass[
                Plate_well_QC$Type == "Antibody"
            ]
        )
    )
    # --------------------------------------------------------
    # 12. Preliminary InfinityFlow eligibility
    #
    # This is not final antibody selection.
    # Final selection will be performed in QC6.
    # --------------------------------------------------------
    Plate_well_QC <- Plate_well_QC %>%
        dplyr::mutate(
            Preliminary_status = dplyr::case_when(
                Type == "Blank" ~
                    "Blank control",
                Type == "Antibody" &
                    !(Own_QC_pass %in% TRUE) ~
                    Own_QC_status,
                Type == "Antibody" &
                    !(Exact_isotype_match %in% TRUE) ~
                    "No exact isotype match",
                Type == "Antibody" &
                    !(Isotype_QC_pass %in% TRUE) ~
                    "Isotype QC failed",
                Type == "Antibody" &
                    Combined_QC_pass %in% TRUE ~
                    "Eligible",
                Type == "Isotype" &
                    !(Control_QC_pass %in% TRUE) ~
                    Control_QC_status,
                Type == "Isotype" &
                    !(Required_isotype %in% TRUE) ~
                    "Isotype not required",
                Type == "Isotype" &
                    Control_QC_pass %in% TRUE &
                    Required_isotype %in% TRUE ~
                    "Eligible",
                TRUE ~
                    NA_character_
            ),
            Preliminary_eligible =
                Preliminary_status %in% "Eligible"
        ) %>%
        dplyr::arrange(
            Plate,
            Column,
            Row
        )
    stopifnot(
        !anyNA(Plate_well_QC$Preliminary_status)
    )
    # --------------------------------------------------------
    # 13. Add preliminary eligibility to the group-level table
    # --------------------------------------------------------
    Plate_group_QC <- Plate_group_QC %>%
        dplyr::left_join(
            Plate_well_QC %>%
                dplyr::select(
                    WellID,
                    Coverage_status,
                    Preliminary_status,
                    Preliminary_eligible
                ),
            by = "WellID"
        )
    # --------------------------------------------------------
    # 14. Plate-level summary tables
    # --------------------------------------------------------
    Plate_summary <- Plate_well_QC %>%
        dplyr::group_by(
            Plate,
            Type
        ) %>%
        dplyr::summarise(
            N_Expected_wells = dplyr::n(),
            N_Wells_with_FCS = sum(
                N_FCS_total > 0
            ),
            N_Missing_wells = sum(
                N_FCS_total == 0
            ),
            N_All_groups_pass = sum(
                All_groups_pass
            ),
            N_Preliminary_eligible = sum(
                Preliminary_eligible
            ),
            Total_cells = sum(
                N_Cells_total
            ),
            Median_min_group_cells = median(
                Min_group_events
            ),
            .groups = "drop"
        )
    Plate_group_summary <- Plate_group_QC %>%
        dplyr::group_by(
            Plate,
            Group,
            Type
        ) %>%
        dplyr::summarise(
            N_Expected_wells = dplyr::n(),
            N_Wells_with_FCS = sum(
                N_FCS > 0
            ),
            N_Missing = sum(
                Group_QC_status == "Missing FCS"
            ),
            N_Empty = sum(
                Group_QC_status == "Empty"
            ),
            N_Technical_failed = sum(
                Group_QC_status %in% c(
                    "Read failed",
                    "Technical QC failed"
                )
            ),
            N_Low_cells = sum(
                Group_QC_status == "Low cell number"
            ),
            N_Pass = sum(
                Group_QC_pass
            ),
            Total_cells = sum(
                N_Events_usable
            ),
            Median_cells = median(
                N_Events_usable
            ),
            .groups = "drop"
        )
    Eligibility_summary <- Plate_well_QC %>%
        dplyr::count(
            Plate,
            Type,
            Preliminary_status,
            name = "N_Wells"
        )
    # ========================================================
    # Reusable internal plate-plotting functions
    # ========================================================
    # --------------------------------------------------------
    # 15. Common plate plotting theme
    # --------------------------------------------------------
    theme_plate <- function(base_size = 10) {
        theme_cell(base_size = base_size) +
            ggplot2::theme(
                plot.title = ggplot2::element_text(
                    face = "bold",
                    hjust = 0.5,
                    size = base_size + 2
                ),
                plot.subtitle = ggplot2::element_text(
                    hjust = 0.5,
                    size = base_size
                ),
                axis.line = ggplot2::element_blank(),
                axis.ticks = ggplot2::element_blank(),
                axis.text = ggplot2::element_text(
                    face = "bold",
                    colour = "#333333",
                    size = base_size
                ),
                axis.title = ggplot2::element_blank(),
                strip.background = ggplot2::element_blank(),
                strip.text = ggplot2::element_text(
                    face = "bold",
                    size = base_size + 1
                ),
                panel.spacing = grid::unit(
                    0.8,
                    "lines"
                ),
                legend.position = "bottom",
                legend.title = ggplot2::element_text(
                    size = base_size
                ),
                legend.text = ggplot2::element_text(
                    size = base_size - 1
                )
            )
    }
    # --------------------------------------------------------
    # 16. Common plate coordinates and facets
    # --------------------------------------------------------
    format_plate <- function(
        p,
        by_group = TRUE
    ) {
        p <- p +
            ggplot2::scale_x_continuous(
                breaks = COLUMN_ORDER,
                position = "top",
                limits = c(
                    min(COLUMN_ORDER) - 0.5,
                    max(COLUMN_ORDER) + 0.5
                ),
                expand = ggplot2::expansion(
                    mult = 0
                )
            ) +
            ggplot2::scale_y_discrete(
                limits = rev(ROW_ORDER),
                drop = FALSE,
                expand = ggplot2::expansion(
                    add = 0.5
                )
            ) +
            ggplot2::coord_fixed(
                ratio = 1
            ) +
            theme_plate()
        if (by_group) {
            p <- p +
                ggplot2::facet_grid(
                    rows = ggplot2::vars(Plate),
                    cols = ggplot2::vars(Group),
                    drop = FALSE
                )
        } else {
            p <- p +
                ggplot2::facet_wrap(
                    ggplot2::vars(Plate),
                    ncol = 1L,
                    drop = FALSE
                )
        }
        p
    }
    # --------------------------------------------------------
    # 17. Helper for tile-label construction
    # --------------------------------------------------------
    make_tile_label <- function(
        marker,
        value = NULL
    ) {
        marker <- as.character(marker)
        if (is.null(value)) {
            value <- rep(
                "",
                length(marker)
            )
        }
        value <- as.character(value)
        if (show_marker && show_values) {
            return(
                ifelse(
                    nzchar(value),
                    paste0(
                        marker,
                        "\n",
                        value
                    ),
                    marker
                )
            )
        }
        if (show_marker) {
            return(marker)
        }
        if (show_values) {
            return(value)
        }
        rep(
            "",
            length(marker)
        )
    }
    # --------------------------------------------------------
    # 18. Helper for categorical plate maps
    # --------------------------------------------------------
    plot_plate_discrete <- function(
        data,
        fill_column,
        fill_colours,
        plot_title,
        subtitle = NULL,
        legend_title = NULL,
        by_group = TRUE,
        value_column = NULL
    ) {
        stopifnot(
            fill_column %in% colnames(data)
        )
        plot_df <- data %>%
            dplyr::mutate(
                Plot_status = as.character(
                    .data[[fill_column]]
                )
            )
        unknown_status <- setdiff(
            unique(
                na.omit(plot_df$Plot_status)
            ),
            names(fill_colours)
        )
        if (length(unknown_status)) {
            stop(
                "Unknown plate QC statuses: ",
                paste(
                    unknown_status,
                    collapse = ", "
                )
            )
        }
        plot_df <- plot_df %>%
            dplyr::mutate(
                Plot_status = factor(
                    Plot_status,
                    levels = names(fill_colours)
                ),
                Plot_label = make_tile_label(
                    Marker_short,
                    if (is.null(value_column)) {
                        NULL
                    } else {
                        .data[[value_column]]
                    }
                ),
                Label_colour = dplyr::if_else(
                    as.character(Plot_status) %in%
                        c(
                            "Read failed",
                            "Technical QC failed",
                            "Invalid control annotation"
                        ),
                    "white",
                    "#252525"
                )
            )
        p <- ggplot2::ggplot(
            plot_df,
            ggplot2::aes(
                x = Column,
                y = Row,
                fill = Plot_status
            )
        ) +
            ggplot2::geom_tile(
                width = 0.97,
                height = 0.97,
                colour = "white",
                linewidth = tile_linewidth
            ) +
            ggplot2::geom_text(
                ggplot2::aes(
                    label = Plot_label,
                    colour = Label_colour
                ),
                size = label_size,
                lineheight = 0.9,
                show.legend = FALSE
            ) +
            ggplot2::scale_colour_identity() +
            ggplot2::scale_fill_manual(
                values = fill_colours,
                na.value = "#D5D8DB",
                drop = TRUE,
                name = legend_title
            ) +
            ggplot2::guides(
                fill = ggplot2::guide_legend(
                    nrow = 2,
                    byrow = TRUE
                )
            ) +
            ggplot2::labs(
                title = plot_title,
                subtitle = subtitle,
                x = NULL,
                y = NULL
            )
        format_plate(
            p,
            by_group = by_group
        )
    }
    # --------------------------------------------------------
    # 19. Helper for continuous plate maps
    # --------------------------------------------------------
    plot_plate_continuous <- function(
        data,
        value_column,
        plot_title,
        subtitle = NULL,
        legend_title = NULL,
        by_group = TRUE,
        transform = "identity",
        diverging = FALSE,
        digits = 2L,
        antibody_only = FALSE
    ) {
        stopifnot(
            value_column %in% colnames(data)
        )
        plot_df <- data %>%
            dplyr::mutate(
                Plot_value = as.numeric(
                    .data[[value_column]]
                ),
                Plot_value = dplyr::if_else(
                    is.finite(Plot_value),
                    Plot_value,
                    NA_real_
                )
            )
        finite_values <- plot_df$Plot_value[
            is.finite(plot_df$Plot_value)
        ]
        # Determine shared colour limits across all
        # displayed plates and groups.
        if (!length(finite_values)) {
            fill_limits <- if (diverging) {
                c(-1, 1)
            } else {
                c(0, 1)
            }
        } else if (diverging) {
            max_abs <- max(
                abs(finite_values)
            )
            if (max_abs == 0) {
                max_abs <- 1
            }
            fill_limits <- c(
                -max_abs,
                max_abs
            )
        } else {
            fill_limits <- range(
                finite_values
            )
            if (transform == "log1p") {
                stopifnot(
                    all(finite_values >= 0)
                )
                fill_limits[1] <- 0
            }
            if (diff(fill_limits) == 0) {
                fill_limits[2] <-
                    fill_limits[1] + 1
            }
        }
        # Format tile values.
        plot_df <- plot_df %>%
            dplyr::mutate(
                Value_label = ifelse(
                    is.finite(Plot_value),
                    formatC(
                        Plot_value,
                        format = "f",
                        digits = digits
                    ),
                    "NA"
                ),
                Value_label = if (
                    antibody_only
                ) {
                    dplyr::if_else(
                        Type == "Antibody",
                        Value_label,
                        ""
                    )
                } else {
                    Value_label
                },
                Plot_label = make_tile_label(
                    Marker_short,
                    Value_label
                )
            )
        # Adjust text colour for dark heatmap tiles.
        if (transform == "log1p") {
            scaled_value <- (
                log1p(plot_df$Plot_value) -
                    log1p(fill_limits[1])
            ) / diff(log1p(fill_limits))
        } else {
            scaled_value <- (
                plot_df$Plot_value -
                    fill_limits[1]
            ) / diff(fill_limits)
        }
        plot_df$Label_colour <- if (diverging) {
            rep(
                "#252525",
                nrow(plot_df)
            )
        } else {
            ifelse(
                is.finite(scaled_value) &
                    scaled_value > 0.72,
                "white",
                "#252525"
            )
        }
        p <- ggplot2::ggplot(
            plot_df,
            ggplot2::aes(
                x = Column,
                y = Row,
                fill = Plot_value
            )
        ) +
            ggplot2::geom_tile(
                width = 0.97,
                height = 0.97,
                colour = "white",
                linewidth = tile_linewidth
            ) +
            ggplot2::geom_text(
                ggplot2::aes(
                    label = Plot_label,
                    colour = Label_colour
                ),
                size = label_size,
                lineheight = 0.9,
                show.legend = FALSE
            ) +
            ggplot2::scale_colour_identity() +
            ggplot2::labs(
                title = plot_title,
                subtitle = subtitle,
                x = NULL,
                y = NULL
            )
        # Use a diverging palette for signed expression
        # differences and a sequential palette otherwise.
        if (diverging) {
            p <- p +
                ggplot2::scale_fill_gradient2(
                    low = "#69A9A4",
                    mid = "#FFFFFF",
                    high = "#D87A91",
                    midpoint = 0,
                    limits = fill_limits,
                    na.value = "#D5D8DB",
                    name = legend_title
                )
        } else {
            p <- p +
                ggplot2::scale_fill_gradientn(
                    colours = heatmap_colours,
                    limits = fill_limits,
                    trans = transform,
                    na.value = "#D5D8DB",
                    name = legend_title
                )
        }
        p <- p +
            ggplot2::guides(
                fill = ggplot2::guide_colourbar(
                    barwidth = grid::unit(
                        5,
                        "cm"
                    ),
                    barheight = grid::unit(
                        0.35,
                        "cm"
                    )
                )
            )
        format_plate(
            p,
            by_group = by_group
        )
    }
    # ========================================================
    # Generate individual QC5 plate maps
    # ========================================================
    # --------------------------------------------------------
    # 20. Plot 1: original plate annotation
    # --------------------------------------------------------
    p_plate_annotation <- plot_plate_discrete(
        data = Plate_well_QC,
        fill_column = "Type",
        fill_colours = TYPE_COLORS,
        plot_title = "LEGENDScreen plate annotation",
        legend_title = "Well type",
        by_group = FALSE
    )
    # --------------------------------------------------------
    # 21. Plot 2: cell numbers per plate and group
    #
    # Log1p colour scaling retains zero-cell wells.
    # Numerical labels remain untransformed cell counts.
    # --------------------------------------------------------
    p_plate_cell_counts <- plot_plate_continuous(
        data = Plate_group_QC,
        value_column = "N_Events_usable",
        plot_title = "Cell numbers across plates",
        subtitle = "Shared log1p colour scale; labels show cell counts",
        legend_title = "Usable cells",
        by_group = TRUE,
        transform = "log1p",
        diverging = FALSE,
        digits = 0L
    )
    # --------------------------------------------------------
    # 22. Plot 3: group-specific cell-number QC
    # --------------------------------------------------------
    p_plate_group_QC <- plot_plate_discrete(
        data = Plate_group_QC,
        fill_column = "Group_QC_status",
        fill_colours = STATUS_COLORS,
        plot_title = "Group-specific plate QC",
        subtitle = paste0(
            "Antibody cutoff = ",
            min_cells,
            "; isotype cutoff = ",
            min_isotype_cells,
            " cells per group"
        ),
        legend_title = "QC status",
        by_group = TRUE,
        value_column = "N_Events_usable"
    )
    # --------------------------------------------------------
    # 23. Plot 4: exploratory PE fluorescence
    #
    # Shared fluorescence colour scale across groups.
    # --------------------------------------------------------
    p_plate_PE_fluorescence <- plot_plate_continuous(
        data = Plate_group_QC,
        value_column = "PE_asinh",
        plot_title = paste0(
            exploratory_channel,
            " fluorescence across plates"
        ),
        subtitle = paste0(
            "Median fluorescence; arcsinh cofactor = ",
            cofactor,
            "; grey = unavailable"
        ),
        legend_title = "Median PE (arcsinh)",
        by_group = TRUE,
        transform = "identity",
        diverging = FALSE,
        digits = 2L
    )
    # --------------------------------------------------------
    # 24. Plot 5: isotype-adjusted antibody expression
    #
    # Negative = below matched isotype
    # Zero     = similar to matched isotype
    # Positive = above matched isotype
    # --------------------------------------------------------
    p_plate_adjusted_expression <- plot_plate_continuous(
        data = Plate_group_QC,
        value_column = "Adjusted_asinh_plot",
        plot_title = "Isotype-adjusted antibody expression",
        subtitle = if (adjusted_only_pass) {
            paste0(
                "Only antibody/isotype pairs passing ",
                "group-specific cell-number QC; ",
                "grey = unavailable or not evaluated"
            )
        } else {
            paste0(
                "All available exact matched pairs; ",
                "including low-cell-number wells"
            )
        },
        legend_title = "Antibody - isotype",
        by_group = TRUE,
        transform = "identity",
        diverging = TRUE,
        digits = 2L,
        antibody_only = TRUE
    )
    # --------------------------------------------------------
    # 25. Plot 6: missing-antibody coverage
    # --------------------------------------------------------
    p_plate_coverage <- plot_plate_discrete(
        data = Plate_well_QC,
        fill_column = "Coverage_status",
        fill_colours = COVERAGE_COLORS,
        plot_title = "Antibody coverage across plates",
        subtitle = "Availability across all expected biological groups",
        legend_title = "Coverage status",
        by_group = FALSE
    )
    # --------------------------------------------------------
    # 26. Plot 7: preliminary InfinityFlow eligibility
    # --------------------------------------------------------
    p_plate_eligibility <- plot_plate_discrete(
        data = Plate_well_QC,
        fill_column = "Preliminary_status",
        fill_colours = STATUS_COLORS,
        plot_title = "Preliminary InfinityFlow eligibility",
        subtitle = paste0(
            "Antibody cutoff = ",
            min_cells,
            "; isotype cutoff = ",
            min_isotype_cells
        ),
        legend_title = "Eligibility status",
        by_group = FALSE,
        value_column = "Min_group_events"
    )
    # --------------------------------------------------------
    # 27. Overall summary
    # --------------------------------------------------------
    Overall_summary <- tibble::tibble(
        N_Plates = length(PLATE_ORDER),
        N_Groups = length(GROUP_ORDER),
        N_Expected_wells =
            nrow(Plate_well_QC),
        N_Antibody_wells =
            sum(Plate_well_QC$Type == "Antibody"),
        N_Isotype_wells =
            sum(Plate_well_QC$Type == "Isotype"),
        N_Blank_wells =
            sum(Plate_well_QC$Type == "Blank"),
        N_Missing_wells =
            sum(Plate_well_QC$N_FCS_total == 0),
        N_Antibodies_eligible = sum(
            Plate_well_QC$Type == "Antibody" &
            Plate_well_QC$Preliminary_eligible
        ),
        N_Isotypes_eligible = sum(
            Plate_well_QC$Type == "Isotype" &
            Plate_well_QC$Preliminary_eligible
        ),
        N_Total_eligible = sum(
            Plate_well_QC$Preliminary_eligible
        ),
        N_Total_usable_cells = sum(
            Plate_group_QC$N_Events_usable
        )
    )
    # --------------------------------------------------------
    # 28. Extract problematic wells for further inspection
    # --------------------------------------------------------
    Problematic_wells <- Plate_well_QC %>%
        dplyr::filter(
            Type != "Blank",
            !Preliminary_eligible,
            Preliminary_status !=
                "Isotype not required"
        )
    Problematic_groups <- Plate_group_QC %>%
        dplyr::filter(
            !Group_QC_pass
        )
    Eligible_wells <- Plate_well_QC %>%
        dplyr::filter(
            Preliminary_eligible
        )
    # --------------------------------------------------------
    # 29. Print QC summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC5: Plate-layout QC\n")
        cat("========================================\n")
        cat(
            "Plates:",
            paste(
                PLATE_ORDER,
                collapse = ", "
            ),
            "\n"
        )
        cat(
            "Biological groups:",
            paste(
                GROUP_ORDER,
                collapse = ", "
            ),
            "\n"
        )
        cat(
            "Antibody cutoff:",
            min_cells,
            "\n"
        )
        cat(
            "Isotype cutoff:",
            min_isotype_cells,
            "\n"
        )
        cat("\nOverall summary:\n")
        print(
            t(
                as.data.frame(Overall_summary)
            ),
            quote = FALSE
        )
        cat("\nPlate summary:\n")
        print(
            as.data.frame(Plate_summary),
            row.names = FALSE
        )
        cat("\nPreliminary eligibility:\n")
        print(
            Plate_well_QC %>%
                dplyr::count(
                    Type,
                    Preliminary_status,
                    name = "N_Wells"
                ) %>%
                as.data.frame(),
            row.names = FALSE
        )
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 30. Return all QC5 outputs
    # --------------------------------------------------------
    return(list(
        Overall_summary =
            Overall_summary,
        Plate_summary =
            Plate_summary,
        Plate_group_summary =
            Plate_group_summary,
        Eligibility_summary =
            Eligibility_summary,
        Plate_group_QC =
            Plate_group_QC,
        Plate_well_QC =
            Plate_well_QC,
        Problematic_wells =
            Problematic_wells,
        Problematic_groups =
            Problematic_groups,
        Eligible_wells =
            Eligible_wells,
        plots = list(
            Plate_annotation =
                p_plate_annotation,
            Plate_cell_counts =
                p_plate_cell_counts,
            Plate_group_QC =
                p_plate_group_QC,
            Plate_PE_fluorescence =
                p_plate_PE_fluorescence,
            Plate_adjusted_expression =
                p_plate_adjusted_expression,
            Plate_coverage =
                p_plate_coverage,
            Plate_eligibility =
                p_plate_eligibility
        ),
        Settings = list(
            plates = PLATE_ORDER,
            expected_groups = GROUP_ORDER,
            min_cells = min_cells,
            min_isotype_cells = min_isotype_cells,
            exploratory_channel =
                exploratory_channel,
            cofactor = cofactor,
            show_marker = show_marker,
            show_values = show_values,
            marker_max_chars =
                marker_max_chars,
            label_size = label_size,
            adjusted_only_pass =
                adjusted_only_pass,
            heatmap_colours =
                heatmap_colours
        )
    ))
}


# ============================================================
# QC6: final antibody selection and merge preparation
# ============================================================

#' QC6: final antibody selection and merge preparation
#'
#' @description Requires dplyr, tidyr, purrr, ggplot2 and stringr. Re-evaluates antibody/control
#'   counts under current thresholds and manual exclusions. Antibodies require an exact valid
#'   control and passing counts in every group; retain only the passing isotypes required by
#'   selected antibodies. Blank wells are excluded. Duplicate markers and different clones
#'   remain separate physical targets. Uses technically usable original exports and validates
#'   selected event totals against QC1. Sensitivity analysis varies both thresholds while
#'   keeping manual exclusions and the effective total-cell minimum fixed. Empty selection
#'   returns empty preparation tables with a warning. Outputs plan future merged filenames; this
#'   function does not merge, write FCS files, split cells or run InfinityFlow. No input objects
#'   are modified.
#' @details With use_marker_names = TRUE, names are transliterated to ASCII,
#'   whitespace is collapsed, punctuation becomes underscores and leading digits
#'   receive a Marker_ prefix. Isotype species prefixes become m (Mouse), r (Rat),
#'   AH (Armenian Hamster) or SH (Syrian Hamster). Renaming covers all annotated
#'   wells before selection; excluding a duplicate does not remove its suffix from
#'   another well. Original antibody/control row mappings are preserved and checked.
#'   Selected-file metadata refreshes descriptive well annotations from the current
#'   Well_annotation. Named selected-file metadata and manifests use the same targets as the final
#'   Infinity_annotation. Well_annotation_named is an audit table; keep using the
#'   original Well_annotation with upstream QC objects unless all are rebuilt.
#' @param Cell_number_QC List from qc_cell_number(), with complete Well_group_counts, File_QC
#'   (File_usable, FileID, WellID, Group and N_Events), and Settings. All wells/groups must
#'   agree with Well_annotation.
#' @param Isotype_QC List from qc_isotype_availability(), including Antibody_isotype_QC,
#'   Isotype_overview and Settings. Exact antibody/control mapping must agree with current
#'   Well_annotation.
#' @param Well_annotation Data.frame containing unique nonmissing WellID, Infinity_target and
#'   Filename plus Plate, Well, Marker, Clone, Type, Isotype, Isotype_WellID and
#'   Infinity_isotype. Filenames must be unique basename-only .fcs names for planned merged
#'   files.
#' @param Fluorescence_QC NULL (default), or the list from qc_fluorescence() with matching
#'   expected groups. Adds fluorescence completeness, above/below-isotype and optional two-group
#'   direction flags; these are descriptive and do not change selection.
#' @param min_cells NULL (default) inherits QC3; otherwise a positive integer scalar giving
#'   minimum usable antibody events in every expected group.
#' @param min_isotype_cells NULL (default) inherits QC3; otherwise a positive integer scalar
#'   giving minimum usable control events in every expected group.
#' @param min_total_cells Nonnegative integer scalar; default 0. Requested minimum total usable
#'   events per nonblank well across groups. Effective minimum is max(2, min_total_cells),
#'   including isotype controls, to retain at least two events for later splitting; this
#'   function does not perform a split.
#' @param cell_cutoffs Nonempty numeric vector of positive integer antibody thresholds for
#'   sensitivity analysis; default c(10, 20, 30, 40, 50, 75, 100, 150, 200). The configured
#'   min_cells is included.
#' @param isotype_cutoffs Nonempty numeric vector of positive integer isotype thresholds;
#'   default c(10, 20, 30, 40, 50, 75, 100, 150, 200). The configured min_isotype_cells is
#'   included.
#' @param exclude_well_ids NULL (default), or character vector of physical WellIDs to exclude.
#'   Unknown IDs cause an error. Excluding an isotype control also removes antibodies depending
#'   on it.
#' @param use_marker_names Logical scalar; default TRUE. Replace physical target IDs with
#'   cleaned biological marker names and standardized isotype names. Preserve original IDs in
#'   *_original columns. FALSE retains the input Infinity target/isotype IDs.
#' @param append_clone_to_duplicates Logical scalar; default TRUE. For duplicate cleaned
#'   antibody markers (case-insensitive across the full annotation), append cleaned Clone when
#'   available, otherwise WellID. FALSE uses WellID for duplicates. Remaining name collisions
#'   receive well and, if necessary, numeric suffixes. Used only with use_marker_names = TRUE.
#' @param show_marker Logical scalar; default TRUE. Show shortened marker names (renamed targets
#'   for isotype controls) on the final plate map.
#' @param show_values Logical scalar; default TRUE. Show minimum group counts on the final plate
#'   map. Both label flags FALSE produces unlabeled tiles.
#' @param marker_max_chars Integer scalar at least 4; default 12. Maximum final-plate
#'   marker-label width including truncation ellipsis.
#' @param label_size Positive numeric scalar; default 2.5. Text size on the final plate map.
#' @param heatmap_colours Character vector of colors for the joint-cutoff heatmap. Default
#'   eight-color pale blue to purple gradient, also saved as cell_qc_palettes$plate_heatmap.
#' @param verbose Logical scalar; default TRUE. Print selection counts, exclusions, required
#'   controls, group cell totals and annotation preview.
#' @return A named list containing:
#' \describe{
#' \item{Selection_summary}{One-row thresholds, selected/excluded antibody and marker counts,
#'   required isotypes, planned merged files, selected original files/events and retention
#'   percentage.}
#' \item{Well_selection_QC}{All expected wells with manual exclusions, own/control QC, exact
#'   matches, selected flags, Selection_status and optional descriptive fluorescence fields.}
#' \item{Exclusion_summary}{Excluded antibody counts by selection reason.}
#' \item{Outcome_summary}{Antibody outcome counts in plotting order.}
#' \item{Plate_summary}{Per-plate/type expected, own-QC-pass, selected/excluded and
#'   selected-event totals.}
#' \item{Group_summary}{Selected original-file/well/event counts by biological group and
#'   selected well type.}
#' \item{Cutoff_summary}{Antibody-threshold sensitivity with the isotype threshold fixed.}
#' \item{Isotype_cutoff_summary}{Isotype-threshold sensitivity with the antibody threshold
#'   fixed.}
#' \item{Joint_cutoff_summary}{All antibody/isotype threshold combinations with
#'   expected/pass/selected/lost counts, required controls, planned files, events and
#'   retention.}
#' \item{Selected_antibodies}{Selected antibody well rows, ordered by plate and well.}
#' \item{Selected_isotypes}{Required selected isotype control rows, ordered by plate and well.}
#' \item{Excluded_antibodies}{Unselected antibodies with reasons.}
#' \item{Excluded_isotypes}{Unselected controls, including passing but unneeded controls.}
#' \item{Antibodies_lost_due_to_isotype}{Own-QC-pass antibodies excluded because exact control
#'   requirements fail.}
#' \item{Isotype_selection}{Per-control selection status and counts of associated, cell-pass,
#'   lost and selected antibodies.}
#' \item{Isotype_impact}{Per-exact-control antibody association and retention counts.}
#' \item{Marker_selection}{Coverage by normalized biological marker name, with selected clones,
#'   targets and wells; does not deduplicate selected physical wells.}
#' \item{Marker_summary}{Counts of fully retained, partially retained and unretained markers.}
#' \item{Selected_markers}{Biological marker summaries with at least one selected antibody.}
#' \item{Excluded_markers}{Biological marker summaries with no selected antibody.}
#' \item{Well_annotation_named}{All input annotation rows with biological names,
#'   duplicate flags, original IDs and the final target/control IDs.}
#' \item{Target_name_mapping}{Per-well audit table linking original IDs, marker/clone
#'   and biological names to final Infinity_target and Infinity_isotype values.}
#' \item{Selection_steps}{Three-row counts for expected antibodies, antibody well QC
#'   and antibody plus isotype QC, used by the selection-steps plot.}
#' \item{Selected_well_annotation}{Selected antibody and required-control rows with planned
#'   merged filenames and target mappings.}
#' \item{FCS_metadata_selected}{Technically usable original file rows for selected wells with
#'   Merged_filename and preserved FileID.}
#' \item{Infinity_annotation}{Two-column data.frame (Infinity_target, Infinity_isotype), with
#'   planned merged .fcs filenames as row names. Includes required self-referencing isotypes;
#'   every isotype target is present among selected targets.}
#' \item{targets}{Character vector of selected Infinity targets named by planned merged
#'   filenames, in Infinity_annotation row order.}
#' \item{isotypes}{Character vector of matched/control isotype target IDs with the same
#'   filenames and order as targets.}
#' \item{Merge_manifest}{Selected original-file identifiers, available paths/annotations,
#'   groups, event counts and destination Merged_filename. This describes intended merges only.}
#' \item{Merged_file_summary}{Per-planned-file original-file count, biological group count,
#'   event total, marker/control annotations and minimum group count.}
#' \item{Event_count_validation}{Selected well/group QC1 usable counts compared with counts
#'   summed from selected original files; Counts_match is validated TRUE.}
#' \item{plots}{Named ggplot list: Antibody_cutoff, Isotype_cutoff, Joint_cutoff,
#'   Antibody_outcomes, Selection_steps, Marker_selection and Final_plate_selection.}
#' \item{Settings}{Expected groups/group columns, effective antibody/isotype thresholds,
#'   requested/effective total-cell minima, cutoff vectors, exclusions, heatmap colors,
#'   biological-name/duplicate handling and final-plate label options.}
#' }
#' @examples
#' \dontrun{
#' Selection_QC <- qc_antibody_selection(Cell_QC, Isotype_QC, Well_annotation, Fluorescence_QC = Fluorescence_QC)
#' Selection_QC$Selection_summary
#' Selection_QC$Infinity_annotation
#' Selection_QC$Merge_manifest
#' }
qc_antibody_selection <- function(
    Cell_number_QC,
    Isotype_QC,
    Well_annotation,
    Fluorescence_QC = NULL,
    # Selection thresholds
    min_cells = NULL,
    min_isotype_cells = NULL,
    min_total_cells = 0L,
    # Cutoff sensitivity
    cell_cutoffs = c(10, 20, 30, 40, 50, 75, 100, 150, 200),
    isotype_cutoffs = c(10, 20, 30, 40, 50, 75, 100, 150, 200),
    # Optional manual exclusion
    exclude_well_ids = NULL,
    # Biological annotation
    use_marker_names = TRUE,
    append_clone_to_duplicates = TRUE,
    # Visualization
    show_marker = TRUE,
    show_values = TRUE,
    marker_max_chars = 12L,
    label_size = 2.5,
    heatmap_colours = c(
        "#F7FCFD",
        "#E0ECF4",
        "#BFD3E6",
        "#9EBCDA",
        "#8C96C6",
        "#8C6BB1",
        "#88419D",
        "#810F7C"
    ),
    verbose = TRUE
) {
    # Local namespaces keep source() sufficient for callers.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("purrr", quietly = TRUE)) stop("The purrr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("stringr", quietly = TRUE)) stop("The stringr package is required.")
    `%>%` <- dplyr::`%>%`

    # ========================================================
    # 1. Validate inputs
    # ========================================================
    stopifnot(
        !is.null(Cell_number_QC$File_QC),
        !is.null(Cell_number_QC$Well_group_counts),
        !is.null(Cell_number_QC$Settings),
        !is.null(Isotype_QC$Antibody_isotype_QC),
        !is.null(Isotype_QC$Isotype_overview),
        !is.null(Isotype_QC$Settings),
        length(heatmap_colours) >= 2L,
        marker_max_chars >= 4L,
        label_size > 0
    )
    required_cols <- c(
        "WellID",
        "Plate",
        "Well",
        "Marker",
        "Clone",
        "Type",
        "Isotype",
        "Isotype_WellID",
        "Infinity_target",
        "Infinity_isotype",
        "Filename"
    )
    missing_cols <- setdiff(
        required_cols,
        colnames(Well_annotation)
    )
    if (length(missing_cols)) {
        stop(
            "Missing Well_annotation columns: ",
            paste(missing_cols, collapse = ", ")
        )
    }
    anno <- tibble::as_tibble(Well_annotation) %>%
        dplyr::mutate(
            dplyr::across(
                dplyr::all_of(required_cols),
                as.character
            )
        )
    stopifnot(
        nrow(anno) > 0L,
        !anyNA(anno$WellID),
        !anyDuplicated(anno$WellID),
        !anyNA(anno$Infinity_target),
        !anyDuplicated(anno$Infinity_target),
        !anyNA(anno$Filename),
        !anyDuplicated(anno$Filename),
        all(nzchar(anno$WellID)),
        all(nzchar(anno$Infinity_target)),
        all(anno$Filename == basename(anno$Filename)),
        all(grepl("\\.fcs$", anno$Filename, ignore.case = TRUE)),
        all(anno$Type %in% c("Antibody", "Isotype", "Blank"))
    )
    # ========================================================
    # 2. Inherit biological groups and QC thresholds
    # ========================================================
    GROUP_ORDER <- as.character(
        Cell_number_QC$Settings$expected_groups$Group
    )
    group_cols <- Cell_number_QC$Settings$group_cols
    stopifnot(
        length(GROUP_ORDER) > 0L,
        !anyNA(GROUP_ORDER),
        !anyDuplicated(GROUP_ORDER),
        setequal(
            GROUP_ORDER,
            Isotype_QC$Settings$expected_groups
        )
    )
    if (is.null(min_cells)) {
        min_cells <- Isotype_QC$Settings$min_cells
    }
    if (is.null(min_isotype_cells)) {
        min_isotype_cells <-
            Isotype_QC$Settings$min_isotype_cells
    }
    valid_counts <- function(x, minimum = 1L) {
        is.numeric(x) &&
            length(x) > 0L &&
            all(is.finite(x)) &&
            all(x >= minimum) &&
            all(x == floor(x))
    }
    stopifnot(
        length(min_cells) == 1L,
        length(min_isotype_cells) == 1L,
        length(min_total_cells) == 1L,
        valid_counts(min_cells),
        valid_counts(min_isotype_cells),
        valid_counts(min_total_cells, minimum = 0L),
        valid_counts(cell_cutoffs),
        valid_counts(isotype_cutoffs)
    )
    cell_cutoffs <- sort(
        unique(c(cell_cutoffs, min_cells))
    )
    isotype_cutoffs <- sort(
        unique(c(isotype_cutoffs, min_isotype_cells))
    )
    # Absolute minimum of two total events.
    # This is only a basic safeguard, not a sufficient
    # sample size for reliable regression.
    effective_min_total_cells <- max(
        2L,
        min_total_cells
    )
    exclude_well_ids <- unique(
        as.character(exclude_well_ids)
    )
    stopifnot(!anyNA(exclude_well_ids))
    unknown_exclusions <- setdiff(
        exclude_well_ids,
        anno$WellID
    )
    if (length(unknown_exclusions)) {
        stop(
            "Unknown excluded WellIDs: ",
            paste(unknown_exclusions, collapse = ", ")
        )
    }
    # ========================================================
    # 3. Helper functions for biological names
    # ========================================================
    # --------------------------------------------------------
    # 3.1. Convert Greek characters for HPC compatibility
    # --------------------------------------------------------
    label_fun <- function(x) {
        x <- enc2utf8(as.character(x))
        # Construct Unicode names at runtime for native Windows locales.
        replacements <- setNames(
            c("alpha", "beta", "gamma", "delta", "epsilon", "kappa", "lambda", "mu", "theta", "sigma", "omega", "Alpha", "Beta", "Gamma", "Delta", "-", "-", "-"),
            vapply(c(0x03B1, 0x03B2, 0x03B3, 0x03B4, 0x03B5, 0x03BA, 0x03BB, 0x03BC, 0x03B8, 0x03C3, 0x03C9, 0x0391, 0x0392, 0x0393, 0x0394, 0x2013, 0x2014, 0x2212),
                   intToUtf8, character(1))
        )
        for (i in seq_along(replacements)) {
            x <- gsub(
                names(replacements)[i],
                unname(replacements[i]),
                x,
                fixed = TRUE
            )
        }
        x
    }
    # --------------------------------------------------------
    # 3.2. Generate safe feature names
    #
    # Restrict names to letters, numbers and underscores.
    # This minimizes downstream feature-name conversion.
    # --------------------------------------------------------
    clean_feature_name <- function(x) {
        x <- label_fun(x)
        x <- stringr::str_squish(x)
        x <- gsub(
            "[^A-Za-z0-9_]+",
            "_",
            x
        )
        x <- gsub("_+", "_", x)
        x <- gsub("^_+|_+$", "", x)
        # Ensure names do not begin with a number.
        idx <- which(
            !is.na(x) &
                grepl("^[0-9]", x)
        )
        x[idx] <- paste0(
            "Marker_",
            x[idx]
        )
        x
    }
    # --------------------------------------------------------
    # 3.3. Standardize isotype names
    #
    # Rat IgG2a, kappa   -> rIgG2a_kappa
    # Mouse IgG1, kappa  -> mIgG1_kappa
    # Syrian Hamster IgG -> SHIgG
    # --------------------------------------------------------
    format_isotype_name <- function(x) {
        x <- label_fun(x)
        x <- stringr::str_squish(x)
        x <- sub(
            "^Armenian Hamster\\s+",
            "AH",
            x,
            ignore.case = TRUE
        )
        x <- sub(
            "^Syrian Hamster\\s+",
            "SH",
            x,
            ignore.case = TRUE
        )
        x <- sub(
            "^Mouse\\s+",
            "m",
            x,
            ignore.case = TRUE
        )
        x <- sub(
            "^Rat\\s+",
            "r",
            x,
            ignore.case = TRUE
        )
        clean_feature_name(x)
    }
    # ========================================================
    # 4. Generate biological InfinityFlow annotation
    #
    # Generate names before cell-number filtering so that
    # changing the thresholds does not change feature names.
    # ========================================================
    # Preserve original annotation identifiers.
    if (!"Infinity_target_original" %in% colnames(anno)) {
        anno$Infinity_target_original <-
            anno$Infinity_target
    }
    if (!"Infinity_isotype_original" %in% colnames(anno)) {
        anno$Infinity_isotype_original <-
            anno$Infinity_isotype
    }
    old_targets <- anno$Infinity_target
    old_isotypes <- anno$Infinity_isotype
    # Preserve the existing exact isotype relationships.
    original_isotype_idx <- match(
        old_isotypes,
        old_targets
    )
    is_antibody <- anno$Type == "Antibody"
    is_isotype <- anno$Type == "Isotype"
    is_blank <- anno$Type == "Blank"
    anno$Biological_target <- clean_feature_name(
        anno$Marker
    )
    anno$Biological_isotype <- format_isotype_name(
        anno$Isotype
    )
    anno$Target_name_duplicated <- FALSE
    if (use_marker_names) {
        marker_names <- anno$Biological_target
        clone_names <- clean_feature_name(
            anno$Clone
        )
        well_names <- clean_feature_name(
            anno$WellID
        )
        stopifnot(
            !anyNA(marker_names[is_antibody]),
            all(nzchar(marker_names[is_antibody])),
            !anyNA(well_names),
            all(nzchar(well_names))
        )
        target_names <- rep(
            NA_character_,
            nrow(anno)
        )
        # ----------------------------------------------------
        # 4.1. Antibody targets
        # ----------------------------------------------------
        target_names[is_antibody] <-
            marker_names[is_antibody]
        antibody_keys <- tolower(
            marker_names[is_antibody]
        )
        duplicated_keys <- unique(
            antibody_keys[duplicated(antibody_keys)]
        )
        duplicated_antibody <-
            is_antibody &
            tolower(marker_names) %in% duplicated_keys
        anno$Target_name_duplicated <-
            duplicated_antibody
        has_clone <-
            !is.na(clone_names) &
            nzchar(clone_names)
        # Append clone when a marker is duplicated.
        if (append_clone_to_duplicates) {
            idx <- which(
                duplicated_antibody & has_clone
            )
            target_names[idx] <- paste0(
                marker_names[idx],
                "_",
                clone_names[idx]
            )
            idx <- which(
                duplicated_antibody & !has_clone
            )
            target_names[idx] <- paste0(
                marker_names[idx],
                "_",
                well_names[idx]
            )
        } else {
            idx <- which(duplicated_antibody)
            target_names[idx] <- paste0(
                marker_names[idx],
                "_",
                well_names[idx]
            )
        }
        # ----------------------------------------------------
        # 4.2. Isotype-control targets
        # ----------------------------------------------------
        target_names[is_isotype] <-
            anno$Biological_isotype[is_isotype]
        stopifnot(
            !anyNA(target_names[is_isotype]),
            all(nzchar(target_names[is_isotype]))
        )
        # ----------------------------------------------------
        # 4.3. Blank-control targets
        # ----------------------------------------------------
        target_names[is_blank] <- paste0(
            "Blank_",
            well_names[is_blank]
        )
        # ----------------------------------------------------
        # 4.4. Resolve remaining duplicated names
        #
        # Examples:
        #   Same marker + same clone in different wells
        #   Different marker names that become identical
        #   after removing special characters
        # ----------------------------------------------------
        duplicate_names <-
            duplicated(tolower(target_names)) |
            duplicated(
                tolower(target_names),
                fromLast = TRUE
            )
        target_names[duplicate_names] <- paste0(
            target_names[duplicate_names],
            "_",
            well_names[duplicate_names]
        )
        # Final deterministic case-insensitive uniqueness.
        used_names <- character()
        for (i in order(anno$WellID)) {
            base_name <- target_names[i]
            candidate <- base_name
            suffix <- 1L
            while (tolower(candidate) %in% used_names) {
                suffix <- suffix + 1L
                candidate <- paste0(
                    base_name,
                    "_",
                    suffix
                )
            }
            target_names[i] <- candidate
            used_names <- c(
                used_names,
                tolower(candidate)
            )
        }
        stopifnot(
            !anyNA(target_names),
            all(nzchar(target_names)),
            !anyDuplicated(tolower(target_names))
        )
        # ----------------------------------------------------
        # 4.5. Update target and isotype names
        #
        # Isotype relationships are mapped using original
        # target IDs, not inferred from the new names.
        # ----------------------------------------------------
        anno$Infinity_target <- target_names
        anno$Infinity_isotype <-
            target_names[original_isotype_idx]
    }
    # --------------------------------------------------------
    # 4.6. Validate updated annotation relationships
    # --------------------------------------------------------
    new_isotype_idx <- match(
        anno$Infinity_isotype,
        anno$Infinity_target
    )
    stopifnot(
        !anyNA(anno$Infinity_target),
        !anyDuplicated(anno$Infinity_target),
        identical(
            original_isotype_idx,
            new_isotype_idx
        )
    )
    # Complete mapping retained for downstream analysis.
    Target_name_mapping <- anno %>%
        dplyr::select(
            WellID,
            Plate,
            Well,
            Marker,
            Clone,
            Type,
            Isotype,
            Isotype_WellID,
            Biological_target,
            Biological_isotype,
            Target_name_duplicated,
            Infinity_target_original,
            Infinity_isotype_original,
            Infinity_target,
            Infinity_isotype,
            Filename
        )
    # ========================================================
    # 5. Retrieve complete well/group cell counts from QC1
    # ========================================================
    Well_group_counts <-
        Cell_number_QC$Well_group_counts %>%
        dplyr::transmute(
            WellID = as.character(WellID),
            Group = as.character(Group),
            N_FCS,
            N_FCS_readable,
            N_Events_observed,
            N_Events_usable
        )
    stopifnot(
        setequal(
            Well_group_counts$WellID,
            anno$WellID
        ),
        setequal(
            Well_group_counts$Group,
            GROUP_ORDER
        ),
        !anyDuplicated(
            Well_group_counts[, c("WellID", "Group")]
        ),
        nrow(Well_group_counts) ==
            nrow(anno) * length(GROUP_ORDER),
        all(is.finite(Well_group_counts$N_Events_usable)),
        all(Well_group_counts$N_Events_usable >= 0)
    )
    # ========================================================
    # 6. Summarize cell numbers per physical well
    # ========================================================
    Well_counts <- Well_group_counts %>%
        dplyr::group_by(WellID) %>%
        dplyr::summarise(
            N_Expected_groups = dplyr::n(),
            N_FCS_total = sum(N_FCS),
            N_Groups_with_FCS = sum(N_FCS > 0),
            N_Groups_usable = sum(N_Events_usable > 0),
            N_Missing_groups = sum(N_FCS == 0),
            N_Read_failed_groups = sum(
                N_FCS > 0 &
                    N_FCS_readable == 0
            ),
            N_Empty_groups = sum(
                N_FCS > 0 &
                    N_FCS_readable == N_FCS &
                    N_Events_observed == 0
            ),
            N_Technical_failed_groups = sum(
                N_FCS_readable > 0 &
                    N_Events_usable == 0 &
                    !(
                        N_FCS_readable == N_FCS &
                            N_Events_observed == 0
                    )
            ),
            N_Events_total = sum(N_Events_usable),
            Min_group_events = min(N_Events_usable),
            Max_group_events = max(N_Events_usable),
            Missing_groups = paste(
                Group[N_FCS == 0],
                collapse = "; "
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Group_balance = dplyr::if_else(
                Max_group_events > 0,
                Min_group_events / Max_group_events,
                NA_real_
            )
        )
    # Generate N_SI, N_Colon, etc.
    Well_counts_wide <- Well_group_counts %>%
        dplyr::select(
            WellID,
            Group,
            N_Events_usable
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = N_Events_usable,
            names_prefix = "N_",
            names_expand = TRUE,
            values_fill = 0
        )
    Well_base <- anno %>%
        dplyr::left_join(
            Well_counts,
            by = "WellID"
        ) %>%
        dplyr::left_join(
            Well_counts_wide,
            by = "WellID"
        ) %>%
        dplyr::mutate(
            Manual_excluded =
                WellID %in% exclude_well_ids
        )
    stopifnot(
        !anyNA(Well_base$Min_group_events)
    )
    # ========================================================
    # 7. Validate exact isotype-control annotation
    # ========================================================
    # --------------------------------------------------------
    # 7.1. Isotype controls must reference themselves
    # --------------------------------------------------------
    Well_base$Valid_isotype_control <-
        Well_base$Type == "Isotype" &
        !is.na(Well_base$Isotype) &
        nzchar(trimws(Well_base$Isotype)) &
        !is.na(Well_base$Infinity_isotype) &
        Well_base$Infinity_isotype ==
            Well_base$Infinity_target &
        !is.na(Well_base$Isotype_WellID) &
        Well_base$Isotype_WellID ==
            Well_base$WellID
    Well_base$Valid_isotype_control <- dplyr::coalesce(
        Well_base$Valid_isotype_control,
        FALSE
    )
    # --------------------------------------------------------
    # 7.2. Match antibodies to their corresponding controls
    # --------------------------------------------------------
    isotype_idx <- match(
        Well_base$Infinity_isotype,
        Well_base$Infinity_target
    )
    Well_base$Exact_isotype_match <-
        Well_base$Type == "Antibody" &
        !is.na(isotype_idx) &
        Well_base$Valid_isotype_control[isotype_idx] &
        !is.na(Well_base$Isotype) &
        !is.na(Well_base$Isotype[isotype_idx]) &
        Well_base$Isotype ==
            Well_base$Isotype[isotype_idx] &
        !is.na(Well_base$Isotype_WellID) &
        Well_base$Isotype_WellID ==
            Well_base$WellID[isotype_idx]
    Well_base$Exact_isotype_match <- dplyr::coalesce(
        Well_base$Exact_isotype_match,
        FALSE
    )
    # --------------------------------------------------------
    # 7.3. Confirm agreement with QC3
    #
    # Compare physical isotype well IDs rather than the
    # renamed biological target names.
    # --------------------------------------------------------
    QC3_matches <- Isotype_QC$Antibody_isotype_QC
    stopifnot(
        !anyDuplicated(QC3_matches$WellID),
        setequal(
            QC3_matches$WellID,
            Well_base$WellID[
                Well_base$Type == "Antibody"
            ]
        )
    )
    ab_idx <- which(
        Well_base$Type == "Antibody"
    )
    qc3_idx <- match(
        Well_base$WellID[ab_idx],
        QC3_matches$WellID
    )
    stopifnot(
        all(
            Well_base$Exact_isotype_match[ab_idx] ==
                QC3_matches$Exact_isotype_match[qc3_idx]
        )
    )
    exact_ab_idx <- ab_idx[
        Well_base$Exact_isotype_match[ab_idx]
    ]
    exact_qc3_idx <- match(
        Well_base$WellID[exact_ab_idx],
        QC3_matches$WellID
    )
    stopifnot(
        all(
            Well_base$Isotype_WellID[exact_ab_idx] ==
                QC3_matches$Isotype_WellID[exact_qc3_idx]
        )
    )
    # --------------------------------------------------------
    # 7.4. Retrieve matched isotype cell numbers
    # --------------------------------------------------------
    Well_base$Isotype_min_group_events <-
        Well_base$Min_group_events[isotype_idx]
    Well_base$Isotype_total_events <-
        Well_base$N_Events_total[isotype_idx]
    invalid_match <- !Well_base$Exact_isotype_match
    Well_base$Isotype_min_group_events[
        invalid_match
    ] <- NA_real_
    Well_base$Isotype_total_events[
        invalid_match
    ] <- NA_real_
    # ========================================================
    # 8. Internal antibody-selection function
    #
    # Reused for every combination of antibody and isotype
    # cell-number thresholds.
    # ========================================================
    evaluate_selection <- function(
        antibody_cutoff,
        isotype_cutoff
    ) {
        x <- Well_base %>%
            dplyr::mutate(
                Required_min_cells = dplyr::case_when(
                    Type == "Antibody" ~
                        as.numeric(antibody_cutoff),
                    Type == "Isotype" ~
                        as.numeric(isotype_cutoff),
                    TRUE ~ 1
                ),
                Own_QC_status = dplyr::case_when(
                    Manual_excluded ~
                        "Manually excluded",
                    N_FCS_total == 0 ~
                        "Missing FCS",
                    N_Missing_groups > 0 ~
                        "Missing group",
                    N_Read_failed_groups > 0 ~
                        "Read failed",
                    N_Empty_groups > 0 ~
                        "Empty",
                    N_Technical_failed_groups > 0 ~
                        "Technical QC failed",
                    Min_group_events <
                        Required_min_cells ~
                        "Low cell number",
                    Type != "Blank" &
                        N_Events_total <
                        effective_min_total_cells ~
                        "Low total cell number",
                    TRUE ~
                        "Pass"
                ),
                Own_QC_pass =
                    Own_QC_status == "Pass",
                Control_QC_pass =
                    Type == "Isotype" &
                    Own_QC_pass &
                    Valid_isotype_control
            )
        # ----------------------------------------------------
        # Evaluate the corresponding isotype control
        # ----------------------------------------------------
        x$Isotype_QC_pass <-
            x$Type == "Antibody" &
            x$Exact_isotype_match &
            dplyr::coalesce(
                x$Control_QC_pass[isotype_idx],
                FALSE
            )
        x$Isotype_QC_status <- dplyr::case_when(
            x$Type != "Antibody" ~
                "Not applicable",
            !x$Exact_isotype_match ~
                "No exact isotype match",
            TRUE ~
                x$Own_QC_status[isotype_idx]
        )
        # ----------------------------------------------------
        # Select antibodies passing both QC requirements
        # ----------------------------------------------------
        x$Antibody_selected <-
            x$Type == "Antibody" &
            x$Own_QC_pass &
            x$Isotype_QC_pass
        x$Lost_due_to_isotype <-
            x$Type == "Antibody" &
            x$Own_QC_pass &
            !x$Isotype_QC_pass
        # ----------------------------------------------------
        # Retain only required isotype controls
        # ----------------------------------------------------
        required_isotypes <- unique(
            x$Infinity_isotype[x$Antibody_selected]
        )
        x$Required_isotype <-
            x$Type == "Isotype" &
            x$Infinity_target %in% required_isotypes
        x$Isotype_selected <-
            x$Required_isotype &
            x$Control_QC_pass
        x$Selected <-
            x$Antibody_selected |
            x$Isotype_selected
        # ----------------------------------------------------
        # Final mutually exclusive selection outcome
        # ----------------------------------------------------
        x$Selection_status <- dplyr::case_when(
            x$Type == "Blank" ~
                "Blank control",
            !x$Own_QC_pass ~
                x$Own_QC_status,
            x$Type == "Isotype" &
                !x$Valid_isotype_control ~
                "Invalid control annotation",
            x$Type == "Antibody" &
                !x$Exact_isotype_match ~
                "No exact isotype match",
            x$Type == "Antibody" &
                !x$Isotype_QC_pass ~
                "Isotype QC failed",
            x$Type == "Isotype" &
                !x$Required_isotype ~
                "Isotype not required",
            x$Selected ~
                "Selected",
            TRUE ~
                "Not selected"
        )
        x
    }
    # ========================================================
    # 9. Evaluate the current selected thresholds
    # ========================================================
    Well_selection_QC <- evaluate_selection(
        antibody_cutoff = min_cells,
        isotype_cutoff = min_isotype_cells
    )
    # ========================================================
    # 10. Integrate fluorescence QC
    #
    # Fluorescence is descriptive information only.
    # Low median signal does not automatically exclude
    # an antibody.
    # ========================================================
    if (!is.null(Fluorescence_QC)) {
        stopifnot(
            setequal(
                GROUP_ORDER,
                Fluorescence_QC$Settings$expected_groups
            )
        )
        Fluorescence_summary <-
            Fluorescence_QC$Isotype_adjusted_expression %>%
            dplyr::mutate(
                Group = as.character(Group)
            ) %>%
            dplyr::filter(
                Group %in% GROUP_ORDER
            )
        stopifnot(
            !anyDuplicated(
                Fluorescence_summary[, c("WellID", "Group")]
            ),
            all(
                Fluorescence_summary$WellID %in%
                    anno$WellID
            )
        )
        Fluorescence_summary <- Fluorescence_summary %>%
            dplyr::group_by(WellID) %>%
            dplyr::summarise(
                N_Finite_PE_groups = sum(
                    is.finite(Antibody_asinh)
                ),
                N_Finite_adjusted_groups = sum(
                    is.finite(Adjusted_asinh)
                ),
                N_Groups_above_isotype = sum(
                    is.finite(Adjusted_asinh) &
                        Adjusted_asinh > 0
                ),
                N_Groups_below_isotype = sum(
                    is.finite(Adjusted_asinh) &
                        Adjusted_asinh <= 0
                ),
                Max_adjusted_asinh = if (
                    any(is.finite(Adjusted_asinh))
                ) {
                    max(
                        Adjusted_asinh[is.finite(Adjusted_asinh)]
                    )
                } else {
                    NA_real_
                },
                .groups = "drop"
            )
        Well_selection_QC <- Well_selection_QC %>%
            dplyr::left_join(
                Fluorescence_summary,
                by = "WellID"
            ) %>%
            dplyr::mutate(
                dplyr::across(
                    c(
                        N_Finite_PE_groups,
                        N_Finite_adjusted_groups,
                        N_Groups_above_isotype,
                        N_Groups_below_isotype
                    ),
                    ~ tidyr::replace_na(.x, 0L)
                ),
                Fluorescence_flag = dplyr::case_when(
                    Type != "Antibody" ~
                        "Not applicable",
                    N_Finite_PE_groups <
                        length(GROUP_ORDER) ~
                        "Incomplete PE measurements",
                    N_Finite_adjusted_groups <
                        length(GROUP_ORDER) ~
                        "Incomplete isotype adjustment",
                    N_Groups_above_isotype == 0 ~
                        "At or below isotype in all groups",
                    TRUE ~
                        "Above isotype in at least one group"
                )
            )
        # ----------------------------------------------------
        # Add raw and adjusted expression differences
        # when exactly two biological groups are available.
        # ----------------------------------------------------
        if (!is.null(Fluorescence_QC$Group_comparison)) {
            Comparison <-
                Fluorescence_QC$Group_comparison %>%
                dplyr::select(
                    WellID,
                    Group1,
                    Group2,
                    Raw_difference,
                    Adjusted_difference,
                    Direction_reversed
                )
            stopifnot(
                !anyDuplicated(Comparison$WellID)
            )
            Well_selection_QC <- Well_selection_QC %>%
                dplyr::left_join(
                    Comparison,
                    by = "WellID"
                )
        }
    }
    # ========================================================
    # 11. Joint antibody/isotype cutoff sensitivity
    # ========================================================
    Joint_cutoff_summary <- tidyr::expand_grid(
        Min_cells_per_group =
            cell_cutoffs,
        Min_isotype_cells_per_group =
            isotype_cutoffs
    ) %>%
        purrr::pmap_dfr(function(
            Min_cells_per_group,
            Min_isotype_cells_per_group
        ) {
            x <- evaluate_selection(
                antibody_cutoff =
                    Min_cells_per_group,
                isotype_cutoff =
                    Min_isotype_cells_per_group
            )
            n_antibodies <- sum(
                x$Type == "Antibody"
            )
            n_cell_pass <- sum(
                x$Type == "Antibody" &
                    x$Own_QC_pass
            )
            n_selected <- sum(
                x$Antibody_selected
            )
            tibble::tibble(
                Min_cells_per_group =
                    Min_cells_per_group,
                Min_isotype_cells_per_group =
                    Min_isotype_cells_per_group,
                N_Antibodies_expected =
                    n_antibodies,
                N_Antibodies_cell_pass =
                    n_cell_pass,
                N_Antibodies_selected =
                    n_selected,
                N_Antibodies_lost_due_to_isotype =
                    n_cell_pass - n_selected,
                N_Isotypes_available =
                    sum(x$Control_QC_pass),
                N_Isotypes_selected =
                    sum(x$Isotype_selected),
                N_Merged_FCS =
                    sum(x$Selected),
                N_Events_selected =
                    sum(x$N_Events_total[x$Selected]),
                Antibody_retention_pct = if (
                    n_antibodies > 0L
                ) {
                    100 * n_selected / n_antibodies
                } else {
                    NA_real_
                }
            )
        })
    # ========================================================
    # 12. Independent cutoff sensitivity
    # ========================================================
    # Vary antibody cutoff; keep isotype cutoff fixed.
    Cutoff_summary <- Joint_cutoff_summary %>%
        dplyr::filter(
            Min_isotype_cells_per_group ==
                min_isotype_cells
        ) %>%
        dplyr::arrange(Min_cells_per_group)
    # Vary isotype cutoff; keep antibody cutoff fixed.
    Isotype_cutoff_summary <- Joint_cutoff_summary %>%
        dplyr::filter(
            Min_cells_per_group == min_cells
        ) %>%
        dplyr::arrange(Min_isotype_cells_per_group)
    current_cutoff_result <- Joint_cutoff_summary %>%
        dplyr::filter(
            Min_cells_per_group == min_cells,
            Min_isotype_cells_per_group ==
                min_isotype_cells
        )
    stopifnot(
        nrow(current_cutoff_result) == 1L,
        current_cutoff_result$N_Antibodies_selected ==
            sum(Well_selection_QC$Antibody_selected),
        current_cutoff_result$N_Isotypes_selected ==
            sum(Well_selection_QC$Isotype_selected)
    )
    # ========================================================
    # 13. Extract selected and excluded wells
    # ========================================================
    Selected_antibodies <- Well_selection_QC %>%
        dplyr::filter(Antibody_selected) %>%
        dplyr::arrange(Plate, Well)
    Selected_isotypes <- Well_selection_QC %>%
        dplyr::filter(Isotype_selected) %>%
        dplyr::arrange(Plate, Well)
    Excluded_antibodies <- Well_selection_QC %>%
        dplyr::filter(
            Type == "Antibody",
            !Antibody_selected
        ) %>%
        dplyr::arrange(Selection_status, Plate, Well)
    Excluded_isotypes <- Well_selection_QC %>%
        dplyr::filter(
            Type == "Isotype",
            !Isotype_selected
        ) %>%
        dplyr::arrange(Selection_status, Plate, Well)
    Antibodies_lost_due_to_isotype <-
        Well_selection_QC %>%
        dplyr::filter(Lost_due_to_isotype)
    Selected_well_annotation <- Well_selection_QC %>%
        dplyr::filter(Selected) %>%
        dplyr::arrange(Plate, Well)
    # ========================================================
    # 14. Biological marker coverage
    #
    # Different antibody clones remain separate targets,
    # while coverage is also summarized per biological marker.
    # ========================================================
    Marker_selection <- Well_selection_QC %>%
        dplyr::filter(Type == "Antibody") %>%
        dplyr::mutate(
            Marker_key = tolower(
                stringr::str_squish(Marker)
            )
        ) %>%
        dplyr::group_by(Marker_key) %>%
        dplyr::summarise(
            Marker = dplyr::first(Marker),
            N_Antibodies_expected = dplyr::n(),
            N_Antibodies_selected = sum(
                Antibody_selected
            ),
            N_Antibodies_excluded = sum(
                !Antibody_selected
            ),
            Selected_clones = paste(
                unique(
                    Clone[
                        Antibody_selected &
                            !is.na(Clone)
                    ]
                ),
                collapse = "; "
            ),
            Selected_targets = paste(
                Infinity_target[Antibody_selected],
                collapse = "; "
            ),
            Selected_wells = paste(
                WellID[Antibody_selected],
                collapse = "; "
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Marker_retained =
                N_Antibodies_selected > 0,
            Marker_selection_status = dplyr::case_when(
                N_Antibodies_selected == 0 ~
                    "Not retained",
                N_Antibodies_selected ==
                    N_Antibodies_expected ~
                    "All antibodies retained",
                TRUE ~
                    "Partially retained"
            )
        ) %>%
        dplyr::select(-Marker_key) %>%
        dplyr::arrange(Marker)
    Selected_markers <- Marker_selection %>%
        dplyr::filter(Marker_retained)
    Excluded_markers <- Marker_selection %>%
        dplyr::filter(!Marker_retained)
    # ========================================================
    # 15. Generate official InfinityFlow annotation
    #
    # Row names:
    #   Future merged FCS filenames
    #
    # Columns:
    #   Infinity_target
    #   Infinity_isotype
    #
    # Antibody target example:
    #   CD80
    #
    # Isotype target example:
    #   rIgG2a_kappa
    # ========================================================
    Infinity_annotation <- as.data.frame(
        Selected_well_annotation %>%
            dplyr::select(
                Infinity_target,
                Infinity_isotype
            ),
        stringsAsFactors = FALSE
    )
    rownames(Infinity_annotation) <-
        Selected_well_annotation$Filename
    # ========================================================
    # 16. Validate final target/isotype relationships
    # ========================================================
    stopifnot(
        identical(
            colnames(Infinity_annotation),
            c("Infinity_target", "Infinity_isotype")
        ),
        !anyNA(Infinity_annotation),
        !anyDuplicated(
            Infinity_annotation$Infinity_target
        ),
        !anyDuplicated(
            rownames(Infinity_annotation)
        ),
        all(nzchar(Infinity_annotation$Infinity_target)),
        all(nzchar(Infinity_annotation$Infinity_isotype)),
        all(
            Infinity_annotation$Infinity_isotype %in%
                Infinity_annotation$Infinity_target
        ),
        all(
            Selected_antibodies$Infinity_isotype %in%
                Selected_isotypes$Infinity_target
        ),
        all(
            Selected_isotypes$Infinity_target ==
                Selected_isotypes$Infinity_isotype
        ),
        all(
            Selected_isotypes$Infinity_target %in%
                Selected_antibodies$Infinity_isotype
        ),
        !any(
            Selected_well_annotation$Type == "Blank"
        )
    )
    # Named vectors for infinityFlow::infinity_flow()
    targets <- setNames(
        Infinity_annotation$Infinity_target,
        rownames(Infinity_annotation)
    )
    isotypes <- setNames(
        Infinity_annotation$Infinity_isotype,
        rownames(Infinity_annotation)
    )
    stopifnot(
        identical(
            names(targets),
            names(isotypes)
        )
    )
    # ========================================================
    # 17. Retrieve selected original FCS exports
    #
    # Replace old well-based annotation names with the
    # new biological names and current descriptive well annotations.
    # ========================================================
    FCS_metadata_selected <- Cell_number_QC$File_QC %>%
        dplyr::filter(
            File_usable,
            WellID %in% Selected_well_annotation$WellID
        ) %>%
        dplyr::select(
            -dplyr::any_of(c(
                "Merged_filename",
                "Plate",
                "Well",
                "Marker",
                "Clone",
                "Type",
                "Isotype",
                "Isotype_WellID",
                "Infinity_target",
                "Infinity_isotype",
                "Infinity_target_original",
                "Infinity_isotype_original",
                "Biological_target",
                "Biological_isotype",
                "Target_name_duplicated"
            ))
        ) %>%
        dplyr::left_join(
            Selected_well_annotation %>%
                dplyr::transmute(
                    WellID,
                    Merged_filename = Filename,
                    Plate,
                    Well,
                    Marker,
                    Clone,
                    Type,
                    Isotype,
                    Isotype_WellID,
                    Biological_target,
                    Biological_isotype,
                    Target_name_duplicated,
                    Infinity_target,
                    Infinity_isotype,
                    Infinity_target_original,
                    Infinity_isotype_original
                ),
            by = "WellID"
        ) %>%
        dplyr::relocate(
            Infinity_target,
            Infinity_isotype,
            Infinity_target_original,
            Infinity_isotype_original,
            .after = WellID
        ) %>%
        dplyr::arrange(
            WellID,
            Group,
            FileID
        )
    stopifnot(
        !anyDuplicated(FCS_metadata_selected$FileID),
        !anyNA(FCS_metadata_selected$Merged_filename),
        !anyNA(FCS_metadata_selected$Infinity_target),
        !anyNA(FCS_metadata_selected$Infinity_isotype),
        setequal(
            FCS_metadata_selected$WellID,
            Selected_well_annotation$WellID
        ),
        setequal(
            FCS_metadata_selected$Merged_filename,
            rownames(Infinity_annotation)
        ),
        all(
            FCS_metadata_selected$Infinity_target ==
                unname(
                    targets[
                        FCS_metadata_selected$Merged_filename
                    ]
                )
        ),
        all(
            FCS_metadata_selected$Infinity_isotype ==
                unname(
                    isotypes[
                        FCS_metadata_selected$Merged_filename
                    ]
                )
        )
    )
    # ========================================================
    # 18. Validate selected FCS event counts against QC1
    # ========================================================
    Selected_group_counts <- FCS_metadata_selected %>%
        dplyr::mutate(
            Group = as.character(Group)
        ) %>%
        dplyr::group_by(
            WellID,
            Group
        ) %>%
        dplyr::summarise(
            N_FCS_selected = dplyr::n(),
            N_Events_selected = sum(N_Events),
            .groups = "drop"
        )
    Expected_group_counts <- Well_group_counts %>%
        dplyr::filter(
            WellID %in% Selected_well_annotation$WellID
        )
    # Ensure no unexpected well/group combination is present.
    Unexpected_selected_groups <- Selected_group_counts %>%
        dplyr::anti_join(
            Expected_group_counts,
            by = c("WellID", "Group")
        )
    stopifnot(
        nrow(Unexpected_selected_groups) == 0L
    )
    Event_count_validation <- Expected_group_counts %>%
        dplyr::left_join(
            Selected_group_counts,
            by = c("WellID", "Group")
        ) %>%
        dplyr::mutate(
            Counts_match =
                !is.na(N_Events_selected) &
                N_Events_usable == N_Events_selected
        )
    stopifnot(
        all(Event_count_validation$Counts_match)
    )
    # ========================================================
    # 19. Generate FCS merging manifest
    # ========================================================
    Merge_manifest <- FCS_metadata_selected %>%
        dplyr::select(
            dplyr::any_of(unique(c(
                "FileID",
                "Filepath",
                "Filename",
                "Plate",
                "Well",
                "WellID",
                "Marker",
                "Clone",
                "Type",
                "Isotype",
                group_cols,
                "Group",
                "N_Events",
                "Infinity_target",
                "Infinity_isotype",
                "Infinity_target_original",
                "Infinity_isotype_original",
                "Merged_filename"
            )))
        ) %>%
        dplyr::arrange(
            Merged_filename,
            Group,
            FileID
        )
    Merged_file_summary <- FCS_metadata_selected %>%
        dplyr::group_by(
            WellID,
            Merged_filename
        ) %>%
        dplyr::summarise(
            N_Original_FCS = dplyr::n(),
            N_Groups = dplyr::n_distinct(Group),
            N_Events_total = sum(N_Events),
            .groups = "drop"
        ) %>%
        dplyr::left_join(
            Selected_well_annotation %>%
                dplyr::select(
                    WellID,
                    Marker,
                    Clone,
                    Type,
                    Isotype,
                    Infinity_target,
                    Infinity_isotype,
                    Infinity_target_original,
                    Infinity_isotype_original,
                    Min_group_events
                ),
            by = "WellID"
        )
    stopifnot(
        all(
            Merged_file_summary$N_Groups ==
                length(GROUP_ORDER)
        ),
        sum(Merged_file_summary$N_Events_total) ==
            sum(Selected_well_annotation$N_Events_total)
    )
    # ========================================================
    # 20. Overall selection summary
    # ========================================================
    Selection_summary <- tibble::tibble(
        Min_cells_per_group =
            min_cells,
        Min_isotype_cells_per_group =
            min_isotype_cells,
        Min_total_cells_per_well =
            effective_min_total_cells,
        N_Expected_antibodies =
            sum(Well_selection_QC$Type == "Antibody"),
        N_Antibodies_cell_pass =
            sum(
                Well_selection_QC$Type == "Antibody" &
                    Well_selection_QC$Own_QC_pass
            ),
        N_Antibodies_lost_due_to_isotype =
            nrow(Antibodies_lost_due_to_isotype),
        N_Antibodies_selected =
            nrow(Selected_antibodies),
        N_Antibodies_excluded =
            nrow(Excluded_antibodies),
        N_Expected_markers =
            nrow(Marker_selection),
        N_Markers_selected =
            nrow(Selected_markers),
        N_Markers_excluded =
            nrow(Excluded_markers),
        N_Expected_isotypes =
            sum(Well_selection_QC$Type == "Isotype"),
        N_Isotypes_available =
            sum(Well_selection_QC$Control_QC_pass),
        N_Isotypes_selected =
            nrow(Selected_isotypes),
        N_Merged_FCS =
            nrow(Infinity_annotation),
        N_Original_FCS_selected =
            nrow(FCS_metadata_selected),
        N_Events_selected =
            sum(FCS_metadata_selected$N_Events)
    ) %>%
        dplyr::mutate(
            Antibody_retention_pct = dplyr::if_else(
                N_Expected_antibodies > 0,
                100 * N_Antibodies_selected /
                    N_Expected_antibodies,
                NA_real_
            )
        )
    # ========================================================
    # 21. Exclusion, plate and group summaries
    # ========================================================
    Exclusion_summary <- Excluded_antibodies %>%
        dplyr::count(
            Selection_status,
            name = "N_Antibodies"
        ) %>%
        dplyr::arrange(dplyr::desc(N_Antibodies))
    Plate_summary <- Well_selection_QC %>%
        dplyr::group_by(
            Plate,
            Type
        ) %>%
        dplyr::summarise(
            N_Expected_wells = dplyr::n(),
            N_Own_QC_pass = sum(Own_QC_pass),
            N_Selected = sum(Selected),
            N_Not_selected = sum(!Selected),
            N_Events_selected = sum(
                N_Events_total[Selected]
            ),
            Retention_pct =
                100 * N_Selected / N_Expected_wells,
            .groups = "drop"
        )
    Group_summary <- FCS_metadata_selected %>%
        dplyr::left_join(
            Selected_well_annotation %>%
                dplyr::transmute(
                    WellID,
                    Selected_type = Type
                ),
            by = "WellID"
        ) %>%
        dplyr::group_by(
            Group,
            Selected_type
        ) %>%
        dplyr::summarise(
            N_FCS_selected = dplyr::n(),
            N_Wells_selected = dplyr::n_distinct(WellID),
            N_Events_selected = sum(N_Events),
            .groups = "drop"
        )
    # ========================================================
    # 22. Isotype-specific impact on antibody selection
    # ========================================================
    Isotype_impact <- Well_selection_QC %>%
        dplyr::filter(
            Type == "Antibody",
            Exact_isotype_match
        ) %>%
        dplyr::group_by(Isotype_WellID) %>%
        dplyr::summarise(
            N_Associated_antibodies = dplyr::n(),
            N_Antibodies_cell_pass = sum(
                Own_QC_pass
            ),
            N_Antibodies_lost = sum(
                Lost_due_to_isotype
            ),
            N_Antibodies_selected = sum(
                Antibody_selected
            ),
            Associated_targets = paste(
                Infinity_target,
                collapse = "; "
            ),
            Selected_targets = paste(
                Infinity_target[Antibody_selected],
                collapse = "; "
            ),
            Lost_targets = paste(
                Infinity_target[Lost_due_to_isotype],
                collapse = "; "
            ),
            .groups = "drop"
        )
    Isotype_selection <- Well_selection_QC %>%
        dplyr::filter(Type == "Isotype") %>%
        dplyr::left_join(
            Isotype_impact,
            by = c("WellID" = "Isotype_WellID")
        ) %>%
        dplyr::mutate(
            dplyr::across(
                c(
                    N_Associated_antibodies,
                    N_Antibodies_cell_pass,
                    N_Antibodies_lost,
                    N_Antibodies_selected
                ),
                ~ tidyr::replace_na(.x, 0L)
            ),
            dplyr::across(
                c(
                    Associated_targets,
                    Selected_targets,
                    Lost_targets
                ),
                ~ tidyr::replace_na(.x, "")
            )
        ) %>%
        dplyr::arrange(
            dplyr::desc(N_Antibodies_lost),
            Plate,
            Well
        )
    # ========================================================
    # QC6 visualization
    # ========================================================
    STATUS_COLORS <- c(
        "Selected" = "#83B6A3",
        "Missing FCS" = "#D5D8DB",
        "Missing group" = "#E5B479",
        "Read failed" = "#AD5665",
        "Empty" = "#B9C7D9",
        "Technical QC failed" = "#BE7183",
        "Low cell number" = "#D88999",
        "Low total cell number" = "#C76A78",
        "No exact isotype match" = "#B0A0CB",
        "Isotype QC failed" = "#8C7EB5",
        "Invalid control annotation" = "#705E9D",
        "Manually excluded" = "#777777",
        "Not selected" = "#BDBDBD",
        "Isotype not required" = "#AFC7CF",
        "Blank control" = "#F0F0F0"
    )
    # ========================================================
    # 23. Plot 1: antibody cutoff sensitivity
    # ========================================================
    p_antibody_cutoff <- Cutoff_summary %>%
        dplyr::select(
            Min_cells_per_group,
            N_Antibodies_cell_pass,
            N_Antibodies_selected
        ) %>%
        tidyr::pivot_longer(
            cols = -Min_cells_per_group,
            names_to = "Outcome",
            values_to = "N_Antibodies"
        ) %>%
        dplyr::mutate(
            Outcome = dplyr::recode(
                Outcome,
                N_Antibodies_cell_pass =
                    "Antibody well QC",
                N_Antibodies_selected =
                    "Antibody + isotype QC"
            )
        ) %>%
        ggplot2::ggplot(
            ggplot2::aes(
                x = Min_cells_per_group,
                y = N_Antibodies,
                colour = Outcome
            )
        ) +
        ggplot2::geom_line(linewidth = 0.8) +
        ggplot2::geom_point(size = 2.5) +
        ggplot2::geom_text(
            data = function(x) {
                dplyr::filter(
                    x,
                    Outcome == "Antibody + isotype QC"
                )
            },
            ggplot2::aes(label = N_Antibodies),
            vjust = -0.8,
            size = 3,
            show.legend = FALSE
        ) +
        ggplot2::geom_vline(
            xintercept = min_cells,
            linetype = "dashed",
            colour = "grey50"
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                "Antibody well QC" = "#8C96C6",
                "Antibody + isotype QC" = "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            breaks = cell_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(mult = c(0, 0.15))
        ) +
        ggplot2::labs(
            x = "Minimum antibody cells per group",
            y = "Number of retained antibodies",
            title = "Antibody cutoff sensitivity",
            subtitle = paste0(
                "Isotype cutoff fixed at ",
                min_isotype_cells,
                " cells per group"
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # ========================================================
    # 24. Plot 2: isotype cutoff sensitivity
    # ========================================================
    p_isotype_cutoff <- ggplot2::ggplot(
        Isotype_cutoff_summary,
        ggplot2::aes(
            x = Min_isotype_cells_per_group,
            y = N_Antibodies_selected
        )
    ) +
        ggplot2::geom_line(
            colour = "#69A9A4",
            linewidth = 0.8
        ) +
        ggplot2::geom_point(
            colour = "#69A9A4",
            size = 2.5
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Antibodies_selected),
            vjust = -0.8,
            size = 3
        ) +
        ggplot2::geom_vline(
            xintercept = min_isotype_cells,
            linetype = "dashed",
            colour = "grey50"
        ) +
        ggplot2::geom_hline(
            yintercept =
                Selection_summary$N_Antibodies_cell_pass,
            linetype = "dotted",
            colour = "#8C96C6"
        ) +
        ggplot2::scale_x_continuous(
            breaks = isotype_cutoffs
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(mult = c(0, 0.15))
        ) +
        ggplot2::labs(
            x = "Minimum isotype cells per group",
            y = "Number of retained antibodies",
            title = "Isotype cutoff sensitivity",
            subtitle = paste0(
                "Antibody cutoff fixed at ",
                min_cells,
                " cells per group"
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 45,
                hjust = 1
            )
        )
    # ========================================================
    # 25. Plot 3: joint cutoff sensitivity heatmap
    # ========================================================
    Joint_plot_data <- Joint_cutoff_summary %>%
        dplyr::mutate(
            Antibody_cutoff = factor(
                Min_cells_per_group,
                levels = cell_cutoffs
            ),
            Isotype_cutoff = factor(
                Min_isotype_cells_per_group,
                levels = isotype_cutoffs
            ),
            Current_setting =
                Min_cells_per_group == min_cells &
                Min_isotype_cells_per_group ==
                    min_isotype_cells
        )
    max_selected <- max(
        Joint_plot_data$N_Antibodies_selected,
        1
    )
    Joint_plot_data <- Joint_plot_data %>%
        dplyr::mutate(
            Text_colour = dplyr::if_else(
                N_Antibodies_selected /
                    max_selected > 0.72,
                "white",
                "#333333"
            )
        )
    p_joint_cutoff <- ggplot2::ggplot(
        Joint_plot_data,
        ggplot2::aes(
            x = Antibody_cutoff,
            y = Isotype_cutoff,
            fill = N_Antibodies_selected
        )
    ) +
        ggplot2::geom_tile(
            colour = "white",
            linewidth = 0.6
        ) +
        ggplot2::geom_text(
            ggplot2::aes(
                label = N_Antibodies_selected,
                colour = Text_colour
            ),
            size = 3.5
        ) +
        ggplot2::geom_tile(
            data = Joint_plot_data %>%
                dplyr::filter(Current_setting),
            fill = NA,
            colour = "#252525",
            linewidth = 1.3
        ) +
        ggplot2::scale_colour_identity() +
        ggplot2::scale_fill_gradientn(
            colours = heatmap_colours,
            limits = c(0, max_selected),
            name = "Antibodies retained"
        ) +
        ggplot2::coord_fixed() +
        ggplot2::labs(
            x = "Minimum antibody cells per group",
            y = "Minimum isotype cells per group",
            title = "Joint cutoff sensitivity",
            subtitle = "Outlined tile = selected thresholds"
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.line = ggplot2::element_blank(),
            axis.ticks = ggplot2::element_blank(),
            legend.position = "right"
        )
    # ========================================================
    # 26. Plot 4: final antibody selection outcomes
    # ========================================================
    Outcome_summary <- Well_selection_QC %>%
        dplyr::filter(Type == "Antibody") %>%
        dplyr::count(
            Selection_status,
            name = "N_Antibodies"
        ) %>%
        dplyr::arrange(N_Antibodies) %>%
        dplyr::mutate(
            Selection_status = factor(
                Selection_status,
                levels = Selection_status
            )
        )
    p_antibody_outcomes <- ggplot2::ggplot(
        Outcome_summary,
        ggplot2::aes(
            x = N_Antibodies,
            y = Selection_status,
            fill = Selection_status
        )
    ) +
        ggplot2::geom_col(
            width = 0.7,
            linewidth = 0.3
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Antibodies),
            hjust = -0.2,
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = STATUS_COLORS
        ) +
        ggplot2::scale_x_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(mult = c(0, 0.15))
        ) +
        ggplot2::labs(
            x = "Number of antibody wells",
            y = NULL,
            title = "Final antibody selection outcomes"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # ========================================================
    # 27. Plot 5: sequential antibody selection
    # ========================================================
    Selection_steps <- tibble::tibble(
        Step = c(
            "Expected antibodies",
            "Antibody well QC",
            "Antibody + isotype QC"
        ),
        N_Antibodies = c(
            Selection_summary$N_Expected_antibodies,
            Selection_summary$N_Antibodies_cell_pass,
            Selection_summary$N_Antibodies_selected
        )
    ) %>%
        dplyr::mutate(
            Step = factor(
                Step,
                levels = rev(Step)
            )
        )
    p_selection_steps <- ggplot2::ggplot(
        Selection_steps,
        ggplot2::aes(
            x = N_Antibodies,
            y = Step,
            fill = Step
        )
    ) +
        ggplot2::geom_col(width = 0.65) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Antibodies),
            hjust = -0.2,
            size = 4
        ) +
        ggplot2::scale_fill_manual(
            values = c(
                "Expected antibodies" = "#D5D8DB",
                "Antibody well QC" = "#8C96C6",
                "Antibody + isotype QC" = "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(mult = c(0, 0.15))
        ) +
        ggplot2::labs(
            x = "Number of antibody wells",
            y = NULL,
            title = "InfinityFlow antibody selection"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # ========================================================
    # 28. Plot 6: final biological marker coverage
    # ========================================================
    Marker_summary <- Marker_selection %>%
        dplyr::count(
            Marker_selection_status,
            name = "N_Markers"
        )
    p_marker_selection <- ggplot2::ggplot(
        Marker_summary,
        ggplot2::aes(
            x = N_Markers,
            y = Marker_selection_status,
            fill = Marker_selection_status
        )
    ) +
        ggplot2::geom_col(width = 0.65) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Markers),
            hjust = -0.2,
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = c(
                "All antibodies retained" = "#69A9A4",
                "Partially retained" = "#B9D8C9",
                "Not retained" = "#D87A91"
            )
        ) +
        ggplot2::scale_x_continuous(
            limits = c(0, NA),
            expand = ggplot2::expansion(mult = c(0, 0.15))
        ) +
        ggplot2::labs(
            x = "Number of unique marker names",
            y = NULL,
            title = "Final biological marker coverage"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
# ============================================================
# 29. Plot 7: final selection across physical plates
# ============================================================
stopifnot(
    all(grepl(
        "^[A-Z][0-9]+$",
        Well_selection_QC$Well
    ))
)
# ------------------------------------------------------------
# 29.1. Prepare plate plotting data
# ------------------------------------------------------------
Final_plate_data <- Well_selection_QC %>%
    dplyr::mutate(
        Row = sub(
            "^([A-Z]).*$",
            "\\1",
            Well
        ),
        Column = as.integer(
            sub("^[A-Z]", "", Well)
        ),
        Marker_display = dplyr::case_when(
            Type == "Isotype" ~
                Infinity_target,
            Type == "Blank" ~
                "Blank",
            TRUE ~
                dplyr::coalesce(Marker, Type)
        ),
        Marker_display = label_fun(
            Marker_display
        ),
        Marker_display = stringr::str_trunc(
            Marker_display,
            width = marker_max_chars,
            ellipsis = "..."
        ),
        # Compatible with dplyr >= 1.2.0
        Label = if (show_marker && show_values) {
            paste0(
                Marker_display,
                "\n",
                Min_group_events
            )
        } else if (show_marker) {
            Marker_display
        } else if (show_values) {
            as.character(Min_group_events)
        } else {
            rep("", dplyr::n())
        },
        Text_colour = dplyr::if_else(
            Selection_status %in% c(
                "Read failed",
                "Technical QC failed",
                "Invalid control annotation",
                "Manually excluded"
            ),
            "white",
            "#252525"
        )
    )
# ------------------------------------------------------------
# 29.2. Define physical plate coordinates
# ------------------------------------------------------------
row_order <- sort(
    unique(Final_plate_data$Row)
)
column_order <- seq.int(
    min(Final_plate_data$Column),
    max(Final_plate_data$Column)
)
# ------------------------------------------------------------
# 29.3. Generate final plate selection plot
# ------------------------------------------------------------
p_final_plate_selection <- ggplot2::ggplot(
    Final_plate_data,
    ggplot2::aes(
        x = Column,
        y = Row,
        fill = Selection_status
    )
) +
    ggplot2::geom_tile(
        colour = "white",
        width = 0.97,
        height = 0.97,
        linewidth = 0.5
    ) +
    ggplot2::geom_text(
        ggplot2::aes(
            label = Label,
            colour = Text_colour
        ),
        size = label_size,
        lineheight = 0.9,
        show.legend = FALSE
    ) +
    ggplot2::scale_colour_identity() +
    ggplot2::scale_fill_manual(
        values = STATUS_COLORS,
        name = "Final selection",
        na.value = "#D5D8DB"
    ) +
    ggplot2::scale_x_continuous(
        breaks = column_order,
        position = "top",
        limits = c(
            min(column_order) - 0.5,
            max(column_order) + 0.5
        ),
        expand = ggplot2::expansion(mult = 0)
    ) +
    ggplot2::scale_y_discrete(
        limits = rev(row_order),
        drop = FALSE,
        expand = ggplot2::expansion(add = 0.5)
    ) +
    ggplot2::coord_fixed() +
    ggplot2::facet_wrap(
        ~ Plate,
        ncol = 1
    ) +
    ggplot2::guides(
        fill = ggplot2::guide_legend(
            nrow = 2,
            byrow = TRUE
        )
    ) +
    ggplot2::labs(
        x = NULL,
        y = NULL,
        title = "Final InfinityFlow plate selection",
        subtitle = paste0(
            "Antibody cutoff = ",
            min_cells,
            "; isotype cutoff = ",
            min_isotype_cells,
            if (show_values) {
                "; numbers indicate minimum group cells"
            } else {
                ""
            }
        )
    ) +
    theme_cell() +
    ggplot2::theme(
        axis.line = ggplot2::element_blank(),
        axis.ticks = ggplot2::element_blank(),
        axis.text = ggplot2::element_text(
            face = "bold"
        ),
        legend.position = "bottom",
        legend.text = ggplot2::element_text(
            size = 8
        ),
        strip.text = ggplot2::element_text(
            face = "bold",
            size = 11
        )
    )
    # ========================================================
    # 30. Final consistency checks
    # ========================================================
    stopifnot(
        Selection_summary$N_Expected_antibodies ==
            Selection_summary$N_Antibodies_selected +
            Selection_summary$N_Antibodies_excluded,
        Selection_summary$N_Antibodies_cell_pass ==
            Selection_summary$N_Antibodies_selected +
            Selection_summary$N_Antibodies_lost_due_to_isotype,
        Selection_summary$N_Merged_FCS ==
            Selection_summary$N_Antibodies_selected +
            Selection_summary$N_Isotypes_selected,
        Selection_summary$N_Events_selected ==
            sum(Selected_well_annotation$N_Events_total)
    )
    if (nrow(Selected_antibodies) == 0L) {
        warning(
            "No antibody wells pass the current selection. ",
            "Inspect Joint_cutoff_summary before proceeding.",
            call. = FALSE
        )
    }
    # ========================================================
    # 31. Print QC6 summary
    # ========================================================
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC6: Final InfinityFlow antibody selection\n")
        cat("========================================\n")
        cat(
            "\nBiological groups:",
            paste(GROUP_ORDER, collapse = ", "),
            "\n"
        )
        cat(
            "Antibody cutoff:",
            min_cells,
            "\n"
        )
        cat(
            "Isotype cutoff:",
            min_isotype_cells,
            "\n"
        )
        cat(
            "Minimum total cells:",
            effective_min_total_cells,
            "\n"
        )
        cat(
            "Use biological marker names:",
            use_marker_names,
            "\n"
        )
        cat("\nFinal selection summary:\n")
        print(
            t(as.data.frame(Selection_summary)),
            quote = FALSE
        )
        cat("\nAntibody exclusion summary:\n")
        print(
            as.data.frame(Exclusion_summary),
            row.names = FALSE
        )
        cat("\nSelected wells per plate:\n")
        print(
            as.data.frame(Plate_summary),
            row.names = FALSE
        )
        cat("\nRequired isotype controls:\n")
        print(
            Isotype_selection %>%
                dplyr::filter(Isotype_selected) %>%
                dplyr::select(
                    WellID,
                    Isotype,
                    Clone,
                    Infinity_target,
                    Infinity_isotype,
                    Min_group_events,
                    N_Antibodies_selected
                ) %>%
                as.data.frame(),
            row.names = FALSE
        )
        cat("\nSelected FCS cells per biological group:\n")
        print(
            as.data.frame(Group_summary),
            row.names = FALSE
        )
        cat("\nBiological target-name mapping:\n")
        print(
            Target_name_mapping %>%
                dplyr::filter(Type == "Antibody") %>%
                dplyr::select(
                    WellID,
                    Marker,
                    Clone,
                    Infinity_target_original,
                    Infinity_target,
                    Infinity_isotype
                ) %>%
                head(10) %>%
                as.data.frame(),
            row.names = FALSE
        )
        cat("\nInfinityFlow annotation preview:\n")
        print(
            head(Infinity_annotation, 10)
        )
        cat("\nAll annotation consistency checks passed.\n")
        cat("========================================\n")
    }
    # ========================================================
    # 32. Return all QC6 outputs
    # ========================================================
    return(list(
        Selection_summary =
            Selection_summary,
        Well_selection_QC =
            Well_selection_QC,
        Exclusion_summary =
            Exclusion_summary,
        Outcome_summary =
            Outcome_summary,
        Plate_summary =
            Plate_summary,
        Group_summary =
            Group_summary,
        Cutoff_summary =
            Cutoff_summary,
        Isotype_cutoff_summary =
            Isotype_cutoff_summary,
        Joint_cutoff_summary =
            Joint_cutoff_summary,
        Selected_antibodies =
            Selected_antibodies,
        Selected_isotypes =
            Selected_isotypes,
        Excluded_antibodies =
            Excluded_antibodies,
        Excluded_isotypes =
            Excluded_isotypes,
        Antibodies_lost_due_to_isotype =
            Antibodies_lost_due_to_isotype,
        Isotype_selection =
            Isotype_selection,
        Isotype_impact =
            Isotype_impact,
        Marker_selection =
            Marker_selection,
        Marker_summary =
            Marker_summary,
        Selected_markers =
            Selected_markers,
        Excluded_markers =
            Excluded_markers,
        # New biological annotation outputs
        Well_annotation_named =
            anno,
        Target_name_mapping =
            Target_name_mapping,
        # Final InfinityFlow input objects
        Selected_well_annotation =
            Selected_well_annotation,
        FCS_metadata_selected =
            FCS_metadata_selected,
        Infinity_annotation =
            Infinity_annotation,
        targets =
            targets,
        isotypes =
            isotypes,
        Merge_manifest =
            Merge_manifest,
        Merged_file_summary =
            Merged_file_summary,
        Event_count_validation =
            Event_count_validation,
        Selection_steps =
            Selection_steps,
        # QC plots
        plots = list(
            Antibody_cutoff =
                p_antibody_cutoff,
            Isotype_cutoff =
                p_isotype_cutoff,
            Joint_cutoff =
                p_joint_cutoff,
            Antibody_outcomes =
                p_antibody_outcomes,
            Selection_steps =
                p_selection_steps,
            Marker_selection =
                p_marker_selection,
            Final_plate_selection =
                p_final_plate_selection
        ),
        Settings = list(
            expected_groups =
                GROUP_ORDER,
            group_cols =
                group_cols,
            min_cells =
                min_cells,
            min_isotype_cells =
                min_isotype_cells,
            min_total_cells =
                min_total_cells,
            effective_min_total_cells =
                effective_min_total_cells,
            cell_cutoffs =
                cell_cutoffs,
            isotype_cutoffs =
                isotype_cutoffs,
            exclude_well_ids =
                exclude_well_ids,
            use_marker_names =
                use_marker_names,
            append_clone_to_duplicates =
                append_clone_to_duplicates,
            show_marker =
                show_marker,
            show_values =
                show_values,
            marker_max_chars =
                marker_max_chars,
            label_size =
                label_size,
            heatmap_colours =
                heatmap_colours
        )
    ))
}

# ============================================================
# Merge selected FCS exports and preserve cell provenance
# ============================================================

#' Merge selected FCS exports and preserve cell provenance
#'
#' @description Requires flowCore, Biobase, dplyr and tibble. Concatenates events by physical well,
#'   aligns channels by name and writes one new numeric FCS file per Infinity_annotation row.
#'   Orders output wells by annotation row order and source exports within each well by Group
#'   then FileID. Adds EventKey values 1 through total events, globally unique within this
#'   invocation; rejects totals above 2^24 for exact float32 storage. Input events must be
#'   finite. New FCS headers preserve channel descriptions from the first selected flowFrame
#'   in metadata order, matched by channel name. The exploratory description is Legend and
#'   EventKey has no description (NA). Other acquisition-specific headers are not copied.
#'   No compensation or transformation is applied.
#'   Cell metadata is returned in memory, not saved automatically. Input flowFrames are
#'   unchanged.
#' @param FCS_data_selected FileID-named list of flowCore flowFrames subset from FCS_data. Names
#'   must match FCS_metadata_selected$FileID exactly, with no missing/duplicate entries.
#' @param FCS_metadata_selected Nonempty data.frame from
#'   qc_antibody_selection()$FCS_metadata_selected. Required provenance/annotation columns:
#'   FileID, WellID, Group, Type, N_Events, Infinity_target, Infinity_isotype and Merged_filename.
#'   Type is always retained for group summaries. Counts must match flowFrames, target mappings must
#'   match Infinity_annotation and each well maps to one destination filename.
#' @param Infinity_annotation Nonempty two-column data.frame from QC6, with columns exactly
#'   Infinity_target and Infinity_isotype and unique basename-only filenames ending in .fcs as
#'   row names. Targets are unique and all isotype references must point to retained targets.
#'   Case-insensitive filename collisions are rejected before export.
#' @param output_dir Character scalar. Destination directory; created recursively when needed.
#'   Uses a clean FCS directory: unrelated FCS files (including in subdirectories) are rejected
#'   even with overwrite = TRUE. Non-FCS files are not removed.
#' @param exploratory_channel Character scalar; default "PE-A". Must exist in the common
#'   acquisition-channel set. Input channels may differ in order and are aligned by name;
#'   pre-existing EventKey is rejected.
#' @param metadata_cols Character vector of optional file metadata to repeat for each cell.
#'   Default: FileID, WellID, Plate, Well, Sample, Tissue, CellType, Group, Marker, Clone, Type,
#'   Isotype, Infinity_target, Infinity_isotype and Merged_filename. Required columns are always
#'   retained; requested optional columns absent from metadata are ignored.
#' @param overwrite Logical scalar; default FALSE. Refuse existing FCS files. TRUE regenerates
#'   expected files but still rejects unexpected FCS files.
#' @param validate_export Logical scalar; default TRUE. Read each exported file back and check
#'   dimensions, channels, finite values, exact EventKey and fluorescence agreement within
#'   relative float32 tolerance 1e-6 * max(1, abs(value)). FALSE skips read-back and returns NA
#'   export-validation flags.
#' @param verbose Logical scalar; default TRUE. Print progress, counts and destination.
#' @return A named list containing:
#' \describe{
#' \item{FCS_dir}{Normalized destination path containing the merged FCS files.}
#' \item{Channels}{Acquisition-channel names in reference-file order followed by EventKey.}
#' \item{Cell_metadata}{One row per exported cell. Includes repeated requested/required
#'   metadata, numeric EventKey, CellID (Cell_<EventKey>), Source_event (one-based row in
#'   original export) and Merged_event (one-based row in merged file). EventKey and CellID are
#'   globally unique within the run.}
#' \item{Merge_summary}{Per-well/destination target/control IDs, source-file/group/event/channel
#'   counts, EventKey range, Export_pass and Max_absolute_difference.}
#' \item{Group_summary}{Distinct well counts and event totals by Group and Type.}
#' \item{Overall_summary}{Original/merged file counts, antibody/control counts, total events,
#'   original/merged channel counts and All_exports_pass (NA when validation is skipped).}
#' }
#' @examples
#' \dontrun{
#' FCS_data_selected <- FCS_data[Selection_QC$FCS_metadata_selected$FileID]
#' Merged_FCS <- merge_fcs_for_infinityflow(FCS_data_selected, Selection_QC$FCS_metadata_selected, Selection_QC$Infinity_annotation, output_dir = "results/merged_fcs")
#' Merged_FCS$Merge_summary
#' head(Merged_FCS$Cell_metadata)
#' }
merge_fcs_for_infinityflow <- function(
    FCS_data_selected,
    FCS_metadata_selected,
    Infinity_annotation,
    output_dir,
    exploratory_channel = "PE-A",
    metadata_cols = c(
        "FileID",
        "WellID",
        "Plate",
        "Well",
        "Sample",
        "Tissue",
        "CellType",
        "Group",
        "Marker",
        "Clone",
        "Type",
        "Isotype",
        "Infinity_target",
        "Infinity_isotype",
        "Merged_filename"
    ),
    overwrite = FALSE,
    validate_export = TRUE,
    verbose = TRUE
) {
    # Local namespaces keep this function available with a single source().
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate inputs
    # --------------------------------------------------------
    if (!requireNamespace("Biobase", quietly = TRUE)) stop("The Biobase package is required.")
    if (!requireNamespace("flowCore", quietly = TRUE)) {
        stop("The flowCore package is required.")
    }
    meta <- as.data.frame(FCS_metadata_selected)
    required_cols <- c(
        "FileID",
        "WellID",
        "Group",
        "Type",
        "N_Events",
        "Infinity_target",
        "Infinity_isotype",
        "Merged_filename"
    )
    stopifnot(
        all(required_cols %in% colnames(meta)),
        nrow(meta) > 0L,
        !anyDuplicated(meta$FileID),
        !anyDuplicated(names(FCS_data_selected)),
        !anyNA(meta[, required_cols]),
        all(is.finite(meta$N_Events)),
        all(meta$N_Events > 0),
        all(meta$N_Events == floor(meta$N_Events)),
        setequal(
            meta$FileID,
            names(FCS_data_selected)
        )
    )
    meta$FileID <- as.character(meta$FileID)
    meta$WellID <- as.character(meta$WellID)
    meta$Group <- as.character(meta$Group)
    meta$Merged_filename <- as.character(meta$Merged_filename)
    # --------------------------------------------------------
    # 2. Validate InfinityFlow annotation
    # --------------------------------------------------------
    stopifnot(
        identical(
            colnames(Infinity_annotation),
            c("Infinity_target", "Infinity_isotype")
        ),
        nrow(Infinity_annotation) > 0L,
        !anyNA(Infinity_annotation),
        !anyDuplicated(Infinity_annotation$Infinity_target),
        all(
            Infinity_annotation$Infinity_isotype %in%
                Infinity_annotation$Infinity_target
        )
    )
    merged_filenames <- rownames(Infinity_annotation)
    stopifnot(
        !anyDuplicated(merged_filenames),
        # Case-only names collide on Windows and other case-insensitive filesystems.
        !anyDuplicated(tolower(merged_filenames)),
        all(merged_filenames == basename(merged_filenames)),
        all(grepl("\\.fcs$", merged_filenames)),
        setequal(
            merged_filenames,
            unique(meta$Merged_filename)
        )
    )
    annotation_idx <- match(
        meta$Merged_filename,
        merged_filenames
    )
    stopifnot(
        all(
            meta$Infinity_target ==
                Infinity_annotation$Infinity_target[annotation_idx]
        ),
        all(
            meta$Infinity_isotype ==
                Infinity_annotation$Infinity_isotype[annotation_idx]
        )
    )
    # One physical well must correspond to one merged FCS.
    Well_mapping <- unique(
        meta[, c("WellID", "Merged_filename")]
    )
    stopifnot(
        !anyDuplicated(Well_mapping$WellID),
        !anyDuplicated(Well_mapping$Merged_filename)
    )
    # --------------------------------------------------------
    # 3. Validate common acquisition channels
    # --------------------------------------------------------
    reference_ff <- FCS_data_selected[[meta$FileID[1]]]
    stopifnot(
        inherits(reference_ff, "flowFrame")
    )
    CHANNELS <- colnames(
        flowCore::exprs(reference_ff)
    )
    stopifnot(
        !anyNA(CHANNELS),
        !anyDuplicated(CHANNELS),
        exploratory_channel %in% CHANNELS,
        !"EventKey" %in% CHANNELS
    )
    # --------------------------------------------------------
    # 4. Check all original FCS objects
    # --------------------------------------------------------
    for (i in seq_len(nrow(meta))) {
        file_id <- meta$FileID[i]
        ff <- FCS_data_selected[[file_id]]
        if (!inherits(ff, "flowFrame")) {
            stop("Invalid flowFrame: ", file_id)
        }
        mat <- flowCore::exprs(ff)
        if (nrow(mat) != meta$N_Events[i]) {
            stop("Cell-number mismatch: ", file_id)
        }
        if (
            anyDuplicated(colnames(mat)) ||
            !setequal(colnames(mat), CHANNELS)
        ) {
            stop("Channel mismatch: ", file_id)
        }
        if (any(!is.finite(mat))) {
            stop("Nonfinite fluorescence values: ", file_id)
        }
    }
    # EventKey must remain exactly representable when
    # stored in a standard 32-bit floating-point FCS.
    total_events <- sum(meta$N_Events)
    if (total_events > 2^24) {
        stop("Too many events for exact float32 EventKey storage.")
    }
    # --------------------------------------------------------
    # 5. Prepare output directory
    # --------------------------------------------------------
    dir.create(
        output_dir,
        recursive = TRUE,
        showWarnings = FALSE
    )
    output_dir <- normalizePath(
        output_dir,
        mustWork = TRUE
    )
    existing_files <- list.files(
        output_dir,
        pattern = "\\.fcs$",
        full.names = FALSE,
        recursive = TRUE,
        ignore.case = TRUE
    )
    unexpected_files <- setdiff(
        existing_files,
        merged_filenames
    )
    if (length(unexpected_files) > 0L) {
        stop(
            "Unexpected FCS files in output directory. ",
            "Please use a clean output directory."
        )
    }
    if (!overwrite && length(existing_files) > 0L) {
        stop(
            "FCS files already exist. ",
            "Use overwrite = TRUE to regenerate them."
        )
    }
    # --------------------------------------------------------
    # 6. Prepare metadata columns and storage
    # --------------------------------------------------------
    metadata_cols <- intersect(
        unique(c(required_cols, metadata_cols)),
        colnames(meta)
    )
    Cell_metadata_list <- vector(
        "list",
        length(merged_filenames)
    )
    Merge_summary_list <- vector(
        "list",
        length(merged_filenames)
    )
    event_offset <- 0
    # --------------------------------------------------------
    # 7. Merge FCS files by physical well
    # --------------------------------------------------------
    for (i in seq_along(merged_filenames)) {
        merged_filename <- merged_filenames[i]
        well_meta <- meta[
            meta$Merged_filename == merged_filename,
            ,
            drop = FALSE
        ]
        well_meta <- well_meta[
            order(well_meta$Group, well_meta$FileID),
            ,
            drop = FALSE
        ]
        well_id <- unique(well_meta$WellID)
        stopifnot(
            length(well_id) == 1L,
            nrow(well_meta) > 0L
        )
        # ----------------------------------------------------
        # 7.1. Extract original expression matrices
        #
        # Align all channels by name before merging.
        # ----------------------------------------------------
        matrices <- lapply(
            well_meta$FileID,
            function(file_id) {
                mat <- flowCore::exprs(
                    FCS_data_selected[[file_id]]
                )
                mat <- mat[
                    ,
                    CHANNELS,
                    drop = FALSE
                ]
                rownames(mat) <- NULL
                mat
            }
        )
        # Concatenate cells, not channels.
        merged_mat <- do.call(
            rbind,
            matrices
        )
        rownames(merged_mat) <- NULL
        n_events <- nrow(merged_mat)
        stopifnot(
            n_events == sum(well_meta$N_Events)
        )
        # ----------------------------------------------------
        # 7.2. Generate unique global event identifiers
        # ----------------------------------------------------
        EventKey <- event_offset + seq_len(n_events)
        merged_mat <- cbind(
            merged_mat,
            EventKey = EventKey
        )
        # ----------------------------------------------------
        # 7.3. Generate cell-level metadata
        # ----------------------------------------------------
        source_idx <- rep(
            seq_len(nrow(well_meta)),
            times = well_meta$N_Events
        )
        cell_meta <- well_meta[
            source_idx,
            metadata_cols,
            drop = FALSE
        ]
        cell_meta$EventKey <- EventKey
        cell_meta$CellID <- paste0(
            "Cell_",
            EventKey
        )
        # Row number within the original FCS export.
        cell_meta$Source_event <- sequence(
            well_meta$N_Events
        )
        # Row number within the merged FCS file.
        cell_meta$Merged_event <- seq_len(
            n_events
        )
        rownames(cell_meta) <- NULL
        cell_meta <- cell_meta %>%
            dplyr::relocate(
                EventKey,
                CellID,
                FileID,
                WellID,
                Source_event,
                Merged_event
            )
        stopifnot(
            nrow(cell_meta) == nrow(merged_mat),
            all(
                cell_meta$EventKey ==
                    merged_mat[, "EventKey"]
            )
        )
        # ------------------------------------------------------------
        # 7.4. Create flowFrame and preserve antibody descriptions
        # ------------------------------------------------------------

        merged_ff <- flowCore::flowFrame(
            exprs = merged_mat
        )

        # Retrieve original channel descriptions

        original_parameters <- Biobase::pData(
            flowCore::parameters(reference_ff)
        )

        channel_descriptions <- setNames(
            as.character(original_parameters$desc),
            as.character(original_parameters$name)
        )

        # Assign a common exploratory channel description

        channel_descriptions[exploratory_channel] <- "Legend"

        # EventKey is a newly generated identifier

        channel_descriptions["EventKey"] <- NA_character_

        # Preserve descriptions in the merged FCS

        merged_ff@parameters$desc <- unname(
            channel_descriptions[colnames(merged_mat)]
        )
        # ----------------------------------------------------
        # 7.5. Export merged FCS
        # ----------------------------------------------------
        output_file <- file.path(
            output_dir,
            merged_filename
        )
        flowCore::write.FCS(
            merged_ff,
            filename = output_file,
            what = "numeric"
        )
        # ----------------------------------------------------
        # 7.6. Read exported FCS back for validation
        # ----------------------------------------------------
        export_pass <- NA
        max_absolute_difference <- NA_real_
        if (validate_export) {
            check_ff <- flowCore::read.FCS(
                filename = output_file,
                transformation = FALSE,
                truncate_max_range = FALSE,
                alter.names = FALSE,
                ignore.text.offset = FALSE,
                min.limit = NULL
            )
            check_mat <- flowCore::exprs(
                check_ff
            )
            stopifnot(
                identical(
                    dim(check_mat),
                    dim(merged_mat)
                ),
                identical(
                    unname(colnames(check_mat)),
                    unname(colnames(merged_mat))
                ),
                all(is.finite(check_mat))
            )
            # Event identifiers must be preserved exactly.
            stopifnot(
                all(
                    check_mat[, "EventKey"] ==
                        EventKey
                )
            )
            # Allow only small float32 rounding differences.
            difference <- abs(
                check_mat - merged_mat
            )
            max_absolute_difference <- max(
                difference
            )
            export_pass <- all(
                difference <=
                    1e-6 * pmax(1, abs(merged_mat))
            )
            if (!export_pass) {
                stop(
                    "Fluorescence export validation failed: ",
                    merged_filename
                )
            }
        }
        # ----------------------------------------------------
        # 7.7. Store metadata and merging summary
        # ----------------------------------------------------
        Cell_metadata_list[[i]] <- cell_meta
        Merge_summary_list[[i]] <- tibble::tibble(
            WellID = well_id,
            Merged_filename = merged_filename,
            Infinity_target =
                Infinity_annotation$Infinity_target[i],
            Infinity_isotype =
                Infinity_annotation$Infinity_isotype[i],
            N_Original_FCS = nrow(well_meta),
            N_Groups = dplyr::n_distinct(well_meta$Group),
            N_Events = n_events,
            N_Channels = ncol(merged_mat),
            EventKey_min = min(EventKey),
            EventKey_max = max(EventKey),
            Export_pass = export_pass,
            Max_absolute_difference =
                max_absolute_difference
        )
        event_offset <- event_offset + n_events
        if (
            verbose &&
            (
                i == 1L ||
                i %% 20L == 0L ||
                i == length(merged_filenames)
            )
        ) {
            message(
                "[", i, "/", length(merged_filenames), "] ",
                merged_filename,
                " | ",
                Infinity_annotation$Infinity_target[i],
                " | ",
                n_events,
                " cells"
            )
        }
    }
    # --------------------------------------------------------
    # 8. Combine final metadata and merging summary
    # --------------------------------------------------------
    Cell_metadata <- dplyr::bind_rows(
        Cell_metadata_list
    )
    Merge_summary <- dplyr::bind_rows(
        Merge_summary_list
    )
    # --------------------------------------------------------
    # 9. Final consistency checks
    # --------------------------------------------------------
    exported_files <- list.files(
        output_dir,
        pattern = "\\.fcs$",
        recursive = TRUE,
        ignore.case = TRUE
    )
    stopifnot(
        nrow(Cell_metadata) == total_events,
        !anyDuplicated(Cell_metadata$EventKey),
        !anyDuplicated(Cell_metadata$CellID),
        identical(
            as.numeric(Cell_metadata$EventKey),
            as.numeric(seq_len(total_events))
        ),
        nrow(Merge_summary) == nrow(Infinity_annotation),
        sum(Merge_summary$N_Events) == total_events,
        setequal(
            exported_files,
            merged_filenames
        )
    )
    if (validate_export) {
        stopifnot(all(Merge_summary$Export_pass))
    }
    # Confirm cell numbers for each original FCS export.
    observed_counts <- Cell_metadata %>%
        dplyr::count(FileID, name = "N_Merged_events")
    count_validation <- meta %>%
        dplyr::select(FileID, N_Events) %>%
        dplyr::left_join(
            observed_counts,
            by = "FileID"
        )
    stopifnot(
        !anyNA(count_validation$N_Merged_events),
        all(
            count_validation$N_Events ==
                count_validation$N_Merged_events
        )
    )
    # --------------------------------------------------------
    # 10. Summarize merged data
    # --------------------------------------------------------
    Group_summary <- Cell_metadata %>%
        dplyr::group_by(Group, Type) %>%
        dplyr::summarise(
            N_Wells = dplyr::n_distinct(WellID),
            N_Events = dplyr::n(),
            .groups = "drop"
        )
    Overall_summary <- tibble::tibble(
        N_Original_FCS = nrow(meta),
        N_Merged_FCS = length(merged_filenames),
        N_Antibodies = sum(
            Infinity_annotation$Infinity_target !=
                Infinity_annotation$Infinity_isotype
        ),
        N_Isotypes = sum(
            Infinity_annotation$Infinity_target ==
                Infinity_annotation$Infinity_isotype
        ),
        N_Events = total_events,
        N_Original_channels = length(CHANNELS),
        N_Merged_channels = length(CHANNELS) + 1L,
        All_exports_pass = if (validate_export) {
            all(Merge_summary$Export_pass)
        } else {
            NA
        }
    )
    # --------------------------------------------------------
    # 11. Print final summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("InfinityFlow FCS merging completed\n")
        cat("========================================\n")
        print(
            t(as.data.frame(Overall_summary)),
            quote = FALSE
        )
        cat("\nCell numbers by group:\n")
        print(
            as.data.frame(Group_summary),
            row.names = FALSE
        )
        cat("\nOutput directory:\n")
        cat(output_dir, "\n")
        cat("========================================\n")
    }
    # --------------------------------------------------------
    # 12. Return essential outputs
    # --------------------------------------------------------
    return(list(
        FCS_dir = output_dir,
        Channels = c(
            CHANNELS,
            "EventKey"
        ),
        Cell_metadata = Cell_metadata,
        Merge_summary = Merge_summary,
        Group_summary = Group_summary,
        Overall_summary = Overall_summary
    ))
}

# ============================================================
# Retrieve InfinityFlow channels for manual annotation
# ============================================================

#' Automatically retrieve InfinityFlow channel annotation
#'
#' @description Requires flowCore and Biobase. Reads the first representative FCS
#'   file without transforming, truncating or renaming acquisition channels. Returns
#'   channel names and marker descriptions with every type left unassigned for manual
#'   annotation. Empty or whitespace-only descriptions become NA; other descriptions
#'   are preserved. The function does not scan all files or assign backbone,
#'   exploratory or discard roles. Reads only; no files or global settings are changed.
#' @param fcs_dir Character scalar. Directory containing FCS files directly; the
#'   search is not recursive and the .fcs extension is matched ignoring case. The
#'   first file returned by list.files() supplies the representative parameter table.
#'   An error is raised when no FCS files are found.
#' @param verbose Logical scalar; default TRUE. Print the reference basename,
#'   number of channels and retrieved table. No interactive prompts are used.
#' @return A data.frame with character columns name (unique, nonmissing acquisition
#'   channel names), desc (original marker descriptions, with blank values converted
#'   to NA) and type (NA_character_ for every channel, including EventKey when present).
#'   Original parameter order and row names are retained. Manually assign the type
#'   column before downstream use; EventKey is a provenance identifier and should
#'   be marked discard, not used as an input feature.
#' @examples
#' \dontrun{
#' backbone_specification <- get_backbone_specification(Merged_FCS$FCS_dir)
#' backbone_specification
#' # Example manual annotation; replace channel names for your panel.
#' backbone_specification$type <- "discard"
#' backbone_specification$type[backbone_specification$name %in% c("FITC-A", "APC-A")] <- "backbone"
#' backbone_specification$type[backbone_specification$name == "PE-A"] <- "exploratory"
#' }
get_backbone_specification <- function(fcs_dir, verbose = TRUE) {
    if (!requireNamespace("flowCore", quietly = TRUE)) stop("The flowCore package is required.")
    if (!requireNamespace("Biobase", quietly = TRUE)) stop("The Biobase package is required.")
    fcs_files <- list.files(
        fcs_dir, pattern = "\\.fcs$", full.names = TRUE, ignore.case = TRUE
    )
    if (!length(fcs_files)) stop("No FCS files found in: ", fcs_dir)
    # Read one representative file without modifying its acquisition values.
    ff <- flowCore::read.FCS(
        filename = fcs_files[1], transformation = FALSE,
        truncate_max_range = FALSE, alter.names = FALSE, min.limit = NULL
    )
    backbone_specification <- Biobase::pData(flowCore::parameters(ff))[
        , c("name", "desc"), drop = FALSE
    ]
    backbone_specification$name <- as.character(backbone_specification$name)
    backbone_specification$desc <- as.character(backbone_specification$desc)
    # Preserve real descriptions and normalize only blank descriptions.
    backbone_specification$desc[
        !is.na(backbone_specification$desc) & trimws(backbone_specification$desc) == ""
    ] <- NA_character_
    backbone_specification$type <- NA_character_
    stopifnot(
        !anyNA(backbone_specification$name),
        !anyDuplicated(backbone_specification$name)
    )
    if (verbose) {
        cat("Reference FCS:", basename(fcs_files[1]), "\n")
        cat("Number of channels:", nrow(backbone_specification), "\n\n")
        print(backbone_specification)
    }
    return(backbone_specification)
}

# ============================================================
# Post-InfinityFlow QC1: cell recovery and identity
# ============================================================

#' Post-InfinityFlow QC1: cell recovery and identity
#'
#' @description Requires dplyr, tidyr, tibble, ggplot2 and scales. Aligns original cell metadata
#'   to input/prediction rows by the unmodified event identifier and rejects training/prediction
#'   overlap or mismatched event order. Reports original, parsed, training, testing and
#'   predicted counts by well/group. Checks a 50 percent per-well training convention
#'   (floor(N_Input / 2)) and warns on deviations; this is a diagnostic assumption, not a
#'   configurable split rule. Optional transformed and background-corrected matrices receive
#'   alignment checks only. Does not run, train or transform an InfinityFlow model. Reads no
#'   files, writes no files and does not modify inputs.
#' @param xp Nonempty numeric input matrix used by InfinityFlow, with one row per parsed cell
#'   and an untransformed unique finite event_col. Its row order defines pe, train_set and
#'   sampling_preds.
#' @param pe Character vector or factor of merged FCS filenames, one per xp row. Must equal
#'   Merged_filename after matching Cell_metadata by event identity.
#' @param train_set Vector with one binary value per xp row: 1 = training, 0 = testing.
#'   Prediction indices must select testing cells only.
#' @param sampling_preds Logical vector of length nrow(xp), or unique one-based integer indices
#'   into xp. The selected order must match Pred_raw rows exactly.
#' @param Cell_metadata Original merged cell metadata from merge_fcs_for_infinityflow().
#'   Required columns: event_col, group_col, Merged_filename, WellID, Infinity_target,
#'   Infinity_isotype and Type. Event identities must be unique/nonmissing and group labels
#'   nonmissing.
#' @param Pred_raw Numeric prediction matrix with rows in sampling_preds order and an unchanged
#'   event_col. Row count and identity order must match the selected input cells.
#' @param Pred_bgc NULL (default), or optional background-corrected prediction matrix with the
#'   same number of prediction rows. If event_col is present, identity order is checked; if
#'   absent, only row count is checked and a warning is issued.
#' @param xp_scaled NULL (default), or transformed input matrix in exactly the same row order as
#'   xp. Its event_col must remain unchanged; this argument validates alignment, not
#'   transformation correctness.
#' @param group_col Character scalar; default "Tissue". Cell_metadata column defining biological
#'   groups. Output metadata receives a Group factor in expected_groups order.
#' @param event_col Character scalar; default "EventKey". Provenance column shared by metadata,
#'   input and predictions. Must retain original event identifiers through transformations.
#' @param tissue_label_channel Character scalar; default "CFSE". Optional channel in xp for
#'   descriptive input-versus-predicted group distributions. NULL disables this check; an
#'   unavailable channel produces a warning and skips it.
#' @param expected_groups NULL (default) uses group labels in Cell_metadata encounter order;
#'   otherwise a unique nonmissing character vector containing exactly the metadata groups, in
#'   desired display order.
#' @param min_test_cells Positive integer scalar; default 20. Minimum predicted held-out cells
#'   per original well/group for recovery support status Pass.
#' @param require_all_input Logical scalar; default TRUE. Require xp to contain exactly the
#'   original metadata event set. FALSE permits a subset, while retaining original-cell reports
#'   and unmatched/unparsed counts.
#' @param cofactor Positive finite numeric scalar; default 150. Used only for asinh(raw
#'   tissue-label expression / cofactor) in descriptive fluorescence plots.
#' @param colours NULL (default) generates a named scales hue palette; otherwise a named color
#'   vector covering all expected groups. Resolved colors are returned in Settings.
#' @param verbose Logical scalar; default TRUE. Print recovery, group composition and
#'   validation-support summaries.
#' @return A named list containing:
#' \describe{
#' \item{Overall_summary}{One-row original/input/training/testing/predicted cell and well
#'   counts, recovery percentages, alignment flags and training-split diagnostics.}
#' \item{Group_summary}{Stage cell counts, fractions, composition changes and recovery
#'   percentages by biological group.}
#' \item{Group_type_summary}{Stage counts, per-well prediction support and recovery percentages
#'   by group and well type.}
#' \item{Well_summary}{Per-well totals, group support, all-group pass flag and expected/observed
#'   50 percent training-split diagnostics.}
#' \item{Well_group_summary}{Per-original-well/group stage counts, unparsed/unpredicted test
#'   counts, percentages and QC_status/pass. Does not invent combinations absent from
#'   Cell_metadata.}
#' \item{Low_cell_groups}{Well/group rows failing recovery support, including zero input or
#'   prediction cells.}
#' \item{Failed_wells}{Wells without passing support in every expected group.}
#' \item{Training_split_failures}{Wells whose training count differs from floor(N_Input / 2).}
#' \item{Tissue_label_summary}{Optional group/stage cell counts, raw/asinh medians and asinh
#'   IQR; NULL when disabled or channel absent.}
#' \item{Input_metadata}{Cell_metadata reordered to xp, with Group, Training, Testing, Predicted
#'   and InfinityFlow_row.}
#' \item{Predicted_metadata}{Input_metadata in exact prediction-row order, plus Prediction_row;
#'   all rows are held out.}
#' \item{pred_idx}{Unique one-based input-row indices in the prediction order.}
#' \item{plots}{Named ggplot list: Cell_numbers, Cells_per_well, Prediction_recovery,
#'   Group_composition, Test_cell_support and optional Tissue_label (NULL if
#'   disabled/unavailable).}
#' \item{Settings}{Group/event/label channel names, expected-group order, support threshold,
#'   full-input policy, cofactor and resolved colors.}
#' }
#' @examples
#' \dontrun{
#' Cell_recovery_QC <- qc_cell_recovery(xp, pe, train_set, sampling_preds, Merged_FCS$Cell_metadata, Pred_raw, Pred_bgc = Pred_bgc, xp_scaled = xp_scaled)
#' Cell_recovery_QC$Overall_summary
#' Cell_recovery_QC$Low_cell_groups
#' }
qc_cell_recovery <- function(
    xp,
    pe,
    train_set,
    sampling_preds,
    Cell_metadata,
    Pred_raw,
    Pred_bgc = NULL,
    xp_scaled = NULL,
    group_col = "Tissue",
    event_col = "EventKey",
    tissue_label_channel = "CFSE",
    expected_groups = NULL,
    min_test_cells = 20L,
    require_all_input = TRUE,
    cofactor = 150,
    colours = NULL,
    verbose = TRUE
) {
    # Keep all dependencies local so a single source() call is sufficient.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("scales", quietly = TRUE)) stop("The scales package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Validate arguments
    # --------------------------------------------------------
    stopifnot(
        all(
            c(
                event_col,
                group_col,
                "Merged_filename",
                "WellID",
                "Infinity_target",
                "Infinity_isotype",
                "Type"
            ) %in% colnames(Cell_metadata)
        ),
        event_col %in% colnames(xp),
        event_col %in% colnames(Pred_raw),
        !anyNA(Cell_metadata[[event_col]]),
        !anyDuplicated(Cell_metadata[[event_col]]),
        !anyNA(Cell_metadata[[group_col]]),
        nrow(xp) > 0L,
        length(min_test_cells) == 1L,
        is.finite(min_test_cells),
        min_test_cells >= 1,
        min_test_cells == floor(min_test_cells),
        length(cofactor) == 1L,
        is.finite(cofactor),
        cofactor > 0
    )
    if (is.null(expected_groups)) {
        expected_groups <- unique(
            as.character(
                Cell_metadata[[group_col]]
            )
        )
    }
    expected_groups <- as.character(
        expected_groups
    )
    stopifnot(
        length(expected_groups) > 0L,
        !anyNA(expected_groups),
        !anyDuplicated(expected_groups),
        setequal(
            expected_groups,
            unique(
                as.character(
                    Cell_metadata[[group_col]]
                )
            )
        )
    )
    if (is.null(colours)) {
        colours <- setNames(
            scales::hue_pal()(
                length(expected_groups)
            ),
            expected_groups
        )
    }
    stopifnot(
        all(
            expected_groups %in% names(colours)
        )
    )
    # --------------------------------------------------------
    # 2. Validate official InfinityFlow data structures
    # --------------------------------------------------------
    n_input <- nrow(xp)
    pe <- as.character(pe)
    train_set <- as.vector(train_set)
    stopifnot(
        length(pe) == n_input,
        length(train_set) == n_input,
        !anyNA(pe),
        !anyNA(train_set),
        all(train_set %in% c(0, 1))
    )
    # --------------------------------------------------------
    # 3. Identify prediction events
    #
    # Supports both integer indices and logical vectors.
    # --------------------------------------------------------
    if (is.logical(sampling_preds)) {
        stopifnot(
            length(sampling_preds) == n_input,
            !anyNA(sampling_preds)
        )
        pred_idx <- which(
            sampling_preds
        )
    } else {
        sampling_preds <- as.vector(
            sampling_preds
        )
        stopifnot(
            is.numeric(sampling_preds),
            all(is.finite(sampling_preds)),
            all(
                sampling_preds ==
                    floor(sampling_preds)
            ),
            all(sampling_preds >= 1),
            all(sampling_preds <= n_input)
        )
        pred_idx <- as.integer(
            sampling_preds
        )
    }
    stopifnot(
        length(pred_idx) > 0L,
        !anyDuplicated(pred_idx),
        all(train_set[pred_idx] == 0),
        nrow(Pred_raw) == length(pred_idx)
    )
    # --------------------------------------------------------
    # 4. Validate EventKey
    # --------------------------------------------------------
    input_event_ids <- as.numeric(
        xp[, event_col]
    )
    predicted_event_ids <- as.numeric(
        Pred_raw[, event_col]
    )
    stopifnot(
        all(is.finite(input_event_ids)),
        !anyDuplicated(input_event_ids),
        !anyDuplicated(predicted_event_ids),
        all(
            input_event_ids %in%
                Cell_metadata[[event_col]]
        ),
        identical(
            predicted_event_ids,
            input_event_ids[pred_idx]
        )
    )
    # Check whether input downsampling occurred.
    if (require_all_input) {
        stopifnot(
            setequal(
                input_event_ids,
                Cell_metadata[[event_col]]
            )
        )
    }
    # --------------------------------------------------------
    # 5. Validate transformed expression
    # --------------------------------------------------------
    scaled_alignment_checked <- FALSE
    if (!is.null(xp_scaled)) {
        stopifnot(
            nrow(xp_scaled) == n_input,
            event_col %in%
                colnames(xp_scaled),
            identical(
                as.numeric(
                    xp_scaled[, event_col]
                ),
                input_event_ids
            )
        )
        scaled_alignment_checked <- TRUE
    }
    # --------------------------------------------------------
    # 6. Validate background-corrected predictions
    # --------------------------------------------------------
    bgc_alignment_checked <- FALSE
    if (!is.null(Pred_bgc)) {
        stopifnot(
            nrow(Pred_bgc) ==
                length(pred_idx)
        )
        if (event_col %in% colnames(Pred_bgc)) {
            stopifnot(
                identical(
                    as.numeric(
                        Pred_bgc[, event_col]
                    ),
                    predicted_event_ids
                )
            )
            bgc_alignment_checked <- TRUE
        } else {
            warning(
                "Pred_bgc does not contain ",
                event_col,
                ". Only row counts were validated."
            )
        }
    }
    # --------------------------------------------------------
    # 7. Recover metadata for parsed input cells
    # --------------------------------------------------------
    metadata_idx <- match(
        input_event_ids,
        Cell_metadata[[event_col]]
    )
    stopifnot(
        !anyNA(metadata_idx)
    )
    Input_metadata <- Cell_metadata[
        metadata_idx,
        ,
        drop = FALSE
    ]
    stopifnot(
        all(
            Input_metadata[[event_col]] ==
                input_event_ids
        ),
        all(
            as.character(
                Input_metadata$Merged_filename
            ) == pe
        )
    )
    Input_metadata$Group <- factor(
        Input_metadata[[group_col]],
        levels = expected_groups
    )
    Input_metadata$Training <-
        train_set == 1
    Input_metadata$Testing <-
        train_set == 0
    Input_metadata$Predicted <-
        seq_len(n_input) %in% pred_idx
    Input_metadata$InfinityFlow_row <-
        seq_len(n_input)
    # --------------------------------------------------------
    # 8. Recover predicted cell metadata
    # --------------------------------------------------------
    Predicted_metadata <- Input_metadata[
        pred_idx,
        ,
        drop = FALSE
    ]
    Predicted_metadata$Prediction_row <-
        seq_len(nrow(Predicted_metadata))
    stopifnot(
        all(
            Predicted_metadata[[event_col]] ==
                predicted_event_ids
        ),
        all(Predicted_metadata$Predicted),
        all(Predicted_metadata$Testing),
        !any(Predicted_metadata$Training)
    )
    # --------------------------------------------------------
    # 9. Map all original input cells to their processing status
    #
    # Includes cells excluded during input downsampling.
    # --------------------------------------------------------
    All_metadata <- as.data.frame(
        Cell_metadata
    )
    All_metadata$Group <- factor(
        All_metadata[[group_col]],
        levels = expected_groups
    )
    All_metadata$Parsed <-
        All_metadata[[event_col]] %in%
        input_event_ids
    All_metadata$Training <-
        All_metadata[[event_col]] %in%
        input_event_ids[train_set == 1]
    All_metadata$Testing <-
        All_metadata[[event_col]] %in%
        input_event_ids[train_set == 0]
    All_metadata$Predicted <-
        All_metadata[[event_col]] %in%
        predicted_event_ids
    # --------------------------------------------------------
    # 10. Summarize cell numbers by well and group
    # --------------------------------------------------------
    Well_group_summary <- All_metadata %>%
        dplyr::group_by(
            Merged_filename,
            WellID,
            Infinity_target,
            Infinity_isotype,
            Type,
            Group
        ) %>%
        dplyr::summarise(
            N_Original = dplyr::n(),
            N_Input = sum(Parsed),
            N_Training = sum(Training),
            N_Testing = sum(Testing),
            N_Predicted = sum(Predicted),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            N_Not_parsed =
                N_Original - N_Input,
            N_Test_not_predicted =
                N_Testing - N_Predicted,
            Input_recovery_pct = dplyr::if_else(
                N_Original > 0,
                100 * N_Input / N_Original,
                NA_real_
            ),
            Training_pct = dplyr::if_else(
                N_Input > 0,
                100 * N_Training / N_Input,
                NA_real_
            ),
            Prediction_pct = dplyr::if_else(
                N_Input > 0,
                100 * N_Predicted / N_Input,
                NA_real_
            ),
            Test_recovery_pct = dplyr::if_else(
                N_Testing > 0,
                100 * N_Predicted / N_Testing,
                NA_real_
            ),
            QC_status = dplyr::case_when(
                N_Input == 0 ~
                    "No input cells",
                N_Predicted == 0 ~
                    "No prediction cells",
                N_Predicted < min_test_cells ~
                    "Insufficient test cells",
                TRUE ~ "Pass"
            ),
            QC_pass = QC_status == "Pass"
        )
    stopifnot(
        all(
            Well_group_summary$N_Input ==
                Well_group_summary$N_Training +
                Well_group_summary$N_Testing
        ),
        all(
            Well_group_summary$N_Predicted <=
                Well_group_summary$N_Testing
        )
    )
    # --------------------------------------------------------
    # 11. Summarize physical wells
    # --------------------------------------------------------
    Well_summary <- Well_group_summary %>%
        dplyr::group_by(
            Merged_filename,
            WellID,
            Infinity_target,
            Infinity_isotype,
            Type
        ) %>%
        dplyr::summarise(
            N_Groups = dplyr::n_distinct(Group),
            N_Original = sum(N_Original),
            N_Input = sum(N_Input),
            N_Training = sum(N_Training),
            N_Testing = sum(N_Testing),
            N_Predicted = sum(N_Predicted),
            Min_group_predicted = min(
                N_Predicted
            ),
            Max_group_predicted = max(
                N_Predicted
            ),
            N_Groups_pass = sum(QC_pass),
            All_groups_pass =
                N_Groups == length(expected_groups) &&
                all(QC_pass),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Prediction_pct = dplyr::if_else(
                N_Input > 0,
                100 * N_Predicted / N_Input,
                NA_real_
            ),
            Expected_training = floor(
                N_Input / 2
            ),
            Training_split_pass =
                N_Training == Expected_training
        )
    # --------------------------------------------------------
    # 12. Summarize by group and antibody type
    # --------------------------------------------------------
    Group_type_summary <- Well_group_summary %>%
        dplyr::group_by(
            Group,
            Type
        ) %>%
        dplyr::summarise(
            N_Wells = dplyr::n_distinct(
                WellID
            ),
            N_Original = sum(N_Original),
            N_Input = sum(N_Input),
            N_Training = sum(N_Training),
            N_Testing = sum(N_Testing),
            N_Predicted = sum(N_Predicted),
            Median_predicted_per_well = median(
                N_Predicted
            ),
            N_Wells_pass = sum(QC_pass),
            N_Wells_failed = sum(!QC_pass),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Prediction_pct = dplyr::if_else(
                N_Input > 0,
                100 * N_Predicted / N_Input,
                NA_real_
            ),
            Test_recovery_pct = dplyr::if_else(
                N_Testing > 0,
                100 * N_Predicted / N_Testing,
                NA_real_
            )
        )
    # --------------------------------------------------------
    # 13. Summarize by experimental group
    # --------------------------------------------------------
    Group_summary <- Group_type_summary %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Original = sum(N_Original),
            N_Input = sum(N_Input),
            N_Training = sum(N_Training),
            N_Testing = sum(N_Testing),
            N_Predicted = sum(N_Predicted),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Original_fraction =
                N_Original /
                sum(N_Original),
            Input_fraction =
                N_Input /
                sum(N_Input),
            Predicted_fraction =
                N_Predicted /
                sum(N_Predicted),
            Fraction_change_pct =
                100 * (
                    Predicted_fraction -
                    Input_fraction
                ),
            Prediction_pct = dplyr::if_else(
                N_Input > 0,
                100 * N_Predicted / N_Input,
                NA_real_
            ),
            Test_recovery_pct = dplyr::if_else(
                N_Testing > 0,
                100 * N_Predicted / N_Testing,
                NA_real_
            )
        )
    # --------------------------------------------------------
    # 14. Overall summary
    # --------------------------------------------------------
    Overall_summary <- tibble::tibble(
        N_Original_cells = nrow(Cell_metadata),
        N_Input_cells = n_input,
        N_Training_cells = sum(
            train_set == 1
        ),
        N_Testing_cells = sum(
            train_set == 0
        ),
        N_Predicted_cells = length(
            pred_idx
        ),
        N_Original_wells = dplyr::n_distinct(
            Cell_metadata$WellID
        ),
        N_Predicted_wells = dplyr::n_distinct(
            Predicted_metadata$WellID
        ),
        N_Antibodies = sum(
            Well_summary$Type == "Antibody"
        ),
        N_Isotypes = sum(
            Well_summary$Type == "Isotype"
        ),
        Input_recovery_pct =
            100 * n_input /
            nrow(Cell_metadata),
        Prediction_pct =
            100 * length(pred_idx) /
            n_input,
        Test_recovery_pct =
            100 * length(pred_idx) /
            sum(train_set == 0),
        Event_alignment_pass = TRUE,
        Training_prediction_overlap = sum(
            train_set[pred_idx] == 1
        ),
        All_training_splits_pass = all(
            Well_summary$Training_split_pass
        ),
        Scaled_alignment_checked =
            scaled_alignment_checked,
        BGC_alignment_checked =
            bgc_alignment_checked
    )
    # --------------------------------------------------------
    # 15. Identify wells with insufficient validation cells
    # --------------------------------------------------------
    Low_cell_groups <- Well_group_summary %>%
        dplyr::filter(
            !QC_pass
        ) %>%
        dplyr::arrange(
            N_Predicted
        )
    Failed_wells <- Well_summary %>%
        dplyr::filter(
            !All_groups_pass
        ) %>%
        dplyr::arrange(
            Min_group_predicted
        )
    Training_split_failures <- Well_summary %>%
        dplyr::filter(
            !Training_split_pass
        )
    if (nrow(Training_split_failures) > 0L) {
        warning(
            "Unexpected training split detected in ",
            nrow(Training_split_failures),
            " wells."
        )
    }
    # --------------------------------------------------------
    # 16. Plot 1: cell numbers across processing stages
    # --------------------------------------------------------
    Stage_order <- c(
        "Original",
        "Input",
        "Training",
        "Testing",
        "Predicted"
    )
    Stage_labels <- c(
        N_Original = "Original",
        N_Input = "Input",
        N_Training = "Training",
        N_Testing = "Testing",
        N_Predicted = "Predicted"
    )
    Cell_number_plot_data <- Group_type_summary %>%
        tidyr::pivot_longer(
            cols = dplyr::all_of(
                names(Stage_labels)
            ),
            names_to = "Stage",
            values_to = "N_Cells"
        ) %>%
        dplyr::mutate(
            Stage = factor(
                unname(
                    Stage_labels[Stage]
                ),
                levels = Stage_order
            )
        )
    p_cell_numbers <- ggplot2::ggplot(
        Cell_number_plot_data,
        ggplot2::aes(
            x = Stage,
            y = N_Cells,
            fill = Group
        )
    ) +
        ggplot2::geom_col(
            width = 0.7,
            position = ggplot2::position_dodge(
                width = 0.8
            )
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_y"
        ) +
        ggplot2::scale_fill_manual(
            values = colours
        ) +
        ggplot2::scale_y_continuous(
            labels = scales::label_comma(),
            expand = ggplot2::expansion(
                mult = c(0, 0.1)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Number of cells",
            title = "InfinityFlow cell recovery"
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 35,
                hjust = 1
            )
        )
    # --------------------------------------------------------
    # 17. Plot 2: cell numbers per physical well
    # --------------------------------------------------------
    Cell_number_per_well <- Well_group_summary %>%
        tidyr::pivot_longer(
            cols = c(
                N_Input,
                N_Training,
                N_Testing,
                N_Predicted
            ),
            names_to = "Stage",
            values_to = "N_Cells"
        ) %>%
        dplyr::mutate(
            Stage = factor(
                unname(
                    Stage_labels[Stage]
                ),
                levels = Stage_order[-1]
            )
        )
    p_cells_per_well <- ggplot2::ggplot(
        Cell_number_per_well,
        ggplot2::aes(
            x = Group,
            y = N_Cells,
            fill = Group
        )
    ) +
        ggplot2::geom_violin(
            trim = TRUE,
            alpha = 0.6,
            linewidth = 0.3
        ) +
        ggplot2::geom_boxplot(
            width = 0.12,
            outlier.shape = NA,
            fill = "white",
            linewidth = 0.4
        ) +
        ggplot2::geom_jitter(
            width = 0.12,
            size = 0.7,
            alpha = 0.4
        ) +
        ggplot2::facet_grid(
            Type ~ Stage,
            scales = "free_y"
        ) +
        ggplot2::scale_fill_manual(
            values = colours
        ) +
        ggplot2::scale_y_continuous(
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::expand_limits(y = 0) +
        ggplot2::labs(
            x = NULL,
            y = "Cells per well",
            title = "Cell numbers per physical well"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 18. Plot 3: prediction recovery rate per well
    # --------------------------------------------------------
    p_prediction_recovery <- ggplot2::ggplot(
        Well_group_summary,
        ggplot2::aes(
            x = Group,
            y = Prediction_pct,
            fill = Group
        )
    ) +
        ggplot2::geom_hline(
            yintercept = 50,
            linetype = "dashed",
            colour = "#999999"
        ) +
        ggplot2::geom_violin(
            alpha = 0.6,
            trim = TRUE,
            linewidth = 0.3
        ) +
        ggplot2::geom_boxplot(
            width = 0.12,
            outlier.shape = NA,
            fill = "white"
        ) +
        ggplot2::geom_jitter(
            width = 0.12,
            size = 0.8,
            alpha = 0.4
        ) +
        ggplot2::facet_wrap(~ Type) +
        ggplot2::scale_fill_manual(
            values = colours
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, 100),
            breaks = seq(0, 100, 25)
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Predicted / input cells (%)",
            title = "Prediction recovery per well"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 19. Plot 4: group composition
    # --------------------------------------------------------
    Composition_plot_data <- Group_summary %>%
        tidyr::pivot_longer(
            cols = c(
                N_Original,
                N_Input,
                N_Training,
                N_Testing,
                N_Predicted
            ),
            names_to = "Stage",
            values_to = "N_Cells"
        ) %>%
        dplyr::mutate(
            Stage = factor(
                unname(
                    Stage_labels[Stage]
                ),
                levels = Stage_order
            )
        ) %>%
        dplyr::group_by(Stage) %>%
        dplyr::mutate(
            Fraction = N_Cells /
                sum(N_Cells)
        ) %>%
        dplyr::ungroup()
    p_group_composition <- ggplot2::ggplot(
        Composition_plot_data,
        ggplot2::aes(
            x = Stage,
            y = Fraction,
            fill = Group
        )
    ) +
        ggplot2::geom_col(
            width = 0.7
        ) +
        ggplot2::geom_text(
            ggplot2::aes(
                label = scales::percent(
                    Fraction,
                    accuracy = 0.1
                )
            ),
            position = ggplot2::position_stack(
                vjust = 0.5
            ),
            colour = "white",
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = colours
        ) +
        ggplot2::scale_y_continuous(
            labels = scales::label_percent(),
            expand = ggplot2::expansion(
                mult = c(0, 0)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Cell composition",
            title = "Group composition across stages"
        ) +
        theme_cell()
    # --------------------------------------------------------
    # 20. Plot 5: number of held-out prediction cells
    # --------------------------------------------------------
    p_test_cell_support <- ggplot2::ggplot(
        Well_group_summary,
        ggplot2::aes(
            x = Group,
            y = N_Predicted,
            fill = Group
        )
    ) +
        ggplot2::geom_hline(
            yintercept = min_test_cells,
            linetype = "dashed",
            colour = "#D95F5F"
        ) +
        ggplot2::geom_violin(
            trim = TRUE,
            alpha = 0.6,
            linewidth = 0.3
        ) +
        ggplot2::geom_boxplot(
            width = 0.12,
            outlier.shape = NA,
            fill = "white"
        ) +
        ggplot2::geom_jitter(
            width = 0.12,
            size = 0.8,
            alpha = 0.5
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_y"
        ) +
        ggplot2::scale_fill_manual(
            values = colours
        ) +
        ggplot2::expand_limits(y = 0) +
        ggplot2::labs(
            x = NULL,
            y = "Held-out prediction cells per well",
            title = "Prediction validation support",
            subtitle = paste0(
                "Minimum cells per group = ",
                min_test_cells
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 21. Tissue-label fluorescence QC
    #
    # For the current experiment: CFSE.
    # Uses original measurements from xp, not imputation.
    # --------------------------------------------------------
    Tissue_label_summary <- NULL
    Tissue_label_plot_data <- NULL
    p_tissue_label <- NULL
    if (!is.null(tissue_label_channel)) {
        if (
            tissue_label_channel %in%
            colnames(xp)
        ) {
            label_expression <- as.numeric(
                xp[, tissue_label_channel]
            )
            Tissue_label_plot_data <- dplyr::bind_rows(
                tibble::tibble(
                    Group = Input_metadata$Group,
                    Stage = "Input",
                    Expression = label_expression
                ),
                tibble::tibble(
                    Group = Predicted_metadata$Group,
                    Stage = "Predicted",
                    Expression =
                        label_expression[pred_idx]
                )
            ) %>%
                dplyr::filter(
                    is.finite(Expression)
                ) %>%
                dplyr::mutate(
                    Expression_asinh = asinh(
                        Expression / cofactor
                    ),
                    Stage = factor(
                        Stage,
                        levels = c(
                            "Input",
                            "Predicted"
                        )
                    )
                )
            Tissue_label_summary <-
                Tissue_label_plot_data %>%
                dplyr::group_by(
                    Group,
                    Stage
                ) %>%
                dplyr::summarise(
                    N_Cells = dplyr::n(),
                    Median_expression = median(
                        Expression
                    ),
                    Median_asinh = median(
                        Expression_asinh
                    ),
                    IQR_asinh = stats::IQR(
                        Expression_asinh
                    ),
                    .groups = "drop"
                )
            p_tissue_label <- ggplot2::ggplot(
                Tissue_label_plot_data,
                ggplot2::aes(
                    x = Expression_asinh,
                    colour = Group,
                    fill = Group
                )
            ) +
                ggplot2::geom_density(
                    alpha = 0.3,
                    linewidth = 0.7
                ) +
                ggplot2::facet_wrap(
                    ~ Stage,
                    ncol = 2
                ) +
                ggplot2::scale_fill_manual(
                    values = colours
                ) +
                ggplot2::scale_colour_manual(
                    values = colours
                ) +
                ggplot2::labs(
                    x = paste0(
                        tissue_label_channel,
                        " [asinh(x / ",
                        cofactor,
                        ")]"
                    ),
                    y = "Density",
                    title = paste0(
                        tissue_label_channel,
                        " distribution before and after prediction"
                    )
                ) +
                theme_cell()
        } else {
            warning(
                "Tissue-label channel not found: ",
                tissue_label_channel,
                ". Skipping fluorescence QC."
            )
        }
    }
    # --------------------------------------------------------
    # 22. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat(
            "\n========================================\n"
        )
        cat(
            "QC1. InfinityFlow cell recovery\n"
        )
        cat(
            "========================================\n\n"
        )
        print(
            t(as.data.frame(Overall_summary)),
            quote = FALSE
        )
        cat("\nGroup summary:\n")
        print(
            as.data.frame(Group_summary),
            row.names = FALSE
        )
        cat("\nGroup and antibody type:\n")
        print(
            as.data.frame(Group_type_summary),
            row.names = FALSE
        )
        cat("\nValidation support:\n")
        print(
            Well_group_summary %>%
                dplyr::count(
                    Type,
                    Group,
                    QC_status
                ),
            n = Inf
        )
        cat(
            "\n========================================\n"
        )
    }
    # --------------------------------------------------------
    # 23. Return QC outputs
    # --------------------------------------------------------
    return(list(
        Overall_summary =
            Overall_summary,
        Group_summary =
            Group_summary,
        Group_type_summary =
            Group_type_summary,
        Well_summary =
            Well_summary,
        Well_group_summary =
            Well_group_summary,
        Low_cell_groups =
            Low_cell_groups,
        Failed_wells =
            Failed_wells,
        Training_split_failures =
            Training_split_failures,
        Tissue_label_summary =
            Tissue_label_summary,
        Input_metadata =
            Input_metadata,
        Predicted_metadata =
            Predicted_metadata,
        pred_idx =
            pred_idx,
        plots = list(
            Cell_numbers =
                p_cell_numbers,
            Cells_per_well =
                p_cells_per_well,
            Prediction_recovery =
                p_prediction_recovery,
            Group_composition =
                p_group_composition,
            Test_cell_support =
                p_test_cell_support,
            Tissue_label =
                p_tissue_label
        ),
        Settings = list(
            group_col = group_col,
            event_col = event_col,
            expected_groups = expected_groups,
            tissue_label_channel =
                tissue_label_channel,
            min_test_cells = min_test_cells,
            require_all_input = require_all_input,
            cofactor = cofactor,
            colours = colours
        )
    ))
}


# ============================================================
# Post-InfinityFlow QC2: held-out prediction accuracy
# ============================================================

#' Post-InfinityFlow QC2: held-out prediction accuracy
#'
#' @description Requires dplyr, tidyr, tibble and ggplot2. Scores raw target predictions only on
#'   held-out cells from their original measured FCS well, both pooled (Group = All) and
#'   separately for every expected group. All is a reserved group label. Nonfinite pairs are
#'   excluded and counted. Reports correlations, predictive R2, RMSE, MAE, signed
#'   prediction-minus-measurement bias and predicted/measured SD ratio. Undefined correlations
#'   or R2 fail QC; SD ratio below 0.5 is descriptive compression. Optional AUC uses average
#'   ranks for ties and requires sufficient positive/negative support. Does not score
#'   background-corrected predictions or fit a model. Writes no files and does not modify
#'   inputs.
#' @param Cell_recovery_QC List from qc_cell_recovery(), including aligned Predicted_metadata,
#'   pred_idx and Settings. Prediction rows must be testing-only and retain expected groups.
#' @param Pred_raw Numeric prediction matrix with unchanged event identifier and one prediction
#'   column per merged FCS filename in Infinity_annotation. Rows must align exactly with
#'   recovery metadata. If exploratory_channel is retained, it must match transformed measured
#'   values.
#' @param xp_scaled Transformed input matrix in original xp order, containing the unchanged
#'   event identifier and measured exploratory_channel. Use the same scale as Pred_raw; no
#'   transformations are performed here.
#' @param Infinity_annotation Nonempty data.frame containing Infinity_target and
#'   Infinity_isotype with merged filenames as row names. Filenames and targets must be
#'   unique/nonmissing; every isotype reference must be among retained targets. Filename columns
#'   in Pred_raw identify modeled targets.
#' @param exploratory_channel Character scalar; default "PE-A". Measured exploratory expression
#'   column in xp_scaled, used only for cells originating from each target well.
#' @param min_test_cells Integer scalar at least 3; default 20. Minimum finite
#'   measured/predicted pairs for a group/target to have sufficient validation support.
#' @param spearman_cutoff Numeric scalar from -1 to 1; default 0.3. Minimum Spearman correlation
#'   for QC pass (equality passes).
#' @param r2_cutoff Numeric scalar; default 0. Predictive R2 must be strictly greater than this
#'   value to pass. R2 is 1 - SSE/SST and may be negative; it is not squared correlation.
#' @param positivity_thresholds NULL (default) skips AUC. Otherwise a uniquely named finite
#'   numeric vector keyed by merged FCS filename (not biological target name). Thresholds are on
#'   the transformed measured scale; measured > threshold defines positivity.
#' @param min_auc_class_cells Positive integer scalar; default 5. Minimum finite positive and
#'   negative cells for rank-based AUC evaluation. AUC is descriptive and is not a QC-pass
#'   criterion.
#' @param plot_targets NULL (default) selects pooled-data best/worst antibody and best control
#'   by finite Spearman among sufficiently supported targets. Otherwise known biological target
#'   names for the built-in scatter plot.
#' @param colours NULL (default) inherits recovery-QC group colors; otherwise a named vector
#'   covering all expected groups.
#' @param verbose Logical scalar; default TRUE. Print accuracy summaries, statuses and target
#'   support classes.
#' @return A named list containing:
#' \describe{
#' \item{Prediction_QC}{One row per target and pooled/expected group: source filename/type,
#'   total/finite/nonfinite counts, Pearson, Spearman, R2, RMSE, MAE, Bias, SDs/ratio,
#'   threshold/class counts/AUC, QC_status/pass, support and compression flags.}
#' \item{Prediction_summary}{Accuracy medians and pass/support/AUC counts by well type and
#'   group; core metric medians use sufficiently supported targets.}
#' \item{QC_status_summary}{Counts of target outcomes by type, group and status.}
#' \item{Target_QC}{Per-target all-group/any-group pass flags, minimum support,
#'   passing/insufficient group labels and Support_class.}
#' \item{Target_QC_wide}{Group-specific metric/status columns joined to per-target support
#'   summaries.}
#' \item{Group_comparison}{Two-group Spearman comparison table with minimum pair support and
#'   sufficient/insufficient class; NULL unless exactly two groups.}
#' \item{Heldout_expression}{One row per predicted cell, assigned to its original target:
#'   EventKey, Filename, Target, Isotype, Type, Group, Measured and Predicted. EventKey is the
#'   fixed output column name even when recovery uses a custom event_col.}
#' \item{Insufficient_test_cells}{Pooled/group metric rows with fewer than min_test_cells finite
#'   pairs.}
#' \item{Failed_predictions}{Sufficiently supported rows failing correlation, accuracy or
#'   defined-metric criteria.}
#' \item{Passed_predictions}{Pooled/group metric rows passing QC.}
#' \item{Isotype_prediction_QC}{All pooled/group metric rows for self-referencing controls.}
#' \item{Antibody_prediction_QC}{All pooled/group metric rows for antibody targets.}
#' \item{plots}{Named ggplot list: Prediction_accuracy, optional Group_comparison, QC_status,
#'   optional Measured_vs_predicted and Variance_preservation. Accuracy/variance plots are
#'   NULL without eligible finite supported metrics; scatter is NULL without finite selected
#'   target pairs.}
#' \item{Settings}{Expected groups, exploratory channel, support/correlation/R2 thresholds,
#'   optional positivity thresholds, minimum AUC class support, selected scatter targets and
#'   resolved colors.}
#' }
#' @examples
#' \dontrun{
#' Prediction_accuracy_QC <- qc_prediction_accuracy(Cell_recovery_QC, Pred_raw, xp_scaled, Selection_QC$Infinity_annotation)
#' Prediction_accuracy_QC$Prediction_summary
#' Prediction_accuracy_QC$Target_QC
#' }
qc_prediction_accuracy <- function(
    Cell_recovery_QC,
    Pred_raw,
    xp_scaled,
    Infinity_annotation,
    exploratory_channel = "PE-A",
    min_test_cells = 20L,
    spearman_cutoff = 0.3,
    r2_cutoff = 0,
    positivity_thresholds = NULL,
    min_auc_class_cells = 5L,
    plot_targets = NULL,
    colours = NULL,
    verbose = TRUE
) {
    # Keep all dependencies local so a single source() call is sufficient.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Retrieve QC1 outputs
    # --------------------------------------------------------
    meta <- Cell_recovery_QC$Predicted_metadata
    pred_idx <- Cell_recovery_QC$pred_idx
    GROUP_ORDER <-
        Cell_recovery_QC$Settings$expected_groups
    event_col <-
        Cell_recovery_QC$Settings$event_col
    if (is.null(colours)) {
        colours <- Cell_recovery_QC$Settings$colours
    }
    stopifnot(
        length(GROUP_ORDER) > 0L,
        !"All" %in% GROUP_ORDER,
        all(GROUP_ORDER %in% names(colours)),
        min_test_cells >= 3L,
        spearman_cutoff >= -1,
        spearman_cutoff <= 1,
        min_auc_class_cells >= 1L
    )
    # --------------------------------------------------------
    # 2. Prepare antibody annotation
    # --------------------------------------------------------
    annotation <- tibble::tibble(
        Filename = rownames(Infinity_annotation),
        Target = as.character(
            Infinity_annotation$Infinity_target
        ),
        Isotype = as.character(
            Infinity_annotation$Infinity_isotype
        )
    ) %>%
        dplyr::mutate(
            Type = dplyr::if_else(
                Target == Isotype,
                "Isotype",
                "Antibody"
            )
        )
    stopifnot(
        nrow(annotation) > 0L,
        !anyNA(annotation),
        !anyDuplicated(annotation$Filename),
        !anyDuplicated(annotation$Target),
        all(annotation$Isotype %in% annotation$Target)
    )
    # --------------------------------------------------------
    # 3. Validate prediction data and cell alignment
    # --------------------------------------------------------
    stopifnot(
        all(
            annotation$Filename %in%
                colnames(Pred_raw)
        ),
        exploratory_channel %in%
            colnames(xp_scaled),
        event_col %in% colnames(xp_scaled),
        event_col %in% colnames(Pred_raw),
        nrow(Pred_raw) == nrow(meta),
        nrow(Pred_raw) == length(pred_idx),
        !anyDuplicated(pred_idx),
        all(pred_idx >= 1L),
        all(pred_idx <= nrow(xp_scaled)),
        !anyNA(meta$Group),
        all(meta$Group %in% GROUP_ORDER),
        all(
            meta$Merged_filename %in%
                annotation$Filename
        ),
        all(meta$Testing),
        !any(meta$Training),
        all(meta$Predicted),
        identical(
            as.numeric(Pred_raw[, event_col]),
            as.numeric(meta[[event_col]])
        ),
        identical(
            as.numeric(
                xp_scaled[pred_idx, event_col]
            ),
            as.numeric(meta[[event_col]])
        )
    )
    measured_pe <- as.numeric(
        xp_scaled[pred_idx, exploratory_channel]
    )
    # Confirm that the retained measured PE values
    # agree with the transformed input matrix.
    if (exploratory_channel %in% colnames(Pred_raw)) {
        stopifnot(
            isTRUE(all.equal(
                as.numeric(
                    Pred_raw[, exploratory_channel]
                ),
                measured_pe,
                check.attributes = FALSE
            ))
        )
    }
    # --------------------------------------------------------
    # 4. Optional antibody positivity thresholds
    #
    # Named numeric vector:
    # names = merged FCS filenames
    # values = thresholds on the model's logicle scale
    # --------------------------------------------------------
    if (!is.null(positivity_thresholds)) {
        stopifnot(
            is.numeric(positivity_thresholds),
            !is.null(names(positivity_thresholds)),
            !anyDuplicated(names(positivity_thresholds)),
            all(is.finite(positivity_thresholds)),
            all(
                names(positivity_thresholds) %in%
                    annotation$Filename
            )
        )
    }
    # --------------------------------------------------------
    # 5. Internal prediction metrics function
    # --------------------------------------------------------
    calculate_metrics <- function(
        measured,
        predicted,
        positivity_threshold = NA_real_
    ) {
        n_total <- length(measured)
        keep <- is.finite(measured) &
            is.finite(predicted)
        measured <- measured[keep]
        predicted <- predicted[keep]
        n <- length(measured)
        sd_measured <- if (n >= 2L) {
            stats::sd(measured)
        } else {
            NA_real_
        }
        sd_predicted <- if (n >= 2L) {
            stats::sd(predicted)
        } else {
            NA_real_
        }
        valid_measured <- n >= 3L &&
            isTRUE(sd_measured > 0)
        valid_correlation <- valid_measured &&
            isTRUE(sd_predicted > 0)
        residuals <- predicted - measured
        Pearson <- if (valid_correlation) {
            stats::cor(
                measured,
                predicted,
                method = "pearson"
            )
        } else {
            NA_real_
        }
        Spearman <- if (valid_correlation) {
            stats::cor(
                measured,
                predicted,
                method = "spearman"
            )
        } else {
            NA_real_
        }
        R2 <- if (valid_measured) {
            1 -
                sum(residuals^2) /
                sum((measured - mean(measured))^2)
        } else {
            NA_real_
        }
        RMSE <- if (n > 0L) {
            sqrt(mean(residuals^2))
        } else {
            NA_real_
        }
        MAE <- if (n > 0L) {
            mean(abs(residuals))
        } else {
            NA_real_
        }
        Bias <- if (n > 0L) {
            mean(residuals)
        } else {
            NA_real_
        }
        SD_ratio <- if (valid_measured) {
            sd_predicted / sd_measured
        } else {
            NA_real_
        }
        # ----------------------------------------------------
        # Optional ROC AUC using the Mann-Whitney rank formula
        # ----------------------------------------------------
        AUC <- NA_real_
        N_Positive <- NA_integer_
        N_Negative <- NA_integer_
        if (is.finite(positivity_threshold)) {
            positive <- measured >
                positivity_threshold
            N_Positive <- sum(positive)
            N_Negative <- sum(!positive)
            if (
                N_Positive >= min_auc_class_cells &&
                N_Negative >= min_auc_class_cells
            ) {
                ranks <- rank(
                    predicted,
                    ties.method = "average"
                )
                AUC <- (
                    sum(ranks[positive]) -
                    N_Positive *
                        (N_Positive + 1) / 2
                ) / (
                    N_Positive * N_Negative
                )
            }
        }
        tibble::tibble(
            N_Test_total = n_total,
            N_Test = n,
            N_Nonfinite = n_total - n,
            Pearson = Pearson,
            Spearman = Spearman,
            R2 = R2,
            RMSE = RMSE,
            MAE = MAE,
            Bias = Bias,
            SD_measured = sd_measured,
            SD_predicted = sd_predicted,
            SD_ratio = SD_ratio,
            Positivity_threshold =
                positivity_threshold,
            N_Positive = N_Positive,
            N_Negative = N_Negative,
            AUC = AUC
        )
    }
    # --------------------------------------------------------
    # 6. Evaluate held-out predictions in each original well
    # --------------------------------------------------------
    well_indices <- split(
        seq_len(nrow(meta)),
        as.character(meta$Merged_filename)
    )
    Prediction_QC_list <- vector(
        "list",
        nrow(annotation)
    )
    Heldout_expression_list <- vector(
        "list",
        nrow(annotation)
    )
    for (i in seq_len(nrow(annotation))) {
        filename <- annotation$Filename[i]
        target <- annotation$Target[i]
        isotype <- annotation$Isotype[i]
        type <- annotation$Type[i]
        own_idx <- well_indices[[filename]]
        if (is.null(own_idx)) {
            own_idx <- integer(0)
        }
        threshold <- NA_real_
        if (
            !is.null(positivity_thresholds) &&
            filename %in% names(positivity_thresholds)
        ) {
            threshold <- unname(
                positivity_thresholds[filename]
            )
        }
        # Each cell is evaluated only against the exploratory
        # antibody measured in its original physical well.
        own_measured <- measured_pe[own_idx]
        own_predicted <- as.numeric(
            Pred_raw[own_idx, filename]
        )
        own_groups <- as.character(
            meta$Group[own_idx]
        )
        # Store measured and predicted expression
        # for marker-level diagnostic plots.
        Heldout_expression_list[[i]] <-
            tibble::tibble(
                EventKey =
                    meta[[event_col]][own_idx],
                Filename = filename,
                Target = target,
                Isotype = isotype,
                Type = type,
                Group = own_groups,
                Measured = own_measured,
                Predicted = own_predicted
            )
        # Evaluate pooled and group-specific predictions.
        Prediction_QC_list[[i]] <-
            dplyr::bind_rows(
                lapply(
                    c("All", GROUP_ORDER),
                    function(g) {
                        idx <- if (g == "All") {
                            seq_along(own_idx)
                        } else {
                            which(own_groups == g)
                        }
                        metrics <- calculate_metrics(
                            measured =
                                own_measured[idx],
                            predicted =
                                own_predicted[idx],
                            positivity_threshold =
                                threshold
                        )
                        dplyr::bind_cols(
                            tibble::tibble(
                                Filename = filename,
                                Target = target,
                                Isotype = isotype,
                                Type = type,
                                Group = g
                            ),
                            metrics
                        )
                    }
                )
            )
    }
    Heldout_expression <- dplyr::bind_rows(
        Heldout_expression_list
    )
    stopifnot(
        nrow(Heldout_expression) == nrow(meta),
        !anyDuplicated(Heldout_expression$EventKey)
    )
    # --------------------------------------------------------
    # 7. Assign prediction QC status
    # --------------------------------------------------------
    Prediction_QC <- dplyr::bind_rows(
        Prediction_QC_list
    ) %>%
        dplyr::mutate(
            QC_status = dplyr::case_when(
                N_Test == 0L ~
                    "No test cells",
                N_Test < min_test_cells ~
                    "Insufficient test cells",
                !is.finite(Spearman) |
                    !is.finite(R2) ~
                    "Undefined metrics",
                Spearman < spearman_cutoff ~
                    "Low correlation",
                R2 <= r2_cutoff ~
                    "Low predictive accuracy",
                TRUE ~ "Pass"
            ),
            QC_pass = QC_status == "Pass",
            Sufficient_test_cells =
                N_Test >= min_test_cells,
            SD_compressed =
                SD_ratio < 0.5,
            AUC_status = dplyr::case_when(
                is.na(Positivity_threshold) ~
                    "Threshold not defined",
                !is.finite(AUC) ~
                    "Insufficient positive/negative cells",
                TRUE ~ "Evaluated"
            )
        )
    # --------------------------------------------------------
    # 8. Summarize prediction performance
    #
    # Median metrics are calculated only for groups with
    # sufficient held-out cells and finite metric values.
    # --------------------------------------------------------
    safe_median <- function(x) {
        x <- x[is.finite(x)]
        if (length(x)) {
            median(x)
        } else {
            NA_real_
        }
    }
    Prediction_summary <- Prediction_QC %>%
        dplyr::group_by(
            Type,
            Group
        ) %>%
        dplyr::summarise(
            N_Targets = dplyr::n(),
            N_Sufficient_test_cells =
                sum(Sufficient_test_cells),
            N_Undefined_metrics = sum(
                QC_status == "Undefined metrics"
            ),
            Median_test_cells =
                median(N_Test),
            Median_Pearson = safe_median(
                Pearson[Sufficient_test_cells]
            ),
            Median_Spearman = safe_median(
                Spearman[Sufficient_test_cells]
            ),
            Median_R2 = safe_median(
                R2[Sufficient_test_cells]
            ),
            Median_RMSE = safe_median(
                RMSE[Sufficient_test_cells]
            ),
            Median_MAE = safe_median(
                MAE[Sufficient_test_cells]
            ),
            Median_Bias = safe_median(
                Bias[Sufficient_test_cells]
            ),
            Median_SD_ratio = safe_median(
                SD_ratio[Sufficient_test_cells]
            ),
            N_AUC_evaluated = sum(
                is.finite(AUC)
            ),
            Median_AUC = safe_median(AUC),
            N_QC_pass = sum(QC_pass),
            Pass_pct = 100 * mean(QC_pass),
            .groups = "drop"
        )
    QC_status_summary <- Prediction_QC %>%
        dplyr::count(
            Type,
            Group,
            QC_status,
            name = "N_Targets"
        )
    # --------------------------------------------------------
    # 9. Summarize validation support across groups
    # --------------------------------------------------------
    Target_QC <- Prediction_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::group_by(
            Filename,
            Target,
            Isotype,
            Type
        ) %>%
        dplyr::summarise(
            N_Groups = dplyr::n(),
            N_Groups_pass = sum(QC_pass),
            N_Groups_sufficient =
                sum(Sufficient_test_cells),
            Min_test_cells = min(N_Test),
            Passing_groups = paste(
                Group[QC_pass],
                collapse = "; "
            ),
            Insufficient_groups = paste(
                Group[!Sufficient_test_cells],
                collapse = "; "
            ),
            All_groups_pass = all(QC_pass),
            Any_group_pass = any(QC_pass),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Support_class = dplyr::case_when(
                All_groups_pass ~
                    "All groups",
                Any_group_pass ~
                    "Some groups",
                N_Groups_sufficient < N_Groups ~
                    "Insufficient validation",
                TRUE ~
                    "No groups passed"
            )
        )
    # Wide table for subsequent QC integration.
    Target_QC_wide <- Prediction_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::select(
            Filename,
            Target,
            Isotype,
            Type,
            Group,
            N_Test,
            Pearson,
            Spearman,
            R2,
            RMSE,
            MAE,
            Bias,
            SD_ratio,
            AUC,
            QC_status,
            QC_pass
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = c(
                N_Test,
                Pearson,
                Spearman,
                R2,
                RMSE,
                MAE,
                Bias,
                SD_ratio,
                AUC,
                QC_status,
                QC_pass
            )
        ) %>%
        dplyr::left_join(
            Target_QC,
            by = c(
                "Filename",
                "Target",
                "Isotype",
                "Type"
            )
        )
    # --------------------------------------------------------
    # 10. Plot 1: prediction accuracy distributions
    # --------------------------------------------------------
    Prediction_plot_data <- Prediction_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER,
            Sufficient_test_cells
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Type = factor(
                Type,
                levels = c("Antibody", "Isotype")
            )
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Pearson,
                Spearman,
                R2,
                RMSE,
                MAE,
                Bias,
                SD_ratio
            ),
            names_to = "Metric",
            values_to = "Value"
        ) %>%
        dplyr::filter(
            is.finite(Value)
        ) %>%
        dplyr::mutate(
            Metric = factor(
                Metric,
                levels = c(
                    "Pearson",
                    "Spearman",
                    "R2",
                    "RMSE",
                    "MAE",
                    "Bias",
                    "SD_ratio"
                )
            )
        )
    Metric_reference <- tibble::tibble(
        Metric = factor(
            c(
                "Pearson",
                "Spearman",
                "R2",
                "Bias",
                "SD_ratio"
            ),
            levels = levels(
                Prediction_plot_data$Metric
            )
        ),
        Reference = c(
            spearman_cutoff,
            spearman_cutoff,
            r2_cutoff,
            0,
            1
        )
    )
    p_prediction_accuracy <- NULL
    if (nrow(Prediction_plot_data) > 0L) {
        p_prediction_accuracy <- ggplot2::ggplot(
            Prediction_plot_data,
            ggplot2::aes(
                x = Group,
                y = Value,
                fill = Group
            )
        ) +
            ggplot2::geom_hline(
                data = Metric_reference,
                ggplot2::aes(yintercept = Reference),
                inherit.aes = FALSE,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6,
                linewidth = 0.3
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                outlier.shape = NA,
                fill = "white",
                linewidth = 0.4
            ) +
            ggplot2::geom_jitter(
                width = 0.12,
                size = 0.7,
                alpha = 0.4
            ) +
            ggplot2::facet_grid(
                Metric ~ Type,
                scales = "free_y"
            ) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::labs(
                x = NULL,
                y = NULL,
                title = "InfinityFlow prediction accuracy",
                subtitle = paste0(
                    "Minimum held-out cells = ",
                    min_test_cells
                )
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 11. Plot 2: prediction accuracy by group
        # Applicable when exactly two groups are defined.
        # --------------------------------------------------------
    }
    Group_comparison <- NULL
    p_group_comparison <- NULL
    if (length(GROUP_ORDER) == 2L) {
        g1 <- GROUP_ORDER[1]
        g2 <- GROUP_ORDER[2]
        Group_comparison <- Prediction_QC %>%
            dplyr::filter(
                Group %in% GROUP_ORDER
            ) %>%
            dplyr::select(
                Filename,
                Target,
                Type,
                Group,
                N_Test,
                Spearman,
                R2,
                QC_pass
            ) %>%
            tidyr::pivot_wider(
                names_from = Group,
                values_from = c(
                    N_Test,
                    Spearman,
                    R2,
                    QC_pass
                )
            )
        Group_comparison$Spearman_group1 <-
            Group_comparison[[
                paste0("Spearman_", g1)
            ]]
        Group_comparison$Spearman_group2 <-
            Group_comparison[[
                paste0("Spearman_", g2)
            ]]
        Group_comparison$Min_test_cells <- pmin(
            Group_comparison[[
                paste0("N_Test_", g1)
            ]],
            Group_comparison[[
                paste0("N_Test_", g2)
            ]]
        )
        Group_comparison$Support <-
            dplyr::if_else(
                Group_comparison$Min_test_cells >=
                    min_test_cells,
                "Sufficient",
                "Insufficient"
            )
        p_group_comparison <- ggplot2::ggplot(
            Group_comparison,
            ggplot2::aes(
                x = Spearman_group1,
                y = Spearman_group2
            )
        ) +
            ggplot2::geom_abline(
                slope = 1,
                intercept = 0,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_vline(
                xintercept = spearman_cutoff,
                linetype = "dotted"
            ) +
            ggplot2::geom_hline(
                yintercept = spearman_cutoff,
                linetype = "dotted"
            ) +
            ggplot2::geom_point(
                ggplot2::aes(
                    colour = Type,
                    shape = Support
                ),
                size = 2.5,
                alpha = 0.8,
                na.rm = TRUE
            ) +
            ggplot2::scale_colour_manual(
                values = c(
                    Antibody = "#8C96C6",
                    Isotype = "#69A9A4"
                )
            ) +
            ggplot2::scale_shape_manual(
                values = c(
                    Sufficient = 16,
                    Insufficient = 1
                )
            ) +
            ggplot2::coord_equal(
                xlim = c(-1, 1),
                ylim = c(-1, 1)
            ) +
            ggplot2::labs(
                x = paste0(
                    g1,
                    " Spearman correlation"
                ),
                y = paste0(
                    g2,
                    " Spearman correlation"
                ),
                title = "Group-specific prediction accuracy",
                shape = "Test-cell support"
            ) +
            theme_cell()
    }
    # --------------------------------------------------------
    # 12. Plot 3: QC outcomes
    # --------------------------------------------------------
    STATUS_COLORS <- c(
        "Pass" =
            "#69A9A4",
        "Low correlation" =
            "#D87A91",
        "Low predictive accuracy" =
            "#D5A54E",
        "Undefined metrics" =
            "#8C96C6",
        "Insufficient test cells" =
            "#D5D8DB",
        "No test cells" =
            "#777777"
    )
    Status_plot_data <- QC_status_summary %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            QC_status = factor(
                QC_status,
                levels = rev(names(STATUS_COLORS))
            )
        )
    p_qc_status <- ggplot2::ggplot(
        Status_plot_data,
        ggplot2::aes(
            x = Group,
            y = N_Targets,
            fill = QC_status
        )
    ) +
        ggplot2::geom_col(
            width = 0.65
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Targets),
            position = ggplot2::position_stack(
                vjust = 0.5
            ),
            size = 3
        ) +
        ggplot2::facet_wrap(
            ~ Type,
            scales = "free_y"
        ) +
        ggplot2::scale_fill_manual(
            values = STATUS_COLORS
        ) +
        ggplot2::scale_y_continuous(
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Number of targets",
            title = "Prediction QC outcomes"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "bottom"
        )
    # --------------------------------------------------------
    # 13. Plot 4: measured versus predicted expression
    #
    # If targets are not provided, automatically show:
    # - best-predicted antibody
    # - worst-predicted antibody
    # - best-predicted isotype
    #
    # Based on pooled Spearman correlation.
    # --------------------------------------------------------
    if (is.null(plot_targets)) {
        candidates <- Prediction_QC %>%
            dplyr::filter(
                Group == "All",
                Sufficient_test_cells,
                is.finite(Spearman)
            )
        ab_candidates <- candidates %>%
            dplyr::filter(
                Type == "Antibody"
            ) %>%
            dplyr::arrange(
                dplyr::desc(Spearman)
            )
        iso_candidates <- candidates %>%
            dplyr::filter(
                Type == "Isotype"
            ) %>%
            dplyr::arrange(
                dplyr::desc(Spearman)
            )
        plot_targets <- unique(c(
            head(ab_candidates$Target, 1),
            tail(ab_candidates$Target, 1),
            head(iso_candidates$Target, 1)
        ))
    }
    unknown_targets <- setdiff(
        plot_targets,
        annotation$Target
    )
    if (length(unknown_targets)) {
        stop(
            "Unknown plot targets: ",
            paste(unknown_targets, collapse = ", ")
        )
    }
    Scatter_plot_data <- Heldout_expression %>%
        dplyr::filter(
            Target %in% plot_targets,
            is.finite(Measured),
            is.finite(Predicted)
        ) %>%
        dplyr::mutate(
            Target = factor(
                Target,
                levels = plot_targets
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    Scatter_metrics <- Prediction_QC %>%
        dplyr::filter(
            Target %in% plot_targets,
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::mutate(
            Target = factor(
                Target,
                levels = plot_targets
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Label = paste0(
                "n = ", N_Test,
                "\nSpearman = ",
                sprintf("%.2f", Spearman),
                "\nR2 = ",
                sprintf("%.2f", R2)
            )
        )
    p_measured_vs_predicted <- NULL
    if (nrow(Scatter_plot_data) > 0L) {
        p_measured_vs_predicted <- ggplot2::ggplot(
            Scatter_plot_data,
            ggplot2::aes(
                x = Measured,
                y = Predicted
            )
        ) +
            ggplot2::geom_abline(
                slope = 1,
                intercept = 0,
                colour = "#777777",
                linetype = "dashed"
            ) +
            ggplot2::geom_point(
                ggplot2::aes(colour = Group),
                size = 0.9,
                alpha = 0.4
            ) +
            ggplot2::geom_text(
                data = Scatter_metrics,
                ggplot2::aes(
                    x = -Inf,
                    y = Inf,
                    label = Label
                ),
                inherit.aes = FALSE,
                hjust = -0.1,
                vjust = 1.2,
                size = 3
            ) +
            ggplot2::facet_grid(
                Group ~ Target,
                scales = "fixed"
            ) +
            ggplot2::scale_colour_manual(
                values = colours
            ) +
            ggplot2::coord_equal() +
            ggplot2::labs(
                x = "Measured PE expression",
                y = "Predicted PE expression",
                title = "Held-out prediction validation",
                subtitle = "Well-specific logicle scale"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
    }
    # --------------------------------------------------------
    # 14. Plot 5: prediction variance preservation
    # --------------------------------------------------------
    p_variance_preservation <- NULL
    has_variance_data <- any(
        Prediction_QC$Group %in% GROUP_ORDER &
        Prediction_QC$Sufficient_test_cells & is.finite(Prediction_QC$SD_ratio)
    )
    if (has_variance_data) {
        p_variance_preservation <- Prediction_QC %>%
            dplyr::filter(
                Group %in% GROUP_ORDER,
                Sufficient_test_cells,
                is.finite(SD_ratio)
            ) %>%
            dplyr::mutate(
                Group = factor(
                    Group,
                    levels = GROUP_ORDER
                )
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Group,
                    y = SD_ratio,
                    fill = Group
                )
            ) +
            ggplot2::geom_hline(
                yintercept = 1,
                linetype = "dashed",
                colour = "#777777"
            ) +
            ggplot2::geom_hline(
                yintercept = 0.5,
                linetype = "dotted",
                colour = "#D87A91"
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6,
                linewidth = 0.3
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                outlier.shape = NA,
                fill = "white"
            ) +
            ggplot2::geom_jitter(
                width = 0.12,
                size = 0.8,
                alpha = 0.4
            ) +
            ggplot2::facet_wrap(
                ~ Type
            ) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::expand_limits(y = 0) +
            ggplot2::labs(
                x = NULL,
                y = "Predicted SD / measured SD",
                title = "Preservation of expression variability"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 15. Print QC summary
        # --------------------------------------------------------
    }
    if (verbose) {
        cat("\n")
        cat("========================================\n")
        cat("QC2. InfinityFlow prediction accuracy\n")
        cat("========================================\n\n")
        cat(
            "Exploratory antibodies:",
            sum(annotation$Type == "Antibody"),
            "\n"
        )
        cat(
            "Isotype controls:",
            sum(annotation$Type == "Isotype"),
            "\n"
        )
        cat(
            "Held-out cells:",
            nrow(Heldout_expression),
            "\n\n"
        )
        print(
            as.data.frame(Prediction_summary),
            row.names = FALSE
        )
        cat("\nQC status summary:\n")
        print(
            QC_status_summary,
            n = Inf
        )
        cat("\nGroup-specific validation support:\n")
        print(
            Target_QC %>%
                dplyr::count(
                    Type,
                    Support_class
                ),
            n = Inf
        )
        cat("\n========================================\n")
    }
    # --------------------------------------------------------
    # 16. Return QC2 outputs
    # --------------------------------------------------------
    return(list(
        Prediction_QC =
            Prediction_QC,
        Prediction_summary =
            Prediction_summary,
        QC_status_summary =
            QC_status_summary,
        Target_QC =
            Target_QC,
        Target_QC_wide =
            Target_QC_wide,
        Group_comparison =
            Group_comparison,
        Heldout_expression =
            Heldout_expression,
        Insufficient_test_cells =
            Prediction_QC %>%
                dplyr::filter(
                    !Sufficient_test_cells
                ),
        Failed_predictions =
            Prediction_QC %>%
                dplyr::filter(
                    Sufficient_test_cells,
                    !QC_pass
                ),
        Passed_predictions =
            Prediction_QC %>%
                dplyr::filter(QC_pass),
        Isotype_prediction_QC =
            Prediction_QC %>%
                dplyr::filter(
                    Type == "Isotype"
                ),
        Antibody_prediction_QC =
            Prediction_QC %>%
                dplyr::filter(
                    Type == "Antibody"
                ),
        plots = list(
            Prediction_accuracy =
                p_prediction_accuracy,
            Group_comparison =
                p_group_comparison,
            QC_status =
                p_qc_status,
            Measured_vs_predicted =
                p_measured_vs_predicted,
            Variance_preservation =
                p_variance_preservation
        ),
        Settings = list(
            expected_groups =
                GROUP_ORDER,
            exploratory_channel =
                exploratory_channel,
            min_test_cells =
                min_test_cells,
            spearman_cutoff =
                spearman_cutoff,
            r2_cutoff =
                r2_cutoff,
            positivity_thresholds =
                positivity_thresholds,
            min_auc_class_cells =
                min_auc_class_cells,
            plot_targets =
                plot_targets,
            colours =
                colours
        )
    ))
}


# ============================================================
# Plot prediction accuracy for selected targets
# ============================================================

#' Plot prediction accuracy for selected targets
#'
#' @description Requires dplyr and ggplot2; uses theme_cell(). Selects finite held-out
#'   measured/predicted pairs, preserves the requested target order and recovery group order,
#'   and facets groups by targets. Labels show finite pair count, Pearson, Spearman, predictive
#'   R2 and SD ratio from the QC result. Uses equal coordinate scales and a dashed identity
#'   line. Returns a plot without saving or altering QC results.
#' @param Prediction_accuracy_QC List returned by qc_prediction_accuracy(), containing
#'   Heldout_expression, Prediction_QC and Settings with expected_groups and colors.
#' @param targets Character vector of known biological Target names (not merged filenames), in
#'   desired facet order. Includes antibody or control targets. Unknown names cause an error.
#' @param point_size Numeric scalar; default 1. Size of held-out scatter points.
#' @param point_alpha Numeric scalar from 0 to 1; default 0.5. Point transparency.
#' @param colours NULL (default) uses prediction-QC Settings$colours; otherwise a named vector
#'   of colors for the expected groups.
#' @return A ggplot object with target/group facets, measured/predicted PE-expression points and
#'   per-facet QC statistics. No file is written.
#' @examples
#' \dontrun{
#' p <- plot_prediction_targets(Prediction_accuracy_QC, targets = c("CD3"), point_size = 0.8, point_alpha = 0.4)
#' print(p)
#' }
plot_prediction_targets <- function(
    Prediction_accuracy_QC, targets, point_size = 1, point_alpha = 0.5, colours = NULL
) {
    # Keep all dependencies local so a single source() call is sufficient.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    if (is.null(colours)) colours <- Prediction_accuracy_QC$Settings$colours
    groups <- Prediction_accuracy_QC$Settings$expected_groups
    available_targets <- unique(Prediction_accuracy_QC$Prediction_QC$Target)
    unknown_targets <- setdiff(targets, available_targets)
    if (length(unknown_targets)) stop("Unknown targets: ", paste(unknown_targets, collapse = ", "))
    plot_data <- Prediction_accuracy_QC$Heldout_expression %>%
        dplyr::filter(Target %in% targets, is.finite(Measured), is.finite(Predicted)) %>%
        dplyr::mutate(Target = factor(Target, levels = targets), Group = factor(Group, levels = groups))
    stat_data <- Prediction_accuracy_QC$Prediction_QC %>%
        dplyr::filter(Target %in% targets, Group %in% groups) %>%
        dplyr::mutate(
            Target = factor(Target, levels = targets), Group = factor(Group, levels = groups),
            Label = paste0("n = ", N_Test,
                "\nPearson = ", sprintf("%.2f", Pearson),
                "\nSpearman = ", sprintf("%.2f", Spearman),
                "\nR2 = ", sprintf("%.2f", R2),
                "\nSD ratio = ", sprintf("%.2f", SD_ratio))
        )
    ggplot2::ggplot(plot_data, ggplot2::aes(x = Measured, y = Predicted)) +
        ggplot2::geom_abline(slope = 1, intercept = 0, linetype = "dashed", colour = "#999999") +
        ggplot2::geom_point(ggplot2::aes(colour = Group), size = point_size, alpha = point_alpha) +
        ggplot2::geom_text(data = stat_data, ggplot2::aes(x = -Inf, y = Inf, label = Label),
            inherit.aes = FALSE, hjust = -0.1, vjust = 1.2, size = 3) +
        ggplot2::facet_grid(Group ~ Target) + ggplot2::scale_colour_manual(values = colours) +
        ggplot2::coord_equal() + ggplot2::labs(x = "Measured PE expression", y = "Predicted PE expression",
            title = "Held-out antibody prediction accuracy") +
        theme_cell() + ggplot2::theme(legend.position = "none")
}

# ============================================================
# Post-InfinityFlow QC3: isotype background-correction diagnostics
# ============================================================

#' Post-InfinityFlow QC3: isotype background-correction diagnostics
#'
#' @description Requires dplyr, tidyr, tibble and ggplot2. Checks input/raw-prediction identity
#'   and optional corrected-prediction identity, then summarizes antibody staining from original
#'   well-specific measured cells and correction effects across all predicted cells. Returns
#'   pooled (All) and expected-group summaries; All is reserved. Measured staining separation
#'   AUC is a rank-based antibody-versus-control comparison, not held-out prediction AUC.
#'   Raw/corrected correlations and SD retention are descriptive diagnostics, not significance
#'   tests. Optional formula validation uses a globally fitted antibody/isotype regression per
#'   target, not separate group fits; it does not perform or replace background correction.
#'   Reads/writes no files and leaves matrices unchanged.
#' @param Cell_recovery_QC List from qc_cell_recovery() for the same model run. Supplies aligned
#'   Input_metadata, Predicted_metadata, pred_idx and group/event settings.
#' @param Prediction_accuracy_QC List from qc_prediction_accuracy() for the same prediction
#'   matrices and annotation. Prediction_QC supplies held-out isotype metrics joined by control
#'   filename and group.
#' @param xp Original input matrix in recovery-QC input order, with unchanged event identifier
#'   and raw measured exploratory_channel. Raw measured staining is summarized after asinh(x /
#'   cofactor).
#' @param Pred_raw Uncorrected prediction matrix in recovery-QC prediction order. Must include
#'   the unchanged event identifier and every annotated merged-filename target column.
#' @param Pred_bgc Background-corrected prediction matrix with the same rows and all annotated
#'   filename columns. Event identifier is checked when present. Without it, caller must
#'   preserve row order; optional correction-formula validation provides an additional value
#'   consistency check.
#' @param Infinity_annotation Nonempty data.frame with Infinity_target, Infinity_isotype and
#'   unique merged filenames as row names. Targets are unique; references must resolve to
#'   self-referencing isotype controls. At least one antibody is required.
#' @param exploratory_channel Character scalar; default "PE-A". Raw measured exploratory channel
#'   in xp.
#' @param cofactor Positive numeric scalar; default 150. Applies only to measured staining
#'   summaries using asinh(raw PE / cofactor), not to prediction-matrix values.
#' @param min_measured_cells Integer scalar at least 3; default 20. Minimum finite measured
#'   antibody and matched-isotype cells per group for measured staining support, quantile and
#'   separation AUC.
#' @param min_predicted_cells Integer scalar at least 3; default 20. Minimum jointly finite
#'   raw-antibody, raw-isotype and corrected-antibody predictions for association assessment.
#' @param raw_cor_cutoff Numeric scalar from 0 to 1; default 0.7. Absolute raw Spearman
#'   association at or above this threshold is flagged high.
#' @param bgc_cor_cutoff Numeric scalar from 0 to 1; default 0.3. Absolute corrected Spearman
#'   association at or above this threshold is flagged residual.
#' @param signal_cutoff Numeric scalar; default 0. Measured antibody-minus-isotype median
#'   difference on the arcsinh scale must exceed this value for above-isotype staining.
#' @param isotype_quantile Numeric scalar strictly between 0 and 1; default 0.95. Matched
#'   measured-isotype quantile used for fraction-above-control summaries; output column names
#'   retain the suffix 95 even when this parameter changes.
#' @param sd_retained_cutoff Nonnegative numeric scalar; default 0.2. Corrected/raw prediction
#'   SD ratio below this threshold is flagged strong variance reduction.
#' @param validate_correction Logical scalar; default TRUE. Fit raw antibody on matched raw
#'   isotype across all predicted cells, then check corrected values against (antibody - slope *
#'   isotype - intercept) / sqrt(slope^2 + 1). Mismatches stop execution. Unverifiable fits
#'   produce a warning and NA status.
#' @param validation_tolerance Positive numeric scalar; default 1e-6. Permitted absolute
#'   correction error is this value times max(1, abs(expected corrected value)); finite-value
#'   patterns must also agree.
#' @param colours NULL (default) inherits recovery-QC group colors; otherwise a named vector
#'   covering all expected groups.
#' @param verbose Logical scalar; default TRUE. Print correction validation, staining/background
#'   summaries and outcome counts.
#' @return A named list containing:
#' \describe{
#' \item{Background_QC}{Per-antibody pooled/group diagnostics: matched control, jointly finite
#'   predicted counts, raw/corrected Pearson and Spearman, absolute-correlation reduction,
#'   medians, SD retention, measured staining, joined isotype prediction QC, correction-fit
#'   status and descriptive background/staining flags.}
#' \item{Background_summary}{By-group assessable/high/residual/reduced association counts,
#'   median correlations/reduction, SD retention and variance-reduction counts.}
#' \item{Measured_staining_QC}{Per-antibody pooled/group finite measured counts, arcsinh
#'   medians/difference, control quantile, Fraction_above_isotype95, Staining_AUC and
#'   measured-support/status flags.}
#' \item{Staining_summary}{Group staining support, above/below-control counts, median
#'   signal/fraction/AUC and potentially background-dominated counts.}
#' \item{Isotype_prediction_QC}{Held-out isotype support, correlations, predictive R2 and status
#'   from prediction-accuracy QC, keyed by control filename and group.}
#' \item{Isotype_summary}{Per-control/group associated-antibody counts, held-out control QC,
#'   median raw/corrected associations and staining counts.}
#' \item{Correction_validation}{Per-antibody global regression intercept/slope, maximum
#'   correction error and validation pass (NA if disabled or not estimable). A FALSE status
#'   stops execution when validation is enabled.}
#' \item{QC_status_summary}{Antibody counts by group and Background_status.}
#' \item{Staining_status_summary}{Antibody counts by group and Staining_background_flag.}
#' \item{Target_QC_wide}{Expected-group-specific diagnostic and staining columns, one row per
#'   antibody.}
#' \item{High_background_antibodies}{Pooled/group rows meeting the raw association threshold.}
#' \item{Residual_background_antibodies}{Pooled/group rows meeting the corrected
#'   residual-association threshold.}
#' \item{Potential_background_dominated}{Rows combining weak measured staining and high raw
#'   background association.}
#' \item{Strong_variance_reduction}{Rows below the configured corrected/raw SD-retention
#'   threshold.}
#' \item{plots}{Named ggplot list: Background_correction, Correlation_comparison,
#'   Measured_staining, Staining_separation, Variance_retained, Signal_vs_background and
#'   Isotype_background. Entries requiring supported finite data are NULL when no
#'   eligible rows are available.}
#' \item{Settings}{Expected groups, measured channel/cofactor, support and
#'   association/staining/variance thresholds, correction-validation settings,
#'   BGC_eventkey_checked and resolved colors.}
#' }
#' @examples
#' \dontrun{
#' Background_correction_QC <- qc_background_correction(Cell_recovery_QC, Prediction_accuracy_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation)
#' Background_correction_QC$Correction_validation
#' Background_correction_QC$Background_summary
#' }
qc_background_correction <- function(
    Cell_recovery_QC,
    Prediction_accuracy_QC,
    xp,
    Pred_raw,
    Pred_bgc,
    Infinity_annotation,
    exploratory_channel = "PE-A",
    cofactor = 150,
    min_measured_cells = 20L,
    min_predicted_cells = 20L,
    raw_cor_cutoff = 0.7,
    bgc_cor_cutoff = 0.3,
    signal_cutoff = 0,
    isotype_quantile = 0.95,
    sd_retained_cutoff = 0.2,
    validate_correction = TRUE,
    validation_tolerance = 1e-6,
    colours = NULL,
    verbose = TRUE
) {
    # Resolve dependencies locally; callers need only source the pipeline.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Retrieve QC1 and QC2 outputs
    # --------------------------------------------------------
    input_meta <- Cell_recovery_QC$Input_metadata
    pred_meta <- Cell_recovery_QC$Predicted_metadata
    pred_idx <- Cell_recovery_QC$pred_idx
    GROUP_ORDER <-
        Cell_recovery_QC$Settings$expected_groups
    event_col <-
        Cell_recovery_QC$Settings$event_col
    Prediction_QC <-
        Prediction_accuracy_QC$Prediction_QC
    if (is.null(colours)) {
        colours <- Cell_recovery_QC$Settings$colours
    }
    stopifnot(
        length(GROUP_ORDER) > 0L,
        !"All" %in% GROUP_ORDER,
        all(GROUP_ORDER %in% names(colours)),
        cofactor > 0,
        min_measured_cells >= 3L,
        min_predicted_cells >= 3L,
        raw_cor_cutoff >= 0,
        raw_cor_cutoff <= 1,
        bgc_cor_cutoff >= 0,
        bgc_cor_cutoff <= 1,
        isotype_quantile > 0,
        isotype_quantile < 1,
        sd_retained_cutoff >= 0,
        validation_tolerance > 0
    )
    # --------------------------------------------------------
    # 2. Prepare antibody and isotype annotation
    # --------------------------------------------------------
    annotation <- tibble::tibble(
        Filename = rownames(Infinity_annotation),
        Target = as.character(
            Infinity_annotation$Infinity_target
        ),
        Isotype = as.character(
            Infinity_annotation$Infinity_isotype
        )
    ) %>%
        dplyr::mutate(
            Type = dplyr::if_else(
                Target == Isotype,
                "Isotype",
                "Antibody"
            )
        )
    stopifnot(
        nrow(annotation) > 0L,
        !anyNA(annotation),
        !anyDuplicated(annotation$Filename),
        !anyDuplicated(annotation$Target),
        all(annotation$Isotype %in% annotation$Target)
    )
    annotation$Isotype_filename <-
        annotation$Filename[
            match(
                annotation$Isotype,
                annotation$Target
            )
        ]
    stopifnot(
        !anyNA(annotation$Isotype_filename),
        all(
            annotation$Type[
                match(
                    annotation$Isotype_filename,
                    annotation$Filename
                )
            ] == "Isotype"
        )
    )
    antibody_annotation <- annotation %>%
        dplyr::filter(Type == "Antibody")
    stopifnot(nrow(antibody_annotation) > 0L)
    # --------------------------------------------------------
    # 3. Validate expression matrices and cell identity
    # --------------------------------------------------------
    stopifnot(
        exploratory_channel %in% colnames(xp),
        event_col %in% colnames(xp),
        event_col %in% colnames(Pred_raw),
        all(annotation$Filename %in% colnames(Pred_raw)),
        all(annotation$Filename %in% colnames(Pred_bgc)),
        nrow(xp) == nrow(input_meta),
        nrow(Pred_raw) == nrow(pred_meta),
        nrow(Pred_bgc) == nrow(pred_meta),
        !anyDuplicated(input_meta[[event_col]]),
        !anyDuplicated(pred_meta[[event_col]]),
        identical(
            as.numeric(xp[, event_col]),
            as.numeric(input_meta[[event_col]])
        ),
        identical(
            as.numeric(Pred_raw[, event_col]),
            as.numeric(pred_meta[[event_col]])
        ),
        identical(
            as.numeric(xp[pred_idx, event_col]),
            as.numeric(pred_meta[[event_col]])
        ),
        all(input_meta$Merged_filename %in%
                annotation$Filename),
        !anyNA(input_meta$Group),
        !anyNA(pred_meta$Group)
    )
    # The intermediate Pred_bgc matrix may not contain
    # EventKey. Check it directly when available.
    BGC_eventkey_checked <- FALSE
    if (event_col %in% colnames(Pred_bgc)) {
        stopifnot(
            identical(
                as.numeric(Pred_bgc[, event_col]),
                as.numeric(pred_meta[[event_col]])
            )
        )
        BGC_eventkey_checked <- TRUE
    }
    # --------------------------------------------------------
    # 4. Internal statistical functions
    # --------------------------------------------------------
    safe_median <- function(x) {
        x <- x[is.finite(x)]
        if (length(x)) {
            median(x)
        } else {
            NA_real_
        }
    }
    safe_sd <- function(x) {
        x <- x[is.finite(x)]
        if (length(x) >= 2L) {
            stats::sd(x)
        } else {
            NA_real_
        }
    }
    safe_cor <- function(x, y, method = "spearman") {
        keep <- is.finite(x) & is.finite(y)
        x <- x[keep]
        y <- y[keep]
        if (
            length(x) < 3L ||
            !isTRUE(stats::sd(x) > 0) ||
            !isTRUE(stats::sd(y) > 0)
        ) {
            return(NA_real_)
        }
        stats::cor(
            x,
            y,
            method = method
        )
    }
    # Probability that a randomly selected antibody-stained
    # cell has higher fluorescence than an isotype-stained cell.
    # Ties contribute 0.5.
    staining_separation <- function(ab, iso) {
        ab <- ab[is.finite(ab)]
        iso <- iso[is.finite(iso)]
        n_ab <- length(ab)
        n_iso <- length(iso)
        if (
            n_ab < min_measured_cells ||
            n_iso < min_measured_cells
        ) {
            return(NA_real_)
        }
        ranks <- rank(
            c(ab, iso),
            ties.method = "average"
        )
        (
            sum(ranks[seq_len(n_ab)]) -
                n_ab * (n_ab + 1) / 2
        ) / (
            as.double(n_ab) * n_iso
        )
    }
    # --------------------------------------------------------
    # 5. Extract original measured PE fluorescence
    #
    # Use a common transformation for antibody and isotype
    # wells, rather than their separate logicle transforms.
    # --------------------------------------------------------
    Measured_PE <- tibble::tibble(
        EventKey = input_meta[[event_col]],
        Filename = as.character(
            input_meta$Merged_filename
        ),
        Group = as.character(
            input_meta$Group
        ),
        PE_raw = as.numeric(
            xp[, exploratory_channel]
        )
    ) %>%
        dplyr::mutate(
            PE_asinh = asinh(
                PE_raw / cofactor
            )
        )
    measured_indices <- split(
        seq_len(nrow(Measured_PE)),
        Measured_PE$Filename
    )
    # --------------------------------------------------------
    # 6. Evaluate actual antibody staining versus isotype
    #
    # Use all parsed input cells for descriptive staining QC.
    # This is separate from held-out prediction accuracy.
    # --------------------------------------------------------
    Measured_staining_list <- vector(
        "list",
        nrow(antibody_annotation)
    )
    for (i in seq_len(nrow(antibody_annotation))) {
        ab_file <- antibody_annotation$Filename[i]
        iso_file <- antibody_annotation$Isotype_filename[i]
        ab_idx <- measured_indices[[ab_file]]
        iso_idx <- measured_indices[[iso_file]]
        Measured_staining_list[[i]] <-
            dplyr::bind_rows(
                lapply(
                    c("All", GROUP_ORDER),
                    function(g) {
                        ab_group_idx <- ab_idx
                        iso_group_idx <- iso_idx
                        if (g != "All") {
                            ab_group_idx <- ab_idx[
                                Measured_PE$Group[ab_idx] == g
                            ]
                            iso_group_idx <- iso_idx[
                                Measured_PE$Group[iso_idx] == g
                            ]
                        }
                        ab <- Measured_PE$PE_asinh[
                            ab_group_idx
                        ]
                        iso <- Measured_PE$PE_asinh[
                            iso_group_idx
                        ]
                        ab <- ab[is.finite(ab)]
                        iso <- iso[is.finite(iso)]
                        sufficient <-
                            length(ab) >= min_measured_cells &&
                            length(iso) >= min_measured_cells
                        iso_threshold <- if (sufficient) {
                            as.numeric(
                                stats::quantile(
                                    iso,
                                    probs = isotype_quantile,
                                    names = FALSE
                                )
                            )
                        } else {
                            NA_real_
                        }
                        tibble::tibble(
                            Filename = ab_file,
                            Target =
                                antibody_annotation$Target[i],
                            Isotype =
                                antibody_annotation$Isotype[i],
                            Isotype_filename = iso_file,
                            Group = g,
                            N_Ab = length(ab),
                            N_Isotype = length(iso),
                            Median_Ab_asinh =
                                safe_median(ab),
                            Median_Isotype_asinh =
                                safe_median(iso),
                            Median_signal_above_isotype =
                                safe_median(ab) -
                                safe_median(iso),
                            Isotype_threshold_asinh =
                                iso_threshold,
                            Fraction_above_isotype95 =
                                if (sufficient) {
                                    mean(ab > iso_threshold)
                                } else {
                                    NA_real_
                                },
                            Staining_AUC =
                                staining_separation(ab, iso),
                            Sufficient_measured_cells =
                                sufficient
                        )
                    }
                )
            )
    }
    Measured_staining_QC <- dplyr::bind_rows(
        Measured_staining_list
    ) %>%
        dplyr::mutate(
            Staining_status = dplyr::case_when(
                !Sufficient_measured_cells ~
                    "Insufficient measured cells",
                !is.finite(
                    Median_signal_above_isotype
                ) ~
                    "Not assessable",
                Median_signal_above_isotype >
                    signal_cutoff ~
                    "Above matched isotype",
                TRUE ~
                    "At or below matched isotype"
            )
        )
    # --------------------------------------------------------
    # 7. Retrieve matched isotype prediction accuracy
    # --------------------------------------------------------
    Isotype_prediction_QC <- Prediction_QC %>%
        dplyr::filter(
            Type == "Isotype"
        ) %>%
        dplyr::transmute(
            Isotype_filename = Filename,
            Isotype = Target,
            Group,
            Isotype_N_Test = N_Test,
            Isotype_Pearson = Pearson,
            Isotype_Spearman = Spearman,
            Isotype_R2 = R2,
            Isotype_QC_status = QC_status,
            Isotype_QC_pass = QC_pass
        )
    stopifnot(
        !anyDuplicated(
            Isotype_prediction_QC[
                , c("Isotype_filename", "Group")
            ]
        )
    )
    # --------------------------------------------------------
    # 8. Prepare predicted cell groups
    # --------------------------------------------------------
    group_indices <- setNames(
        lapply(
            c("All", GROUP_ORDER),
            function(g) {
                if (g == "All") {
                    seq_len(nrow(pred_meta))
                } else {
                    which(pred_meta$Group == g)
                }
            }
        ),
        c("All", GROUP_ORDER)
    )
    # --------------------------------------------------------
    # 9. Evaluate official background correction
    #
    # Do not overwrite or regenerate corrected expression.
    # Reconstruct the official formula only for validation.
    # --------------------------------------------------------
    Background_QC_list <- vector(
        "list",
        nrow(antibody_annotation)
    )
    Correction_validation_list <- vector(
        "list",
        nrow(antibody_annotation)
    )
    for (i in seq_len(nrow(antibody_annotation))) {
        ab_file <- antibody_annotation$Filename[i]
        iso_file <- antibody_annotation$Isotype_filename[i]
        antibody_raw <- as.numeric(
            Pred_raw[, ab_file]
        )
        isotype_raw <- as.numeric(
            Pred_raw[, iso_file]
        )
        antibody_bgc <- as.numeric(
            Pred_bgc[, ab_file]
        )
        # ----------------------------------------------------
        # 9.1. Verify the official correction formula
        #
        # This also checks correspondence between raw and
        # corrected rows when Pred_bgc lacks EventKey.
        # ----------------------------------------------------
        intercept <- NA_real_
        slope <- NA_real_
        correction_error <- NA_real_
        correction_pass <- NA
        finite_raw <- is.finite(antibody_raw) &
            is.finite(isotype_raw)
        if (
            validate_correction &&
            sum(finite_raw) >= 3L &&
            isTRUE(
                stats::sd(
                    isotype_raw[finite_raw]
                ) > 0
            )
        ) {
            fit <- stats::lm.fit(
                x = cbind(
                    1,
                    isotype_raw[finite_raw]
                ),
                y = antibody_raw[finite_raw]
            )
            intercept <- unname(
                fit$coefficients[1]
            )
            slope <- unname(
                fit$coefficients[2]
            )
            expected_bgc <- (
                antibody_raw -
                slope * isotype_raw -
                intercept
            ) / sqrt(
                slope^2 + 1
            )
            keep <- is.finite(expected_bgc) &
                is.finite(antibody_bgc)
            correction_pass <- FALSE
            if (any(keep)) {
                correction_error <- max(
                    abs(
                        expected_bgc[keep] -
                        antibody_bgc[keep]
                    )
                )
                correction_pass <-
                    identical(
                        is.finite(expected_bgc),
                        is.finite(antibody_bgc)
                    ) &&
                    all(
                        abs(
                            expected_bgc[keep] -
                            antibody_bgc[keep]
                        ) <=
                        validation_tolerance *
                        pmax(
                            1,
                            abs(expected_bgc[keep])
                        )
                    )
            }
        }
        Correction_validation_list[[i]] <-
            tibble::tibble(
                Filename = ab_file,
                Target =
                    antibody_annotation$Target[i],
                Isotype_filename = iso_file,
                Correction_intercept = intercept,
                Correction_slope = slope,
                Max_correction_error =
                    correction_error,
                Correction_validation_pass =
                    correction_pass
            )
        # ----------------------------------------------------
        # 9.2. Evaluate pooled and group-specific associations
        #
        # Use the same finite cells before and after correction.
        # ----------------------------------------------------
        Background_QC_list[[i]] <-
            dplyr::bind_rows(
                lapply(
                    names(group_indices),
                    function(g) {
                        idx <- group_indices[[g]]
                        raw <- antibody_raw[idx]
                        iso <- isotype_raw[idx]
                        bgc <- antibody_bgc[idx]
                        keep <- is.finite(raw) &
                            is.finite(iso) &
                            is.finite(bgc)
                        raw <- raw[keep]
                        iso <- iso[keep]
                        bgc <- bgc[keep]
                        sufficient <-
                            length(raw) >=
                            min_predicted_cells
                        raw_spearman <- if (sufficient) {
                            safe_cor(raw, iso)
                        } else {
                            NA_real_
                        }
                        bgc_spearman <- if (sufficient) {
                            safe_cor(bgc, iso)
                        } else {
                            NA_real_
                        }
                        raw_sd <- safe_sd(raw)
                        bgc_sd <- safe_sd(bgc)
                        tibble::tibble(
                            Filename = ab_file,
                            Target =
                                antibody_annotation$Target[i],
                            Isotype =
                                antibody_annotation$Isotype[i],
                            Isotype_filename = iso_file,
                            Group = g,
                            N_Predicted_total = length(idx),
                            N_Predicted = length(raw),
                            N_Nonfinite =
                                length(idx) - length(raw),
                            Raw_Pearson = if (sufficient) {
                                safe_cor(raw, iso, "pearson")
                            } else {
                                NA_real_
                            },
                            BGC_Pearson = if (sufficient) {
                                safe_cor(bgc, iso, "pearson")
                            } else {
                                NA_real_
                            },
                            Raw_Spearman = raw_spearman,
                            BGC_Spearman = bgc_spearman,
                            Cor_reduction =
                                abs(raw_spearman) -
                                abs(bgc_spearman),
                            Median_raw =
                                safe_median(raw),
                            Median_isotype =
                                safe_median(iso),
                            Median_bgc =
                                safe_median(bgc),
                            SD_raw = raw_sd,
                            SD_bgc = bgc_sd,
                            SD_retained = if (
                                isTRUE(raw_sd > 0)
                            ) {
                                bgc_sd / raw_sd
                            } else {
                                NA_real_
                            },
                            Sufficient_predicted_cells =
                                sufficient
                        )
                    }
                )
            )
        if (verbose && i %% 50L == 0L) {
            message(
                "Evaluated ",
                i,
                "/",
                nrow(antibody_annotation),
                " antibodies"
            )
        }
    }
    Correction_validation <- dplyr::bind_rows(
        Correction_validation_list
    )
    if (validate_correction) {
        failed <- Correction_validation %>%
            dplyr::filter(
                Correction_validation_pass %in% FALSE
            )
        if (nrow(failed) > 0L) {
            print(failed)
            stop(
                "Official background-correction validation ",
                "failed. Check prediction matrix alignment ",
                "and InfinityFlow version."
            )
        }
        if (
            anyNA(
                Correction_validation$
                    Correction_validation_pass
            )
        ) {
            warning(
                "Some corrections could not be verified, ",
                "for example because of constant isotype ",
                "predictions."
            )
        }
    }
    # --------------------------------------------------------
    # 10. Integrate background and measured staining QC
    # --------------------------------------------------------
    Background_QC <- dplyr::bind_rows(
        Background_QC_list
    ) %>%
        dplyr::left_join(
            Measured_staining_QC,
            by = c(
                "Filename",
                "Target",
                "Isotype",
                "Isotype_filename",
                "Group"
            )
        ) %>%
        dplyr::left_join(
            Isotype_prediction_QC,
            by = c(
                "Isotype_filename",
                "Isotype",
                "Group"
            )
        ) %>%
        dplyr::left_join(
            Correction_validation %>%
                dplyr::select(
                    Filename,
                    Correction_intercept,
                    Correction_slope,
                    Correction_validation_pass
                ),
            by = "Filename"
        ) %>%
        dplyr::mutate(
            High_background_association =
                abs(Raw_Spearman) >= raw_cor_cutoff,
            Residual_background_association =
                abs(BGC_Spearman) >= bgc_cor_cutoff,
            Background_reduced =
                Cor_reduction > 0,
            Strong_variance_reduction =
                SD_retained < sd_retained_cutoff,
            Background_status = dplyr::case_when(
                !Sufficient_predicted_cells ~
                    "Insufficient predicted cells",
                !is.finite(Raw_Spearman) |
                    !is.finite(BGC_Spearman) ~
                    "Not assessable",
                Residual_background_association ~
                    "Residual association",
                High_background_association &
                    Background_reduced ~
                    "High background reduced",
                TRUE ~
                    "Low residual association"
            ),
            Staining_background_flag =
                dplyr::case_when(
                    !Sufficient_measured_cells |
                        !is.finite(
                            Median_signal_above_isotype
                        ) ~
                        "Insufficient staining evidence",
                    Median_signal_above_isotype <=
                        signal_cutoff &
                        High_background_association %in% TRUE ~
                        "Potential background-dominated signal",
                    Median_signal_above_isotype <=
                        signal_cutoff ~
                        "Weak staining separation",
                    Residual_background_association %in% TRUE ~
                        "Staining with residual association",
                    !is.finite(BGC_Spearman) ~
                        "Staining; correction not assessable",
                    TRUE ~
                        "Staining supported"
                )
        )
    # --------------------------------------------------------
    # 11. Summarize correction effectiveness
    # --------------------------------------------------------
    Background_summary <- Background_QC %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            N_Assessable = sum(
                is.finite(Raw_Spearman) &
                is.finite(BGC_Spearman)
            ),
            Median_abs_cor_before =
                safe_median(
                    abs(Raw_Spearman)
                ),
            Median_abs_cor_after =
                safe_median(
                    abs(BGC_Spearman)
                ),
            Median_cor_reduction =
                safe_median(Cor_reduction),
            N_High_background = sum(
                High_background_association,
                na.rm = TRUE
            ),
            N_Residual_background = sum(
                Residual_background_association,
                na.rm = TRUE
            ),
            N_Background_reduced = sum(
                Background_reduced,
                na.rm = TRUE
            ),
            Median_SD_retained =
                safe_median(SD_retained),
            N_Strong_variance_reduction = sum(
                Strong_variance_reduction,
                na.rm = TRUE
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 12. Summarize measured staining support
    # --------------------------------------------------------
    Staining_summary <- Background_QC %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            N_Sufficient_measured_cells =
                sum(Sufficient_measured_cells),
            N_Above_isotype = sum(
                Staining_status ==
                    "Above matched isotype"
            ),
            N_At_or_below_isotype = sum(
                Staining_status ==
                    "At or below matched isotype"
            ),
            Median_signal_above_isotype =
                safe_median(
                    Median_signal_above_isotype[
                        Sufficient_measured_cells
                    ]
                ),
            Median_fraction_above_isotype95 =
                safe_median(
                    Fraction_above_isotype95
                ),
            Median_staining_AUC =
                safe_median(Staining_AUC),
            N_Potential_background_dominated = sum(
                Staining_background_flag ==
                    "Potential background-dominated signal"
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 13. Summarize by matched isotype class
    # --------------------------------------------------------
    Isotype_summary <- Background_QC %>%
        dplyr::group_by(
            Isotype,
            Isotype_filename,
            Group
        ) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            Isotype_N_Test = dplyr::first(
                Isotype_N_Test
            ),
            Isotype_Spearman = dplyr::first(
                Isotype_Spearman
            ),
            Isotype_R2 = dplyr::first(
                Isotype_R2
            ),
            Isotype_QC_status = dplyr::first(
                Isotype_QC_status
            ),
            Median_abs_cor_before =
                safe_median(
                    abs(Raw_Spearman)
                ),
            Median_abs_cor_after =
                safe_median(
                    abs(BGC_Spearman)
                ),
            N_High_background = sum(
                High_background_association,
                na.rm = TRUE
            ),
            N_Residual_background = sum(
                Residual_background_association,
                na.rm = TRUE
            ),
            N_Above_isotype = sum(
                Staining_status ==
                    "Above matched isotype"
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 14. Generate wide antibody-level QC table
    # --------------------------------------------------------
    Target_QC_wide <- Background_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::select(
            Filename,
            Target,
            Isotype,
            Isotype_filename,
            Group,
            Raw_Spearman,
            BGC_Spearman,
            Cor_reduction,
            SD_retained,
            Isotype_N_Test,
            Isotype_Spearman,
            Isotype_R2,
            Isotype_QC_status,
            N_Ab,
            N_Isotype,
            Median_signal_above_isotype,
            Fraction_above_isotype95,
            Staining_AUC,
            Background_status,
            Staining_status,
            Staining_background_flag,
            High_background_association,
            Residual_background_association,
            Strong_variance_reduction
        ) %>%
        tidyr::pivot_wider(
            names_from = Group,
            values_from = -c(
                Filename,
                Target,
                Isotype,
                Isotype_filename,
                Group
            )
        )
    # --------------------------------------------------------
    # 15. Plot 1: correlation before and after correction
    # --------------------------------------------------------
    Cor_plot_data <- Background_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER,
            is.finite(Raw_Spearman),
            is.finite(BGC_Spearman)
        ) %>%
        dplyr::select(
            Filename,
            Target,
            Group,
            Raw_Spearman,
            BGC_Spearman
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Raw_Spearman,
                BGC_Spearman
            ),
            names_to = "Correction",
            values_to = "Correlation"
        ) %>%
        dplyr::mutate(
            Abs_correlation = abs(Correlation),
            Correction = factor(
                Correction,
                levels = c(
                    "Raw_Spearman",
                    "BGC_Spearman"
                ),
                labels = c(
                    "Before",
                    "After"
                )
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_background_correction <- NULL
    if (nrow(Cor_plot_data) > 0L) {
        p_background_correction <- ggplot2::ggplot(
            Cor_plot_data,
            ggplot2::aes(
                x = Correction,
                y = Abs_correlation
            )
        ) +
            ggplot2::geom_line(
                ggplot2::aes(group = Filename),
                colour = "#BDBDBD",
                linewidth = 0.3,
                alpha = 0.45
            ) +
            ggplot2::geom_violin(
                ggplot2::aes(fill = Group),
                width = 0.8,
                trim = TRUE,
                alpha = 0.6
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                outlier.shape = NA,
                fill = "white"
            ) +
            ggplot2::geom_hline(
                yintercept = raw_cor_cutoff,
                linetype = "dashed",
                colour = "#999999"
            ) +
            ggplot2::geom_hline(
                yintercept = bgc_cor_cutoff,
                linetype = "dotted",
                colour = "#D87A91"
            ) +
            ggplot2::facet_wrap(~ Group) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::scale_y_continuous(
                limits = c(0, 1)
            ) +
            ggplot2::labs(
                x = NULL,
                y = "|Spearman correlation with isotype|",
                title = "InfinityFlow background correction"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 16. Plot 2: correction effectiveness per antibody
        # --------------------------------------------------------
    }
    Background_plot_data <- Background_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::mutate(
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_correlation_comparison <- ggplot2::ggplot(
        Background_plot_data,
        ggplot2::aes(
            x = abs(Raw_Spearman),
            y = abs(BGC_Spearman)
        )
    ) +
        ggplot2::geom_abline(
            slope = 1,
            intercept = 0,
            colour = "#999999",
            linetype = "dashed"
        ) +
        ggplot2::geom_vline(
            xintercept = raw_cor_cutoff,
            linetype = "dotted"
        ) +
        ggplot2::geom_hline(
            yintercept = bgc_cor_cutoff,
            linetype = "dotted"
        ) +
        ggplot2::geom_point(
            ggplot2::aes(colour = Group),
            size = 2,
            alpha = 0.7,
            na.rm = TRUE
        ) +
        ggplot2::facet_wrap(~ Group) +
        ggplot2::scale_colour_manual(
            values = colours
        ) +
        ggplot2::coord_equal(
            xlim = c(0, 1),
            ylim = c(0, 1)
        ) +
        ggplot2::labs(
            x = "|Correlation| before correction",
            y = "|Correlation| after correction",
            title = "Background correction per antibody"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 17. Plot 3: measured antibody versus matched isotype
    # --------------------------------------------------------
    p_measured_staining <- NULL
    if (any(Background_plot_data$Sufficient_measured_cells %in% TRUE)) {
        p_measured_staining <- Background_plot_data %>%
            dplyr::filter(
                Sufficient_measured_cells
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Median_Isotype_asinh,
                    y = Median_Ab_asinh,
                    colour = Group
                )
            ) +
            ggplot2::geom_abline(
                slope = 1,
                intercept = 0,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_point(
                size = 2,
                alpha = 0.7
            ) +
            ggplot2::facet_wrap(~ Group) +
            ggplot2::scale_colour_manual(
                values = colours
            ) +
            ggplot2::coord_equal() +
            ggplot2::labs(
                x = "Measured isotype median (asinh)",
                y = "Measured antibody median (asinh)",
                title = "Antibody staining above matched isotype"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 18. Plot 4: measured staining separation
        # --------------------------------------------------------
    }
    Staining_plot_data <- Background_plot_data %>%
        dplyr::filter(
            Sufficient_measured_cells
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Median_signal_above_isotype,
                Fraction_above_isotype95,
                Staining_AUC
            ),
            names_to = "Metric",
            values_to = "Value"
        ) %>%
        dplyr::filter(
            is.finite(Value)
        )
    Staining_reference <- tibble::tibble(
        Metric = c(
            "Median_signal_above_isotype",
            "Fraction_above_isotype95",
            "Staining_AUC"
        ),
        Reference = c(
            signal_cutoff,
            1 - isotype_quantile,
            0.5
        )
    )
    p_staining_separation <- NULL
    if (nrow(Staining_plot_data) > 0L) {
        p_staining_separation <- ggplot2::ggplot(
            Staining_plot_data,
            ggplot2::aes(
                x = Group,
                y = Value,
                fill = Group
            )
        ) +
            ggplot2::geom_hline(
                data = Staining_reference,
                ggplot2::aes(yintercept = Reference),
                inherit.aes = FALSE,
                linetype = "dashed",
                colour = "#999999"
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6,
                linewidth = 0.3
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                outlier.shape = NA,
                fill = "white"
            ) +
            ggplot2::geom_jitter(
                width = 0.12,
                size = 0.8,
                alpha = 0.4
            ) +
            ggplot2::facet_wrap(
                ~ Metric,
                scales = "free_y",
                nrow = 1,
                labeller = ggplot2::as_labeller(c(
                    Median_signal_above_isotype =
                        "Signal above isotype",
                    Fraction_above_isotype95 =
                        paste0(
                            "Fraction above isotype Q",
                            100 * isotype_quantile
                        ),
                    Staining_AUC =
                        "Staining separation AUC"
                ))
            ) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::labs(
                x = NULL,
                y = NULL,
                title = "Measured antibody staining support"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 19. Plot 5: variance retained after correction
        # --------------------------------------------------------
    }
    p_variance_retained <- NULL
    if (any(is.finite(Background_plot_data$SD_retained))) {
        p_variance_retained <- Background_plot_data %>%
            dplyr::filter(
                is.finite(SD_retained)
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = Group,
                    y = SD_retained,
                    fill = Group
                )
            ) +
            ggplot2::geom_hline(
                yintercept = 1,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_hline(
                yintercept = sd_retained_cutoff,
                colour = "#D87A91",
                linetype = "dotted"
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6,
                linewidth = 0.3
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                outlier.shape = NA,
                fill = "white"
            ) +
            ggplot2::geom_jitter(
                width = 0.12,
                size = 0.8,
                alpha = 0.4
            ) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::expand_limits(y = 0) +
            ggplot2::labs(
                x = NULL,
                y = "Corrected SD / uncorrected SD",
                title = "Expression variability after correction"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 20. Plot 6: background association vs staining support
        # --------------------------------------------------------
    }
    p_signal_vs_background <- NULL
    if (any(Background_plot_data$Sufficient_measured_cells %in% TRUE & is.finite(Background_plot_data$Raw_Spearman) & is.finite(Background_plot_data$Median_signal_above_isotype))) {
        p_signal_vs_background <- Background_plot_data %>%
            dplyr::filter(
                Sufficient_measured_cells,
                is.finite(Raw_Spearman),
                is.finite(Median_signal_above_isotype)
            ) %>%
            ggplot2::ggplot(
                ggplot2::aes(
                    x = abs(Raw_Spearman),
                    y = Median_signal_above_isotype,
                    colour = Group
                )
            ) +
            ggplot2::geom_vline(
                xintercept = raw_cor_cutoff,
                linetype = "dashed",
                colour = "#999999"
            ) +
            ggplot2::geom_hline(
                yintercept = signal_cutoff,
                linetype = "dashed",
                colour = "#999999"
            ) +
            ggplot2::geom_point(
                size = 2,
                alpha = 0.75
            ) +
            ggplot2::facet_wrap(~ Group) +
            ggplot2::scale_colour_manual(
                values = colours
            ) +
            ggplot2::coord_cartesian(
                xlim = c(0, 1)
            ) +
            ggplot2::labs(
                x = "|Antibody-isotype prediction correlation|",
                y = "Measured signal above isotype (asinh)",
                title = "Staining support versus background association"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
        # --------------------------------------------------------
        # 21. Plot 7: correction by isotype class
        # --------------------------------------------------------
    }
    Isotype_plot_data <- Isotype_summary %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Median_abs_cor_before,
                Median_abs_cor_after
            ),
            names_to = "Correction",
            values_to = "Median_abs_cor"
        ) %>%
        dplyr::mutate(
            Correction = factor(
                Correction,
                levels = c(
                    "Median_abs_cor_before",
                    "Median_abs_cor_after"
                ),
                labels = c(
                    "Before",
                    "After"
                )
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_isotype_background <- ggplot2::ggplot(
        Isotype_plot_data,
        ggplot2::aes(
            x = Median_abs_cor,
            y = Isotype,
            fill = Correction
        )
    ) +
        ggplot2::geom_col(
            position = ggplot2::position_dodge(
                width = 0.75
            ),
            width = 0.65
        ) +
        ggplot2::geom_vline(
            xintercept = bgc_cor_cutoff,
            linetype = "dotted"
        ) +
        ggplot2::facet_wrap(~ Group) +
        ggplot2::scale_fill_manual(
            values = c(
                Before = "#8C96C6",
                After = "#69A9A4"
            )
        ) +
        ggplot2::scale_x_continuous(
            limits = c(0, 1)
        ) +
        ggplot2::labs(
            x = "Median |antibody-isotype correlation|",
            y = NULL,
            title = "Background correction by isotype class"
        ) +
        theme_cell()
    # --------------------------------------------------------
    # 22. Overall QC summary
    # --------------------------------------------------------
    QC_status_summary <- Background_QC %>%
        dplyr::count(
            Group,
            Background_status,
            name = "N_Antibodies"
        )
    Staining_status_summary <- Background_QC %>%
        dplyr::count(
            Group,
            Staining_background_flag,
            name = "N_Antibodies"
        )
    if (verbose) {
        cat("\n========================================\n")
        cat("QC3. InfinityFlow background correction\n")
        cat("========================================\n\n")
        cat(
            "Exploratory antibodies:",
            nrow(antibody_annotation),
            "\n"
        )
        cat(
            "Matched isotype controls:",
            dplyr::n_distinct(
                antibody_annotation$Isotype_filename
            ),
            "\n"
        )
        cat(
            "Correction validation passed:",
            sum(
                Correction_validation$
                    Correction_validation_pass,
                na.rm = TRUE
            ),
            "/",
            nrow(Correction_validation),
            "\n\n"
        )
        cat("Background correction summary:\n")
        print(
            as.data.frame(Background_summary),
            row.names = FALSE
        )
        cat("\nMeasured staining summary:\n")
        print(
            as.data.frame(Staining_summary),
            row.names = FALSE
        )
        cat("\nBackground QC outcomes:\n")
        print(
            QC_status_summary,
            n = Inf
        )
        cat("\nStaining QC outcomes:\n")
        print(
            Staining_status_summary,
            n = Inf
        )
        cat("\n========================================\n")
    }
    # --------------------------------------------------------
    # 23. Return QC3 outputs
    # --------------------------------------------------------
    return(list(
        Background_QC =
            Background_QC,
        Background_summary =
            Background_summary,
        Measured_staining_QC =
            Measured_staining_QC,
        Staining_summary =
            Staining_summary,
        Isotype_prediction_QC =
            Isotype_prediction_QC,
        Isotype_summary =
            Isotype_summary,
        Correction_validation =
            Correction_validation,
        QC_status_summary =
            QC_status_summary,
        Staining_status_summary =
            Staining_status_summary,
        Target_QC_wide =
            Target_QC_wide,
        High_background_antibodies =
            Background_QC %>%
                dplyr::filter(
                    High_background_association %in% TRUE
                ),
        Residual_background_antibodies =
            Background_QC %>%
                dplyr::filter(
                    Residual_background_association %in% TRUE
                ),
        Potential_background_dominated =
            Background_QC %>%
                dplyr::filter(
                    Staining_background_flag ==
                        "Potential background-dominated signal"
                ),
        Strong_variance_reduction =
            Background_QC %>%
                dplyr::filter(
                    Strong_variance_reduction %in% TRUE
                ),
        plots = list(
            Background_correction =
                p_background_correction,
            Correlation_comparison =
                p_correlation_comparison,
            Measured_staining =
                p_measured_staining,
            Staining_separation =
                p_staining_separation,
            Variance_retained =
                p_variance_retained,
            Signal_vs_background =
                p_signal_vs_background,
            Isotype_background =
                p_isotype_background
        ),
        Settings = list(
            expected_groups =
                GROUP_ORDER,
            exploratory_channel =
                exploratory_channel,
            cofactor = cofactor,
            min_measured_cells =
                min_measured_cells,
            min_predicted_cells =
                min_predicted_cells,
            raw_cor_cutoff =
                raw_cor_cutoff,
            bgc_cor_cutoff =
                bgc_cor_cutoff,
            signal_cutoff =
                signal_cutoff,
            isotype_quantile =
                isotype_quantile,
            sd_retained_cutoff =
                sd_retained_cutoff,
            validate_correction =
                validate_correction,
            validation_tolerance =
                validation_tolerance,
            BGC_eventkey_checked =
                BGC_eventkey_checked,
            colours = colours
        )
    ))
}


# ============================================================
# Plot individual antibody background correction
# ============================================================

#' Plot individual antibody background correction
#'
#' @description Requires dplyr, tidyr, tibble and ggplot2, plus theme_cell(). Plots predicted
#'   matched-isotype values against raw antibody predictions and corrected residuals. Filters
#'   nonfinite plotted pairs and facets target/correction rows by group columns. Spearman labels
#'   are taken from the complete QC result, not recomputed on the displayed subsample. Returns a
#'   plot; does not save files or modify prediction matrices.
#' @details When a corrected event identifier is present, its order is checked against
#'   recovery metadata. Otherwise row order must be preserved by the caller. Plotted
#'   pairs require jointly finite isotype, raw-antibody and corrected-antibody values,
#'   so the same finite cells appear in both correction states.
#' @param Background_correction_QC List from qc_background_correction(), containing
#'   Background_QC and Settings with expected groups and colors.
#' @param Cell_recovery_QC Matching recovery-QC list supplying Predicted_metadata and
#'   event-column settings.
#' @param Pred_raw Uncorrected prediction matrix with rows aligned to recovery metadata,
#'   unchanged event identifiers, and selected antibody/control filename columns.
#' @param Pred_bgc Corrected prediction matrix with the same rows and selected antibody filename
#'   columns. Use the same aligned matrix assessed by qc_background_correction().
#' @param targets Nonempty character vector of antibody Target names from Background_QC (not
#'   filenames or self-referencing control names), in desired facet order. Unknown targets cause
#'   an error.
#' @param max_cells_per_group Positive integer scalar; default 2000. Maximum displayed predicted
#'   cells per group. The same sampled row indices are reused for every selected antibody and
#'   before/after state.
#' @param point_size Positive numeric scalar; default 0.8. Scatter-point size.
#' @param point_alpha Numeric scalar from 0 to 1; default 0.4. Scatter-point transparency.
#' @param seed Integer scalar; default 1234. Passed to set.seed() before group sampling. The
#'   function changes the session RNG state; fixed inputs and seed reproduce sampled points.
#' @return A ggplot object with sampled before/after target panels, group colors and full-data
#'   Spearman labels. The plot data contains Target, Group, Isotype, Correction and Expression.
#' @examples
#' \dontrun{
#' p <- plot_background_targets(Background_correction_QC, Cell_recovery_QC, Pred_raw, Pred_bgc, targets = c("CD3"), max_cells_per_group = 2000L)
#' print(p)
#' }
plot_background_targets <- function(
    Background_correction_QC,
    Cell_recovery_QC,
    Pred_raw,
    Pred_bgc,
    targets,
    max_cells_per_group = 2000L,
    point_size = 0.8,
    point_alpha = 0.4,
    seed = 1234L
) {
    # Resolve dependencies locally; callers need only source the pipeline.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    meta <- Cell_recovery_QC$Predicted_metadata
    groups <-
        Background_correction_QC$
            Settings$expected_groups
    colours <-
        Background_correction_QC$
            Settings$colours
    event_col <-
        Cell_recovery_QC$Settings$event_col
    stopifnot(
        nrow(Pred_raw) == nrow(meta),
        nrow(Pred_bgc) == nrow(meta),
        identical(
            as.numeric(Pred_raw[, event_col]),
            as.numeric(meta[[event_col]])
        ),
        max_cells_per_group > 0L,
        length(targets) > 0L
    )
    # Corrected rows must describe the same cells whenever identities are available.
    if (event_col %in% colnames(Pred_bgc)) {
        stopifnot(identical(as.numeric(Pred_bgc[, event_col]),
                            as.numeric(meta[[event_col]])))
    }
    annotation <- Background_correction_QC$
        Background_QC %>%
        dplyr::select(
            Filename,
            Target,
            Isotype_filename
        ) %>%
        dplyr::distinct() %>%
        dplyr::filter(
            Target %in% targets
        )
    unknown <- setdiff(
        targets,
        annotation$Target
    )
    if (length(unknown)) {
        stop(
            "Unknown targets: ",
            paste(unknown, collapse = ", ")
        )
    }
    # Use the same sampled cells for all selected antibodies
    # and before/after correction.
    set.seed(seed)
    group_indices <- setNames(
        lapply(
            groups,
            function(g) {
                idx <- which(
                    meta$Group == g
                )
                if (
                    length(idx) >
                    max_cells_per_group
                ) {
                    idx <- sample(
                        idx,
                        max_cells_per_group
                    )
                }
                idx
            }
        ),
        groups
    )
    plot_data <- dplyr::bind_rows(
        lapply(
            seq_len(nrow(annotation)),
            function(i) {
                ab_file <- annotation$Filename[i]
                iso_file <-
                    annotation$Isotype_filename[i]
                dplyr::bind_rows(
                    lapply(
                        groups,
                        function(g) {
                            idx <- group_indices[[g]]
                            tibble::tibble(
                                Target =
                                    annotation$Target[i],
                                Group = g,
                                Isotype =
                                    Pred_raw[idx, iso_file],
                                Before =
                                    Pred_raw[idx, ab_file],
                                After =
                                    Pred_bgc[idx, ab_file]
                            )
                        }
                    )
                )
            }
        )
    ) %>%
        # Retain the same finite cells in both correction states.
        dplyr::filter(is.finite(Isotype), is.finite(Before), is.finite(After)) %>%
        tidyr::pivot_longer(
            cols = c(
                Before,
                After
            ),
            names_to = "Correction",
            values_to = "Expression"
        ) %>%
        dplyr::filter(
            is.finite(Isotype),
            is.finite(Expression)
        ) %>%
        dplyr::mutate(
            Target = factor(
                Target,
                levels = targets
            ),
            Group = factor(
                Group,
                levels = groups
            ),
            Correction = factor(
                Correction,
                levels = c(
                    "Before",
                    "After"
                )
            )
        )
    stat_data <- Background_correction_QC$
        Background_QC %>%
        dplyr::filter(
            Target %in% targets,
            Group %in% groups
        ) %>%
        dplyr::select(
            Target,
            Group,
            Raw_Spearman,
            BGC_Spearman
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Raw_Spearman,
                BGC_Spearman
            ),
            names_to = "Correction",
            values_to = "Spearman"
        ) %>%
        dplyr::mutate(
            Correction = factor(
                Correction,
                levels = c(
                    "Raw_Spearman",
                    "BGC_Spearman"
                ),
                labels = c(
                    "Before",
                    "After"
                )
            ),
            Target = factor(
                Target,
                levels = targets
            ),
            Group = factor(
                Group,
                levels = groups
            ),
            Label = paste0(
                "Spearman = ",
                sprintf("%.2f", Spearman)
            )
        )
    ggplot2::ggplot(
        plot_data,
        ggplot2::aes(
            x = Isotype,
            y = Expression
        )
    ) +
        ggplot2::geom_point(
            ggplot2::aes(colour = Group),
            size = point_size,
            alpha = point_alpha
        ) +
        ggplot2::geom_text(
            data = stat_data,
            ggplot2::aes(
                x = -Inf,
                y = Inf,
                label = Label
            ),
            inherit.aes = FALSE,
            hjust = -0.1,
            vjust = 1.2,
            size = 3
        ) +
        ggplot2::facet_grid(
            Target + Correction ~ Group,
            scales = "free"
        ) +
        ggplot2::scale_colour_manual(
            values = colours
        ) +
        ggplot2::labs(
            x = "Predicted matched isotype",
            y = "Predicted antibody / corrected residual",
            title = "Individual antibody background correction",
            subtitle = paste0(
                "Up to ",
                max_cells_per_group,
                " displayed cells per group"
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
}

# ============================================================
# Post-InfinityFlow QC4: tissue-difference concordance
# ============================================================

#' Post-InfinityFlow QC4: tissue-difference concordance
#'
#' @description Requires dplyr, tidyr, tibble and ggplot2. Computes median group2-minus-group1
#'   differences and rank effects. Standardization uses the sample SD of concatenated finite
#'   values from both groups, not a within-group pooled SD. Raw held-out predictions are
#'   evaluated on paired finite original-well cells and use measured SD for comparison. Measured
#'   isotype adjustment subtracts matched-control group medians on an arcsinh scale. Corrected
#'   held-out effects require verified identity and complete finite values on those paired
#'   target cells. Population effects use all predicted cells in the two groups, not just the
#'   target well. Corrected concordance compares direction across different scales; mixed-scale
#'   MAE/bias are intentionally not reported. Candidate support requires QC2 pass in both groups
#'   and concordant population-corrected direction against full-input measured adjustment. These
#'   are descriptive preliminary signatures, not replicate-level differential tests. Writes no
#'   files or input matrices.
#' @details For a keyless corrected matrix, a prior QC3 pass is necessary but not
#'   sufficient: supplied values are rechecked against current raw predictions and
#'   saved QC3 intercept/slope with the QC3 validation tolerance (default 1e-6 if
#'   absent). Missing coefficients or disagreements mark that target unassessable.
#'   At least one antibody target must be present in Infinity_annotation.
#' @param Cell_recovery_QC List from qc_cell_recovery() for the same run, including
#'   Input_metadata, Predicted_metadata, pred_idx and event/group/color Settings.
#' @param Prediction_accuracy_QC Matching qc_prediction_accuracy() result. Heldout_expression is
#'   rematched by EventKey, and Prediction_QC supplies group-specific raw-prediction support and
#'   pass flags.
#' @param Background_correction_QC Matching qc_background_correction() result supplying
#'   Background_QC and Correction_validation. Correction-validation pass is used as an alignment
#'   fallback per target when Pred_bgc lacks event identifiers.
#' @param xp Original input matrix with raw exploratory_channel and unchanged event identities,
#'   in recovery input order. Raw measured values are transformed with asinh(x / cofactor) for
#'   control adjustment.
#' @param Pred_raw Uncorrected prediction matrix in recovery prediction order, containing
#'   unchanged event identifiers and all annotated filename columns. Own-well predictions must
#'   equal the values stored by prediction-accuracy QC.
#' @param Pred_bgc Corrected prediction matrix in the same row order, containing all antibody
#'   filename columns. If the event column exists, identity order is checked. Otherwise a
#'   passing per-antibody correction-validation result is required; unverifiable targets receive
#'   Not assessable corrected QC and a warning.
#' @param Infinity_annotation Data.frame with unique filenames as row names and unique
#'   nonmissing Infinity_target values plus Infinity_isotype. References must resolve to
#'   self-referencing isotype controls.
#' @param group1 Character scalar; default "SI". First biological group in the contrast. Must
#'   differ from group2 and be present among predicted metadata groups and named colors.
#' @param group2 Character scalar; default "Colon". Second biological group; all signed
#'   differences are group2 minus group1. Other groups are omitted from this contrast.
#' @param exploratory_channel Character scalar; default "PE-A". Raw measured exploratory channel
#'   in xp.
#' @param cofactor Positive numeric scalar; default 150. Applies to measured raw expression
#'   before antibody/control median comparisons; does not transform model predictions.
#' @param min_test_cells Integer scalar at least 3; default 20. Minimum finite cells in each
#'   contrast group for target-held-out and population effect support; also used for full-input
#'   antibody support.
#' @param min_isotype_cells Integer scalar at least 3; default 20. Minimum finite measured
#'   matched-isotype cells in each group for adjusted measured effects.
#' @param min_effect_raw_sd Nonnegative numeric scalar; default 0.1. Absolute raw standardized
#'   effects at or below this cutoff are Near zero. Raw prediction deltas are standardized by
#'   the held-out measured combined-group SD.
#' @param min_effect_asinh Nonnegative numeric scalar; default 0.1. Near-zero cutoff for
#'   measured arcsinh differences and measured isotype-adjusted differences.
#' @param min_effect_bgc_sd Nonnegative numeric scalar; default 0.1. Near-zero cutoff for
#'   corrected prediction differences standardized by their own combined-group SD.
#' @param colours NULL (default) inherits recovery-QC group colors; otherwise a named vector
#'   including both contrast groups. Returned for downstream candidate plots.
#' @param verbose Logical scalar; default TRUE. Print the contrast, concordance overview, effect
#'   summaries, correction direction changes and supported-candidate count.
#' @return A named list containing:
#' \describe{
#' \item{Group_difference_QC}{One row per antibody with contrast identities; finite
#'   target/control support counts; measured/raw/adjusted held-out medians, deltas,
#'   standardized/rank effects and errors; BGC identity/completeness-based concordance;
#'   full-input adjusted reference and population raw/corrected effects; correction direction
#'   changes; joined per-group QC2/QC3 diagnostics and Tissue_difference_supported.}
#' \item{Concordance_summary}{Counts and percentages of Concordant, Direction reversed,
#'   near-zero, measured-only, predicted-only, insufficient and not-assessable outcomes for four
#'   held-out/population raw/corrected analyses.}
#' \item{Concordance_overview}{Per-analysis assessable and category counts, concordance
#'   percentage and direction-agreement percentage; near-zero and one-sided effects remain
#'   distinct categories.}
#' \item{Effect_summary}{Across-antibody Pearson/Spearman correlations for five effect
#'   comparisons, with assessed counts. Median absolute error/bias are returned only for
#'   comparable raw/rank scales; mixed corrected scales have NA error/bias.}
#' \item{Correction_direction_summary}{Counts of measured direction changes after isotype
#'   adjustment and predicted direction changes after correction.}
#' \item{Raw_concordant}{Antibody rows with concordant non-negligible raw held-out effects.}
#' \item{Raw_reversed}{Antibody rows with reversed raw held-out directions.}
#' \item{BGC_concordant}{Antibody rows with concordant corrected held-out direction and adequate
#'   measured/control support.}
#' \item{BGC_reversed}{Antibody rows with reversed corrected held-out direction.}
#' \item{Measured_reversed_after_adjustment}{Rows whose measured antibody contrast reverses
#'   after subtracting measured isotype contrast.}
#' \item{Predicted_reversed_after_correction}{Rows whose population prediction direction
#'   reverses after correction.}
#' \item{Supported_tissue_differences}{Rows passing QC2 in both groups and having
#'   Population_bgc_concordance equal to Concordant. This is the candidate plot input, not a
#'   statistical-significance call.}
#' \item{plots}{Named ggplot list: Raw_concordance, BGC_concordance, Population_raw,
#'   Population_bgc, Measured_adjustment, Predicted_adjustment, Concordance_summary and
#'   Rank_effect.}
#' \item{Settings}{Contrast groups, measured channel/cofactor, target/control support
#'   thresholds, three effect cutoffs, BGC_eventkey_checked and group colors.}
#' }
#' @examples
#' \dontrun{
#' Group_difference_QC <- qc_group_difference(Cell_recovery_QC, Prediction_accuracy_QC, Background_correction_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation, group1 = "SI", group2 = "Colon")
#' Group_difference_QC$Concordance_overview
#' Group_difference_QC$Supported_tissue_differences
#' }
qc_group_difference <- function(
    Cell_recovery_QC,
    Prediction_accuracy_QC,
    Background_correction_QC,
    xp,
    Pred_raw,
    Pred_bgc,
    Infinity_annotation,
    group1 = "SI",
    group2 = "Colon",
    exploratory_channel = "PE-A",
    cofactor = 150,
    min_test_cells = 20L,
    min_isotype_cells = 20L,
    min_effect_raw_sd = 0.1,
    min_effect_asinh = 0.1,
    min_effect_bgc_sd = 0.1,
    colours = NULL,
    verbose = TRUE
) {
    # Local dependencies support loading the entire pipeline with one source().
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    # --------------------------------------------------------
    # 1. Retrieve QC1-QC3 outputs
    # --------------------------------------------------------
    input_meta <- Cell_recovery_QC$Input_metadata
    pred_meta <- Cell_recovery_QC$Predicted_metadata
    pred_idx <- Cell_recovery_QC$pred_idx
    event_col <- Cell_recovery_QC$Settings$event_col
    Heldout_expression <-
        Prediction_accuracy_QC$Heldout_expression
    Prediction_QC <-
        Prediction_accuracy_QC$Prediction_QC
    Background_QC <-
        Background_correction_QC$Background_QC
    GROUP_ORDER <- c(group1, group2)
    if (is.null(colours)) {
        colours <- Cell_recovery_QC$Settings$colours
    }
    stopifnot(
        group1 != group2,
        all(GROUP_ORDER %in% pred_meta$Group),
        all(GROUP_ORDER %in% names(colours)),
        min_test_cells >= 3L,
        min_isotype_cells >= 3L,
        cofactor > 0,
        min_effect_raw_sd >= 0,
        min_effect_asinh >= 0,
        min_effect_bgc_sd >= 0
    )
    # --------------------------------------------------------
    # 2. Prepare antibody annotation
    # --------------------------------------------------------
    annotation <- tibble::tibble(
        Filename = rownames(Infinity_annotation),
        Target = as.character(
            Infinity_annotation$Infinity_target
        ),
        Isotype = as.character(
            Infinity_annotation$Infinity_isotype
        )
    )
    stopifnot(
        !anyNA(annotation),
        !anyDuplicated(annotation$Filename),
        !anyDuplicated(annotation$Target),
        all(annotation$Isotype %in% annotation$Target)
    )
    annotation <- annotation %>%
        dplyr::mutate(
            Type = dplyr::if_else(
                Target == Isotype,
                "Isotype",
                "Antibody"
            ),
            Isotype_filename = Filename[
                match(Isotype, Target)
            ]
        )
    stopifnot(
        !anyNA(annotation$Isotype_filename),
        all(
            annotation$Type[
                match(
                    annotation$Isotype_filename,
                    annotation$Filename
                )
            ] == "Isotype"
        )
    )
    antibody_annotation <- annotation %>%
        dplyr::filter(Type == "Antibody")
    if (!nrow(antibody_annotation)) {
        stop("Infinity_annotation must contain at least one antibody target.")
    }
    # --------------------------------------------------------
    # 3. Validate data alignment
    # --------------------------------------------------------
    stopifnot(
        exploratory_channel %in% colnames(xp),
        event_col %in% colnames(xp),
        event_col %in% colnames(Pred_raw),
        all(
            annotation$Filename %in% colnames(Pred_raw)
        ),
        all(
            antibody_annotation$Filename %in%
                colnames(Pred_bgc)
        ),
        nrow(xp) == nrow(input_meta),
        nrow(Pred_raw) == nrow(pred_meta),
        nrow(Pred_bgc) == nrow(pred_meta),
        length(pred_idx) == nrow(pred_meta),
        !anyDuplicated(pred_meta[[event_col]]),
        !anyDuplicated(Heldout_expression$EventKey),
        identical(
            as.numeric(xp[, event_col]),
            as.numeric(input_meta[[event_col]])
        ),
        identical(
            as.numeric(Pred_raw[, event_col]),
            as.numeric(pred_meta[[event_col]])
        ),
        identical(
            as.numeric(xp[pred_idx, event_col]),
            as.numeric(pred_meta[[event_col]])
        ),
        all(pred_meta$Testing),
        !any(pred_meta$Training)
    )
    # Align QC2 held-out measurements to prediction rows.
    heldout_idx <- match(
        pred_meta[[event_col]],
        Heldout_expression$EventKey
    )
    stopifnot(!anyNA(heldout_idx))
    Heldout_expression <- Heldout_expression[
        heldout_idx,
        ,
        drop = FALSE
    ]
    stopifnot(
        all(
            Heldout_expression$EventKey ==
                pred_meta[[event_col]]
        ),
        all(
            Heldout_expression$Filename ==
                pred_meta$Merged_filename
        ),
        all(
            Heldout_expression$Group ==
                as.character(pred_meta$Group)
        )
    )
    # --------------------------------------------------------
    # 4. Validate background-corrected matrix alignment
    # --------------------------------------------------------
    bgc_eventkey_checked <-
        event_col %in% colnames(Pred_bgc)
    if (bgc_eventkey_checked) {
        stopifnot(
            identical(
                as.numeric(Pred_bgc[, event_col]),
                as.numeric(pred_meta[[event_col]])
            )
        )
    }
    # If Pred_bgc does not retain EventKey, use the numerical
    # correction validation already performed in QC3.
    Correction_validation <-
        Background_correction_QC$Correction_validation
    bgc_alignment <- setNames(
        rep(bgc_eventkey_checked, nrow(antibody_annotation)),
        antibody_annotation$Filename
    )
    if (!bgc_eventkey_checked) {
        if (!is.null(Correction_validation)) {
            validation_idx <- match(
                antibody_annotation$Filename,
                Correction_validation$Filename
            )
            bgc_alignment[] <-
                Correction_validation$
                    Correction_validation_pass[
                        validation_idx
                    ] %in% TRUE
            # A previous validation flag does not bind a newly supplied keyless
            # matrix to the old row order. Recheck its values using the saved fit.
            has_coefficients <- all(c("Correction_intercept", "Correction_slope") %in%
                                    colnames(Correction_validation))
            if (!has_coefficients) bgc_alignment[] <- FALSE
            tolerance <- Background_correction_QC$Settings$validation_tolerance
            if (is.null(tolerance)) tolerance <- 1e-6
            stopifnot(length(tolerance) == 1L, is.finite(tolerance), tolerance > 0)
            for (i in which(bgc_alignment)) {
                fit_row <- validation_idx[i]
                intercept <- Correction_validation$Correction_intercept[fit_row]
                slope <- Correction_validation$Correction_slope[fit_row]
                if (!is.finite(intercept) || !is.finite(slope)) {
                    bgc_alignment[i] <- FALSE
                    next
                }
                ab_file <- antibody_annotation$Filename[i]
                iso_file <- antibody_annotation$Isotype_filename[i]
                expected <- (as.numeric(Pred_raw[, ab_file]) -
                    slope * as.numeric(Pred_raw[, iso_file]) - intercept) / sqrt(slope^2 + 1)
                observed <- as.numeric(Pred_bgc[, ab_file])
                keep <- is.finite(expected) & is.finite(observed)
                bgc_alignment[i] <- any(keep) &&
                    identical(is.finite(expected), is.finite(observed)) &&
                    all(abs(expected[keep] - observed[keep]) <=
                        tolerance * pmax(1, abs(expected[keep])))
            }
        }
        if (any(!bgc_alignment)) {
            warning(
                "Corrected matrix alignment could not be ",
                "verified for ",
                sum(!bgc_alignment),
                " antibodies. Corrected-expression QC ",
                "will be skipped for these antibodies."
            )
        }
    }
    # --------------------------------------------------------
    # 5. Retrieve measured PE fluorescence
    #
    # Original fluorescence on a common asinh scale.
    # --------------------------------------------------------
    Measured_PE_raw <- as.numeric(
        xp[, exploratory_channel]
    )
    Measured_PE_asinh <- asinh(
        Measured_PE_raw / cofactor
    )
    Heldout_expression$Measured_asinh <-
        Measured_PE_asinh[pred_idx]
    Heldout_expression$Group <-
        as.character(Heldout_expression$Group)
    pred_groups <- as.character(pred_meta$Group)
    input_groups <- as.character(input_meta$Group)
    heldout_indices <- split(
        seq_len(nrow(Heldout_expression)),
        Heldout_expression$Filename
    )
    input_indices <- split(
        seq_len(nrow(input_meta)),
        input_meta$Merged_filename
    )
    population_idx <- which(
        pred_groups %in% GROUP_ORDER
    )
    # --------------------------------------------------------
    # 6. Internal statistical functions
    # --------------------------------------------------------
    safe_median <- function(x) {
        x <- x[is.finite(x)]
        if (length(x)) {
            median(x)
        } else {
            NA_real_
        }
    }
    safe_cor <- function(x, y, method = "spearman") {
        keep <- is.finite(x) & is.finite(y)
        x <- x[keep]
        y <- y[keep]
        if (
            length(x) < 3L ||
            !isTRUE(stats::sd(x) > 0) ||
            !isTRUE(stats::sd(y) > 0)
        ) {
            return(NA_real_)
        }
        stats::cor(x, y, method = method)
    }
    safe_standardize <- function(delta, scale) {
        if (!is.finite(delta) || !is.finite(scale)) {
            return(NA_real_)
        }
        if (scale > 0) {
            return(delta / scale)
        }
        if (scale == 0 && delta == 0) {
            return(0)
        }
        NA_real_
    }
    # Median difference and rank-based effect size.
    #
    # Rank_effect ranges from -1 to 1:
    # positive = group2 higher
    # negative = group1 higher
    calculate_effect <- function(expression, groups) {
        keep <- is.finite(expression) &
            groups %in% GROUP_ORDER
        expression <- expression[keep]
        groups <- groups[keep]
        x <- expression[groups == group1]
        y <- expression[groups == group2]
        n1 <- length(x)
        n2 <- length(y)
        median1 <- safe_median(x)
        median2 <- safe_median(y)
        delta <- median2 - median1
        pooled_sd <- if (n1 + n2 >= 2L) {
            stats::sd(c(x, y))
        } else {
            NA_real_
        }
        rank_effect <- NA_real_
        if (n1 > 0L && n2 > 0L) {
            ranks <- rank(
                c(x, y),
                ties.method = "average"
            )
            y_ranks <- ranks[
                n1 + seq_len(n2)
            ]
            auc <- (
                sum(y_ranks) -
                    as.double(n2) * (n2 + 1) / 2
            ) / (
                as.double(n1) * n2
            )
            rank_effect <- 2 * auc - 1
        }
        list(
            N_group1 = n1,
            N_group2 = n2,
            Median_group1 = median1,
            Median_group2 = median2,
            Difference = delta,
            Pooled_SD = pooled_sd,
            Standardized_difference =
                safe_standardize(delta, pooled_sd),
            Rank_effect = rank_effect
        )
    }
    sufficient_cells <- function(
        effect,
        cutoff = min_test_cells
    ) {
        effect$N_group1 >= cutoff &&
            effect$N_group2 >= cutoff
    }
    # Classify direction while avoiding arbitrary sign changes
    # for differences extremely close to zero.
    get_direction <- function(delta, cutoff) {
        if (!is.finite(delta)) {
            return(NA_character_)
        }
        if (abs(delta) <= cutoff) {
            return("Near zero")
        }
        if (delta > 0) {
            return(paste0(group2, " higher"))
        }
        paste0(group1, " higher")
    }
    classify_concordance <- function(
        measured,
        predicted,
        measured_cutoff,
        predicted_cutoff,
        sufficient = TRUE
    ) {
        if (!isTRUE(sufficient)) {
            return("Insufficient cells")
        }
        if (
            !is.finite(measured) ||
            !is.finite(predicted)
        ) {
            return("Not assessable")
        }
        measured_direction <- get_direction(
            measured,
            measured_cutoff
        )
        predicted_direction <- get_direction(
            predicted,
            predicted_cutoff
        )
        if (
            measured_direction == "Near zero" &&
            predicted_direction == "Near zero"
        ) {
            return("Both near zero")
        }
        if (measured_direction == "Near zero") {
            return("Predicted difference only")
        }
        if (predicted_direction == "Near zero") {
            return("Measured difference only")
        }
        if (measured_direction == predicted_direction) {
            return("Concordant")
        }
        "Direction reversed"
    }
    # --------------------------------------------------------
    # 7. Evaluate each exploratory antibody
    # --------------------------------------------------------
    Results_list <- vector(
        "list",
        nrow(antibody_annotation)
    )
    for (i in seq_len(nrow(antibody_annotation))) {
        ab_file <- antibody_annotation$Filename[i]
        iso_file <- antibody_annotation$Isotype_filename[i]
        target <- antibody_annotation$Target[i]
        # ----------------------------------------------------
        # 7.1. Identify held-out cells from original wells
        # ----------------------------------------------------
        ab_idx <- heldout_indices[[ab_file]]
        iso_idx <- heldout_indices[[iso_file]]
        if (is.null(ab_idx)) {
            ab_idx <- integer(0)
        }
        if (is.null(iso_idx)) {
            iso_idx <- integer(0)
        }
        ab_idx <- ab_idx[
            pred_groups[ab_idx] %in% GROUP_ORDER
        ]
        iso_idx <- iso_idx[
            pred_groups[iso_idx] %in% GROUP_ORDER
        ]
        # ----------------------------------------------------
        # 7.2. Raw measured and predicted differences
        #
        # Compare exactly the same held-out antibody cells.
        # ----------------------------------------------------
        measured <- Heldout_expression$Measured[ab_idx]
        predicted <- as.numeric(
            Pred_raw[ab_idx, ab_file]
        )
        stopifnot(
            isTRUE(all.equal(
                predicted,
                as.numeric(
                    Heldout_expression$Predicted[ab_idx]
                ),
                check.attributes = FALSE
            ))
        )
        keep <- is.finite(measured) &
            is.finite(predicted) &
            is.finite(
                Heldout_expression$Measured_asinh[ab_idx]
            )
        ab_idx <- ab_idx[keep]
        measured <- measured[keep]
        predicted <- predicted[keep]
        ab_groups <- pred_groups[ab_idx]
        Measured_effect <- calculate_effect(
            measured,
            ab_groups
        )
        Predicted_effect <- calculate_effect(
            predicted,
            ab_groups
        )
        Sufficient_raw <-
            sufficient_cells(Measured_effect)
        # Use the same measured SD as denominator for both.
        # This permits direct magnitude comparison.
        Measured_raw_std <-
            Measured_effect$Standardized_difference
        Predicted_raw_std <- safe_standardize(
            Predicted_effect$Difference,
            Measured_effect$Pooled_SD
        )
        Raw_concordance <- classify_concordance(
            measured = Measured_raw_std,
            predicted = Predicted_raw_std,
            measured_cutoff = min_effect_raw_sd,
            predicted_cutoff = min_effect_raw_sd,
            sufficient = Sufficient_raw
        )
        # ----------------------------------------------------
        # 7.3. Measured antibody and isotype differences
        #
        # Calculate using the common asinh transformation.
        # ----------------------------------------------------
        Measured_ab_asinh <- calculate_effect(
            Heldout_expression$Measured_asinh[ab_idx],
            pred_groups[ab_idx]
        )
        Measured_iso_asinh <- calculate_effect(
            Heldout_expression$Measured_asinh[iso_idx],
            pred_groups[iso_idx]
        )
        Sufficient_isotype <- sufficient_cells(
            Measured_iso_asinh,
            cutoff = min_isotype_cells
        )
        Adjusted_group1 <-
            Measured_ab_asinh$Median_group1 -
            Measured_iso_asinh$Median_group1
        Adjusted_group2 <-
            Measured_ab_asinh$Median_group2 -
            Measured_iso_asinh$Median_group2
        Measured_adjusted_difference <-
            Adjusted_group2 - Adjusted_group1
        Measured_adjusted_supported <-
            sufficient_cells(Measured_ab_asinh) &&
            Sufficient_isotype
        # ----------------------------------------------------
        # 7.4. Background-corrected differences
        #
        # Evaluate corrected predictions in the same original
        # held-out antibody cells.
        # ----------------------------------------------------
        BGC_alignment_pass <- unname(
            bgc_alignment[ab_file]
        )
        bgc_own <- if (BGC_alignment_pass) {
            as.numeric(
                Pred_bgc[ab_idx, ab_file]
            )
        } else {
            rep(NA_real_, length(ab_idx))
        }
        BGC_effect <- calculate_effect(
            bgc_own,
            ab_groups
        )
        BGC_complete <-
            BGC_alignment_pass &&
            length(bgc_own) > 0L &&
            all(is.finite(bgc_own))
        BGC_concordance <- if (!BGC_alignment_pass) {
            "Not assessable"
        } else if (!BGC_complete) {
            "Not assessable"
        } else {
            classify_concordance(
                measured = Measured_adjusted_difference,
                predicted =
                    BGC_effect$Standardized_difference,
                measured_cutoff = min_effect_asinh,
                predicted_cutoff = min_effect_bgc_sd,
                sufficient =
                    Measured_adjusted_supported &&
                    sufficient_cells(BGC_effect)
            )
        }
        # ----------------------------------------------------
        # 7.5. Tissue differences using all original input cells
        #
        # Useful when the matched isotype well contains too few
        # held-out cells for a stable median.
        #
        # This is descriptive, not independent validation.
        # ----------------------------------------------------
        ab_input_idx <- input_indices[[ab_file]]
        iso_input_idx <- input_indices[[iso_file]]
        Full_input_ab <- calculate_effect(
            Measured_PE_asinh[ab_input_idx],
            input_groups[ab_input_idx]
        )
        Full_input_iso <- calculate_effect(
            Measured_PE_asinh[iso_input_idx],
            input_groups[iso_input_idx]
        )
        Full_input_adjusted_difference <-
            Full_input_ab$Difference -
            Full_input_iso$Difference
        Full_input_supported <-
            sufficient_cells(Full_input_ab) &&
            sufficient_cells(
                Full_input_iso,
                cutoff = min_isotype_cells
            )
        # ----------------------------------------------------
        # 7.6. Tissue differences across all predicted cells
        #
        # This is the population used in downstream analysis.
        # ----------------------------------------------------
        Population_raw <- calculate_effect(
            as.numeric(
                Pred_raw[population_idx, ab_file]
            ),
            pred_groups[population_idx]
        )
        Population_bgc <- calculate_effect(
            if (BGC_alignment_pass) {
                as.numeric(
                    Pred_bgc[population_idx, ab_file]
                )
            } else {
                rep(NA_real_, length(population_idx))
            },
            pred_groups[population_idx]
        )
        Population_raw_std <- safe_standardize(
            Population_raw$Difference,
            Measured_effect$Pooled_SD
        )
        Population_raw_concordance <-
            classify_concordance(
                measured = Measured_raw_std,
                predicted = Population_raw_std,
                measured_cutoff = min_effect_raw_sd,
                predicted_cutoff = min_effect_raw_sd,
                sufficient =
                    Sufficient_raw &&
                    sufficient_cells(Population_raw)
            )
        Population_bgc_concordance <-
            if (!BGC_alignment_pass) {
                "Not assessable"
            } else {
                classify_concordance(
                    measured =
                        Full_input_adjusted_difference,
                    predicted =
                        Population_bgc$
                            Standardized_difference,
                    measured_cutoff =
                        min_effect_asinh,
                    predicted_cutoff =
                        min_effect_bgc_sd,
                    sufficient =
                        Full_input_supported &&
                        sufficient_cells(Population_bgc)
                )
            }
        # ----------------------------------------------------
        # 7.7. Check changes introduced by correction
        # ----------------------------------------------------
        Measured_direction_change <- classify_concordance(
            measured = Measured_ab_asinh$Difference,
            predicted = Measured_adjusted_difference,
            measured_cutoff = min_effect_asinh,
            predicted_cutoff = min_effect_asinh,
            sufficient = Measured_adjusted_supported
        )
        Predicted_direction_change <- if (
            !BGC_alignment_pass
        ) {
            "Not assessable"
        } else {
            classify_concordance(
                measured = Population_raw_std,
                predicted =
                    Population_bgc$Standardized_difference,
                measured_cutoff = min_effect_raw_sd,
                predicted_cutoff = min_effect_bgc_sd,
                sufficient =
                    sufficient_cells(Population_raw) &&
                    sufficient_cells(Population_bgc)
            )
        }
        # ----------------------------------------------------
        # 7.8. Retrieve QC2 and QC3 annotations
        # ----------------------------------------------------
        q2 <- Prediction_QC %>%
            dplyr::filter(
                Filename == ab_file,
                Group %in% GROUP_ORDER
            )
        q3 <- Background_QC %>%
            dplyr::filter(
                Filename == ab_file,
                Group %in% GROUP_ORDER
            )
        q2 <- q2[
            match(GROUP_ORDER, q2$Group),
            ,
            drop = FALSE
        ]
        q3 <- q3[
            match(GROUP_ORDER, q3$Group),
            ,
            drop = FALSE
        ]
        stopifnot(
            identical(
                as.character(q2$Group),
                GROUP_ORDER
            ),
            identical(
                as.character(q3$Group),
                GROUP_ORDER
            )
        )
        # ----------------------------------------------------
        # 7.9. Collect final antibody-level metrics
        # ----------------------------------------------------
        Results_list[[i]] <- tibble::tibble(
            Filename = ab_file,
            Target = target,
            Isotype =
                antibody_annotation$Isotype[i],
            Isotype_filename = iso_file,
            Group1 = group1,
            Group2 = group2,
            N_Test_group1 =
                Measured_effect$N_group1,
            N_Test_group2 =
                Measured_effect$N_group2,
            N_Isotype_test_group1 =
                Measured_iso_asinh$N_group1,
            N_Isotype_test_group2 =
                Measured_iso_asinh$N_group2,
            Sufficient_raw_cells =
                Sufficient_raw,
            Sufficient_isotype_cells =
                Sufficient_isotype,
            # Measured and predicted raw logicle expression
            Measured_median_group1 =
                Measured_effect$Median_group1,
            Measured_median_group2 =
                Measured_effect$Median_group2,
            Predicted_median_group1 =
                Predicted_effect$Median_group1,
            Predicted_median_group2 =
                Predicted_effect$Median_group2,
            Measured_raw_difference =
                Measured_effect$Difference,
            Predicted_raw_difference =
                Predicted_effect$Difference,
            Raw_difference_error =
                Predicted_effect$Difference -
                Measured_effect$Difference,
            Measured_raw_std =
                Measured_raw_std,
            Predicted_raw_std =
                Predicted_raw_std,
            Standardized_difference_error =
                Predicted_raw_std -
                Measured_raw_std,
            Measured_rank_effect =
                Measured_effect$Rank_effect,
            Predicted_rank_effect =
                Predicted_effect$Rank_effect,
            Raw_concordance =
                Raw_concordance,
            # Measured signal above isotype
            Measured_ab_asinh_difference =
                Measured_ab_asinh$Difference,
            Measured_isotype_asinh_difference =
                Measured_iso_asinh$Difference,
            Adjusted_group1 =
                Adjusted_group1,
            Adjusted_group2 =
                Adjusted_group2,
            Measured_adjusted_difference =
                Measured_adjusted_difference,
            Measured_adjusted_supported =
                Measured_adjusted_supported,
            # Background-corrected predictions
            N_BGC_group1 =
                BGC_effect$N_group1,
            N_BGC_group2 =
                BGC_effect$N_group2,
            BGC_difference =
                BGC_effect$Difference,
            BGC_std =
                BGC_effect$Standardized_difference,
            BGC_rank_effect =
                BGC_effect$Rank_effect,
            BGC_concordance =
                BGC_concordance,
            BGC_alignment_pass =
                BGC_alignment_pass,
            # All original input cells
            Full_input_ab_difference =
                Full_input_ab$Difference,
            Full_input_isotype_difference =
                Full_input_iso$Difference,
            Full_input_adjusted_difference =
                Full_input_adjusted_difference,
            Full_input_supported =
                Full_input_supported,
            # All predicted cells
            Population_raw_difference =
                Population_raw$Difference,
            Population_raw_std =
                Population_raw_std,
            Population_bgc_difference =
                Population_bgc$Difference,
            Population_bgc_std =
                Population_bgc$
                    Standardized_difference,
            Population_bgc_rank_effect =
                Population_bgc$Rank_effect,
            Population_raw_concordance =
                Population_raw_concordance,
            Population_bgc_concordance =
                Population_bgc_concordance,
            # Direction changes after correction
            Measured_direction_change =
                Measured_direction_change,
            Predicted_direction_change =
                Predicted_direction_change,
            # QC2 prediction accuracy
            Spearman_group1 = q2$Spearman[1],
            Spearman_group2 = q2$Spearman[2],
            R2_group1 = q2$R2[1],
            R2_group2 = q2$R2[2],
            Prediction_pass_group1 =
                q2$QC_pass[1],
            Prediction_pass_group2 =
                q2$QC_pass[2],
            Prediction_pass_both =
                all(q2$QC_pass %in% TRUE),
            # QC3 background information
            Raw_isotype_cor_group1 =
                q3$Raw_Spearman[1],
            Raw_isotype_cor_group2 =
                q3$Raw_Spearman[2],
            BGC_isotype_cor_group1 =
                q3$BGC_Spearman[1],
            BGC_isotype_cor_group2 =
                q3$BGC_Spearman[2],
            Staining_status_group1 =
                q3$Staining_status[1],
            Staining_status_group2 =
                q3$Staining_status[2]
        )
        if (verbose && i %% 50L == 0L) {
            message(
                "Evaluated ",
                i,
                "/",
                nrow(antibody_annotation),
                " antibodies"
            )
        }
    }
    # --------------------------------------------------------
    # 8. Combine antibody-level results
    # --------------------------------------------------------
    Group_difference_QC <- dplyr::bind_rows(
        Results_list
    )
    stopifnot(
        nrow(Group_difference_QC) ==
            nrow(antibody_annotation),
        !anyDuplicated(Group_difference_QC$Filename)
    )
    # Assign tissue directions for convenient downstream use.
    Group_difference_QC <- Group_difference_QC %>%
        dplyr::mutate(
            Measured_direction = vapply(
                Measured_raw_std,
                get_direction,
                character(1),
                cutoff = min_effect_raw_sd
            ),
            Predicted_direction = vapply(
                Predicted_raw_std,
                get_direction,
                character(1),
                cutoff = min_effect_raw_sd
            ),
            Measured_adjusted_direction = vapply(
                Measured_adjusted_difference,
                get_direction,
                character(1),
                cutoff = min_effect_asinh
            ),
            Population_bgc_direction = vapply(
                Population_bgc_std,
                get_direction,
                character(1),
                cutoff = min_effect_bgc_sd
            ),
            Raw_direction_reversed =
                Raw_concordance == "Direction reversed",
            BGC_direction_reversed =
                BGC_concordance == "Direction reversed",
            Measured_reversed_after_adjustment =
                Measured_direction_change ==
                    "Direction reversed",
            Predicted_reversed_after_correction =
                Predicted_direction_change ==
                    "Direction reversed",
            Tissue_difference_supported =
                Prediction_pass_both &
                Population_bgc_concordance ==
                    "Concordant"
        )
    # --------------------------------------------------------
    # 9. Summarize concordance categories
    # --------------------------------------------------------
    Concordance_columns <- c(
        "Raw_concordance",
        "BGC_concordance",
        "Population_raw_concordance",
        "Population_bgc_concordance"
    )
    Concordance_long <- Group_difference_QC %>%
        dplyr::select(
            Filename,
            Target,
            dplyr::all_of(Concordance_columns)
        ) %>%
        tidyr::pivot_longer(
            cols = dplyr::all_of(
                Concordance_columns
            ),
            names_to = "Analysis",
            values_to = "Concordance"
        )
    Concordance_summary <- Concordance_long %>%
        dplyr::count(
            Analysis,
            Concordance,
            name = "N_Antibodies"
        ) %>%
        dplyr::group_by(Analysis) %>%
        dplyr::mutate(
            Percentage = 100 *
                N_Antibodies /
                sum(N_Antibodies)
        ) %>%
        dplyr::ungroup()
    Concordance_overview <- Concordance_long %>%
        dplyr::group_by(Analysis) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            N_Assessable = sum(
                !Concordance %in% c(
                    "Insufficient cells",
                    "Not assessable"
                )
            ),
            N_Concordant = sum(
                Concordance == "Concordant"
            ),
            N_Reversed = sum(
                Concordance == "Direction reversed"
            ),
            N_Both_near_zero = sum(
                Concordance == "Both near zero"
            ),
            N_Measured_only = sum(
                Concordance ==
                    "Measured difference only"
            ),
            N_Predicted_only = sum(
                Concordance ==
                    "Predicted difference only"
            ),
            N_Insufficient = sum(
                Concordance ==
                    "Insufficient cells"
            ),
            N_Not_assessable = sum(
                Concordance ==
                    "Not assessable"
            ),
            .groups = "drop"
        ) %>%
        dplyr::mutate(
            Concordance_pct = dplyr::if_else(
                N_Assessable > 0,
                100 * N_Concordant /
                    N_Assessable,
                NA_real_
            ),
            Direction_agreement_pct = dplyr::if_else(
                N_Concordant + N_Reversed > 0,
                100 * N_Concordant /
                    (N_Concordant + N_Reversed),
                NA_real_
            )
        )
    # --------------------------------------------------------
    # 10. Summarize effect-size correlations
    # --------------------------------------------------------
    summarize_effects <- function(
        measured,
        predicted,
        sufficient,
        analysis,
        comparable_scale = FALSE
    ) {
        keep <- sufficient %in% TRUE &
            is.finite(measured) &
            is.finite(predicted)
        x <- measured[keep]
        y <- predicted[keep]
        tibble::tibble(
            Analysis = analysis,
            N_Assessed = length(x),
            Pearson = safe_cor(
                x, y, "pearson"
            ),
            Spearman = safe_cor(
                x, y, "spearman"
            ),
            Median_absolute_error = if (
                comparable_scale && length(x)
            ) {
                median(abs(y - x))
            } else {
                NA_real_
            },
            Median_bias = if (
                comparable_scale && length(x)
            ) {
                median(y - x)
            } else {
                NA_real_
            }
        )
    }
    q <- Group_difference_QC
    Effect_summary <- dplyr::bind_rows(
        summarize_effects(
            q$Measured_raw_std,
            q$Predicted_raw_std,
            q$Sufficient_raw_cells,
            "Held-out raw prediction",
            comparable_scale = TRUE
        ),
        summarize_effects(
            q$Measured_rank_effect,
            q$Predicted_rank_effect,
            q$Sufficient_raw_cells,
            "Held-out rank effect",
            comparable_scale = TRUE
        ),
        summarize_effects(
            q$Measured_adjusted_difference,
            q$BGC_std,
            q$Measured_adjusted_supported &
                q$BGC_alignment_pass &
                !q$BGC_concordance %in% c(
                    "Insufficient cells",
                    "Not assessable"
                ),
            "Held-out background corrected"
        ),
        summarize_effects(
            q$Measured_raw_std,
            q$Population_raw_std,
            q$Sufficient_raw_cells,
            "Population raw prediction",
            comparable_scale = TRUE
        ),
        summarize_effects(
            q$Full_input_adjusted_difference,
            q$Population_bgc_std,
            q$Full_input_supported &
                q$BGC_alignment_pass,
            "Population background corrected"
        )
    )
    # --------------------------------------------------------
    # 11. Summarize direction changes after correction
    # --------------------------------------------------------
    Correction_direction_summary <-
        Group_difference_QC %>%
        dplyr::select(
            Filename,
            Target,
            Measured_direction_change,
            Predicted_direction_change
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Measured_direction_change,
                Predicted_direction_change
            ),
            names_to = "Analysis",
            values_to = "Direction_change"
        ) %>%
        dplyr::count(
            Analysis,
            Direction_change,
            name = "N_Antibodies"
        )
    # --------------------------------------------------------
    # 12. Define plot colours
    # --------------------------------------------------------
    CONCORDANCE_COLORS <- c(
        "Concordant" =
            "#69A9A4",
        "Direction reversed" =
            "#D87A91",
        "Both near zero" =
            "#D5D8DB",
        "Measured difference only" =
            "#8C96C6",
        "Predicted difference only" =
            "#D5A54E",
        "Insufficient cells" =
            "#BDBDBD",
        "Not assessable" =
            "#777777"
    )
    comparison_label <- paste0(
        group2, " - ", group1
    )
    # --------------------------------------------------------
    # 13. Internal concordance plotting function
    # --------------------------------------------------------
    plot_concordance <- function(
        data,
        x_col,
        y_col,
        status_col,
        x_label,
        y_label,
        title,
        x_cutoff,
        y_cutoff,
        comparable_scale = FALSE
    ) {
        plot_data <- data %>%
            dplyr::filter(
                !.data[[status_col]] %in% c(
                    "Insufficient cells",
                    "Not assessable"
                ),
                is.finite(.data[[x_col]]),
                is.finite(.data[[y_col]])
            )
        plot_data$X <- plot_data[[x_col]]
        plot_data$Y <- plot_data[[y_col]]
        plot_data$Status <-
            plot_data[[status_col]]
        p <- ggplot2::ggplot(
            plot_data,
            ggplot2::aes(
                x = X,
                y = Y,
                colour = Status
            )
        ) +
            ggplot2::geom_vline(
                xintercept = 0,
                colour = "#777777",
                linewidth = 0.4
            ) +
            ggplot2::geom_hline(
                yintercept = 0,
                colour = "#777777",
                linewidth = 0.4
            ) +
            ggplot2::geom_vline(
                xintercept = c(
                    -x_cutoff,
                    x_cutoff
                ),
                linetype = "dotted",
                colour = "#BDBDBD"
            ) +
            ggplot2::geom_hline(
                yintercept = c(
                    -y_cutoff,
                    y_cutoff
                ),
                linetype = "dotted",
                colour = "#BDBDBD"
            ) +
            ggplot2::geom_point(
                size = 2.4,
                alpha = 0.8
            ) +
            ggplot2::scale_colour_manual(
                values = CONCORDANCE_COLORS
            ) +
            ggplot2::labs(
                x = x_label,
                y = y_label,
                title = title,
                subtitle = paste0(
                    comparison_label,
                    "; n = ",
                    nrow(plot_data),
                    " antibodies"
                )
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "bottom"
            )
        # The identity line is appropriate only when
        # measured and predicted effects use the same scale.
        if (comparable_scale) {
            p <- p +
                ggplot2::geom_abline(
                    slope = 1,
                    intercept = 0,
                    colour = "#999999",
                    linetype = "dashed"
                ) +
                ggplot2::coord_equal()
        }
        p
    }
    # --------------------------------------------------------
    # 14. Plot 1: raw tissue difference concordance
    # --------------------------------------------------------
    p_raw_concordance <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Measured_raw_std",
        y_col = "Predicted_raw_std",
        status_col = "Raw_concordance",
        x_label =
            "Measured difference / measured SD",
        y_label =
            "Predicted difference / measured SD",
        title =
            "Held-out tissue difference concordance",
        x_cutoff = min_effect_raw_sd,
        y_cutoff = min_effect_raw_sd,
        comparable_scale = TRUE
    )
    # --------------------------------------------------------
    # 15. Plot 2: background-adjusted tissue concordance
    # --------------------------------------------------------
    p_bgc_concordance <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Measured_adjusted_difference",
        y_col = "BGC_std",
        status_col = "BGC_concordance",
        x_label =
            "Measured isotype-adjusted difference (asinh)",
        y_label =
            "Corrected difference / corrected SD",
        title =
            "Held-out background-adjusted concordance",
        x_cutoff = min_effect_asinh,
        y_cutoff = min_effect_bgc_sd,
        comparable_scale = FALSE
    )
    # --------------------------------------------------------
    # 16. Plot 3: population-level raw concordance
    # --------------------------------------------------------
    p_population_raw <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Measured_raw_std",
        y_col = "Population_raw_std",
        status_col = "Population_raw_concordance",
        x_label =
            "Held-out measured difference / measured SD",
        y_label =
            "Population predicted difference / measured SD",
        title =
            "Population-level raw concordance",
        x_cutoff = min_effect_raw_sd,
        y_cutoff = min_effect_raw_sd,
        comparable_scale = TRUE
    )
    # --------------------------------------------------------
    # 17. Plot 4: population background-corrected concordance
    # --------------------------------------------------------
    p_population_bgc <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Full_input_adjusted_difference",
        y_col = "Population_bgc_std",
        status_col = "Population_bgc_concordance",
        x_label =
            "Measured adjusted difference (asinh)",
        y_label =
            "Population corrected difference / corrected SD",
        title =
            "Population-level corrected concordance",
        x_cutoff = min_effect_asinh,
        y_cutoff = min_effect_bgc_sd,
        comparable_scale = FALSE
    )
    # --------------------------------------------------------
    # 18. Plot 5: measured differences before and after
    #     descriptive isotype adjustment
    # --------------------------------------------------------
    p_measured_adjustment <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Measured_ab_asinh_difference",
        y_col = "Measured_adjusted_difference",
        status_col = "Measured_direction_change",
        x_label =
            "Measured antibody difference (asinh)",
        y_label =
            "Isotype-adjusted difference (asinh)",
        title =
            "Measured tissue differences after adjustment",
        x_cutoff = min_effect_asinh,
        y_cutoff = min_effect_asinh,
        comparable_scale = TRUE
    )
    # --------------------------------------------------------
    # 19. Plot 6: predicted differences before and after
    #     official background correction
    # --------------------------------------------------------
    p_predicted_adjustment <- plot_concordance(
        data = Group_difference_QC,
        x_col = "Population_raw_std",
        y_col = "Population_bgc_std",
        status_col = "Predicted_direction_change",
        x_label =
            "Uncorrected population difference / measured SD",
        y_label =
            "Corrected population difference / corrected SD",
        title =
            "Predicted differences after background correction",
        x_cutoff = min_effect_raw_sd,
        y_cutoff = min_effect_bgc_sd,
        comparable_scale = FALSE
    )
    # --------------------------------------------------------
    # 20. Plot 7: concordance outcome summary
    # --------------------------------------------------------
    ANALYSIS_LABELS <- c(
        Raw_concordance =
            "Held-out raw",
        BGC_concordance =
            "Held-out corrected",
        Population_raw_concordance =
            "Population raw",
        Population_bgc_concordance =
            "Population corrected"
    )
    Concordance_plot_data <- Concordance_summary %>%
        dplyr::mutate(
            Analysis = factor(
                unname(
                    ANALYSIS_LABELS[Analysis]
                ),
                levels = unname(
                    ANALYSIS_LABELS
                )
            ),
            Concordance = factor(
                Concordance,
                levels = rev(
                    names(CONCORDANCE_COLORS)
                )
            )
        )
    p_concordance_summary <- ggplot2::ggplot(
        Concordance_plot_data,
        ggplot2::aes(
            x = Analysis,
            y = N_Antibodies,
            fill = Concordance
        )
    ) +
        ggplot2::geom_col(
            width = 0.7
        ) +
        ggplot2::geom_text(
            ggplot2::aes(
                label = dplyr::if_else(
                    N_Antibodies >= 5,
                    as.character(N_Antibodies),
                    ""
                )
            ),
            position = ggplot2::position_stack(
                vjust = 0.5
            ),
            size = 3.5
        ) +
        ggplot2::scale_fill_manual(
            values = CONCORDANCE_COLORS
        ) +
        ggplot2::scale_y_continuous(
            expand = ggplot2::expansion(
                mult = c(0, 0.05)
            )
        ) +
        ggplot2::labs(
            x = NULL,
            y = "Number of antibodies",
            title = "Tissue difference concordance"
        ) +
        theme_cell() +
        ggplot2::theme(
            axis.text.x = ggplot2::element_text(
                angle = 25,
                hjust = 1
            ),
            legend.position = "bottom"
        )
    # --------------------------------------------------------
    # 21. Plot 8: rank-effect preservation
    # --------------------------------------------------------
    Rank_plot_data <- Group_difference_QC %>%
        dplyr::filter(
            Sufficient_raw_cells,
            is.finite(Measured_rank_effect),
            is.finite(Predicted_rank_effect)
        )
    p_rank_effect <- ggplot2::ggplot(
        Rank_plot_data,
        ggplot2::aes(
            x = Measured_rank_effect,
            y = Predicted_rank_effect,
            colour = Prediction_pass_both
        )
    ) +
        ggplot2::geom_abline(
            slope = 1,
            intercept = 0,
            colour = "#999999",
            linetype = "dashed"
        ) +
        ggplot2::geom_vline(
            xintercept = 0,
            linetype = "dotted"
        ) +
        ggplot2::geom_hline(
            yintercept = 0,
            linetype = "dotted"
        ) +
        ggplot2::geom_point(
            size = 2.4,
            alpha = 0.8
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                "TRUE" = "#69A9A4",
                "FALSE" = "#D5D8DB"
            ),
            labels = c(
                "TRUE" = "QC2 passed both",
                "FALSE" = "Other"
            )
        ) +
        ggplot2::coord_equal(
            xlim = c(-1, 1),
            ylim = c(-1, 1)
        ) +
        ggplot2::labs(
            x = "Measured rank effect",
            y = "Predicted rank effect",
            title = "Preservation of tissue rank effects"
        ) +
        theme_cell()
    # --------------------------------------------------------
    # 22. Print final summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n========================================\n")
        cat("QC4. Tissue difference concordance\n")
        cat("========================================\n\n")
        cat(
            "Comparison:",
            comparison_label,
            "\n"
        )
        cat(
            "Exploratory antibodies:",
            nrow(Group_difference_QC),
            "\n\n"
        )
        cat("Concordance overview:\n")
        print(
            as.data.frame(
                Concordance_overview
            ),
            row.names = FALSE
        )
        cat("\nEffect-size correlations:\n")
        print(
            as.data.frame(Effect_summary),
            row.names = FALSE
        )
        cat("\nDirection changes after correction:\n")
        print(
            Correction_direction_summary,
            n = Inf
        )
        cat(
            "\nQC2-supported antibodies with concordant ",
            "population corrected differences: ",
            sum(
                Group_difference_QC$
                    Tissue_difference_supported,
                na.rm = TRUE
            ),
            "\n",
            sep = ""
        )
        cat("\n========================================\n")
    }
    # --------------------------------------------------------
    # 23. Return QC4 outputs
    # --------------------------------------------------------
    return(list(
        Group_difference_QC =
            Group_difference_QC,
        Concordance_summary =
            Concordance_summary,
        Concordance_overview =
            Concordance_overview,
        Effect_summary =
            Effect_summary,
        Correction_direction_summary =
            Correction_direction_summary,
        Raw_concordant =
            Group_difference_QC %>%
                dplyr::filter(
                    Raw_concordance ==
                        "Concordant"
                ),
        Raw_reversed =
            Group_difference_QC %>%
                dplyr::filter(
                    Raw_direction_reversed
                ),
        BGC_concordant =
            Group_difference_QC %>%
                dplyr::filter(
                    BGC_concordance ==
                        "Concordant"
                ),
        BGC_reversed =
            Group_difference_QC %>%
                dplyr::filter(
                    BGC_direction_reversed
                ),
        Measured_reversed_after_adjustment =
            Group_difference_QC %>%
                dplyr::filter(
                    Measured_reversed_after_adjustment
                ),
        Predicted_reversed_after_correction =
            Group_difference_QC %>%
                dplyr::filter(
                    Predicted_reversed_after_correction
                ),
        Supported_tissue_differences =
            Group_difference_QC %>%
                dplyr::filter(
                    Tissue_difference_supported
                ),
        plots = list(
            Raw_concordance =
                p_raw_concordance,
            BGC_concordance =
                p_bgc_concordance,
            Population_raw =
                p_population_raw,
            Population_bgc =
                p_population_bgc,
            Measured_adjustment =
                p_measured_adjustment,
            Predicted_adjustment =
                p_predicted_adjustment,
            Concordance_summary =
                p_concordance_summary,
            Rank_effect =
                p_rank_effect
        ),
        Settings = list(
            group1 = group1,
            group2 = group2,
            exploratory_channel =
                exploratory_channel,
            cofactor = cofactor,
            min_test_cells =
                min_test_cells,
            min_isotype_cells =
                min_isotype_cells,
            min_effect_raw_sd =
                min_effect_raw_sd,
            min_effect_asinh =
                min_effect_asinh,
            min_effect_bgc_sd =
                min_effect_bgc_sd,
            BGC_eventkey_checked =
                bgc_eventkey_checked,
            colours = colours
        )
    ))
}


# ============================================================
# Plot preliminary tissue-associated protein signatures
# ============================================================

#' Plot preliminary tissue-associated protein signatures
#'
#' @description Requires dplyr and ggplot2; uses theme_cell(). Ranks finite standardized
#'   population-corrected differences among supported candidates. Positive effects are labeled
#'   group2-enriched; nonpositive effects are labeled group1-enriched. Displays signed effects
#'   ordered from negative to positive, with italic target labels and inherited group colors. No
#'   files are written and the QC result is unchanged.
#' @param Group_difference_QC List returned by qc_group_difference(), including
#'   Supported_tissue_differences and Settings$group1, group2 and colours.
#' @param top_n Positive integer scalar; default 15. Maximum targets retained per enriched group
#'   by absolute Population_bgc_std; ties do not increase the count.
#' @return A ggplot object showing up to top_n candidate targets per enriched group. If no
#'   finite supported candidates are available, prints a message and returns NULL.
#' @examples
#' \dontrun{
#' p <- plot_tissue_signature_candidates(Group_difference_QC, top_n = 15L)
#' if (!is.null(p)) print(p)
#' }
plot_tissue_signature_candidates <- function(Group_difference_QC, top_n = 15L) {
    stopifnot(is.numeric(top_n), length(top_n) == 1L, is.finite(top_n),
              top_n >= 1, top_n == floor(top_n))
    # Local dependencies support loading the entire pipeline with one source().
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    q <- Group_difference_QC$Supported_tissue_differences
    group1 <- Group_difference_QC$Settings$group1
    group2 <- Group_difference_QC$Settings$group2
    colours <- Group_difference_QC$Settings$colours
    plot_data <- q %>%
        dplyr::filter(is.finite(Population_bgc_std)) %>%
        dplyr::mutate(Enriched_group = dplyr::if_else(Population_bgc_std > 0, group2, group1)) %>%
        dplyr::group_by(Enriched_group) %>%
        dplyr::slice_max(order_by = abs(Population_bgc_std), n = top_n, with_ties = FALSE) %>%
        dplyr::ungroup() %>% dplyr::arrange(Population_bgc_std) %>%
        dplyr::mutate(Target = factor(Target, levels = unique(Target)))
    if (!nrow(plot_data)) {
        message("No antibodies satisfy the current criteria.")
        return(NULL)
    }
    ggplot2::ggplot(plot_data, ggplot2::aes(x = Population_bgc_std, y = Target, fill = Enriched_group)) +
        ggplot2::geom_vline(xintercept = 0, colour = "#777777", linewidth = 0.5) +
        ggplot2::geom_col(width = 0.75) + ggplot2::scale_fill_manual(values = colours) +
        ggplot2::labs(x = paste0("Standardized corrected difference (", group2, " - ", group1, ")"),
            y = NULL, title = "Candidate tissue-associated proteins",
            subtitle = "QC2-supported and measured-direction concordant") +
        theme_cell() + ggplot2::theme(axis.text.y = ggplot2::element_text(face = "italic"), legend.position = "top")
}

# ============================================================
# Post-InfinityFlow QC5: backbone robustness
# ============================================================

#' Post-InfinityFlow QC5: backbone robustness
#'
#' @description Requires dplyr, tidyr, tibble and ggplot2. Matches full/screened predictions by
#'   event identity rather than row number and compares only common cells held out from both
#'   models. Original input event sets must match; different training splits are reported with a
#'   warning, since differences then include split effects. Reconstructs each run correction
#'   from its own raw antibody/isotype predictions and stops on mismatched or unestimable
#'   corrections. Raw accuracy uses paired common own-well cells; corrected stability uses all
#'   common predicted cells with joint finite expression. Tissue effects use group2-minus-group1
#'   median differences divided by sample SD of concatenated group values, not a within-group
#'   pooled SD. All summaries include all common groups where applicable; group-specific
#'   classification uses the two selected contrast groups. Feature sets are descriptive
#'   robustness screens, not significance tests or proof that changed backbone channels caused
#'   an effect. Does not fit/rerun InfinityFlow, choose screened channels, or modify/write
#'   inputs.
#' @details Common predictions must be present and marked Testing in both input
#'   metadata tables. Screened event-column settings must agree with the full run.
#'   Staining evidence must include both contrast groups; missing groups are
#'   unassessable and duplicate antibody/group support rows are rejected. At least
#'   one antibody target is required. Empty supported plot inputs return NULL.
#' @param Cell_recovery_QC Full-backbone run result from qc_cell_recovery(), with
#'   Input_metadata, Predicted_metadata and group/event/color Settings.
#' @param Cell_recovery_QC_screened Recovery-QC result for an independently fitted
#'   screened-backbone run. It must describe the same original input event set; prediction
#'   subsets and row order may differ. Common predicted cells must be held out in both runs.
#' @param Pred_raw Full-run uncorrected prediction matrix in its recovery prediction order. Must
#'   contain unchanged event identifiers, the measured exploratory column and all annotated
#'   filename prediction columns.
#' @param Pred_bgc Full-run corrected matrix in the same row order, containing every antibody
#'   filename column. If event identifiers are present, their order is checked; correction
#'   values are also validated against a freshly fitted full-run antibody/isotype regression.
#' @param Pred_raw_screened Screened-run uncorrected prediction matrix in its own recovery
#'   prediction order, with event identifiers, measured exploratory column and all annotation
#'   filename columns.
#' @param Pred_bgc_screened Screened-run corrected matrix matching Pred_raw_screened rows and
#'   antibody columns. Its optional event identities and correction formula are validated
#'   independently on that run.
#' @param Infinity_annotation Common data.frame with unique filenames as row names, unique
#'   nonmissing Infinity_target IDs and Infinity_isotype references among retained targets.
#'   Antibody and matched-control definitions must agree across runs.
#' @param Background_correction_QC Full-model qc_background_correction() result. Background_QC
#'   supplies per-group measured staining evidence for the conservative feature flags.
#' @param Group_difference_QC Full-model qc_group_difference() result using exactly group1 and
#'   group2. Supplies full-input measured isotype-adjusted reference differences and support
#'   flags for every antibody.
#' @param exploratory_channel Character scalar; default "PE-A". Measured exploratory column
#'   retained in both raw prediction matrices. Values on common cells must agree within
#'   validation_tolerance.
#' @param group1 Character scalar; default "SI". First contrast group, present in both
#'   prediction metadata objects and colors.
#' @param group2 Character scalar; default "Colon". Second contrast group, distinct from group1.
#'   Tissue differences are group2 minus group1.
#' @param min_test_cells Integer scalar at least 3; default 20. Minimum paired finite own-well
#'   held-out cells per group for raw prediction support.
#' @param min_common_cells Integer scalar at least 3; default 100. Minimum jointly finite common
#'   predicted cells for within-group corrected-expression stability and per-group tissue-effect
#'   support.
#' @param spearman_cutoff Finite numeric scalar from -1 to 1; default 0.3. Minimum own-well Spearman correlation for
#'   model prediction pass; equality passes.
#' @param r2_cutoff Numeric scalar; default 0. Predictive R2 must exceed this value for model
#'   prediction pass. R2 is 1 - SSE/SST and may be negative.
#' @param bgc_stability_cutoff Finite numeric scalar from -1 to 1; default 0.5. Minimum full-versus-screened
#'   corrected-expression Spearman correlation on common cells for BGC_stable.
#' @param residual_cor_cutoff Finite numeric scalar from 0 to 1; default 0.3. Absolute corrected-expression/isotype
#'   correlation at or above this threshold is residual association; conservative features
#'   require finite values strictly below it in both models/groups.
#' @param min_effect_bgc_sd Nonnegative numeric scalar; default 0.1. Near-zero cutoff for each
#'   model corrected median contrast standardized by its own combined-group sample SD.
#' @param min_effect_asinh Nonnegative numeric scalar; default 0.1. Near-zero cutoff for the
#'   measured full-input isotype-adjusted arcsinh contrast.
#' @param validation_tolerance Positive numeric scalar; default 1e-6. Tolerance for common-cell
#'   measured-expression agreement and for correction reconstruction: absolute error <=
#'   tolerance * max(1, abs(expected)). Nonconstant finite isotype predictions and a valid
#'   correction fit are required for every antibody in each model.
#' @param colours NULL (default) inherits full-run recovery colors; otherwise a named vector
#'   containing both contrast groups. Model colors are separately fixed as Full and Screened.
#' @param verbose Logical scalar; default TRUE. Print overlap, prediction/stability,
#'   tissue-effect, robustness and feature-set summaries.
#' @return A named list containing:
#' \describe{
#' \item{Cell_overlap_summary}{One-row input/training/predicted counts, common
#'   counts/percentages, identical-training-split and identical-prediction-set flags.}
#' \item{Group_overlap_summary}{Full, screened and common predicted counts and overlap
#'   percentages for each contrast group.}
#' \item{Common_metadata}{Full-run predicted metadata restricted to common event IDs, with
#'   Full_prediction_row and Screened_prediction_row mapping each model matrix. Group and
#'   original merged-well assignments must agree.}
#' \item{Correction_validation}{Per-model/antibody maximum reconstruction error and
#'   Validation_pass. Any failed or unestimable correction stops execution.}
#' \item{Prediction_comparison}{Per-target/model pooled (All) and contrast-group own-well
#'   metrics: paired finite N_Test, Pearson, Spearman, predictive R2, RMSE and QC_pass. Both
#'   models use the same jointly finite measured/raw prediction pairs.}
#' \item{Prediction_comparison_wide}{Full/Screened model metrics side by side, with Spearman and
#'   R2 changes (Screened minus Full).}
#' \item{Prediction_summary}{Model/type/group support counts, accuracy medians and pass
#'   percentages.}
#' \item{Stability_QC}{Per-antibody pooled/group common-cell support, raw/corrected/control
#'   model correlations, raw/corrected isotype associations and stability/residual flags, using
#'   cells finite across all six expression vectors.}
#' \item{Stability_summary}{By-group correlation medians and assessable/stable/residual target
#'   counts.}
#' \item{Tissue_effect_QC}{Per-antibody group2-minus-group1 corrected deltas, model-specific
#'   standardized and rank effects, measured reference, cell support, direction status and
#'   measured-concordance flags.}
#' \item{Tissue_effect_summary}{Antibody counts by full-versus-screened tissue
#'   Direction_status.}
#' \item{Effect_correlations}{Across-antibody Spearman correlations for corrected/rank model
#'   effects and measured-versus-model corrected effects; undefined or low-target-support
#'   correlations are NA.}
#' \item{Isotype_robustness}{Control-class associated-antibody counts, median minimum stability
#'   and robust/conservative/tissue-candidate counts.}
#' \item{Target_QC}{Integrated tissue, raw-prediction, stability and staining support with
#'   Robustness_class, Conservative_feature and Robust_tissue_candidate.}
#' \item{Robustness_summary}{Counts by robustness class: Robust across models, Screened model
#'   supported, Full model dependent, Corrected expression unstable, Insufficient validation or
#'   Limited prediction support.}
#' \item{Feature_sets}{Named character vectors All, Full_supported, Screened_supported, Robust,
#'   Conservative and Robust_tissue_candidates. Conservative additionally requires low residual
#'   association in both models/groups and assessable above-control staining in at least one
#'   group; robust tissue candidates also require matching non-negligible measured/model tissue
#'   directions.}
#' \item{Feature_set_summary}{Number of antibody targets in each feature set.}
#' \item{plots}{Named ggplot list: Prediction_accuracy, Background, Cell_stability,
#'   Tissue_effect, Measured_concordance, Isotype_robustness and Robustness_summary.
#'   Plots requiring supported data are NULL when no eligible rows remain.}
#' \item{Settings}{Contrast groups, support/prediction/stability/residual/effect thresholds,
#'   group colors and fixed Full/Screened model colors.}
#' }
#' @examples
#' \dontrun{
#' Backbone_robustness_QC <- qc_backbone_robustness(Cell_recovery_QC, Cell_recovery_QC_screened, Pred_raw, Pred_bgc, Pred_raw_screened, Pred_bgc_screened, Selection_QC$Infinity_annotation, Background_correction_QC, Group_difference_QC, group1 = "SI", group2 = "Colon")
#' Backbone_robustness_QC$Cell_overlap_summary
#' Backbone_robustness_QC$Target_QC
#' Backbone_robustness_QC$Feature_sets$Conservative
#' }
qc_backbone_robustness <- function(
    Cell_recovery_QC,
    Cell_recovery_QC_screened,
    Pred_raw,
    Pred_bgc,
    Pred_raw_screened,
    Pred_bgc_screened,
    Infinity_annotation,
    Background_correction_QC,
    Group_difference_QC,
    exploratory_channel = "PE-A",
    group1 = "SI",
    group2 = "Colon",
    min_test_cells = 20L,
    min_common_cells = 100L,
    spearman_cutoff = 0.3,
    r2_cutoff = 0,
    bgc_stability_cutoff = 0.5,
    residual_cor_cutoff = 0.3,
    min_effect_bgc_sd = 0.1,
    min_effect_asinh = 0.1,
    validation_tolerance = 1e-6,
    colours = NULL,
    verbose = TRUE
) {
    # Resolve dependencies locally for the single-file source workflow.
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("The dplyr package is required.")
    if (!requireNamespace("tidyr", quietly = TRUE)) stop("The tidyr package is required.")
    if (!requireNamespace("tibble", quietly = TRUE)) stop("The tibble package is required.")
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    `%>%` <- dplyr::`%>%`

    # Reject invalid scalar settings before comparing model populations.
    finite_scalar <- function(x) is.numeric(x) && length(x) == 1L && is.finite(x)
    valid_count <- function(x) finite_scalar(x) && x >= 3 && x == floor(x)
    stopifnot(valid_count(min_test_cells), valid_count(min_common_cells))
    for (value in list(spearman_cutoff, r2_cutoff, bgc_stability_cutoff,
                       residual_cor_cutoff, min_effect_bgc_sd, min_effect_asinh,
                       validation_tolerance)) stopifnot(finite_scalar(value))
    stopifnot(spearman_cutoff >= -1, spearman_cutoff <= 1,
              bgc_stability_cutoff >= -1, bgc_stability_cutoff <= 1,
              residual_cor_cutoff >= 0, residual_cor_cutoff <= 1,
              min_effect_bgc_sd >= 0, min_effect_asinh >= 0,
              validation_tolerance > 0,
              is.character(group1), length(group1) == 1L, !is.na(group1), nzchar(group1),
              is.character(group2), length(group2) == 1L, !is.na(group2), nzchar(group2))
    # --------------------------------------------------------
    # 1. Retrieve cell metadata
    # --------------------------------------------------------
    meta_full <-
        Cell_recovery_QC$Predicted_metadata
    meta_screened <-
        Cell_recovery_QC_screened$Predicted_metadata
    input_full <-
        Cell_recovery_QC$Input_metadata
    input_screened <-
        Cell_recovery_QC_screened$Input_metadata
    event_col <-
        Cell_recovery_QC$Settings$event_col
    stopifnot(identical(Cell_recovery_QC_screened$Settings$event_col, event_col),
              all(c(event_col, "Training", "Testing") %in% colnames(input_full)),
              all(c(event_col, "Training", "Testing") %in% colnames(input_screened)))
    GROUP_ORDER <- c(group1, group2)
    MODEL_ORDER <- c("Full", "Screened")
    MODEL_COLORS <- c(
        Full = "#8C96C6",
        Screened = "#69A9A4"
    )
    if (is.null(colours)) {
        colours <- Cell_recovery_QC$Settings$colours
    }
    stopifnot(
        group1 != group2,
        all(GROUP_ORDER %in% meta_full$Group),
        all(GROUP_ORDER %in% meta_screened$Group),
        all(GROUP_ORDER %in% names(colours)),
        min_test_cells >= 3L,
        min_common_cells >= 3L
    )
    # --------------------------------------------------------
    # 2. Prepare antibody annotation
    # --------------------------------------------------------
    annotation <- tibble::tibble(
        Filename = rownames(Infinity_annotation),
        Target = as.character(
            Infinity_annotation$Infinity_target
        ),
        Isotype = as.character(
            Infinity_annotation$Infinity_isotype
        )
    ) %>%
        dplyr::mutate(
            Type = dplyr::if_else(
                Target == Isotype,
                "Isotype",
                "Antibody"
            ),
            Isotype_filename = Filename[
                match(Isotype, Target)
            ]
        )
    stopifnot(
        !anyNA(annotation),
        !anyDuplicated(annotation$Filename),
        !anyDuplicated(annotation$Target),
        all(annotation$Isotype %in% annotation$Target)
    )
    antibodies <- annotation %>%
        dplyr::filter(Type == "Antibody")
    if (!nrow(antibodies)) stop("Infinity_annotation must contain at least one antibody target.")
    # --------------------------------------------------------
    # 3. Validate matrix dimensions and cell identity
    # --------------------------------------------------------
    stopifnot(
        all(
            annotation$Filename %in% colnames(Pred_raw)
        ),
        all(
            annotation$Filename %in% colnames(Pred_raw_screened)
        ),
        all(
            antibodies$Filename %in% colnames(Pred_bgc)
        ),
        all(
            antibodies$Filename %in% colnames(Pred_bgc_screened)
        ),
        all(
            c(event_col, exploratory_channel) %in%
                colnames(Pred_raw)
        ),
        all(
            c(event_col, exploratory_channel) %in%
                colnames(Pred_raw_screened)
        ),
        nrow(Pred_raw) == nrow(meta_full),
        nrow(Pred_raw_screened) == nrow(meta_screened),
        nrow(Pred_bgc) == nrow(meta_full),
        nrow(Pred_bgc_screened) == nrow(meta_screened),
        !anyDuplicated(meta_full[[event_col]]),
        !anyDuplicated(meta_screened[[event_col]]),
        identical(
            as.numeric(Pred_raw[, event_col]),
            as.numeric(meta_full[[event_col]])
        ),
        identical(
            as.numeric(Pred_raw_screened[, event_col]),
            as.numeric(meta_screened[[event_col]])
        ),
        all(meta_full$Testing),
        all(meta_screened$Testing),
        !any(meta_full$Training),
        !any(meta_screened$Training)
    )
    # --------------------------------------------------------
    # 4. Compare training and prediction populations
    # --------------------------------------------------------
    stopifnot(
        !anyDuplicated(input_full[[event_col]]),
        !anyDuplicated(input_screened[[event_col]]),
        setequal(
            input_full[[event_col]],
            input_screened[[event_col]]
        )
    )
    input_match <- match(
        input_full[[event_col]],
        input_screened[[event_col]]
    )
    same_training_split <- all(
        input_full$Training ==
        input_screened$Training[input_match]
    )
    train_full_ids <- input_full[[event_col]][
        input_full$Training
    ]
    train_screened_ids <- input_screened[[event_col]][
        input_screened$Training
    ]
    common_ids <- intersect(
        meta_full[[event_col]],
        meta_screened[[event_col]]
    )
    stopifnot(
        length(common_ids) > 0L,
        !any(common_ids %in% train_full_ids),
        !any(common_ids %in% train_screened_ids)
    )
    stopifnot(
        all(common_ids %in% input_full[[event_col]]),
        all(common_ids %in% input_screened[[event_col]]),
        all(input_full$Testing[match(common_ids, input_full[[event_col]])] %in% TRUE),
        all(input_screened$Testing[match(common_ids, input_screened[[event_col]])] %in% TRUE)
    )
    full_idx <- match(
        common_ids,
        meta_full[[event_col]]
    )
    screened_idx <- match(
        common_ids,
        meta_screened[[event_col]]
    )
    Common_metadata <- meta_full[
        full_idx,
        ,
        drop = FALSE
    ]
    Common_metadata$Full_prediction_row <-
        full_idx
    Common_metadata$Screened_prediction_row <-
        screened_idx
    stopifnot(
        all(
            Common_metadata[[event_col]] ==
                meta_screened[[event_col]][screened_idx]
        ),
        all(
            as.character(Common_metadata$Group) ==
            as.character(
                meta_screened$Group[screened_idx]
            )
        ),
        all(
            Common_metadata$Merged_filename ==
                meta_screened$Merged_filename[screened_idx]
        )
    )
    # Confirm that measured PE expression uses the same scale.
    measured_full <- as.numeric(
        Pred_raw[full_idx, exploratory_channel]
    )
    measured_screened <- as.numeric(
        Pred_raw_screened[
            screened_idx,
            exploratory_channel
        ]
    )
    stopifnot(
        isTRUE(all.equal(
            measured_full,
            measured_screened,
            tolerance = validation_tolerance,
            check.attributes = FALSE
        ))
    )
    Cell_overlap_summary <- tibble::tibble(
        N_Input = nrow(input_full),
        N_Training_full = length(train_full_ids),
        N_Training_screened = length(train_screened_ids),
        N_Common_training = length(
            intersect(
                train_full_ids,
                train_screened_ids
            )
        ),
        Identical_training_split =
            same_training_split,
        N_Predicted_full = nrow(meta_full),
        N_Predicted_screened = nrow(meta_screened),
        N_Common_predicted = length(common_ids),
        Common_pct_full =
            100 * length(common_ids) /
            nrow(meta_full),
        Common_pct_screened =
            100 * length(common_ids) /
            nrow(meta_screened),
        Identical_prediction_cells =
            setequal(
                meta_full[[event_col]],
                meta_screened[[event_col]]
            )
    )
    if (!same_training_split) {
        warning(
            "Training populations differ between models. ",
            "QC5 uses cells held out from both models, ",
            "but the comparison includes training-split effects."
        )
    }
    # --------------------------------------------------------
    # 5. Summarize matched cells by experimental group
    # --------------------------------------------------------
    Group_overlap_summary <- dplyr::bind_rows(
        lapply(
            GROUP_ORDER,
            function(g) {
                n_full <- sum(meta_full$Group == g)
                n_screened <- sum(
                    meta_screened$Group == g
                )
                n_common <- sum(
                    Common_metadata$Group == g
                )
                tibble::tibble(
                    Group = g,
                    N_Full = n_full,
                    N_Screened = n_screened,
                    N_Common = n_common,
                    Common_pct_full =
                        100 * n_common / n_full,
                    Common_pct_screened =
                        100 * n_common / n_screened
                )
            }
        )
    )
    # --------------------------------------------------------
    # 6. Internal statistical functions
    # --------------------------------------------------------
    safe_cor <- function(
        x,
        y,
        method = "spearman"
    ) {
        keep <- is.finite(x) & is.finite(y)
        x <- x[keep]
        y <- y[keep]
        if (
            length(x) < 3L ||
            !isTRUE(stats::sd(x) > 0) ||
            !isTRUE(stats::sd(y) > 0)
        ) {
            return(NA_real_)
        }
        stats::cor(
            x,
            y,
            method = method
        )
    }
    safe_median <- function(x) {
        x <- x[is.finite(x)]
        if (length(x)) {
            median(x)
        } else {
            NA_real_
        }
    }
    calculate_metrics <- function(
        measured,
        predicted
    ) {
        keep <- is.finite(measured) &
            is.finite(predicted)
        measured <- measured[keep]
        predicted <- predicted[keep]
        n <- length(measured)
        Pearson <- safe_cor(
            measured,
            predicted,
            method = "pearson"
        )
        Spearman <- safe_cor(
            measured,
            predicted
        )
        R2 <- if (
            n >= 3L &&
            isTRUE(stats::sd(measured) > 0)
        ) {
            1 -
                sum((measured - predicted)^2) /
                sum((measured - mean(measured))^2)
        } else {
            NA_real_
        }
        RMSE <- if (n > 0L) {
            sqrt(
                mean((measured - predicted)^2)
            )
        } else {
            NA_real_
        }
        QC_pass <-
            n >= min_test_cells &&
            is.finite(Spearman) &&
            is.finite(R2) &&
            Spearman >= spearman_cutoff &&
            R2 > r2_cutoff
        tibble::tibble(
            N_Test = n,
            Pearson = Pearson,
            Spearman = Spearman,
            R2 = R2,
            RMSE = RMSE,
            QC_pass = QC_pass
        )
    }
    get_direction <- function(
        delta,
        cutoff
    ) {
        if (!is.finite(delta)) {
            return(NA_character_)
        }
        if (abs(delta) <= cutoff) {
            return("Near zero")
        }
        if (delta > 0) {
            return(paste0(group2, " higher"))
        }
        paste0(group1, " higher")
    }
    calculate_tissue_effect <- function(
        expression,
        groups
    ) {
        keep <- is.finite(expression) &
            groups %in% GROUP_ORDER
        expression <- expression[keep]
        groups <- groups[keep]
        x <- expression[groups == group1]
        y <- expression[groups == group2]
        n1 <- length(x)
        n2 <- length(y)
        delta <- safe_median(y) -
            safe_median(x)
        pooled_sd <- if (n1 + n2 >= 2L) {
            stats::sd(c(x, y))
        } else {
            NA_real_
        }
        standardized_delta <- if (
            is.finite(delta) &&
            isTRUE(pooled_sd > 0)
        ) {
            delta / pooled_sd
        } else {
            NA_real_
        }
        rank_effect <- NA_real_
        if (n1 > 0L && n2 > 0L) {
            ranks <- rank(
                c(x, y),
                ties.method = "average"
            )
            auc <- (
                sum(
                    ranks[n1 + seq_len(n2)]
                ) -
                as.double(n2) * (n2 + 1) / 2
            ) / (
                as.double(n1) * n2
            )
            rank_effect <- 2 * auc - 1
        }
        list(
            N_group1 = n1,
            N_group2 = n2,
            Difference = delta,
            Standardized_difference =
                standardized_delta,
            Rank_effect =
                rank_effect
        )
    }
    # --------------------------------------------------------
    # 7. Validate background-corrected matrices
    #
    # Uses the official InfinityFlow residual formula.
    # Validation is performed on each model's complete
    # prediction population, not just the common cells.
    # --------------------------------------------------------
    validate_bgc <- function(
        raw,
        bgc,
        model
    ) {
        if (event_col %in% colnames(bgc)) {
            stopifnot(
                identical(
                    as.numeric(raw[, event_col]),
                    as.numeric(bgc[, event_col])
                )
            )
        }
        dplyr::bind_rows(
            lapply(
                seq_len(nrow(antibodies)),
                function(i) {
                    ab_file <- antibodies$Filename[i]
                    iso_file <-
                        antibodies$Isotype_filename[i]
                    x <- as.numeric(raw[, iso_file])
                    y <- as.numeric(raw[, ab_file])
                    observed <- as.numeric(bgc[, ab_file])
                    keep <- is.finite(x) &
                        is.finite(y)
                    error <- NA_real_
                    pass <- FALSE
                    if (
                        sum(keep) >= 3L &&
                        isTRUE(stats::sd(x[keep]) > 0)
                    ) {
                        fit <- stats::lm.fit(
                            x = cbind(
                                1,
                                x[keep]
                            ),
                            y = y[keep]
                        )
                        intercept <- fit$coefficients[1]
                        slope <- fit$coefficients[2]
                        expected <- (
                            y -
                            slope * x -
                            intercept
                        ) / sqrt(1 + slope^2)
                        valid <- is.finite(expected) &
                            is.finite(observed)
                        if (any(valid)) {
                            difference <- abs(
                                expected[valid] -
                                observed[valid]
                            )
                            error <- max(difference)
                            pass <-
                                identical(
                                    is.finite(expected),
                                    is.finite(observed)
                                ) &&
                                all(
                                    difference <=
                                    validation_tolerance *
                                    pmax(
                                        1,
                                        abs(expected[valid])
                                    )
                                )
                        }
                    }
                    tibble::tibble(
                        Model = model,
                        Filename = ab_file,
                        Target = antibodies$Target[i],
                        Max_error = error,
                        Validation_pass = pass
                    )
                }
            )
        )
    }
    Correction_validation <- dplyr::bind_rows(
        validate_bgc(
            Pred_raw,
            Pred_bgc,
            "Full"
        ),
        validate_bgc(
            Pred_raw_screened,
            Pred_bgc_screened,
            "Screened"
        )
    )
    if (any(!Correction_validation$Validation_pass)) {
        print(
            Correction_validation %>%
                dplyr::filter(
                    !Validation_pass
                )
        )
        stop(
            "Background-corrected matrix validation failed. ",
            "Check row alignment or constant isotype predictions."
        )
    }
    # --------------------------------------------------------
    # 8. Compare prediction accuracy on identical held-out cells
    # --------------------------------------------------------
    common_groups <- as.character(
        Common_metadata$Group
    )
    common_wells <- as.character(
        Common_metadata$Merged_filename
    )
    Prediction_comparison_list <- vector(
        "list",
        nrow(annotation)
    )
    for (i in seq_len(nrow(annotation))) {
        ab_file <- annotation$Filename[i]
        own_idx <- which(
            common_wells == ab_file
        )
        Prediction_comparison_list[[i]] <-
            dplyr::bind_rows(
                lapply(
                    c("All", GROUP_ORDER),
                    function(g) {
                        idx <- own_idx
                        if (g != "All") {
                            idx <- idx[
                                common_groups[idx] == g
                            ]
                        }
                        measured <- measured_full[idx]
                        full <- as.numeric(
                            Pred_raw[
                                full_idx[idx],
                                ab_file
                            ]
                        )
                        screened <- as.numeric(
                            Pred_raw_screened[
                                screened_idx[idx],
                                ab_file
                            ]
                        )
                        # Both models must be evaluated
                        # on exactly the same finite cells.
                        keep <- is.finite(measured) &
                            is.finite(full) &
                            is.finite(screened)
                        metrics_full <- calculate_metrics(
                            measured[keep],
                            full[keep]
                        )
                        metrics_screened <- calculate_metrics(
                            measured[keep],
                            screened[keep]
                        )
                        dplyr::bind_cols(
                            tibble::tibble(
                                Filename = ab_file,
                                Target = annotation$Target[i],
                                Isotype = annotation$Isotype[i],
                                Type = annotation$Type[i],
                                Group = g
                            ),
                            dplyr::bind_rows(
                                Full = metrics_full,
                                Screened = metrics_screened,
                                .id = "Model"
                            )
                        )
                    }
                )
            )
    }
    Prediction_comparison <- dplyr::bind_rows(
        Prediction_comparison_list
    )
    Prediction_summary <- Prediction_comparison %>%
        dplyr::group_by(
            Model,
            Type,
            Group
        ) %>%
        dplyr::summarise(
            N_Targets = dplyr::n(),
            N_Sufficient = sum(
                N_Test >= min_test_cells
            ),
            Median_test_cells = median(N_Test),
            Median_Pearson = safe_median(
                Pearson[N_Test >= min_test_cells]
            ),
            Median_Spearman = safe_median(
                Spearman[N_Test >= min_test_cells]
            ),
            Median_R2 = safe_median(
                R2[N_Test >= min_test_cells]
            ),
            Median_RMSE = safe_median(
                RMSE[N_Test >= min_test_cells]
            ),
            N_QC_pass = sum(QC_pass),
            Pass_pct = 100 * mean(QC_pass),
            .groups = "drop"
        )
    Prediction_comparison_wide <-
        Prediction_comparison %>%
        dplyr::select(
            Filename,
            Target,
            Isotype,
            Type,
            Group,
            Model,
            N_Test,
            Spearman,
            Pearson,
            R2,
            RMSE,
            QC_pass
        ) %>%
        tidyr::pivot_wider(
            names_from = Model,
            values_from = c(
                N_Test,
                Spearman,
                Pearson,
                R2,
                RMSE,
                QC_pass
            )
        ) %>%
        dplyr::mutate(
            Spearman_change =
                Spearman_Screened -
                Spearman_Full,
            R2_change =
                R2_Screened -
                R2_Full
        )
    # --------------------------------------------------------
    # 9. Compare isotype dependence and expression stability
    # --------------------------------------------------------
    Stability_list <- vector(
        "list",
        nrow(antibodies)
    )
    Tissue_effect_list <- vector(
        "list",
        nrow(antibodies)
    )
    for (i in seq_len(nrow(antibodies))) {
        ab_file <- antibodies$Filename[i]
        iso_file <- antibodies$Isotype_filename[i]
        raw_full <- as.numeric(
            Pred_raw[full_idx, ab_file]
        )
        raw_screened <- as.numeric(
            Pred_raw_screened[screened_idx, ab_file]
        )
        iso_full <- as.numeric(
            Pred_raw[full_idx, iso_file]
        )
        iso_screened <- as.numeric(
            Pred_raw_screened[screened_idx, iso_file]
        )
        bgc_full <- as.numeric(
            Pred_bgc[full_idx, ab_file]
        )
        bgc_screened <- as.numeric(
            Pred_bgc_screened[screened_idx, ab_file]
        )
        # Common finite cells across both models.
        finite_all <-
            is.finite(raw_full) &
            is.finite(raw_screened) &
            is.finite(iso_full) &
            is.finite(iso_screened) &
            is.finite(bgc_full) &
            is.finite(bgc_screened)
        Stability_list[[i]] <- dplyr::bind_rows(
            lapply(
                c("All", GROUP_ORDER),
                function(g) {
                    idx <- which(finite_all)
                    if (g != "All") {
                        idx <- idx[
                            common_groups[idx] == g
                        ]
                    }
                    tibble::tibble(
                        Filename = ab_file,
                        Target = antibodies$Target[i],
                        Isotype = antibodies$Isotype[i],
                        Group = g,
                        N_Common = length(idx),
                        Raw_model_cor = safe_cor(
                            raw_full[idx],
                            raw_screened[idx]
                        ),
                        BGC_model_cor = safe_cor(
                            bgc_full[idx],
                            bgc_screened[idx]
                        ),
                        Isotype_model_cor = safe_cor(
                            iso_full[idx],
                            iso_screened[idx]
                        ),
                        Raw_iso_Full = safe_cor(
                            raw_full[idx],
                            iso_full[idx]
                        ),
                        Raw_iso_Screened = safe_cor(
                            raw_screened[idx],
                            iso_screened[idx]
                        ),
                        BGC_iso_Full = safe_cor(
                            bgc_full[idx],
                            iso_full[idx]
                        ),
                        BGC_iso_Screened = safe_cor(
                            bgc_screened[idx],
                            iso_screened[idx]
                        )
                    )
                }
            )
        )
        # ----------------------------------------------------
        # 10. Compare corrected tissue differences
        #
        # Both models use the same predicted cells.
        # Standardization is performed separately by model.
        # ----------------------------------------------------
        idx <- which(
            finite_all &
                common_groups %in% GROUP_ORDER
        )
        full_effect <- calculate_tissue_effect(
            bgc_full[idx],
            common_groups[idx]
        )
        screened_effect <- calculate_tissue_effect(
            bgc_screened[idx],
            common_groups[idx]
        )
        Tissue_effect_list[[i]] <- tibble::tibble(
            Filename = ab_file,
            Target = antibodies$Target[i],
            Isotype = antibodies$Isotype[i],
            N_Common_group1 =
                full_effect$N_group1,
            N_Common_group2 =
                full_effect$N_group2,
            BGC_difference_Full =
                full_effect$Difference,
            BGC_difference_Screened =
                screened_effect$Difference,
            BGC_std_Full =
                full_effect$Standardized_difference,
            BGC_std_Screened =
                screened_effect$Standardized_difference,
            BGC_rank_Full =
                full_effect$Rank_effect,
            BGC_rank_Screened =
                screened_effect$Rank_effect,
            Direction_Full = get_direction(
                full_effect$Standardized_difference,
                min_effect_bgc_sd
            ),
            Direction_Screened = get_direction(
                screened_effect$Standardized_difference,
                min_effect_bgc_sd
            )
        )
        if (verbose && i %% 50L == 0L) {
            message(
                "Evaluated ",
                i,
                "/",
                nrow(antibodies),
                " antibodies"
            )
        }
    }
    # --------------------------------------------------------
    # 11. Summarize cell-level robustness
    # --------------------------------------------------------
    Stability_QC <- dplyr::bind_rows(
        Stability_list
    ) %>%
        dplyr::mutate(
            Raw_background_reduction =
                abs(Raw_iso_Full) -
                abs(Raw_iso_Screened),
            BGC_background_reduction =
                abs(BGC_iso_Full) -
                abs(BGC_iso_Screened),
            Sufficient_common_cells =
                N_Common >= min_common_cells,
            BGC_stable =
                Sufficient_common_cells &
                is.finite(BGC_model_cor) &
                BGC_model_cor >=
                    bgc_stability_cutoff,
            Residual_background_Full =
                abs(BGC_iso_Full) >=
                    residual_cor_cutoff,
            Residual_background_Screened =
                abs(BGC_iso_Screened) >=
                    residual_cor_cutoff
        )
    Stability_summary <- Stability_QC %>%
        dplyr::group_by(Group) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            N_Assessable = sum(
                Sufficient_common_cells &
                    is.finite(BGC_model_cor)
            ),
            Median_raw_model_cor = safe_median(
                Raw_model_cor
            ),
            Median_bgc_model_cor = safe_median(
                BGC_model_cor
            ),
            Median_raw_iso_Full = safe_median(
                abs(Raw_iso_Full)
            ),
            Median_raw_iso_Screened = safe_median(
                abs(Raw_iso_Screened)
            ),
            Median_bgc_iso_Full = safe_median(
                abs(BGC_iso_Full)
            ),
            Median_bgc_iso_Screened = safe_median(
                abs(BGC_iso_Screened)
            ),
            N_BGC_stable = sum(BGC_stable),
            N_Residual_Full = sum(
                Residual_background_Full,
                na.rm = TRUE
            ),
            N_Residual_Screened = sum(
                Residual_background_Screened,
                na.rm = TRUE
            ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 12. Retrieve measured tissue differences from QC4
    # --------------------------------------------------------
    stopifnot(
        identical(
            Group_difference_QC$Settings$group1,
            group1
        ),
        identical(
            Group_difference_QC$Settings$group2,
            group2
        )
    )
    Measured_reference <-
        Group_difference_QC$Group_difference_QC %>%
        dplyr::select(
            Filename,
            Full_input_adjusted_difference,
            Full_input_supported
        )
    stopifnot(
        !anyDuplicated(Measured_reference$Filename),
        setequal(
            Measured_reference$Filename,
            antibodies$Filename
        )
    )
    Tissue_effect_QC <- dplyr::bind_rows(
        Tissue_effect_list
    ) %>%
        dplyr::left_join(
            Measured_reference,
            by = "Filename"
        ) %>%
        dplyr::mutate(
            Sufficient_common_cells =
                N_Common_group1 >= min_common_cells &
                N_Common_group2 >= min_common_cells,
            Direction_measured = vapply(
                Full_input_adjusted_difference,
                get_direction,
                character(1),
                cutoff = min_effect_asinh
            ),
            Direction_measured = dplyr::if_else(
                Full_input_supported %in% TRUE,
                Direction_measured,
                NA_character_
            ),
            Direction_status = dplyr::case_when(
                !Sufficient_common_cells ~
                    "Insufficient common cells",
                is.na(Direction_Full) |
                    is.na(Direction_Screened) ~
                    "Not assessable",
                Direction_Full == "Near zero" &
                    Direction_Screened == "Near zero" ~
                    "Both near zero",
                Direction_Full == "Near zero" ~
                    "Screened difference only",
                Direction_Screened == "Near zero" ~
                    "Full difference only",
                Direction_Full == Direction_Screened ~
                    "Concordant",
                TRUE ~
                    "Direction reversed"
            ),
            Measured_concordant_Full =
                Sufficient_common_cells &
                Full_input_supported %in% TRUE &
                !is.na(Direction_measured) &
                !is.na(Direction_Full) &
                Direction_measured != "Near zero" &
                Direction_measured == Direction_Full,
            Measured_concordant_Screened =
                Sufficient_common_cells &
                Full_input_supported %in% TRUE &
                !is.na(Direction_measured) &
                !is.na(Direction_Screened) &
                Direction_measured != "Near zero" &
                Direction_measured == Direction_Screened,
            BGC_effect_change =
                BGC_std_Screened -
                BGC_std_Full
        )
    Tissue_effect_summary <- Tissue_effect_QC %>%
        dplyr::count(
            Direction_status,
            name = "N_Antibodies"
        )
    valid_effects <- Tissue_effect_QC %>%
        dplyr::filter(
            Sufficient_common_cells
        )
    Effect_correlations <- tibble::tibble(
        Comparison = c(
            "Full vs screened corrected effect",
            "Full vs screened rank effect",
            "Measured vs full corrected effect",
            "Measured vs screened corrected effect"
        ),
        Spearman = c(
            safe_cor(
                valid_effects$BGC_std_Full,
                valid_effects$BGC_std_Screened
            ),
            safe_cor(
                valid_effects$BGC_rank_Full,
                valid_effects$BGC_rank_Screened
            ),
            safe_cor(
                valid_effects$Full_input_adjusted_difference[
                    valid_effects$Full_input_supported %in% TRUE
                ],
                valid_effects$BGC_std_Full[
                    valid_effects$Full_input_supported %in% TRUE
                ]
            ),
            safe_cor(
                valid_effects$Full_input_adjusted_difference[
                    valid_effects$Full_input_supported %in% TRUE
                ],
                valid_effects$BGC_std_Screened[
                    valid_effects$Full_input_supported %in% TRUE
                ]
            )
        )
    )
    # --------------------------------------------------------
    # 13. Integrate prediction accuracy across both tissues
    # --------------------------------------------------------
    Target_prediction_support <-
        Prediction_comparison_wide %>%
        dplyr::filter(
            Type == "Antibody",
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::group_by(Filename) %>%
        dplyr::summarise(
            Min_test_cells = min(N_Test_Full),
            Prediction_pass_Full =
                all(QC_pass_Full %in% TRUE),
            Prediction_pass_Screened =
                all(QC_pass_Screened %in% TRUE),
            Min_Spearman_Full =
                if (all(is.finite(Spearman_Full))) {
                    min(Spearman_Full)
                } else {
                    NA_real_
                },
            Min_Spearman_Screened =
                if (all(is.finite(Spearman_Screened))) {
                    min(Spearman_Screened)
                } else {
                    NA_real_
                },
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 14. Integrate cell-level corrected expression stability
    # --------------------------------------------------------
    Target_stability <- Stability_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::group_by(Filename) %>%
        dplyr::summarise(
            BGC_assessable_both = all(
                Sufficient_common_cells &
                is.finite(BGC_model_cor)
            ),
            BGC_stable_both =
                all(BGC_stable),
            Min_BGC_model_cor =
                if (all(is.finite(BGC_model_cor))) {
                    min(BGC_model_cor)
                } else {
                    NA_real_
                },
            Low_residual_Full =
                all(is.finite(BGC_iso_Full)) &&
                all(
                    abs(BGC_iso_Full) <
                        residual_cor_cutoff
                ),
            Low_residual_Screened =
                all(is.finite(BGC_iso_Screened)) &&
                all(
                    abs(BGC_iso_Screened) <
                        residual_cor_cutoff
                ),
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 15. Retrieve measured staining evidence from QC3
    # --------------------------------------------------------
    Staining_support_data <- Background_correction_QC$Background_QC %>%
        dplyr::filter(Group %in% GROUP_ORDER)
    stopifnot(!anyDuplicated(Staining_support_data[, c("Filename", "Group")]))
    Staining_support <- Staining_support_data %>%
        dplyr::group_by(Filename) %>%
        dplyr::summarise(
            Staining_assessable = dplyr::n_distinct(Group) == length(GROUP_ORDER) && all(
                Sufficient_measured_cells &
                is.finite(
                    Median_signal_above_isotype
                )
            ),
            Staining_above_isotype_any = any(
                Staining_status ==
                    "Above matched isotype",
                na.rm = TRUE
            ),
            Staining_above_isotype_both = dplyr::n_distinct(Group) == length(GROUP_ORDER) && all(
                Staining_status ==
                    "Above matched isotype"
            ),
            Max_staining_AUC =
                if (any(is.finite(Staining_AUC))) {
                    max(
                        Staining_AUC[
                            is.finite(Staining_AUC)
                        ]
                    )
                } else {
                    NA_real_
                },
            .groups = "drop"
        )
    # --------------------------------------------------------
    # 16. Final antibody-level robustness table
    # --------------------------------------------------------
    Target_QC <- Tissue_effect_QC %>%
        dplyr::left_join(
            Target_prediction_support,
            by = "Filename"
        ) %>%
        dplyr::left_join(
            Target_stability,
            by = "Filename"
        ) %>%
        dplyr::left_join(
            Staining_support,
            by = "Filename"
        ) %>%
        dplyr::mutate(
            Robustness_class = dplyr::case_when(
                Min_test_cells < min_test_cells |
                    !BGC_assessable_both ~
                    "Insufficient validation",
                Prediction_pass_Full &
                    Prediction_pass_Screened &
                    BGC_stable_both ~
                    "Robust across models",
                Prediction_pass_Screened &
                    !Prediction_pass_Full ~
                    "Screened model supported",
                Prediction_pass_Full &
                    !Prediction_pass_Screened ~
                    "Full model dependent",
                Prediction_pass_Full &
                    Prediction_pass_Screened &
                    !BGC_stable_both ~
                    "Corrected expression unstable",
                TRUE ~
                    "Limited prediction support"
            ),
            Conservative_feature =
                Robustness_class ==
                    "Robust across models" &
                Low_residual_Full &
                Low_residual_Screened &
                Staining_assessable %in% TRUE &
                Staining_above_isotype_any %in% TRUE,
            Robust_tissue_candidate =
                Conservative_feature &
                Direction_status == "Concordant" &
                Measured_concordant_Full &
                Measured_concordant_Screened
        )
    Robustness_summary <- Target_QC %>%
        dplyr::count(
            Robustness_class,
            name = "N_Antibodies"
        )
    # --------------------------------------------------------
    # 17. Plot 1: prediction accuracy comparison
    # --------------------------------------------------------
    Prediction_plot_data <- Prediction_comparison %>%
        dplyr::filter(
            Group %in% GROUP_ORDER,
            N_Test >= min_test_cells
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Spearman,
                R2
            ),
            names_to = "Metric",
            values_to = "Value"
        ) %>%
        dplyr::filter(is.finite(Value)) %>%
        dplyr::mutate(
            Model = factor(
                Model,
                levels = MODEL_ORDER
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_prediction_accuracy <- NULL
    if (nrow(Prediction_plot_data) > 0L) {
        p_prediction_accuracy <- ggplot2::ggplot(
            Prediction_plot_data,
            ggplot2::aes(
                x = Model,
                y = Value,
                fill = Model
            )
        ) +
            ggplot2::geom_line(
                ggplot2::aes(group = Filename),
                colour = "#BDBDBD",
                linewidth = 0.25,
                alpha = 0.4
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                fill = "white",
                outlier.shape = NA
            ) +
            ggplot2::facet_grid(
                Metric + Type ~ Group,
                scales = "free_y"
            ) +
            ggplot2::scale_fill_manual(
                values = MODEL_COLORS
            ) +
            ggplot2::labs(
                x = NULL,
                y = NULL,
                title = "Full versus screened prediction accuracy"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
    }
    # --------------------------------------------------------
    # 18. Plot 2: background association
    # --------------------------------------------------------
    Background_plot_data <- Stability_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER
        ) %>%
        dplyr::select(
            Filename,
            Group,
            Raw_iso_Full,
            Raw_iso_Screened,
            BGC_iso_Full,
            BGC_iso_Screened
        ) %>%
        tidyr::pivot_longer(
            cols = -c(Filename, Group),
            names_to = c("Correction", "Model"),
            names_pattern = "(Raw|BGC)_iso_(Full|Screened)",
            values_to = "Correlation"
        ) %>%
        dplyr::mutate(
            Abs_correlation =
                abs(Correlation),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            ),
            Model = factor(
                Model,
                levels = MODEL_ORDER
            ),
            Correction = factor(
                Correction,
                levels = c("Raw", "BGC"),
                labels = c(
                    "Before correction",
                    "After correction"
                )
            )
        )
    p_background <- ggplot2::ggplot(
        Background_plot_data,
        ggplot2::aes(
            x = Model,
            y = Abs_correlation,
            fill = Model
        )
    ) +
        ggplot2::geom_line(
            ggplot2::aes(group = Filename),
            colour = "#BDBDBD",
            linewidth = 0.25,
            alpha = 0.4
        ) +
        ggplot2::geom_violin(
            trim = TRUE,
            alpha = 0.6
        ) +
        ggplot2::geom_boxplot(
            width = 0.13,
            fill = "white",
            outlier.shape = NA
        ) +
        ggplot2::geom_hline(
            yintercept = residual_cor_cutoff,
            linetype = "dotted"
        ) +
        ggplot2::facet_grid(
            Correction ~ Group
        ) +
        ggplot2::scale_fill_manual(
            values = MODEL_COLORS
        ) +
        ggplot2::scale_y_continuous(
            limits = c(0, 1)
        ) +
        ggplot2::labs(
            x = NULL,
            y = "|Spearman correlation with isotype|",
            title = "Backbone dependence of PE background"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 19. Plot 3: cell-level expression stability
    # --------------------------------------------------------
    Stability_plot_data <- Stability_QC %>%
        dplyr::filter(
            Group %in% GROUP_ORDER,
            Sufficient_common_cells
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                Raw_model_cor,
                BGC_model_cor
            ),
            names_to = "Expression",
            values_to = "Correlation"
        ) %>%
        dplyr::mutate(
            Expression = factor(
                Expression,
                levels = c(
                    "Raw_model_cor",
                    "BGC_model_cor"
                ),
                labels = c(
                    "Uncorrected",
                    "Background corrected"
                )
            ),
            Group = factor(
                Group,
                levels = GROUP_ORDER
            )
        )
    p_cell_stability <- NULL
    if (nrow(Stability_plot_data) > 0L) {
        p_cell_stability <- ggplot2::ggplot(
            Stability_plot_data,
            ggplot2::aes(
                x = Group,
                y = Correlation,
                fill = Group
            )
        ) +
            ggplot2::geom_hline(
                yintercept = bgc_stability_cutoff,
                linetype = "dashed",
                colour = "#999999"
            ) +
            ggplot2::geom_violin(
                trim = TRUE,
                alpha = 0.6
            ) +
            ggplot2::geom_boxplot(
                width = 0.13,
                fill = "white",
                outlier.shape = NA
            ) +
            ggplot2::geom_jitter(
                width = 0.12,
                size = 0.8,
                alpha = 0.4
            ) +
            ggplot2::facet_wrap(
                ~ Expression
            ) +
            ggplot2::scale_fill_manual(
                values = colours
            ) +
            ggplot2::scale_y_continuous(
                limits = c(-1, 1)
            ) +
            ggplot2::labs(
                x = NULL,
                y = "Full-screened Spearman correlation",
                title = "Cell-level protein expression stability"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
    }
    # --------------------------------------------------------
    # 20. Plot 4: corrected tissue difference stability
    # --------------------------------------------------------
    DIRECTION_COLORS <- c(
        "Concordant" = "#69A9A4",
        "Direction reversed" = "#D87A91",
        "Both near zero" = "#D5D8DB",
        "Full difference only" = "#8C96C6",
        "Screened difference only" = "#D5A54E",
        "Insufficient common cells" = "#BDBDBD",
        "Not assessable" = "#777777"
    )
    p_tissue_effect <- Tissue_effect_QC %>%
        dplyr::filter(
            Sufficient_common_cells
        ) %>%
        ggplot2::ggplot(
            ggplot2::aes(
                x = BGC_std_Full,
                y = BGC_std_Screened,
                colour = Direction_status
            )
        ) +
        ggplot2::geom_abline(
            slope = 1,
            intercept = 0,
            linetype = "dashed",
            colour = "#999999"
        ) +
        ggplot2::geom_vline(
            xintercept = 0,
            linewidth = 0.4
        ) +
        ggplot2::geom_hline(
            yintercept = 0,
            linewidth = 0.4
        ) +
        ggplot2::geom_point(
            size = 2.3,
            alpha = 0.8,
            na.rm = TRUE
        ) +
        ggplot2::scale_colour_manual(
            values = DIRECTION_COLORS
        ) +
        ggplot2::coord_equal() +
        ggplot2::labs(
            x = "Full-backbone standardized difference",
            y = "Screened-backbone standardized difference",
            title = "Tissue difference robustness",
            subtitle = paste0(
                group2,
                " - ",
                group1
            )
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "bottom"
        )
    # --------------------------------------------------------
    # 21. Plot 5: measured versus corrected tissue effects
    # --------------------------------------------------------
    Measured_plot_data <- Tissue_effect_QC %>%
        dplyr::filter(
            Full_input_supported,
            Sufficient_common_cells
        ) %>%
        tidyr::pivot_longer(
            cols = c(
                BGC_std_Full,
                BGC_std_Screened
            ),
            names_to = "Model",
            names_prefix = "BGC_std_",
            values_to = "Corrected_effect"
        ) %>%
        dplyr::mutate(
            Model = factor(
                Model,
                levels = MODEL_ORDER
            )
        )
    p_measured_concordance <- NULL
    if (nrow(Measured_plot_data) > 0L) {
        p_measured_concordance <- ggplot2::ggplot(
            Measured_plot_data,
            ggplot2::aes(
                x = Full_input_adjusted_difference,
                y = Corrected_effect,
                colour = Model
            )
        ) +
            ggplot2::geom_vline(
                xintercept = 0,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_hline(
                yintercept = 0,
                colour = "#999999",
                linetype = "dashed"
            ) +
            ggplot2::geom_point(
                size = 2.2,
                alpha = 0.8,
                na.rm = TRUE
            ) +
            ggplot2::facet_wrap(
                ~ Model
            ) +
            ggplot2::scale_colour_manual(
                values = MODEL_COLORS
            ) +
            ggplot2::labs(
                x = "Measured isotype-adjusted difference (asinh)",
                y = "Standardized corrected tissue difference",
                title = "Measured tissue difference concordance"
            ) +
            theme_cell() +
            ggplot2::theme(
                legend.position = "none"
            )
    }
    # --------------------------------------------------------
    # 22. Plot 6: robustness by isotype class
    # --------------------------------------------------------
    Isotype_robustness <- Target_QC %>%
        dplyr::group_by(Isotype) %>%
        dplyr::summarise(
            N_Antibodies = dplyr::n(),
            N_Assessable = sum(
                BGC_assessable_both
            ),
            Median_BGC_stability = safe_median(
                Min_BGC_model_cor
            ),
            N_Robust = sum(
                Robustness_class ==
                    "Robust across models"
            ),
            N_Conservative = sum(
                Conservative_feature,
                na.rm = TRUE
            ),
            N_Tissue_candidates = sum(
                Robust_tissue_candidate,
                na.rm = TRUE
            ),
            .groups = "drop"
        )
    p_isotype_robustness <- ggplot2::ggplot(
        Target_QC,
        ggplot2::aes(
            x = Isotype,
            y = Min_BGC_model_cor
        )
    ) +
        ggplot2::geom_hline(
            yintercept = bgc_stability_cutoff,
            linetype = "dashed",
            colour = "#999999"
        ) +
        ggplot2::geom_boxplot(
            fill = "#D5D8DB",
            outlier.shape = NA,
            width = 0.5
        ) +
        ggplot2::geom_jitter(
            ggplot2::aes(
                colour = Prediction_pass_Screened
            ),
            width = 0.15,
            size = 1.8,
            alpha = 0.65
        ) +
        ggplot2::scale_colour_manual(
            values = c(
                "TRUE" = "#69A9A4",
                "FALSE" = "#D87A91"
            ),
            labels = c(
                "TRUE" = "Screened QC pass",
                "FALSE" = "Screened QC not passed"
            )
        ) +
        ggplot2::coord_flip() +
        ggplot2::labs(
            x = NULL,
            y = "Minimum within-group corrected correlation",
            title = "Backbone robustness by isotype"
        ) +
        theme_cell()
    # --------------------------------------------------------
    # 23. Plot 7: final robustness classification
    # --------------------------------------------------------
    ROBUSTNESS_COLORS <- c(
        "Robust across models" = "#69A9A4",
        "Screened model supported" = "#8C96C6",
        "Full model dependent" = "#D87A91",
        "Corrected expression unstable" = "#D5A54E",
        "Insufficient validation" = "#D5D8DB",
        "Limited prediction support" = "#999999"
    )
    p_robustness_summary <- ggplot2::ggplot(
        Robustness_summary,
        ggplot2::aes(
            x = reorder(
                Robustness_class,
                N_Antibodies
            ),
            y = N_Antibodies,
            fill = Robustness_class
        )
    ) +
        ggplot2::geom_col(
            width = 0.7
        ) +
        ggplot2::geom_text(
            ggplot2::aes(label = N_Antibodies),
            hjust = -0.2,
            size = 4
        ) +
        ggplot2::scale_fill_manual(
            values = ROBUSTNESS_COLORS
        ) +
        ggplot2::scale_y_continuous(
            expand = ggplot2::expansion(
                mult = c(0, 0.15)
            )
        ) +
        ggplot2::coord_flip() +
        ggplot2::labs(
            x = NULL,
            y = "Number of antibodies",
            title = "InfinityFlow backbone robustness"
        ) +
        theme_cell() +
        ggplot2::theme(
            legend.position = "none"
        )
    # --------------------------------------------------------
    # 24. Define feature sets for Seurat
    # --------------------------------------------------------
    Feature_sets <- list(
        All = Target_QC$Target,
        Full_supported = Target_QC$Target[
            Target_QC$Prediction_pass_Full %in% TRUE
        ],
        Screened_supported = Target_QC$Target[
            Target_QC$Prediction_pass_Screened %in% TRUE
        ],
        Robust = Target_QC$Target[
            Target_QC$Robustness_class ==
                "Robust across models"
        ],
        Conservative = Target_QC$Target[
            Target_QC$Conservative_feature %in% TRUE
        ],
        Robust_tissue_candidates = Target_QC$Target[
            Target_QC$Robust_tissue_candidate %in% TRUE
        ]
    )
    Feature_set_summary <- tibble::tibble(
        Feature_set = names(Feature_sets),
        N_Antibodies = lengths(Feature_sets)
    )
    # --------------------------------------------------------
    # 25. Print summary
    # --------------------------------------------------------
    if (verbose) {
        cat("\n========================================\n")
        cat("QC5. Backbone robustness\n")
        cat("========================================\n\n")
        cat("Cell overlap:\n")
        print(
            as.data.frame(Cell_overlap_summary),
            row.names = FALSE
        )
        print(
            as.data.frame(Group_overlap_summary),
            row.names = FALSE
        )
        cat("\nPrediction accuracy:\n")
        print(
            as.data.frame(Prediction_summary),
            row.names = FALSE
        )
        cat("\nExpression stability:\n")
        print(
            as.data.frame(Stability_summary),
            row.names = FALSE
        )
        cat("\nTissue effects:\n")
        print(
            Tissue_effect_summary,
            n = Inf
        )
        print(
            Effect_correlations,
            n = Inf
        )
        cat("\nRobustness classification:\n")
        print(
            Robustness_summary,
            n = Inf
        )
        cat("\nFeature sets:\n")
        print(
            Feature_set_summary,
            n = Inf
        )
        cat("\n========================================\n")
    }
    # --------------------------------------------------------
    # 26. Return QC5 outputs
    # --------------------------------------------------------
    return(list(
        Cell_overlap_summary =
            Cell_overlap_summary,
        Group_overlap_summary =
            Group_overlap_summary,
        Common_metadata =
            Common_metadata,
        Correction_validation =
            Correction_validation,
        Prediction_comparison =
            Prediction_comparison,
        Prediction_comparison_wide =
            Prediction_comparison_wide,
        Prediction_summary =
            Prediction_summary,
        Stability_QC =
            Stability_QC,
        Stability_summary =
            Stability_summary,
        Tissue_effect_QC =
            Tissue_effect_QC,
        Tissue_effect_summary =
            Tissue_effect_summary,
        Effect_correlations =
            Effect_correlations,
        Isotype_robustness =
            Isotype_robustness,
        Target_QC =
            Target_QC,
        Robustness_summary =
            Robustness_summary,
        Feature_sets =
            Feature_sets,
        Feature_set_summary =
            Feature_set_summary,
        plots = list(
            Prediction_accuracy =
                p_prediction_accuracy,
            Background =
                p_background,
            Cell_stability =
                p_cell_stability,
            Tissue_effect =
                p_tissue_effect,
            Measured_concordance =
                p_measured_concordance,
            Isotype_robustness =
                p_isotype_robustness,
            Robustness_summary =
                p_robustness_summary
        ),
        Settings = list(
            group1 = group1,
            group2 = group2,
            min_test_cells =
                min_test_cells,
            min_common_cells =
                min_common_cells,
            spearman_cutoff =
                spearman_cutoff,
            r2_cutoff =
                r2_cutoff,
            bgc_stability_cutoff =
                bgc_stability_cutoff,
            residual_cor_cutoff =
                residual_cor_cutoff,
            min_effect_bgc_sd =
                min_effect_bgc_sd,
            min_effect_asinh =
                min_effect_asinh,
            colours = colours,
            model_colours =
                MODEL_COLORS
        )
    ))
}

# ============================================================
# Pairwise differential protein expression with limma
# ============================================================

#' Pairwise differential protein expression with limma
#'
#' @description Requires limma, SeuratObject and dplyr (plus statmod for robust moderation).
#'   Fits group2-minus-group1 contrasts with limma empirical Bayes and BH correction. Removes
#'   nonconstant/invalid proteins and checks design rank and residual degrees of freedom.
#'   Biological-sample mode averages cells within sample/group; paired mode includes only
#'   complete pairs. Cell-level P values do not account for biological replication. Fitted
#'   expression differences reflect the assay scale, not an assumed fold-change. No
#'   transformations or model imputation are performed.
#' @param obj Seurat object containing the selected assay and aligned cell metadata. Required.
#' @param assay Character assay name. For imputed protein data, use imputed. Default: imputed.
#' @param group_col Character cell-metadata column defining the comparison or heatmap groups.
#'   Default: Tissue.
#' @param group1 Character first group; the fitted contrast is group2 minus group1. Default: SI.
#' @param group2 Character second group, distinct from group1; positive differences indicate
#'   this group is higher. Default: Colon.
#' @param features NULL uses assay VariableFeatures, falling back to all rows; otherwise
#'   character protein names intersected with available features. Default: NULL.
#' @param subset NULL or a logical expression evaluated in cell metadata, with
#'   caller-environment fallback. Missing logical entries are excluded; vector length must match
#'   cells. Default: NULL.
#' @param sample_col NULL fits cells as analysis units (exploratory). Otherwise a metadata
#'   column identifying independent biological samples; expression is averaged per sample/group
#'   before fitting. Default: NULL.
#' @param paired Logical. Requires sample_col; retains only samples represented in both groups
#'   and includes a sample term in the design. Default: FALSE.
#' @param fdr_cutoff Numeric adjusted-P-value cutoff. NULL disables this filter in the heatmap;
#'   DE classification expects a numeric cutoff. Default: 0.05.
#' @param effect_cutoff Nonnegative numeric minimum absolute fitted expression difference for
#'   directional calls. This is on the assay data scale, not necessarily log fold-change.
#'   Default: 0.1.
#' @param robust Logical passed to limma::eBayes; robust moderation requires statmod. Default:
#'   TRUE.
#' @param verbose Logical; print analysis/filtering and ordering summaries. Default: TRUE.
#' @return A data.frame, ordered by FDR and keyed by Protein row names. Columns: Protein,
#'   Group1/Group2, per-group means/SDs, AveExpr, Expression_difference, Cohen_d, moderated t,
#'   P.Value, BH FDR, B and Direction; nonconflicting assay feature metadata are appended.
#'   Cohen_d uses pooled between-analysis-unit SD even for paired designs, not paired-difference
#'   SD. Settings attribute records assay, contrast, original cell and fitted-unit counts,
#'   sample column, pairing, cutoffs and analysis unit. No files are written.
#' @examples
#' \dontrun{
#' DE <- limma_protein_pairwise(protein_object, sample_col = "Donor", paired = TRUE, group1 = "SI", group2 = "Colon")
#' head(DE)
#' attr(DE, "Settings")
#' }
limma_protein_pairwise <- function(
    obj,
    assay = "imputed",
    group_col = "Tissue",
    group1 = "SI",
    group2 = "Colon",
    features = NULL,
    subset = NULL,
    sample_col = NULL,
    paired = FALSE,
    fdr_cutoff = 0.05,
    effect_cutoff = 0.1,
    robust = TRUE,
    verbose = TRUE
) {
    if (!requireNamespace("SeuratObject", quietly = TRUE)) stop("SeuratObject is required.")
    if (!requireNamespace("dplyr", quietly = TRUE)) stop("dplyr is required.")
    `%>%` <- dplyr::`%>%`
    if (!requireNamespace("limma", quietly = TRUE)) {
        stop("limma is required.")
    }
    # --------------------------------------------------------
    # 1. Extract expression and metadata
    # --------------------------------------------------------
    exp <- SeuratObject::LayerData(
        obj,
        assay = assay,
        layer = "data"
    )
    meta <- obj@meta.data
    meta <- meta[colnames(exp), , drop = FALSE]
    if (!group_col %in% colnames(meta)) {
        stop("Group column not found: ", group_col)
    }
    if (identical(group1, group2)) {
        stop("group1 and group2 must be different.")
    }
    # --------------------------------------------------------
    # 2. Select cells and proteins
    # --------------------------------------------------------
    subset_expression <- substitute(subset)
    selected_cells <- eval(subset_expression, envir = meta, enclos = parent.frame())
    if (!is.null(selected_cells)) {
        keep <- selected_cells
        stopifnot(is.logical(keep), length(keep) == nrow(meta))
        keep <- !is.na(keep) & keep
        meta <- meta[keep, , drop = FALSE]
    }
    meta <- meta[
        meta[[group_col]] %in% c(group1, group2),
        ,
        drop = FALSE
    ]
    exp <- exp[, rownames(meta), drop = FALSE]
    if (is.null(features)) {
        features <- SeuratObject::VariableFeatures(
            obj[[assay]]
        )
        if (!length(features)) {
            features <- rownames(exp)
        }
    }
    features <- intersect(
        unique(features),
        rownames(exp)
    )
    if (!length(features)) {
        stop("No selected proteins found.")
    }
    exp <- as.matrix(
        exp[features, , drop = FALSE]
    )
    meta$Group <- factor(
        meta[[group_col]],
        levels = c(group1, group2)
    )
    cell_counts <- table(meta$Group)
    if (any(cell_counts < 2)) {
        stop("Insufficient cells in one or both groups.")
    }
    stopifnot(
        identical(colnames(exp), rownames(meta)),
        all(is.finite(exp))
    )
    # --------------------------------------------------------
    # 3. Optional sample-level aggregation
    # --------------------------------------------------------
    if (!is.null(sample_col)) {
        if (!sample_col %in% colnames(meta)) {
            stop("Sample column not found: ", sample_col)
        }
        if (anyNA(meta[[sample_col]])) {
            stop("Missing sample identities.")
        }
        meta$Sample <- as.character(
            meta[[sample_col]]
        )
        sample_groups <- interaction(
            meta$Sample,
            meta$Group,
            drop = TRUE
        )
        cell_indices <- split(
            seq_len(ncol(exp)),
            sample_groups
        )
        exp <- vapply(
            cell_indices,
            function(i) {
                rowMeans(exp[, i, drop = FALSE])
            },
            numeric(nrow(exp))
        )
        rownames(exp) <- features
        meta <- do.call(
            rbind,
            lapply(
                cell_indices,
                function(i) {
                    meta[
                        i[1],
                        c("Sample", "Group"),
                        drop = FALSE
                    ]
                }
            )
        )
        rownames(meta) <- colnames(exp)
        if (paired) {
            pair_table <- table(
                meta$Sample,
                meta$Group
            )
            paired_samples <- rownames(pair_table)[
                rowSums(pair_table > 0) == 2
            ]
            meta <- meta[
                meta$Sample %in% paired_samples,
                ,
                drop = FALSE
            ]
            exp <- exp[
                ,
                rownames(meta),
                drop = FALSE
            ]
            meta$Sample <- factor(meta$Sample)
        }
    }
    if (paired && is.null(sample_col)) {
        stop("Paired analysis requires sample_col.")
    }
    analysis_counts <- table(meta$Group)
    if (any(analysis_counts < 2)) {
        stop("Insufficient analysis units in one or both groups.")
    }
    # --------------------------------------------------------
    # 4. Remove constant proteins
    # --------------------------------------------------------
    protein_sd <- apply(exp, 1, sd)
    keep <- is.finite(protein_sd) &
        protein_sd > 0
    exp <- exp[keep, , drop = FALSE]
    if (nrow(exp) < 2) {
        stop("Insufficient nonconstant proteins.")
    }
    # --------------------------------------------------------
    # 5. Design matrix
    # --------------------------------------------------------
    design <- model.matrix(
        ~ 0 + Group,
        data = meta
    )
    colnames(design) <- c("Group1", "Group2")
    if (paired) {
        design <- model.matrix(
            ~ 0 + Group + Sample,
            data = meta
        )
        colnames(design)[1:2] <- c(
            "Group1",
            "Group2"
        )
    }
    if (qr(design)$rank < ncol(design)) {
        stop("Design matrix is not full rank.")
    }
    if (nrow(design) <= ncol(design)) {
        stop("No residual degrees of freedom.")
    }
    # Numeric contrasts support donor IDs with spaces/hyphens in nuisance terms.
    contrast <- matrix(0, nrow = ncol(design), ncol = 1L,
                       dimnames = list(colnames(design), "Group2-Group1"))
    contrast[c("Group1", "Group2"), 1] <- c(-1, 1)
    fit <- limma::lmFit(
        exp,
        design
    )
    fit <- limma::contrasts.fit(
        fit,
        contrast
    )
    fit <- limma::eBayes(
        fit,
        robust = robust
    )
    res <- limma::topTable(
        fit,
        coef = 1,
        number = Inf,
        adjust.method = "BH",
        sort.by = "none"
    )
    # --------------------------------------------------------
    # 7. Calculate expression statistics
    # --------------------------------------------------------
    exp1 <- exp[
        ,
        meta$Group == group1,
        drop = FALSE
    ]
    exp2 <- exp[
        ,
        meta$Group == group2,
        drop = FALSE
    ]
    mean1 <- rowMeans(exp1)
    mean2 <- rowMeans(exp2)
    sd1 <- apply(exp1, 1, sd)
    sd2 <- apply(exp2, 1, sd)
    n1 <- ncol(exp1)
    n2 <- ncol(exp2)
    pooled_sd <- sqrt(
        (
            (n1 - 1) * sd1^2 +
            (n2 - 1) * sd2^2
        ) /
        (n1 + n2 - 2)
    )
    cohen_d <- ifelse(
        pooled_sd > 0,
        (mean2 - mean1) / pooled_sd,
        NA_real_
    )
    # --------------------------------------------------------
    # 8. Prepare differential expression table
    # --------------------------------------------------------
    res$Protein <- rownames(res)
    res$Mean_group1 <- mean1[res$Protein]
    res$Mean_group2 <- mean2[res$Protein]
    res$SD_group1 <- sd1[res$Protein]
    res$SD_group2 <- sd2[res$Protein]
    res$Cohen_d <- cohen_d[res$Protein]
    res <- res %>%
        dplyr::rename(
            Expression_difference = logFC,
            FDR = adj.P.Val
        ) %>%
        dplyr::mutate(
            Group1 = group1,
            Group2 = group2,
            Direction = dplyr::case_when(
                FDR <= fdr_cutoff &
                    Expression_difference >= effect_cutoff &
                    Expression_difference > 0 ~
                    paste0(group2, " higher"),
                FDR <= fdr_cutoff &
                    Expression_difference <= -effect_cutoff &
                    Expression_difference < 0 ~
                    paste0(group1, " higher"),
                TRUE ~ "NS"
            ),
            Direction = factor(
                Direction,
                levels = c(
                    paste0(group1, " higher"),
                    "NS",
                    paste0(group2, " higher")
                )
            )
        ) %>%
        dplyr::select(
            Protein,
            Group1,
            Group2,
            Mean_group1,
            Mean_group2,
            SD_group1,
            SD_group2,
            AveExpr,
            Expression_difference,
            Cohen_d,
            t,
            P.Value,
            FDR,
            B,
            Direction
        ) %>%
        dplyr::arrange(FDR)
    # --------------------------------------------------------
    # 9. Add protein QC metadata
    # --------------------------------------------------------
    protein_info <- obj[[assay]][[]]
    if (ncol(protein_info) > 0) {
        protein_info <- protein_info[
            match(res$Protein, rownames(protein_info)),
            ,
            drop = FALSE
        ]
        protein_info <- protein_info[
            ,
            setdiff(
                colnames(protein_info),
                colnames(res)
            ),
            drop = FALSE
        ]
        res <- dplyr::bind_cols(
            res,
            protein_info
        )
    }
    rownames(res) <- res$Protein
    # --------------------------------------------------------
    # 10. Analysis information
    # --------------------------------------------------------
    attr(res, "Settings") <- list(
        Assay = assay,
        Group1 = group1,
        Group2 = group2,
        Cell_counts = cell_counts,
        Analysis_counts = analysis_counts,
        Sample_col = sample_col,
        Paired = paired,
        FDR_cutoff = fdr_cutoff,
        Effect_cutoff = effect_cutoff,
        Analysis_unit = ifelse(
            is.null(sample_col),
            "Cell",
            "Biological sample"
        )
    )
    if (verbose) {
        cat(
            "\n========================================\n",
            "Differential protein expression\n",
            "========================================\n",
            sep = ""
        )
        cat("Assay:", assay, "\n")
        cat(
            "Comparison:",
            group2, "vs", group1, "\n"
        )
        cat("\nOriginal cell numbers:\n")
        print(cell_counts)
        cat("\nAnalysis units:\n")
        print(analysis_counts)
        cat(
            "\nProteins tested:",
            nrow(res), "\n"
        )
        cat(
            "FDR cutoff:",
            fdr_cutoff, "\n"
        )
        cat(
            "Expression difference cutoff:",
            effect_cutoff, "\n"
        )
        cat("\nDifferential proteins:\n")
        print(table(res$Direction))
        if (is.null(sample_col)) {
            cat(
                "\nNote: Cell-level exploratory analysis.",
                "\nP-values and FDR do not account for",
                "biological replication.\n"
            )
        }
        cat("\n========================================\n")
    }
    return(res)
}


# ============================================================
# Direction-organized differential-expression heatmap
# ============================================================

#' Direction-organized differential-expression heatmap
#'
#' @description Requires SeuratObject, Matrix, ComplexHeatmap, circlize and RColorBrewer.
#'   Filters DE rows, removes duplicate features, computes cell-weighted group means and
#'   optionally clusters within direction blocks. Use mean_expression=as_is for imputed
#'   proteins. Heatmap means are cell-weighted even when DE used equally weighted sample means;
#'   align the object cell subset and interpret this distinction. Centered/z-scored or negative
#'   unscaled matrices use signed color limits. Does not perform DE.
#' @param de_result DE data.frame or edgeR TopTags object; for the included protein DE function
#'   specify gene_col=Protein and logfc_col=Expression_difference. Required.
#' @param object Seurat object providing expression and cell metadata. Supply the same cells
#'   used for the DE analysis when subsetting or pairing. Required.
#' @param group_col Character cell-metadata column defining the comparison or heatmap groups.
#'   Required.
#' @param group_order Character vector of at least two unique groups, in desired heatmap column
#'   order. Each must have cells. Required.
#' @param gene_col NULL detects common gene-name columns or uses nondefault row names;
#'   explicitly use Protein for limma_protein_pairwise output. Default: NULL.
#' @param logfc_col Character effect column; use Expression_difference for the included protein
#'   DE output. Default: logFC.
#' @param fdr_col NULL detects adj.P.Val, FDR, padj, p_val_adj or adj.P; otherwise name the
#'   adjusted-P column. Default: NULL.
#' @param direction_col Character direction column; if absent, derive two-group direction from
#'   effect sign and positive_group. Default: Direction.
#' @param direction_order NULL preserves factor levels or observed directions; otherwise unique
#'   labels covering all retained directions. Default: NULL.
#' @param positive_group NULL uses group_order[2]; otherwise group whose higher expression
#'   corresponds to positive effects when deriving directions. Default: NULL.
#' @param fdr_cutoff Numeric adjusted-P-value cutoff. NULL disables this filter in the heatmap;
#'   DE classification expects a numeric cutoff. Default: 0.05.
#' @param logfc_cutoff NULL disables effect filtering; otherwise minimum absolute effect value.
#'   Default: 0.
#' @param expr_cutoff NULL disables abundance filtering; otherwise minimum finite abundance from
#'   expr_col. Default: NULL.
#' @param expr_col NULL detects AveExpr or logCPM; otherwise abundance column for expr_cutoff.
#'   Default: NULL.
#' @param n_genes_per_direction NULL keeps all filtered rows; otherwise positive integer cap per
#'   direction after ordering and deduplication. Default: NULL.
#' @param exclude_directions Character direction labels excluded ignoring case; use character()
#'   to retain all directions. Default: c("NS", "Not significant", "Non-significant",
#'   "Unchanged").
#' @param order_by Choice logFC or adj.p. Order within directions by absolute effect or adjusted
#'   P value, respectively, before optional clustering. Default: c("logFC", "adj.p").
#' @param cluster_rows Logical; reorder rows within each direction block using group means.
#'   Columns remain in group_order. Default: TRUE.
#' @param clustering_distance Choice pearson, spearman or euclidean. Correlation distance is
#'   sqrt(2*(1-correlation)); constant rows are appended without correlation clustering.
#'   Default: c("pearson", "spearman", "euclidean").
#' @param clustering_method Character method passed to stats::hclust. Default: ward.D2.
#' @param assay Character assay name. For imputed protein data, use imputed. Default: RNA.
#' @param layer Character assay expression layer. Non-data layers require mean_expression=as_is.
#'   Default: data.
#' @param mean_expression Choice log1p_mean, linear_mean or as_is. First two undo log1p before
#'   group averaging; log1p_mean then logs the mean again. For imputed/arcsinh protein data
#'   choose as_is. Default: c("log1p_mean", "linear_mean", "as_is").
#' @param row_scaling Choice zscore, center, none or minmax, applied across group means per
#'   protein. Constant-row denominators are replaced by one. Default: c("zscore", "center",
#'   "none", "minmax").
#' @param colour_limit NULL derives limits from plotted values; otherwise positive finite
#'   scalar. Signed data use symmetric limits, including negative unscaled expression. Default:
#'   NULL.
#' @param colours Character color vector defining a continuous gradient; default BuPu colors are
#'   also saved in cell_qc_palettes$de_heatmap. Default: RColorBrewer::brewer.pal(9,
#'   "BuPu")[1:8].
#' @param show_gene_names Logical; display heatmap row names. Default: FALSE.
#' @param show_column_names Logical; display group column names. Default: TRUE.
#' @param show_direction Logical; show direction-block titles. Default: FALSE.
#' @param show_legend Logical; display the continuous color legend. Default: TRUE.
#' @param row_font_size Numeric row-name font size in points. Default: 8.
#' @param column_font_size Numeric column-name font size in points. Default: 11.
#' @param column_names_rot Numeric rotation of column names in degrees. Default: 90.
#' @param direction_font_size Numeric direction-block title font size in points. Default: 10.
#' @param row_gap Numeric direction-block gap in millimeters. Default: 0.
#' @param cell_height Numeric height per heatmap row in millimeters. Default: 2.
#' @param cell_width Numeric width per group column in millimeters. Default: 10.
#' @param heatmap_name NULL generates a scaling-specific legend title; otherwise character
#'   heatmap/legend name. Default: NULL.
#' @param draw_heatmap Logical; TRUE draws on the active graphics device, FALSE returns an
#'   undrawn heatmap. No output file is opened automatically. Default: TRUE.
#' @param verbose Logical; print analysis/filtering and ordering summaries. Default: TRUE.
#' @return An invisible list with heatmap (ComplexHeatmap::Heatmap object) and plot_matrix
#'   (filtered, ordered, row-scaled group-mean matrix). With draw_heatmap=TRUE, the heatmap is
#'   also drawn on the active graphics device. Column ordering is fixed; row ordering is
#'   computed within direction blocks. Intermediate gene tables are not returned.
#' @examples
#' \dontrun{
#' Heatmap_result <- plot_DE_heatmap(DE, protein_object, "Tissue", c("SI", "Colon"), gene_col = "Protein", logfc_col = "Expression_difference", assay = "imputed", mean_expression = "as_is")
#' Heatmap_result$plot_matrix
#' }
plot_DE_heatmap <- function(
    de_result,
    object,
    group_col,
    group_order,
    # DE result columns
    gene_col = NULL,
    logfc_col = "logFC",
    fdr_col = NULL,
    direction_col = "Direction",
    direction_order = NULL,
    positive_group = NULL,
    # Gene filtering
    fdr_cutoff = 0.05,
    logfc_cutoff = 0,
    expr_cutoff = NULL,
    expr_col = NULL,
    n_genes_per_direction = NULL,
    exclude_directions = c(
        "NS",
        "Not significant",
        "Non-significant",
        "Unchanged"
    ),
    # Gene ordering and clustering
    order_by = c("logFC", "adj.p"),
    cluster_rows = TRUE,
    clustering_distance = c(
        "pearson",
        "spearman",
        "euclidean"
    ),
    clustering_method = "ward.D2",
    # Expression extraction
    assay = "RNA",
    layer = "data",
    mean_expression = c(
        "log1p_mean",
        "linear_mean",
        "as_is"
    ),
    # Row scaling
    row_scaling = c(
        "zscore",
        "center",
        "none",
        "minmax"
    ),
    # Colour settings
    colour_limit = NULL,
    colours = RColorBrewer::brewer.pal(
        9, "BuPu"
    )[1:8],
    # Heatmap appearance
    show_gene_names = FALSE,
    show_column_names = TRUE,
    show_direction = FALSE,
    show_legend = TRUE,
    row_font_size = 8,
    column_font_size = 11,
    column_names_rot = 90,
    direction_font_size = 10,
    row_gap = 0,
    cell_height = 2,
    cell_width = 10,
    heatmap_name = NULL,
    # Output
    draw_heatmap = TRUE,
    verbose = TRUE
) {
    # ========================================================
    # 1. Check packages and arguments
    # ========================================================
    packages <- c(
        "SeuratObject",
        "Matrix",
        "ComplexHeatmap",
        "circlize",
        "RColorBrewer"
    )
    for (pkg in packages) {
        if (!requireNamespace(pkg, quietly = TRUE)) {
            stop(pkg, " is required.")
        }
    }
    order_by <- match.arg(order_by)
    row_scaling <- match.arg(row_scaling)
    mean_expression <- match.arg(mean_expression)
    clustering_distance <- match.arg(clustering_distance)
    group_order <- as.character(group_order)
    if (
        length(group_order) < 2L ||
        anyDuplicated(group_order) ||
        anyNA(group_order)
    ) {
        stop("Provide at least two distinct groups.")
    }
    if (is.null(positive_group)) {
        positive_group <- group_order[2]
    }
    if (
        length(positive_group) != 1L ||
        !positive_group %in% group_order
    ) {
        stop("positive_group must occur in group_order.")
    }
    if (!is.null(n_genes_per_direction)) {
        if (
            length(n_genes_per_direction) != 1L ||
            !is.finite(n_genes_per_direction) ||
            n_genes_per_direction < 1 ||
            n_genes_per_direction %% 1 != 0
        ) {
            stop(
                "n_genes_per_direction must be ",
                "a positive integer."
            )
        }
    }
    # ========================================================
    # 2. Prepare limma or edgeR results
    # ========================================================
    # Support edgeR TopTags objects
    if (inherits(de_result, "TopTags")) {
        de_result <- de_result$table
    }
    de <- as.data.frame(de_result)
    if (!nrow(de)) {
        stop("The DE result is empty.")
    }
    if (!logfc_col %in% colnames(de)) {
        stop("Cannot find logFC column: ", logfc_col)
    }
    # --------------------------------------------------------
    # 2.1. Identify adjusted P value column
    # --------------------------------------------------------
    if (is.null(fdr_col)) {
        candidates <- intersect(
            c(
                "adj.P.Val",
                "FDR",
                "padj",
                "p_val_adj",
                "adj.P"
            ),
            colnames(de)
        )
        if (!length(candidates)) {
            stop("Cannot identify adjusted P value column.")
        }
        fdr_col <- candidates[1]
    }
    if (!fdr_col %in% colnames(de)) {
        stop(
            "Cannot find adjusted P value column: ",
            fdr_col
        )
    }
    # --------------------------------------------------------
    # 2.2. Identify expression abundance column
    # --------------------------------------------------------
    if (is.null(expr_col)) {
        candidates <- intersect(
            c("AveExpr", "logCPM"),
            colnames(de)
        )
        if (length(candidates)) {
            expr_col <- candidates[1]
        }
    }
    # --------------------------------------------------------
    # 2.3. Identify gene names
    # --------------------------------------------------------
    if (is.null(gene_col)) {
        candidates <- intersect(
            c(
                "Symbol",
                "Gene",
                "gene",
                "gene_name",
                "gene_symbol",
                "symbol",
                "GeneSymbol",
                "Geneid"
            ),
            colnames(de)
        )
        if (length(candidates)) {
            gene_col <- candidates[1]
        }
    }
    if (is.null(gene_col)) {
        if (identical(
            rownames(de),
            as.character(seq_len(nrow(de)))
        )) {
            stop(
                "Cannot identify gene names. ",
                "Please specify gene_col."
            )
        }
        de$.gene <- rownames(de)
    } else {
        if (!gene_col %in% colnames(de)) {
            stop("Cannot find gene column: ", gene_col)
        }
        de$.gene <- as.character(de[[gene_col]])
    }
    de$.gene <- trimws(de$.gene)
    de$.logFC <- as.numeric(
        as.character(de[[logfc_col]])
    )
    de$.FDR <- as.numeric(
        as.character(de[[fdr_col]])
    )
    # ========================================================
    # 3. Prepare Direction information
    # ========================================================
    original_direction_order <- NULL
    if (direction_col %in% colnames(de)) {
        # Preserve the existing Direction factor levels
        if (is.factor(de[[direction_col]])) {
            original_direction_order <- trimws(
                levels(de[[direction_col]])
            )
        }
        de$.Direction <- trimws(
            as.character(de[[direction_col]])
        )
    } else {
        # Infer Direction from logFC if absent
        if (length(group_order) != 2L) {
            stop(
                "Direction must be provided when ",
                "plotting more than two groups."
            )
        }
        negative_group <- setdiff(
            group_order,
            positive_group
        )
        de$.Direction <- ifelse(
            de$.logFC > 0,
            paste0(positive_group, " higher"),
            ifelse(
                de$.logFC < 0,
                paste0(negative_group, " higher"),
                "NS"
            )
        )
        original_direction_order <- paste0(
            group_order,
            " higher"
        )
    }
    # ========================================================
    # 4. Filter differential expression results
    # ========================================================
    keep <- (
        !is.na(de$.gene) &
        nzchar(de$.gene) &
        is.finite(de$.logFC) &
        is.finite(de$.FDR) &
        !is.na(de$.Direction) &
        nzchar(de$.Direction) &
        !tolower(de$.Direction) %in%
            tolower(exclude_directions)
    )
    # Adjusted P value cutoff
    if (!is.null(fdr_cutoff)) {
        keep <- keep & de$.FDR <= fdr_cutoff
    }
    # Absolute logFC cutoff
    if (!is.null(logfc_cutoff)) {
        keep <- keep &
            abs(de$.logFC) >= logfc_cutoff
    }
    # Expression abundance cutoff
    if (!is.null(expr_cutoff)) {
        if (
            is.null(expr_col) ||
            !expr_col %in% colnames(de)
        ) {
            stop(
                "expr_cutoff was provided, but ",
                "no abundance column was found."
            )
        }
        abundance <- as.numeric(
            as.character(de[[expr_col]])
        )
        keep <- keep &
            is.finite(abundance) &
            abundance >= expr_cutoff
    }
    de <- de[which(keep), , drop = FALSE]
    if (!nrow(de)) {
        stop("No genes remain after DE filtering.")
    }
    # ========================================================
    # 5. Extract Seurat expression matrix
    # ========================================================
    metadata <- object[[]]
    if (!group_col %in% colnames(metadata)) {
        stop(
            "Cannot find metadata column: ",
            group_col
        )
    }
    if (!assay %in% names(object@assays)) {
        stop("Cannot find assay: ", assay)
    }
    # Support Seurat v4 and v5
    if (
        utils::packageVersion("SeuratObject") >=
        "5.0.0"
    ) {
        expression_matrix <- SeuratObject::GetAssayData(
            object = object,
            assay = assay,
            layer = layer
        )
    } else {
        expression_matrix <- SeuratObject::GetAssayData(
            object = object,
            assay = assay,
            slot = layer
        )
    }
    # Identify DE genes missing from Seurat
    missing_genes <- setdiff(
        unique(de$.gene),
        rownames(expression_matrix)
    )
    de <- de[
        de$.gene %in% rownames(expression_matrix),
        ,
        drop = FALSE
    ]
    if (!nrow(de)) {
        stop(
            "None of the DE genes were found ",
            "in the selected Seurat assay."
        )
    }
    # ========================================================
    # 6. Determine Direction block order
    # ========================================================
    available_directions <- unique(de$.Direction)
    if (is.null(direction_order)) {
        if (!is.null(original_direction_order)) {
            direction_order <- c(
                intersect(
                    original_direction_order,
                    available_directions
                ),
                setdiff(
                    available_directions,
                    original_direction_order
                )
            )
        } else {
            direction_order <- available_directions
        }
    } else {
        direction_order <- as.character(direction_order)
        if (anyDuplicated(direction_order)) {
            stop(
                "direction_order contains ",
                "duplicated labels."
            )
        }
        missing_directions <- setdiff(
            available_directions,
            direction_order
        )
        if (length(missing_directions)) {
            stop(
                "direction_order does not include: ",
                paste(
                    missing_directions,
                    collapse = ", "
                )
            )
        }
        direction_order <- intersect(
            direction_order,
            available_directions
        )
    }
    de$.Direction <- factor(
        de$.Direction,
        levels = direction_order
    )
    # ========================================================
    # 7. Initial gene ordering within Direction
    # ========================================================
    if (order_by == "logFC") {
        # Largest absolute logFC first
        idx <- order(
            de$.Direction,
            -abs(de$.logFC),
            de$.FDR,
            de$.gene
        )
    } else {
        # Smallest adjusted P value first
        idx <- order(
            de$.Direction,
            de$.FDR,
            -abs(de$.logFC),
            de$.gene
        )
    }
    de <- de[idx, , drop = FALSE]
    # --------------------------------------------------------
    # 7.1. Remove duplicated genes
    # --------------------------------------------------------
    duplicated_genes <- unique(
        de$.gene[duplicated(de$.gene)]
    )
    de <- de[
        !duplicated(de$.gene),
        ,
        drop = FALSE
    ]
    # --------------------------------------------------------
    # 7.2. Select top N genes per Direction
    # --------------------------------------------------------
    if (!is.null(n_genes_per_direction)) {
        idx <- split(
            seq_len(nrow(de)),
            de$.Direction,
            drop = TRUE
        )
        idx <- unlist(
            lapply(
                idx,
                head,
                n = n_genes_per_direction
            ),
            use.names = FALSE
        )
        de <- de[idx, , drop = FALSE]
    }
    de$.Direction <- droplevels(de$.Direction)
    genes <- de$.gene
    # ========================================================
    # 8. Match cells and metadata
    # ========================================================
    cells <- intersect(
        colnames(expression_matrix),
        rownames(metadata)
    )
    cell_groups <- as.character(
        metadata[cells, group_col, drop = TRUE]
    )
    keep_cells <- (
        !is.na(cell_groups) &
        cell_groups %in% group_order
    )
    cells <- cells[keep_cells]
    cell_groups <- cell_groups[keep_cells]
    cell_counts <- table(
        factor(
            cell_groups,
            levels = group_order
        )
    )
    if (any(cell_counts == 0)) {
        stop(
            "No cells found for: ",
            paste(
                names(cell_counts)[cell_counts == 0],
                collapse = ", "
            )
        )
    }
    expression_matrix <- expression_matrix[
        genes,
        cells,
        drop = FALSE
    ]
    # ========================================================
    # 9. Calculate mean expression by metadata group
    # ========================================================
    # Available options:
    #
    # log1p_mean:
    # log1p(mean(expm1(expression)))
    #
    # linear_mean:
    # mean(expm1(expression))
    #
    # as_is:
    # mean(expression)
    if (mean_expression != "as_is") {
        if (layer != "data") {
            stop(
                "log1p_mean and linear_mean assume ",
                "log1p-normalised expression. ",
                "For other layers use ",
                "mean_expression = 'as_is'."
            )
        }
        # Preserve sparse matrices
        if (inherits(
            expression_matrix,
            "sparseMatrix"
        )) {
            expression_matrix <- methods::as(
                expression_matrix,
                "dgCMatrix"
            )
            expression_matrix@x <- expm1(
                expression_matrix@x
            )
        } else {
            expression_matrix <- expm1(
                as.matrix(expression_matrix)
            )
        }
    }
    mean_mat <- do.call(
        cbind,
        lapply(group_order, function(g) {
            x <- expression_matrix[
                ,
                cell_groups == g,
                drop = FALSE
            ]
            if (inherits(x, "Matrix")) {
                Matrix::rowMeans(x)
            } else {
                rowMeans(x)
            }
        })
    )
    rownames(mean_mat) <- genes
    colnames(mean_mat) <- group_order
    if (mean_expression == "log1p_mean") {
        mean_mat <- log1p(mean_mat)
    }
    if (any(!is.finite(mean_mat))) {
        stop(
            "Mean expression matrix contains ",
            "non-finite values."
        )
    }
    # ========================================================
    # 10. Row scaling
    # ========================================================
    scaled_mat <- switch(
        row_scaling,
        # ----------------------------------------------------
        # No scaling
        # ----------------------------------------------------
        "none" = mean_mat,
        # ----------------------------------------------------
        # Row centering
        # ----------------------------------------------------
        "center" = {
            sweep(
                mean_mat,
                1,
                rowMeans(mean_mat),
                FUN = "-"
            )
        },
        # ----------------------------------------------------
        # Conventional row Z-score
        # ----------------------------------------------------
        "zscore" = {
            row_sd <- apply(
                mean_mat,
                1,
                stats::sd
            )
            row_sd[
                !is.finite(row_sd) |
                row_sd == 0
            ] <- 1
            centered <- sweep(
                mean_mat,
                1,
                rowMeans(mean_mat),
                FUN = "-"
            )
            sweep(
                centered,
                1,
                row_sd,
                FUN = "/"
            )
        },
        # ----------------------------------------------------
        # Min-max scaling: 0-1
        # ----------------------------------------------------
        "minmax" = {
            row_min <- apply(
                mean_mat,
                1,
                min
            )
            row_max <- apply(
                mean_mat,
                1,
                max
            )
            row_range <- row_max - row_min
            row_range[row_range == 0] <- 1
            shifted <- sweep(
                mean_mat,
                1,
                row_min,
                FUN = "-"
            )
            sweep(
                shifted,
                1,
                row_range,
                FUN = "/"
            )
        }
    )
    # Preserve signed values; negative ranges receive symmetric colour limits.
    plot_mat <- scaled_mat
    # ========================================================
    # 11. Hierarchical clustering within Direction blocks
    # ========================================================
    cluster_gene_block <- function(
        mat,
        distance = "pearson",
        method = "ward.D2"
    ) {
        # No clustering required for one gene
        if (nrow(mat) <= 1L) {
            return(seq_len(nrow(mat)))
        }
        # ----------------------------------------------------
        # Pearson / Spearman correlation clustering
        # ----------------------------------------------------
        if (distance %in% c("pearson", "spearman")) {
            row_sd <- apply(
                mat,
                1,
                stats::sd
            )
            # Constant expression profiles cannot
            # be used for correlation clustering
            valid <- which(
                is.finite(row_sd) &
                row_sd > 0
            )
            invalid <- setdiff(
                seq_len(nrow(mat)),
                valid
            )
            if (length(valid) <= 1L) {
                return(c(valid, invalid))
            }
            # Gene-gene correlation matrix
            cor_mat <- stats::cor(
                t(
                    mat[
                        valid,
                        ,
                        drop = FALSE
                    ]
                ),
                method = distance
            )
            # Convert correlation into Euclidean
            # chord distance:
            #
            # sqrt(2 * (1 - correlation))
            #
            # Appropriate for Ward.D2 clustering
            dist_mat <- 2 * (1 - cor_mat)
            # Avoid numerical precision errors
            dist_mat[dist_mat < 0] <- 0
            diag(dist_mat) <- 0
            dist_obj <- stats::as.dist(
                sqrt(dist_mat)
            )
            if (any(!is.finite(dist_obj))) {
                stop(
                    "Non-finite correlation ",
                    "distances encountered."
                )
            }
            # Preserve initial DE ordering if all
            # expression profiles are equivalent
            if (all(
                as.numeric(dist_obj) < 1e-7
            )) {
                return(c(valid, invalid))
            }
            hc <- stats::hclust(
                dist_obj,
                method = method
            )
            # Constant-expression genes are appended
            # after the clustered genes
            return(
                c(
                    valid[hc$order],
                    invalid
                )
            )
        }
        # ----------------------------------------------------
        # Euclidean distance clustering
        # ----------------------------------------------------
        dist_obj <- stats::dist(
            mat,
            method = "euclidean"
        )
        if (all(
            as.numeric(dist_obj) < 1e-7
        )) {
            return(seq_len(nrow(mat)))
        }
        hc <- stats::hclust(
            dist_obj,
            method = method
        )
        return(hc$order)
    }
    # --------------------------------------------------------
    # 11.1. Perform clustering
    # --------------------------------------------------------
    if (cluster_rows) {
        if (
            ncol(mean_mat) == 2L &&
            clustering_distance %in%
                c("pearson", "spearman")
        ) {
            warning(
                "Correlation clustering with only ",
                "two groups has limited resolution. ",
                "Consider Euclidean distance or ",
                "ordering by logFC."
            )
        }
        # Split genes according to Direction
        direction_indices <- split(
            seq_len(nrow(mean_mat)),
            de$.Direction,
            drop = TRUE
        )
        # Cluster independently within each Direction
        clustered_order <- unlist(
            lapply(
                direction_indices,
                function(idx) {
                    local_order <- cluster_gene_block(
                        mat = mean_mat[
                            idx,
                            ,
                            drop = FALSE
                        ],
                        distance = clustering_distance,
                        method = clustering_method
                    )
                    idx[local_order]
                }
            ),
            use.names = FALSE
        )
        # Synchronise DE result and all matrices
        de <- de[
            clustered_order,
            ,
            drop = FALSE
        ]
        mean_mat <- mean_mat[
            clustered_order,
            ,
            drop = FALSE
        ]
        scaled_mat <- scaled_mat[
            clustered_order,
            ,
            drop = FALSE
        ]
        plot_mat <- plot_mat[
            clustered_order,
            ,
            drop = FALSE
        ]
        # Final clustered gene order
        genes <- de$.gene
    }
   # ========================================================
    # 12. Define colour scale
    # ========================================================
    signed_scale <- row_scaling %in% c("center", "zscore") || any(plot_mat < 0)
    # Automatically determine colour limit
    if (is.null(colour_limit)) {
        colour_limit <- if (signed_scale) {
            max(abs(plot_mat), na.rm = TRUE)
        } else {
            max(plot_mat, na.rm = TRUE)
        }
        if (!is.finite(colour_limit) || colour_limit <= 0) {
            colour_limit <- 1
        }
    }
    if (
        length(colour_limit) != 1L ||
        !is.finite(colour_limit) ||
        colour_limit <= 0
    ) {
        stop("colour_limit must be a positive number.")
    }
    # Define colour range
    colour_min <- if (signed_scale) {
        -colour_limit
    } else {
        0
    }
    col_fun <- circlize::colorRamp2(
        seq(
            colour_min,
            colour_limit,
            length.out = length(colours)
        ),
        colours
    )
    # Legend title
    if (is.null(heatmap_name)) {
        heatmap_name <- switch(
            row_scaling,
            "none"   = "Mean expression",
            "center" = "Centered expression",
            "zscore" = "Row Z-score",
            "minmax" = "Relative expression"
        )
    }
    # ========================================================
    # 13. Prepare ordered gene information
    # ========================================================
    gene_table <- data.frame(
        Heatmap_order = seq_len(nrow(de)),
        Gene = de$.gene,
        Direction = as.character(
            de$.Direction
        ),
        logFC = de$.logFC,
        adj.P = de$.FDR,
        stringsAsFactors = FALSE
    )
    # Add original mean expression of each group
    gene_table <- cbind(
        gene_table,
        as.data.frame(mean_mat)
    )
    rownames(gene_table) <- NULL
    genes_by_direction <- split(
        genes,
        de$.Direction,
        drop = TRUE
    )
    # Check consistency before plotting
    stopifnot(
        identical(
            genes,
            rownames(mean_mat)
        ),
        identical(
            genes,
            rownames(scaled_mat)
        ),
        identical(
            genes,
            rownames(plot_mat)
        ),
        identical(
            genes,
            gene_table$Gene
        )
    )
    # ========================================================
    # 14. Generate ComplexHeatmap
    # ========================================================
    ht <- ComplexHeatmap::Heatmap(
        plot_mat,
        name = heatmap_name,
        col = col_fun,
        # ----------------------------------------------------
        # Clustering
        # ----------------------------------------------------
        # Hierarchical clustering has already
        # been performed in Section 11.
        #
        # Disable further clustering to preserve
        # the calculated order.
        cluster_rows = FALSE,
        cluster_columns = FALSE,
        cluster_row_slices = FALSE,
        cluster_column_slices = FALSE,
        show_row_dend = FALSE,
        show_column_dend = FALSE,
        row_order = seq_len(
            nrow(plot_mat)
        ),
        column_order = seq_len(
            ncol(plot_mat)
        ),
        # ----------------------------------------------------
        # Direction blocks
        # ----------------------------------------------------
        row_split = de$.Direction,
        row_title = if (show_direction) {
            levels(de$.Direction)
        } else {
            NULL
        },
        row_title_rot = 0,
        row_title_gp = grid::gpar(
            fontsize = direction_font_size,
            fontface = "plain"
        ),
        row_gap = grid::unit(
            row_gap,
            "mm"
        ),
        # ----------------------------------------------------
        # Gene names
        # ----------------------------------------------------
        show_row_names = show_gene_names,
        row_names_gp = grid::gpar(
            fontsize = row_font_size
        ),
        # ----------------------------------------------------
        # Column names
        # ----------------------------------------------------
        show_column_names = show_column_names,
        column_names_gp = grid::gpar(
            fontsize = column_font_size
        ),
        column_names_rot = column_names_rot,
        column_names_side = "bottom",
        # ----------------------------------------------------
        # Cell appearance
        # ----------------------------------------------------
        rect_gp = grid::gpar(
            col = NA
        ),
        border = FALSE,
        # ----------------------------------------------------
        # Heatmap dimensions
        # ----------------------------------------------------
        height = grid::unit(
            nrow(plot_mat) * cell_height,
            "mm"
        ),
        width = grid::unit(
            ncol(plot_mat) * cell_width,
            "mm"
        ),
        # ----------------------------------------------------
        # Legend
        # ----------------------------------------------------
        show_heatmap_legend = show_legend,
        heatmap_legend_param = list(
            title = heatmap_name,
            title_gp = grid::gpar(
                fontsize = 10,
                fontface = "plain"
            ),
            labels_gp = grid::gpar(
                fontsize = 9
            ),
            legend_height = grid::unit(
                25,
                "mm"
            )
        ),
        use_raster = FALSE
    )
    # ========================================================
    # 15. Draw heatmap
    # ========================================================
    ht_drawn <- NULL
    if (draw_heatmap) {
        ht_drawn <- ComplexHeatmap::draw(
            ht,
            heatmap_legend_side = "right"
        )
        # Verify actual displayed row order
        displayed_order <- unlist(
            ComplexHeatmap::row_order(
                ht_drawn
            ),
            use.names = FALSE
        )
        stopifnot(
            identical(
                as.integer(displayed_order),
                seq_len(nrow(plot_mat))
            )
        )
    }
    # ========================================================
    # 16. Summary
    # ========================================================
    if (verbose) {
        message(
            "\n========== DE heatmap =========="
        )
        message(
            "Total genes: ",
            length(genes)
        )
        message(
            "Initial ordering: ",
            order_by
        )
        message(
            "Row clustering: ",
            cluster_rows
        )
        if (cluster_rows) {
            message(
                "Clustering distance: ",
                clustering_distance
            )
            message(
                "Clustering method: ",
                clustering_method
            )
        }
        message(
            "Row scaling: ",
            row_scaling
        )
        message(
            "Mean expression: ",
            mean_expression
        )
        message(
            "Colour limit: ",
            round(colour_limit, 4)
        )
        message(
            "\nGenes per Direction:"
        )
        print(
            table(de$.Direction)
        )
        message(
            "\nCells per group:"
        )
        print(cell_counts)
        if (length(missing_genes)) {
            message(
                "\nGenes not found in Seurat: ",
                length(missing_genes)
            )
        }
        if (length(duplicated_genes)) {
            message(
                "Duplicated genes removed: ",
                length(duplicated_genes)
            )
        }
        message(
            "================================"
        )
    }
    # ========================================================
    # 17. Return results
    # ========================================================
    invisible(
        list(
            # Heatmap objects
            heatmap = ht,
            plot_matrix = plot_mat
            )
    )
}
