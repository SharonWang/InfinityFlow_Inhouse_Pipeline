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
