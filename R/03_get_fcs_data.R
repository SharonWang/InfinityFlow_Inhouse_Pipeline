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
