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
