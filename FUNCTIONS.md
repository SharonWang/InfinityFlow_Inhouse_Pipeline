# Function guide

- Return to the [README](README.md).
- Source `InfinityFlow_Inhouse_Pipeline.R` from the repository root; this is a collection of R functions, not an installed R package.
- Setup and the complete workflow: [example script](scripts/example_workflow.R).
- Required packages: `readxl`, `stringr`, `flowCore`, `dplyr`, `tidyr`, `tibble`, `purrr`, `ggplot2` (>= 3.4.0), `scales`, `ggridges`.
- No functions save results automatically; save returned objects explicitly when needed.

```r
source("InfinityFlow_Inhouse_Pipeline.R")
```

## Workflow inventory

- [get_well_annotation()](#get-well-annotation) — Read a LEGENDScreen plate layout.
- [get_fcs_metadata()](#get-fcs-metadata) — Discover FCS files and parse study metadata.
- [get_fcs_data()](#get-fcs-data) — Import original FCS events with a read log.
- [get_fcs_qc()](#get-fcs-qc) — Extract technical FCS QC and channel medians.
- [annotate_fcs_metadata()](#annotate-fcs-metadata) — Match FCS metadata to annotated wells.
- [qc_cell_number()](#qc-cell-number) — Summarize cell counts and retention across biological groups.
- [qc_missing_antibodies()](#qc-missing-antibodies) — QC2: antibody and marker availability.
- [qc_isotype_availability()](#qc-isotype-availability) — QC3: matched-isotype availability and retention.
- [qc_fluorescence()](#qc-fluorescence) — QC4: fluorescence background and isotype adjustment.
- [theme_cell()](#theme-cell) — reusable plotting theme.
- [Saved palettes](#saved-palettes).

## get-well-annotation

- **Function:** `get_well_annotation()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Requires readxl and stringr. Each plate must contain exactly the expected wells. Blank and isotype wells are classified from Marker text. Antibodies match isotypes by exact Isotype text across all selected plates; ambiguous matches are left unmatched. Isotypes reference themselves. Duplicate markers are retained. Reads only; no files are written.
- **Inputs:**
  - `layout_file`: Character scalar. Path to an existing Excel workbook.
  - `plate_sheets`: NULL (default) to discover sheets matching Plate N - List; otherwise a named character vector mapping plate IDs (e.g. PlateA) to workbook sheet names. Plate numbers 1--26 map to PlateA--PlateZ.
  - `cell_range`: Character scalar. Excel range containing a header and four columns: Well, Marker, Clone, Isotype. Default "A1:D97".
  - `n_rows`: Integer scalar from 1 to 26. Number of plate rows; default 8.
  - `n_cols`: Positive integer scalar. Number of plate columns; default 12.
  - `verbose`: Logical scalar. Print plate, isotype and duplicate-marker summaries; default TRUE.
- **Output:** A data.frame with one row per well, ordered by Plate and Well, and WellID row names. Columns include plate coordinates, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype, isotype-match fields, duplicate-marker counts, merged Filename and Source_sheet. Attributes: Unmatched_isotypes (unmatched antibody rows), Duplicated_markers (all duplicated-marker antibody rows), Duplicated_marker_summary (marker counts, clones, wells and targets), Plate_summary (counts by type), Annotation_summary (overall counts), Isotype_controls (control rows), Layout_file (absolute input path), and Plate_sheets (selected mapping).

```r
Well_annotation <- get_well_annotation("data/LEGENDScreen.xlsx")
attr(Well_annotation, "Annotation_summary")
```

## get-fcs-metadata

- **Function:** `get_fcs_metadata()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Requires stringr. Expected filename: export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs. Names are standardized in memory; files are never renamed. Use matching plate IDs in the workbook and filenames. This discovers files without reading FCS events. IDs may change if the discovered file set changes.
- **Inputs:**
  - `folder_dir`: Character scalar. Existing root directory containing exported FCS files.
  - `recursive`: Logical scalar. Search subdirectories; default TRUE.
  - `tissue_patterns`: NULL (default), or named character vector of regular expressions. Names become Tissue labels. Patterns match standardized relative folders and filename stems, ignoring case; ambiguous or absent matches become NA.
  - `celltype_patterns`: NULL (default), or named regular expressions assigned to CellType using the same rules as tissue_patterns.
  - `cell_type`: NULL (default), or a single constant CellType label for all files. Cannot be combined with celltype_patterns.
  - `index_base`: Integer scalar, 0 or 1. Base of numeric row/column indices when deriving wells; default 1. Explicit WellIndex coordinates such as A01 take precedence.
  - `verbose`: Logical scalar. Print discovery, exclusion and biological annotation summaries; default TRUE.
- **Output:** A data.frame with one row per retained file and FileID row names. FileID values are sequential FCS_000001-style IDs for this discovery run. Columns: Plate, RowIndex, ColIndex, WellIndex, Well, WellID, Sample, Tissue, CellType, standardized Filename, Filename_original, Folder, Relative_folder, Relative_path, absolute Filepath, File_size_bytes, File_size_MB and Date_modified. The Excluded_files attribute records rejected filenames, paths and reasons.

```r
FCS_metadata <- get_fcs_metadata("data/fcs", tissue_patterns = c(Lung = "Lung", Spleen = "Spleen"), cell_type = "Immune")
attr(FCS_metadata, "Excluded_files")
```

## get-fcs-data

- **Function:** `get_fcs_data()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Requires flowCore. Imports with transformation = FALSE, truncate_max_range = FALSE, alter.names = FALSE and min.limit = NULL. Warnings are recorded; failed reads also trigger a summary warning. No compensation or downstream transformations are applied here. Reads only; no files are written.
- **Inputs:**
  - `FCS_metadata`: Nonempty data.frame with unique, nonmissing FileID values and unique Filepath values identifying FCS inputs.
  - `ignore_text_offset`: Logical scalar passed to flowCore::read.FCS(ignore.text.offset); default FALSE. Set TRUE only when deliberately accepting inconsistent TEXT offsets.
  - `verbose`: Logical scalar. Print progress and import summary; default TRUE.
- **Output:**
  - A named list of flowCore flowFrame objects in metadata order, keyed by FileID. Failed reads retain NULL entries.
  - empty files retain empty flowFrames. Attributes: Read_log (FileID, Filepath, Read_status, Read_error, Read_warning), Failed_files, Empty_files, Warning_files (subsets of the log), and Read_settings (reader options). Read_status is Success, Empty or Failed.

```r
FCS_data <- get_fcs_data(FCS_metadata)
attr(FCS_data, "Read_log")
```

## get-fcs-qc

- For reruns with different channels, start from freshly discovered metadata to avoid retaining obsolete `Median_*` columns.
- **Function:** `get_fcs_qc()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Requires flowCore. Later status rules override earlier ones: nonfinite measurements, channel mismatch, duplicated channels, empty, then read failed. Negative values, constant channels and channel-order differences are reported but do not alone fail QC. Medians use finite values; missing channels, failed/empty files and duplicated-channel files have NA medians. No channels are reordered and no events are changed. No files are written.
- **Inputs:**
  - `FCS_metadata`: Nonempty data.frame with unique FileID values present in FCS_data and its Read_log attribute.
  - `FCS_data`: Named list returned by get_fcs_data(), including NULL failed-read slots and its Read_log attribute.
  - `reference_file_id`: NULL (default) selects the first readable nonempty file, or a character scalar FileID identifying a readable nonempty reference for channel comparison.
  - `verbose`: Logical scalar. Print QC counts and median-expression summary; default TRUE.
- **Output:** The metadata data.frame with read log columns, N_Events, N_Channels, nonfinite/negative/constant-channel counts, channel-match flags, missing/extra channels, spillover and acquisition keyword fields, QC_status, and Median_<channel> columns. Attributes: FCS_QC (technical metrics), Failed_QC (non-Pass rows), Reference_channels, Reference_file_id, and Median_expression (FileID-indexed data.frame). Existing QC columns are replaced when rerun.

```r
FCS_metadata <- get_fcs_qc(FCS_metadata, FCS_data)
attr(FCS_metadata, "Failed_QC")
attr(FCS_metadata, "Median_expression")
```

## annotate-fcs-metadata

- **Function:** `annotate_fcs_metadata()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Matches by WellID without expanding file rows. Annotation columns are added or replaced, so the function may be rerun. Unmatched annotation values are NA. Expected well reports describe the full input before optional file exclusion. No files are read or written.
- **Inputs:**
  - `FCS_metadata`: Data.frame with WellID and unique, nonmissing FileID columns. Multiple files may share a WellID.
  - `Well_annotation`: Data.frame from get_well_annotation(), with unique nonmissing WellID, Filename, Type and well annotations.
  - `exclude_unmatched`: Logical scalar. Remove files without matching WellID after recording them in reports; default FALSE.
  - `verbose`: Logical scalar. Print matching and missing-well summaries; default TRUE.
- **Output:**
  - A data.frame keyed by FileID with Has_Well_annotation and matching annotation fields. Original Filename is preserved.
  - the annotation Filename becomes Merged_filename. Attributes: Annotation_summary (file and well counts), Unmatched_FCS (unmatched input rows), Well_without_FCS (all missing expected wells), Missing_antibodies, Missing_isotypes and Missing_blanks (type-specific missing wells).

```r
FCS_metadata <- annotate_fcs_metadata(FCS_metadata, Well_annotation)
attr(FCS_metadata, "Annotation_summary")
attr(FCS_metadata, "Missing_antibodies")
```

## qc-cell-number

- **Function:** `qc_cell_number()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R)
- **Purpose and behavior:** Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales; source theme_cell() first. Only annotated files in expected groups with Success read status, accepted technical QC and positive finite events contribute usable counts. Multiple exports per well/group are summed with a warning: confirm populations do not overlap. A well passes only if every expected group passes. Missing combinations have zero counts. No metadata rows or events are deleted and no files are written.
- **Inputs:**
  - `FCS_metadata`: Nonempty data.frame containing unique nonmissing FileID, WellID, numeric nonnegative integer N_Events (missing/nonfinite allowed but unusable), Read_status, QC_status and all group_cols.
  - `Well_annotation`: Nonempty data.frame with unique nonmissing WellID and Plate, Well, Marker, Clone, Type. Type must be Antibody, Isotype or Blank.
  - `group_cols`: Nonempty character vector of metadata columns defining biological groups; default "Tissue". Reserved QC and well columns cannot be used.
  - `expected_groups`: NULL (default) infers observed groups and warns that fully missing groups cannot be detected. For one group column, supply a character vector; otherwise supply a data.frame of expected combinations with columns matching group_cols. Row order sets plot order.
  - `min_cells`: Positive integer scalar. Minimum usable events per antibody well per group; default 50.
  - `min_isotype_cells`: Positive integer scalar. Minimum usable events per isotype well per group; default 50. Blank wells require at least one usable event.
  - `cell_cutoffs`: Numeric vector of positive integer thresholds for sensitivity summaries; default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200). Both configured minima are added automatically.
  - `colours`: NULL (default) uses the Dark 3 HCL palette, or a uniquely named character vector of group colors. Names match group labels; multiple group columns are joined with " | ". Unspecified groups keep default colors.
  - `pass_status`: Character vector of accepted technical QC_status labels; default "Pass".
  - `show_points`: Logical scalar. Add reproducibly jittered points to the cell-count plot; default TRUE.
  - `verbose`: Logical scalar. Print group, file and retention summaries; default TRUE.
- **Output:**
  - A named list: Group_summary (counts and medians by group/type).
  - File_QC (file readability/usability and usable events).
  - Well_group_counts (complete expected well-by-group grid, counts, threshold and Cell_QC_status/pass).
  - Well_counts (per-well counts, all-group pass flag and min/max balance).
  - Well_counts_wide (N_<group> columns joined to per-well summaries).
  - Cutoff_summary (retained/excluded wells by type/threshold).
  - Group_cutoff_summary (retention by group/type/threshold).
  - Low_cell_groups.
  - Failed_cell_wells.
  - Multiple_exports (well/group rows with multiple files).
  - Unannotated_FCS.
  - Unexpected_group_FCS.
  - plots (Cell_counts, Cell_cutoff, Group_cutoff, Group_balance and Pairwise_counts ggplots.
  - the latter is NULL unless exactly two groups).
  - Settings (group columns, expected-group table, minima, cutoffs, resolved colors and accepted QC statuses).

```r
Cell_QC <- qc_cell_number(FCS_metadata, Well_annotation, expected_groups = c("Lung", "Spleen"))
Cell_QC$Group_summary
print(Cell_QC$plots$Cell_counts)
```

## qc-missing-antibodies

- **Function:** `qc_missing_antibodies()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R).
- **Behavior:** Requires dplyr, tidyr, stringr and ggplot2. Evaluates antibody availability independently of minimum cell thresholds: any positive usable count is Available, including low-cell wells. Missing FCS, failed reads, empty exports and technical failures remain distinct. Marker names are grouped ignoring case and repeated whitespace; individual wells and clones are retained. Coverage is complete only when every expected group has usable cells. No input objects are modified and no files are written.
- **Inputs:**
  - `Cell_number_QC`: List returned by qc_cell_number(), including the complete Well_group_counts grid, Well_counts and Settings$expected_groups. Counts must describe all expected groups for every antibody well.
  - `show_clone`: Logical scalar; default TRUE. Include clone names in missing-antibody plot labels.
  - `verbose`: Logical scalar; default TRUE. Print overall, group, plate and marker coverage reports.
- **Outputs:**
  - `Overall_summary`: One-row antibody-well coverage totals and complete-coverage percentage.
  - `Coverage_summary`: Expected, observed, usable and unavailable antibody counts and percentages by group.
  - `Plate_coverage`: Complete and incomplete antibody counts by plate.
  - `Antibody_group_QC`: One row per antibody well/group with Availability_status, Has_FCS and Has_usable_cells.
  - `Antibody_coverage`: Per-well coverage status, group counts, event totals, group-name reports and wide group-specific event/status columns.
  - `Missing_antibodies`: Antibody wells without any FCS in any expected group.
  - `Partially_missing_antibodies`: Antibody wells missing FCS in some expected groups.
  - `Missing_antibody_groups`: Individual antibody/group combinations with no FCS.
  - `Unusable_antibody_groups`: Antibody/group combinations with exports but no usable cells.
  - `Unusable_antibodies`: Wells with at least one existing but unusable group export.
  - `Incomplete_antibodies`: All wells without complete usable coverage.
  - `Available_antibodies`: Wells with usable cells in every expected group, regardless of cell-count cutoff.
  - `Marker_coverage`: Per-biological-marker coverage across all associated antibody wells and clones.
  - `Marker_coverage_summary`: Counts of biological markers in each availability category.
  - `Missing_markers`: Biological markers for which every associated antibody well lacks FCS.
  - `Markers_without_complete_antibody`: Markers with no antibody well usable across all expected groups.
  - `Duplicated_marker_coverage`: Marker coverage rows with more than one antibody well.
  - `plots`: Named ggplot list: Antibody_coverage, Plate_coverage, Missing_antibodies and Marker_coverage. Missing_antibodies is NULL when coverage is complete.
  - `Settings`: Expected group order, show_clone and status_colours.

```r
Missing_QC <- qc_missing_antibodies(Cell_QC)
Missing_QC$Missing_markers
print(Missing_QC$plots$Antibody_coverage)
```

## qc-isotype-availability

- **Function:** `qc_isotype_availability()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R).
- **Behavior:** Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales. Re-evaluates antibody and isotype cell thresholds without rerunning QC1. Isotypes must reference themselves and have a nonblank Isotype annotation. Antibody-to-control links require exact Isotype text, Infinity target and well mapping. A control must pass in every expected group; an antibody passes combined QC only if its own cell QC and its exact control both pass. No input objects are modified and no files are written.
- **Inputs:**
  - `Cell_number_QC`: List from qc_cell_number(), containing Well_group_counts and Settings. The well/group grid must match Well_annotation exactly.
  - `Well_annotation`: Data.frame from get_well_annotation(). Required columns: WellID, Plate, Well, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype, Isotype_WellID and Isotype_match_status. WellID and Infinity_target must be unique and nonmissing.
  - `min_cells`: NULL (default) inherits the QC1 antibody threshold; otherwise a positive integer scalar specifying minimum usable antibody events per group.
  - `min_isotype_cells`: NULL (default) inherits the QC1 isotype threshold; otherwise a positive integer scalar specifying minimum usable isotype events per group.
  - `isotype_cutoffs`: Numeric vector of positive integer thresholds for isotype sensitivity analysis. Default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200); the configured min_isotype_cells is always included.
  - `colours`: NULL (default) inherits QC1 group colours. Otherwise a uniquely named character vector matching expected group labels. Unspecified groups retain Dark 3 HCL colours.
  - `show_clone`: Logical scalar; default TRUE. Include clone names in isotype plot labels.
  - `verbose`: Logical scalar; default TRUE. Print isotype status, antibody losses and cutoff summaries.
- **Outputs:**
  - `Overall_summary`: One-row isotype availability, antibody cell-pass, loss and combined-retention counts.
  - `Group_summary`: Isotype count, missing/low-cell/pass counts, total cells and median cells by group.
  - `Isotype_overview`: Per-control annotations, self-reference validity, own/control QC, wide group counts/statuses and impact on associated antibodies.
  - `Isotype_group_QC`: Per-control/group counts, cell QC and all-group control validity/status.
  - `Isotype_impact`: Associated, lost and retained antibody counts and marker names for each exactly matched control.
  - `Antibody_isotype_QC`: Per-antibody own QC, exact-match flag, matched control counts/status, Combined_QC_pass/status and Lost_due_to_isotype.
  - `Missing_isotypes`: Controls with no FCS in any group.
  - `Partially_missing_isotypes`: Controls with exports in some but not all expected groups.
  - `Missing_isotype_groups`: Control/group rows without FCS.
  - `Low_cell_isotype_groups`: Control/group rows below the current isotype cell threshold.
  - `Failed_isotypes`: Controls failing cell QC or reference-annotation validation.
  - `Available_isotypes`: Valid controls passing in every group.
  - `Antibodies_without_exact_isotype`: Antibodies without a valid exact control mapping.
  - `Antibodies_lost_due_to_isotype`: Antibodies passing their own cell QC but failing matched-isotype requirements.
  - `Antibodies_with_failed_matched_isotype`: Own-cell-pass antibodies with an exact match whose control fails QC.
  - `Cutoff_summary`: Isotype and antibody retention across isotype cutoffs while holding the antibody threshold fixed.
  - `plots`: Named ggplot list: Isotype_counts, Isotype_availability, Isotype_impact, Isotype_cutoff and Isotype_retention. Control-specific plots may be NULL when there are no controls.
  - `Settings`: Expected group labels, effective antibody/isotype thresholds, cutoff vector, resolved colours and show_clone.

```r
Isotype_QC <- qc_isotype_availability(Cell_QC, Well_annotation)
Isotype_QC$Antibodies_lost_due_to_isotype
print(Isotype_QC$plots$Isotype_cutoff)
```

## qc-fluorescence

- **Function:** `qc_fluorescence()`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R).
- **Behavior:** Requires dplyr, tidyr, tibble, purrr, ggplot2, ggridges and flowCore when FCS_data is supplied. Uses technically usable files, retaining low-cell wells for descriptive QC. Metadata-only medians are unweighted medians of file medians and may differ from pooled-cell medians. Ridgelines represent distributions of well medians, not individual-cell distributions; singleton groups are points and no density is fitted. Across-blank-well and within-blank-well Spearman associations are descriptive threshold flags, not significance tests. Isotype-adjusted arcsinh expression is asinh(antibody median/cofactor) minus asinh(isotype median/cofactor); it is not the arcsinh of a raw difference. Pair_group_pass is per-group cell adequacy; Combined_QC_pass additionally requires all-group QC3 retention. Two-group differences use the second expected group minus the first. No files are written and original flowFrames are unchanged.
- **Inputs:**
  - `Cell_number_QC`: List from qc_cell_number(), including File_QC with File_usable, FileID, Group, WellID, N_Events and Median_<channel> columns, Well_group_counts and Settings. At least one technically usable FCS file is required.
  - `Isotype_QC`: List from qc_isotype_availability(), including Antibody_isotype_QC, Isotype_overview and Settings. Expected groups must agree with QC1; effective cell thresholds are inherited from this object.
  - `FCS_data`: NULL (default) summarizes the available per-file median columns without accessing events. Supply the FileID-named flowFrame list from get_fcs_data() for exact pooled-cell medians, within-well IQRs and cellular blank-well correlations. Events and channels must agree with QC1 metadata.
  - `exploratory_channel`: Character scalar naming the channel used for background and isotype comparisons; default "PE-A".
  - `channels`: NULL (default) selects all Median_<channel> metadata columns. Otherwise a character vector of at least two available channel names including exploratory_channel. Selected channels must also exist in every supplied usable flowFrame.
  - `cofactor`: Positive finite numeric scalar; default 150. Transform well medians using asinh(median / cofactor). Applied only to returned summaries; original events are unchanged.
  - `background_cor_cutoff`: Numeric scalar from 0 to 1; default 0.7. Flag background associations when the absolute Spearman correlation meets this threshold.
  - `min_correlation_wells`: Integer scalar at least 3; default 5. Minimum finite blank-well pairs for across-well correlation and minimum evaluable wells for a within-well summary flag.
  - `min_correlation_cells`: Integer scalar at least 3; default 30. Minimum paired finite cells for each within-blank-well Spearman correlation; used only with FCS_data.
  - `colours`: NULL (default) inherits QC1 group colours; otherwise a uniquely named vector of group colours. Unspecified groups keep Dark 3 HCL colours.
  - `show_points`: Logical scalar; default TRUE. Add jittered points to the isotype-adjusted signal plot.
  - `ridge_scale`: Positive numeric scalar; default 0.90. Maximum displayed ridge height, normalized within each channel.
  - `ridge_alpha`: Numeric scalar from 0 to 1; default 0.40. Ridgeline fill opacity.
  - `ridge_bw_adjust`: Positive numeric scalar; default 0.8. Multiplier for a common density bandwidth calculated per channel across groups and well types.
  - `ridge_ncol`: Positive integer scalar; default 4. Number of columns in the all-channel ridgeline facets.
  - `ridge_show_median`: Logical scalar; default TRUE. Draw median ticks for group/type distributions.
  - `ridge_type_order`: Character vector containing Blank, Isotype and Antibody exactly once; default c("Blank", "Isotype", "Antibody"). Sets vertical ridge order.
  - `verbose`: Logical scalar; default TRUE. Print progress, fluorescence summaries, associations and ridgeline sample sizes.
- **Outputs:**
  - `Overall_summary`: One-row median method, usable-file/well/channel counts, control availability and direction-reversal totals.
  - `Well_expression`: One row per usable well/group/channel: counts, raw and arcsinh median, median method, finite-cell count, cellular IQR and constant-channel flag. Cellular diagnostics are NA in metadata-only mode.
  - `Exploratory_expression`: Well_expression restricted to the exploratory channel.
  - `Fluorescence_summary`: Exploratory-channel well counts, cell totals, medians and between-well IQRs by group/type.
  - `Channel_summary`: Group/type/channel medians, between-well IQRs, median cellular IQR and constant-channel counts.
  - `Blank_expression`: Exploratory-channel rows for usable blank wells.
  - `Isotype_expression`: Exploratory-channel control rows joined to QC3 annotations, validity and impact counts.
  - `Antibody_expression`: Exploratory-channel rows for usable antibody wells.
  - `Blank_well_correlations`: Across-well Spearman correlations between exploratory and other channel medians, finite pair counts and association flags by group/channel.
  - `Blank_cell_correlations`: Per-blank-well/group/channel cellular Spearman correlations and paired-cell counts; empty in metadata-only mode.
  - `Blank_cell_cor_summary`: Group/channel summaries of cellular blank-well correlations, evaluable-well counts, median rho and absolute rho, IQR, high-correlation fraction and flags.
  - `Background_correlations`: Combined across-well and within-well summaries with Analysis, N_Wells, Rho and Background_associated.
  - `Background_associated_channels`: Rows of Background_correlations meeting association criteria.
  - `Isotype_adjusted_expression`: Per-antibody/group raw and arcsinh antibody/control medians, differences, cell counts, exact-match/usable-control flags, Pair_group_pass and Expression_status.
  - `Adjusted_expression_summary`: Group counts of matched controls, adequate pairs, finite adjusted signals and above/below-isotype signals, plus median adjusted arcsinh expression.
  - `Group_comparison`: For exactly two groups, per-antibody raw/adjusted second-minus-first differences, control differences, pass flags and direction changes; NULL otherwise.
  - `Reversed_markers`: Both-group-pass, combined-QC-pass antibody wells reversing direction after adjustment; NULL unless exactly two groups.
  - `Ridgeline_summary`: Group/type/channel well support, finite counts, median arcsinh signal and density-support flags; 2--4 finite wells is low density support; fewer than two has no fitted density.
  - `plots`: Named ggplot list: Exploratory_fluorescence, All_channels, Isotype_background, Background_correlations, Blank_cell_correlations, Isotype_adjusted_signal and Raw_vs_adjusted. Plots without evaluable data may be NULL.
  - `Settings`: Effective exploratory/selected channels, cofactor, expected groups, inherited cell thresholds, correlation cutoffs, use_pooled_cells, resolved colours and all ridge settings.

```r
Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC, FCS_data = FCS_data, exploratory_channel = "PE-A")
Fluorescence_QC$Background_associated_channels
print(Fluorescence_QC$plots$All_channels)
```

## theme-cell

- **Function:** `theme_cell(base_size = 14)`
- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R).
- **Input:** `base_size` — positive finite text size in points, default 14.
- **Output:**
  - a ggplot2 theme.
  - no files or global theme settings are changed.
- **Style:** classic axes; centered bold title; centered subtitle; dark axis text; bold x-axis and facet labels; top legend without title.

```r
ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
  ggplot2::geom_point() + theme_cell(base_size = 14)
```

## Saved palettes

- **Source:** [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R); palettes load with the functions.
- `well_type`: Antibody = `#8C96C6`; Isotype = `#69A9A4`.
- `qc_status`: Failed = `#D87A91`; Passed = `#69A9A4`.
- `accents`: threshold = `#B74758`; axis_text = `#333333`.
- QC2 palettes: `antibody_availability`, `antibody_coverage`, `marker_coverage`.
- QC3 palettes: `isotype_status`, `isotype_impact`, `isotype_cutoff`.
- QC4 scales: `background_correlation` (low/mid/high/missing anchors) and `adjustment_direction`.
- Inspect named values with `cell_qc_palettes$antibody_availability`, for example.
- Vectors preserve the supplied category order.
- These preserve the supplied colors; QC plots use the same values internally.
- Biological group colors default to `grDevices::hcl.colors(..., "Dark 3")`; override with `colours` and retrieve the resolved palette from `Cell_QC$Settings$colours`.

```r
source("InfinityFlow_Inhouse_Pipeline.R")
cell_qc_palettes$well_type
# Add to a plot mapping colour to the Antibody/Isotype well type:
# p + ggplot2::scale_colour_manual(values = cell_qc_palettes$well_type)
# Add to a plot mapping colour to Failed/Passed:
# p + ggplot2::scale_colour_manual(values = cell_qc_palettes$qc_status)
```
