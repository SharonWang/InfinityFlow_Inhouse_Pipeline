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
