# Function guide

- Return to the [README](README.md).
- Source `InfinityFlow_Inhouse_Pipeline.R` from the repository root; this is a collection of R functions, not an installed R package.
- Setup and the complete workflow: [example script](scripts/example_workflow.R).
- Required packages: `readxl`, `stringr`, `flowCore`, `dplyr`, `tidyr`, `tibble`, `purrr`, `ggplot2` (>= 3.4.0), `scales`.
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
- Vectors preserve the category order shown above.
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
