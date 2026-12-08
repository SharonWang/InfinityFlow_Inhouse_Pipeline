# Function guide

- Return to the [README](README.md).
- Source `InfinityFlow_Inhouse_Pipeline.R` from the repository root; this is a collection of R functions, not an installed R package.
- Setup and the complete workflow: [example script](scripts/example_workflow.R).
- Required packages: `readxl`, `stringr`, `flowCore`, `dplyr`, `tidyr`, `tibble`, `purrr`, `ggplot2` (>= 3.4.0), `scales`, `ggridges`, `Biobase`.
- `merge_fcs_for_infinityflow()` writes merged FCS files to its requested output directory. Other functions return objects without saving them; save reports and metadata explicitly when needed.

```r
source("InfinityFlow_Inhouse_Pipeline.R")
```

## Workflow inventory

### 1. Input annotation and import

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 01 | [`get_well_annotation()`](#get-well-annotation) | Before FCS annotation | LEGENDScreen Excel layout | Well annotation, isotype matches and layout reports |
| 02 | [`get_fcs_metadata()`](#get-fcs-metadata) | Before reading events | FCS export folder and study-label patterns | File metadata, well coordinates and discovery reports |
| 03 | [`get_fcs_data()`](#get-fcs-data) | After file discovery | FCS metadata | FileID-named flowFrames and read logs |
| 04 | [`get_fcs_qc()`](#get-fcs-qc) | After event import | FCS metadata and flowFrames | Technical QC, channel medians and failure reports |
| 05 | [`annotate_fcs_metadata()`](#annotate-fcs-metadata) | Before input QC | FCS metadata and well annotation | Antibody-annotated metadata and unmatched-well reports |

### 2. Input QC and antibody selection — notebook 01

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 06 | [`qc_cell_number()`](#qc-cell-number) | Input QC1: assess cell retention | Annotated metadata, layout and expected groups | Cell-count tables, retention summaries and plots |
| 07 | [`qc_missing_antibodies()`](#qc-missing-antibodies) | Input QC2: check coverage | Cell-number QC | Antibody/marker availability reports and plots |
| 08 | [`qc_isotype_availability()`](#qc-isotype-availability) | Input QC3: verify matched controls | Cell-number QC and layout | Isotype availability, control QC and retention reports |
| 09 | [`qc_fluorescence()`](#qc-fluorescence) | Input QC4: inspect background | Cell-number QC, isotype QC and optional flowFrames | Fluorescence summaries, background associations and plots |
| 10 | [`qc_plate_layout()`](#qc-plate-layout) | Input QC5: inspect spatial patterns | Cell-number, missing-antibody, isotype and fluorescence QC | Plate maps and preliminary eligibility |
| 11 | [`qc_antibody_selection()`](#qc-antibody-selection) | Input QC6: finalize selected wells | Cell-number QC, isotype QC and layout; optional fluorescence QC | Selected metadata, target mapping, required controls and merge manifest |

### 3. InfinityFlow input preparation — notebook 01

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 12 | [`merge_fcs_for_infinityflow()`](#merge-fcs-for-infinityflow) | After final antibody selection | Selected flowFrames, selected metadata and InfinityFlow annotation | Merged FCS files, EventKey provenance and export validation |
| 13 | [`get_backbone_specification()`](#get-backbone-specification) | Before InfinityFlow fitting | Merged FCS directory | Channel/marker table; manually assign backbone, exploratory and discard roles |

### 4. Prediction QC — after fitting in notebook 02

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 14 | [`qc_cell_recovery()`](#qc-cell-recovery) | Post-fit QC1: verify event identity | InfinityFlow intermediates, cell provenance and raw predictions | Recovery, train/test separation and group-composition reports |
| 15 | [`qc_prediction_accuracy()`](#qc-prediction-accuracy) | Post-fit QC2: assess held-out predictions | Recovery QC, raw predictions, transformed measurements and annotation | Held-out correlations, predictive R2, errors, SD ratios and optional AUC |
| 16 | [`plot_prediction_targets()`](#plot-prediction-targets) | After prediction accuracy QC | Prediction-accuracy QC and selected targets | Measured-versus-predicted target plots |
| 17 | [`qc_background_correction()`](#qc-background-correction) | Post-fit QC3: inspect isotype correction | Recovery/accuracy QC, measurements, raw/corrected predictions and annotation | Correction validation, staining support, residual association and variance reports |
| 18 | [`plot_background_targets()`](#plot-background-targets) | After background correction QC | Background/recovery QC, raw/corrected predictions and targets | Matched-cell plots before and after correction |
| 19 | [`qc_group_difference()`](#qc-group-difference) | Post-fit QC4: compare tissue effects | Recovery/accuracy/background QC, measurements, predictions and annotation | Measured/predicted effect concordance and supported candidate tables |
| 20 | [`plot_tissue_signature_candidates()`](#plot-tissue-signature-candidates) | After tissue-difference QC | Group-difference QC and top_n | Ranked preliminary tissue-associated protein plot |
| 21 | [`qc_backbone_robustness()`](#qc-backbone-robustness) | Optional post-fit QC5: compare two models | Full and independently fitted screened runs, their QC and predictions | Shared-held-out robustness classes and supported feature sets |

### 5. Differential protein expression — notebook 03

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 22 | [`limma_protein_pairwise()`](#limma-protein-pairwise) | After constructing the Seurat protein object | Seurat assay, groups and optional biological-sample/pairing metadata | Limma effect estimates, BH FDR, direction and analysis settings |
| 23 | [`plot_DE_heatmap()`](#plot-de-heatmap) | After selecting DE proteins | DE results and matching Seurat cells | Direction-organized heatmap and scaled group-mean matrix |

### 6. Shared plotting utilities

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 24 | [`theme_cell()`](#theme-cell) | When styling ggplot figures at any stage | Base font size | Reusable ggplot2 theme |

## 1. Input annotation and import

### get-well-annotation

| Aspect | Description |
|---|---|
| Function | `get_well_annotation()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Requires readxl and stringr. Each plate must contain exactly the expected wells. Blank and isotype wells are classified from Marker text. Antibodies match isotypes by exact Isotype text across all selected plates; ambiguous matches are left unmatched. Isotypes reference themselves. Duplicate markers are retained. Reads only; no files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `layout_file` | Character scalar. Path to an existing Excel workbook. |
| `plate_sheets` | NULL (default) to discover sheets matching Plate N - List; otherwise a named character vector mapping plate IDs (e.g. PlateA) to workbook sheet names. Plate numbers 1--26 map to PlateA--PlateZ. |
| `cell_range` | Character scalar. Excel range containing a header and four columns: Well, Marker, Clone, Isotype. Default "A1:D97". |
| `n_rows` | Integer scalar from 1 to 26. Number of plate rows; default 8. |
| `n_cols` | Positive integer scalar. Number of plate columns; default 12. |
| `verbose` | Logical scalar. Print plate, isotype and duplicate-marker summaries; default TRUE. |

| Aspect | Description |
|---|---|
| Output | A data.frame with one row per well, ordered by Plate and Well, and WellID row names. Columns include plate coordinates, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype, isotype-match fields, duplicate-marker counts, merged Filename and Source_sheet. Attributes: Unmatched_isotypes (unmatched antibody rows), Duplicated_markers (all duplicated-marker antibody rows), Duplicated_marker_summary (marker counts, clones, wells and targets), Plate_summary (counts by type), Annotation_summary (overall counts), Isotype_controls (control rows), Layout_file (absolute input path), and Plate_sheets (selected mapping). |

```r
Well_annotation <- get_well_annotation("data/LEGENDScreen.xlsx")
attr(Well_annotation, "Annotation_summary")
```

### get-fcs-metadata

| Aspect | Description |
|---|---|
| Function | `get_fcs_metadata()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Requires stringr. Expected filename: export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs. Names are standardized in memory; files are never renamed. Use matching plate IDs in the workbook and filenames. This discovers files without reading FCS events. IDs may change if the discovered file set changes. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `folder_dir` | Character scalar. Existing root directory containing exported FCS files. |
| `recursive` | Logical scalar. Search subdirectories; default TRUE. |
| `tissue_patterns` | NULL (default), or named character vector of regular expressions. Names become Tissue labels. Patterns match standardized relative folders and filename stems, ignoring case; ambiguous or absent matches become NA. |
| `celltype_patterns` | NULL (default), or named regular expressions assigned to CellType using the same rules as tissue_patterns. |
| `cell_type` | NULL (default), or a single constant CellType label for all files. Cannot be combined with celltype_patterns. |
| `index_base` | Integer scalar, 0 or 1. Base of numeric row/column indices when deriving wells; default 1. Explicit WellIndex coordinates such as A01 take precedence. |
| `verbose` | Logical scalar. Print discovery, exclusion and biological annotation summaries; default TRUE. |

| Aspect | Description |
|---|---|
| Output | A data.frame with one row per retained file and FileID row names. FileID values are sequential FCS_000001-style IDs for this discovery run. Columns: Plate, RowIndex, ColIndex, WellIndex, Well, WellID, Sample, Tissue, CellType, standardized Filename, Filename_original, Folder, Relative_folder, Relative_path, absolute Filepath, File_size_bytes, File_size_MB and Date_modified. The Excluded_files attribute records rejected filenames, paths and reasons. |

```r
FCS_metadata <- get_fcs_metadata("data/fcs", tissue_patterns = c(Lung = "Lung", Spleen = "Spleen"), cell_type = "Immune")
attr(FCS_metadata, "Excluded_files")
```

### get-fcs-data

| Aspect | Description |
|---|---|
| Function | `get_fcs_data()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Requires flowCore. Imports with transformation = FALSE, truncate_max_range = FALSE, alter.names = FALSE and min.limit = NULL. Warnings are recorded; failed reads also trigger a summary warning. No compensation or downstream transformations are applied here. Reads only; no files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `FCS_metadata` | Nonempty data.frame with unique, nonmissing FileID values and unique Filepath values identifying FCS inputs. |
| `ignore_text_offset` | Logical scalar passed to flowCore::read.FCS(ignore.text.offset); default FALSE. Set TRUE only when deliberately accepting inconsistent TEXT offsets. |
| `verbose` | Logical scalar. Print progress and import summary; default TRUE. |

| Aspect | Description |
|---|---|
| Output | A named list of flowCore flowFrame objects in metadata order, keyed by FileID. Failed reads retain NULL entries.<br>empty files retain empty flowFrames. Attributes: Read_log (FileID, Filepath, Read_status, Read_error, Read_warning), Failed_files, Empty_files, Warning_files (subsets of the log), and Read_settings (reader options). Read_status is Success, Empty or Failed. |

```r
FCS_data <- get_fcs_data(FCS_metadata)
attr(FCS_data, "Read_log")
```

### get-fcs-qc


- For reruns with different channels, start from freshly discovered metadata to avoid retaining obsolete `Median_*` columns.

| Aspect | Description |
|---|---|
| Function | `get_fcs_qc()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Requires flowCore. Later status rules override earlier ones: nonfinite measurements, channel mismatch, duplicated channels, empty, then read failed. Negative values, constant channels and channel-order differences are reported but do not alone fail QC. Medians use finite values; missing channels, failed/empty files and duplicated-channel files have NA medians. No channels are reordered and no events are changed. No files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `FCS_metadata` | Nonempty data.frame with unique FileID values present in FCS_data and its Read_log attribute. |
| `FCS_data` | Named list returned by get_fcs_data(), including NULL failed-read slots and its Read_log attribute. |
| `reference_file_id` | NULL (default) selects the first readable nonempty file, or a character scalar FileID identifying a readable nonempty reference for channel comparison. |
| `verbose` | Logical scalar. Print QC counts and median-expression summary; default TRUE. |

| Aspect | Description |
|---|---|
| Output | The metadata data.frame with read log columns, N_Events, N_Channels, nonfinite/negative/constant-channel counts, channel-match flags, missing/extra channels, spillover and acquisition keyword fields, QC_status, and Median_<channel> columns. Attributes: FCS_QC (technical metrics), Failed_QC (non-Pass rows), Reference_channels, Reference_file_id, and Median_expression (FileID-indexed data.frame). Existing QC columns are replaced when rerun. |

```r
FCS_metadata <- get_fcs_qc(FCS_metadata, FCS_data)
attr(FCS_metadata, "Failed_QC")
attr(FCS_metadata, "Median_expression")
```

### annotate-fcs-metadata

| Aspect | Description |
|---|---|
| Function | `annotate_fcs_metadata()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Matches by WellID without expanding file rows. Annotation columns are added or replaced, so the function may be rerun. Unmatched annotation values are NA. Expected well reports describe the full input before optional file exclusion. No files are read or written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `FCS_metadata` | Data.frame with WellID and unique, nonmissing FileID columns. Multiple files may share a WellID. |
| `Well_annotation` | Data.frame from get_well_annotation(), with unique nonmissing WellID, Filename, Type and well annotations. |
| `exclude_unmatched` | Logical scalar. Remove files without matching WellID after recording them in reports; default FALSE. |
| `verbose` | Logical scalar. Print matching and missing-well summaries; default TRUE. |

| Aspect | Description |
|---|---|
| Output | A data.frame keyed by FileID with Has_Well_annotation and matching annotation fields. Original Filename is preserved.<br>the annotation Filename becomes Merged_filename. Attributes: Annotation_summary (file and well counts), Unmatched_FCS (unmatched input rows), Well_without_FCS (all missing expected wells), Missing_antibodies, Missing_isotypes and Missing_blanks (type-specific missing wells). |

```r
FCS_metadata <- annotate_fcs_metadata(FCS_metadata, Well_annotation)
attr(FCS_metadata, "Annotation_summary")
attr(FCS_metadata, "Missing_antibodies")
```

## 2. Input QC and antibody selection — notebook 01

### qc-cell-number

| Aspect | Description |
|---|---|
| Function | `qc_cell_number()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R) |
| Purpose and behavior | Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales; source theme_cell() first. Only annotated files in expected groups with Success read status, accepted technical QC and positive finite events contribute usable counts. Multiple exports per well/group are summed with a warning: confirm populations do not overlap. A well passes only if every expected group passes. Missing combinations have zero counts. No metadata rows or events are deleted and no files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `FCS_metadata` | Nonempty data.frame containing unique nonmissing FileID, WellID, numeric nonnegative integer N_Events (missing/nonfinite allowed but unusable), Read_status, QC_status and all group_cols. |
| `Well_annotation` | Nonempty data.frame with unique nonmissing WellID and Plate, Well, Marker, Clone, Type. Type must be Antibody, Isotype or Blank. |
| `group_cols` | Nonempty character vector of metadata columns defining biological groups; default "Tissue". Reserved QC and well columns cannot be used. |
| `expected_groups` | NULL (default) infers observed groups and warns that fully missing groups cannot be detected. For one group column, supply a character vector; otherwise supply a data.frame of expected combinations with columns matching group_cols. Row order sets plot order. |
| `min_cells` | Positive integer scalar. Minimum usable events per antibody well per group; default 50. |
| `min_isotype_cells` | Positive integer scalar. Minimum usable events per isotype well per group; default 50. Blank wells require at least one usable event. |
| `cell_cutoffs` | Numeric vector of positive integer thresholds for sensitivity summaries; default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200). Both configured minima are added automatically. |
| `colours` | NULL (default) uses the Dark 3 HCL palette, or a uniquely named character vector of group colors. Names match group labels; multiple group columns are joined with " &#124; ". Unspecified groups keep default colors. |
| `pass_status` | Character vector of accepted technical QC_status labels; default "Pass". |
| `show_points` | Logical scalar. Add reproducibly jittered points to the cell-count plot; default TRUE. |
| `verbose` | Logical scalar. Print group, file and retention summaries; default TRUE. |

| Aspect | Description |
|---|---|
| Output | A named list: Group_summary (counts and medians by group/type).<br>File_QC (file readability/usability and usable events).<br>Well_group_counts (complete expected well-by-group grid, counts, threshold and Cell_QC_status/pass).<br>Well_counts (per-well counts, all-group pass flag and min/max balance).<br>Well_counts_wide (N_<group> columns joined to per-well summaries).<br>Cutoff_summary (retained/excluded wells by type/threshold).<br>Group_cutoff_summary (retention by group/type/threshold).<br>Low_cell_groups.<br>Failed_cell_wells.<br>Multiple_exports (well/group rows with multiple files).<br>Unannotated_FCS.<br>Unexpected_group_FCS.<br>plots (Cell_counts, Cell_cutoff, Group_cutoff, Group_balance and Pairwise_counts ggplots.<br>the latter is NULL unless exactly two groups).<br>Settings (group columns, expected-group table, minima, cutoffs, resolved colors and accepted QC statuses). |

```r
Cell_QC <- qc_cell_number(FCS_metadata, Well_annotation, expected_groups = c("Lung", "Spleen"))
Cell_QC$Group_summary
print(Cell_QC$plots$Cell_counts)
```

### qc-missing-antibodies

| Aspect | Description |
|---|---|
| Function | `qc_missing_antibodies()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, stringr and ggplot2. Evaluates antibody availability independently of minimum cell thresholds: any positive usable count is Available, including low-cell wells. Missing FCS, failed reads, empty exports and technical failures remain distinct. Marker names are grouped ignoring case and repeated whitespace; individual wells and clones are retained. Coverage is complete only when every expected group has usable cells. No input objects are modified and no files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_number_QC` | List returned by qc_cell_number(), including the complete Well_group_counts grid, Well_counts and Settings$expected_groups. Counts must describe all expected groups for every antibody well. |
| `show_clone` | Logical scalar; default TRUE. Include clone names in missing-antibody plot labels. |
| `verbose` | Logical scalar; default TRUE. Print overall, group, plate and marker coverage reports. |

| Aspect | Description |
|---|---|
| Outputs | `Overall_summary`: One-row antibody-well coverage totals and complete-coverage percentage.<br>`Coverage_summary`: Expected, observed, usable and unavailable antibody counts and percentages by group.<br>`Plate_coverage`: Complete and incomplete antibody counts by plate.<br>`Antibody_group_QC`: One row per antibody well/group with Availability_status, Has_FCS and Has_usable_cells.<br>`Antibody_coverage`: Per-well coverage status, group counts, event totals, group-name reports and wide group-specific event/status columns.<br>`Missing_antibodies`: Antibody wells without any FCS in any expected group.<br>`Partially_missing_antibodies`: Antibody wells missing FCS in some expected groups.<br>`Missing_antibody_groups`: Individual antibody/group combinations with no FCS.<br>`Unusable_antibody_groups`: Antibody/group combinations with exports but no usable cells.<br>`Unusable_antibodies`: Wells with at least one existing but unusable group export.<br>`Incomplete_antibodies`: All wells without complete usable coverage.<br>`Available_antibodies`: Wells with usable cells in every expected group, regardless of cell-count cutoff.<br>`Marker_coverage`: Per-biological-marker coverage across all associated antibody wells and clones.<br>`Marker_coverage_summary`: Counts of biological markers in each availability category.<br>`Missing_markers`: Biological markers for which every associated antibody well lacks FCS.<br>`Markers_without_complete_antibody`: Markers with no antibody well usable across all expected groups.<br>`Duplicated_marker_coverage`: Marker coverage rows with more than one antibody well.<br>`plots`: Named ggplot list: Antibody_coverage, Plate_coverage, Missing_antibodies and Marker_coverage. Missing_antibodies is NULL when coverage is complete.<br>`Settings`: Expected group order, show_clone and status_colours. |

```r
Missing_QC <- qc_missing_antibodies(Cell_QC)
Missing_QC$Missing_markers
print(Missing_QC$plots$Antibody_coverage)
```

### qc-isotype-availability

| Aspect | Description |
|---|---|
| Function | `qc_isotype_availability()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble, purrr, ggplot2 and scales. Re-evaluates antibody and isotype cell thresholds without rerunning QC1. Isotypes must reference themselves and have a nonblank Isotype annotation. Antibody-to-control links require exact Isotype text, Infinity target and well mapping. A control must pass in every expected group; an antibody passes combined QC only if its own cell QC and its exact control both pass. No input objects are modified and no files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_number_QC` | List from qc_cell_number(), containing Well_group_counts and Settings. The well/group grid must match Well_annotation exactly. |
| `Well_annotation` | Data.frame from get_well_annotation(). Required columns: WellID, Plate, Well, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype, Isotype_WellID and Isotype_match_status. WellID and Infinity_target must be unique and nonmissing. |
| `min_cells` | NULL (default) inherits the QC1 antibody threshold; otherwise a positive integer scalar specifying minimum usable antibody events per group. |
| `min_isotype_cells` | NULL (default) inherits the QC1 isotype threshold; otherwise a positive integer scalar specifying minimum usable isotype events per group. |
| `isotype_cutoffs` | Numeric vector of positive integer thresholds for isotype sensitivity analysis. Default c(1, 10, 20, 30, 40, 50, 75, 100, 150, 200); the configured min_isotype_cells is always included. |
| `colours` | NULL (default) inherits QC1 group colours. Otherwise a uniquely named character vector matching expected group labels. Unspecified groups retain Dark 3 HCL colours. |
| `show_clone` | Logical scalar; default TRUE. Include clone names in isotype plot labels. |
| `verbose` | Logical scalar; default TRUE. Print isotype status, antibody losses and cutoff summaries. |

| Aspect | Description |
|---|---|
| Outputs | `Overall_summary`: One-row isotype availability, antibody cell-pass, loss and combined-retention counts.<br>`Group_summary`: Isotype count, missing/low-cell/pass counts, total cells and median cells by group.<br>`Isotype_overview`: Per-control annotations, self-reference validity, own/control QC, wide group counts/statuses and impact on associated antibodies.<br>`Isotype_group_QC`: Per-control/group counts, cell QC and all-group control validity/status.<br>`Isotype_impact`: Associated, lost and retained antibody counts and marker names for each exactly matched control.<br>`Antibody_isotype_QC`: Per-antibody own QC, exact-match flag, matched control counts/status, Combined_QC_pass/status and Lost_due_to_isotype.<br>`Missing_isotypes`: Controls with no FCS in any group.<br>`Partially_missing_isotypes`: Controls with exports in some but not all expected groups.<br>`Missing_isotype_groups`: Control/group rows without FCS.<br>`Low_cell_isotype_groups`: Control/group rows below the current isotype cell threshold.<br>`Failed_isotypes`: Controls failing cell QC or reference-annotation validation.<br>`Available_isotypes`: Valid controls passing in every group.<br>`Antibodies_without_exact_isotype`: Antibodies without a valid exact control mapping.<br>`Antibodies_lost_due_to_isotype`: Antibodies passing their own cell QC but failing matched-isotype requirements.<br>`Antibodies_with_failed_matched_isotype`: Own-cell-pass antibodies with an exact match whose control fails QC.<br>`Cutoff_summary`: Isotype and antibody retention across isotype cutoffs while holding the antibody threshold fixed.<br>`plots`: Named ggplot list: Isotype_counts, Isotype_availability, Isotype_impact, Isotype_cutoff and Isotype_retention. Control-specific plots may be NULL when there are no controls.<br>`Settings`: Expected group labels, effective antibody/isotype thresholds, cutoff vector, resolved colours and show_clone. |

```r
Isotype_QC <- qc_isotype_availability(Cell_QC, Well_annotation)
Isotype_QC$Antibodies_lost_due_to_isotype
print(Isotype_QC$plots$Isotype_cutoff)
```

### qc-fluorescence

| Aspect | Description |
|---|---|
| Function | `qc_fluorescence()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble, purrr, ggplot2, ggridges and flowCore when FCS_data is supplied. Uses technically usable files, retaining low-cell wells for descriptive QC. Metadata-only medians are unweighted medians of file medians and may differ from pooled-cell medians. Ridgelines represent distributions of well medians, not individual-cell distributions; singleton groups are points and no density is fitted. Across-blank-well and within-blank-well Spearman associations are descriptive threshold flags, not significance tests. Isotype-adjusted arcsinh expression is asinh(antibody median/cofactor) minus asinh(isotype median/cofactor); it is not the arcsinh of a raw difference. Pair_group_pass is per-group cell adequacy; Combined_QC_pass additionally requires all-group QC3 retention. Two-group differences use the second expected group minus the first. No files are written and original flowFrames are unchanged. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_number_QC` | List from qc_cell_number(), including File_QC with File_usable, FileID, Group, WellID, N_Events and Median_<channel> columns, Well_group_counts and Settings. At least one technically usable FCS file is required. |
| `Isotype_QC` | List from qc_isotype_availability(), including Antibody_isotype_QC, Isotype_overview and Settings. Expected groups must agree with QC1; effective cell thresholds are inherited from this object. |
| `FCS_data` | NULL (default) summarizes the available per-file median columns without accessing events. Supply the FileID-named flowFrame list from get_fcs_data() for exact pooled-cell medians, within-well IQRs and cellular blank-well correlations. Events and channels must agree with QC1 metadata. |
| `exploratory_channel` | Character scalar naming the channel used for background and isotype comparisons; default "PE-A". |
| `channels` | NULL (default) selects all Median_<channel> metadata columns. Otherwise a character vector of at least two available channel names including exploratory_channel. Selected channels must also exist in every supplied usable flowFrame. |
| `cofactor` | Positive finite numeric scalar; default 150. Transform well medians using asinh(median / cofactor). Applied only to returned summaries; original events are unchanged. |
| `background_cor_cutoff` | Numeric scalar from 0 to 1; default 0.7. Flag background associations when the absolute Spearman correlation meets this threshold. |
| `min_correlation_wells` | Integer scalar at least 3; default 5. Minimum finite blank-well pairs for across-well correlation and minimum evaluable wells for a within-well summary flag. |
| `min_correlation_cells` | Integer scalar at least 3; default 30. Minimum paired finite cells for each within-blank-well Spearman correlation; used only with FCS_data. |
| `colours` | NULL (default) inherits QC1 group colours; otherwise a uniquely named vector of group colours. Unspecified groups keep Dark 3 HCL colours. |
| `show_points` | Logical scalar; default TRUE. Add jittered points to the isotype-adjusted signal plot. |
| `ridge_scale` | Positive numeric scalar; default 0.90. Maximum displayed ridge height, normalized within each channel. |
| `ridge_alpha` | Numeric scalar from 0 to 1; default 0.40. Ridgeline fill opacity. |
| `ridge_bw_adjust` | Positive numeric scalar; default 0.8. Multiplier for a common density bandwidth calculated per channel across groups and well types. |
| `ridge_ncol` | Positive integer scalar; default 4. Number of columns in the all-channel ridgeline facets. |
| `ridge_show_median` | Logical scalar; default TRUE. Draw median ticks for group/type distributions. |
| `ridge_type_order` | Character vector containing Blank, Isotype and Antibody exactly once; default c("Blank", "Isotype", "Antibody"). Sets vertical ridge order. |
| `verbose` | Logical scalar; default TRUE. Print progress, fluorescence summaries, associations and ridgeline sample sizes. |

| Aspect | Description |
|---|---|
| Outputs | `Overall_summary`: One-row median method, usable-file/well/channel counts, control availability and direction-reversal totals.<br>`Well_expression`: One row per usable well/group/channel: counts, raw and arcsinh median, median method, finite-cell count, cellular IQR and constant-channel flag. Cellular diagnostics are NA in metadata-only mode.<br>`Exploratory_expression`: Well_expression restricted to the exploratory channel.<br>`Fluorescence_summary`: Exploratory-channel well counts, cell totals, medians and between-well IQRs by group/type.<br>`Channel_summary`: Group/type/channel medians, between-well IQRs, median cellular IQR and constant-channel counts.<br>`Blank_expression`: Exploratory-channel rows for usable blank wells.<br>`Isotype_expression`: Exploratory-channel control rows joined to QC3 annotations, validity and impact counts.<br>`Antibody_expression`: Exploratory-channel rows for usable antibody wells.<br>`Blank_well_correlations`: Across-well Spearman correlations between exploratory and other channel medians, finite pair counts and association flags by group/channel.<br>`Blank_cell_correlations`: Per-blank-well/group/channel cellular Spearman correlations and paired-cell counts; empty in metadata-only mode.<br>`Blank_cell_cor_summary`: Group/channel summaries of cellular blank-well correlations, evaluable-well counts, median rho and absolute rho, IQR, high-correlation fraction and flags.<br>`Background_correlations`: Combined across-well and within-well summaries with Analysis, N_Wells, Rho and Background_associated.<br>`Background_associated_channels`: Rows of Background_correlations meeting association criteria.<br>`Isotype_adjusted_expression`: Per-antibody/group raw and arcsinh antibody/control medians, differences, cell counts, exact-match/usable-control flags, Pair_group_pass and Expression_status.<br>`Adjusted_expression_summary`: Group counts of matched controls, adequate pairs, finite adjusted signals and above/below-isotype signals, plus median adjusted arcsinh expression.<br>`Group_comparison`: For exactly two groups, per-antibody raw/adjusted second-minus-first differences, control differences, pass flags and direction changes; NULL otherwise.<br>`Reversed_markers`: Both-group-pass, combined-QC-pass antibody wells reversing direction after adjustment; NULL unless exactly two groups.<br>`Ridgeline_summary`: Group/type/channel well support, finite counts, median arcsinh signal and density-support flags; 2--4 finite wells is low density support; fewer than two has no fitted density.<br>`plots`: Named ggplot list: Exploratory_fluorescence, All_channels, Isotype_background, Background_correlations, Blank_cell_correlations, Isotype_adjusted_signal and Raw_vs_adjusted. Plots without evaluable data may be NULL.<br>`Settings`: Effective exploratory/selected channels, cofactor, expected groups, inherited cell thresholds, correlation cutoffs, use_pooled_cells, resolved colours and all ridge settings. |

```r
Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC, FCS_data = FCS_data, exploratory_channel = "PE-A")
Fluorescence_QC$Background_associated_channels
print(Fluorescence_QC$plots$All_channels)
```

### qc-plate-layout

| Aspect | Description |
|---|---|
| Function | `qc_plate_layout()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, ggplot2 and stringr. Joins QC1--QC4 into well/group and per-well plate tables. Uses letter-number wells such as A01, preserves their physical positions and validates unique plate coordinates. Cell and fluorescence scales are shared across displayed facets; cell-count colors use log1p. Preliminary eligibility inherits QC3 across all expected groups, while adjusted fluorescence masking is group-specific. This is a descriptive QC view, not final QC6 selection; plate filtering affects this view only. No files are written and input objects are unchanged. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_number_QC` | List from qc_cell_number(), including complete Well_group_counts and Settings$expected_groups. |
| `Missing_antibody_QC` | List from qc_missing_antibodies(), including Antibody_coverage for all expected antibody wells. |
| `Isotype_QC` | List from qc_isotype_availability(), including Antibody_isotype_QC, Isotype_overview and effective thresholds. Expected groups must match QC1. |
| `Fluorescence_QC` | List from qc_fluorescence(), including Well_expression, Isotype_adjusted_expression and Settings. Expected groups must match QC1. |
| `plates` | NULL (default) selects all plates in sorted order; otherwise a nonempty character vector of existing plate IDs in desired display order. |
| `show_marker` | Logical scalar; default TRUE. Include shortened marker names in tile labels. |
| `show_values` | Logical scalar; default TRUE. Include counts or fluorescence values where applicable. Set both label flags FALSE for unlabeled tiles. |
| `marker_max_chars` | Integer scalar at least 4; default 12. Maximum displayed marker-label width including truncation ellipsis. Original annotations are preserved. |
| `label_size` | Positive numeric scalar; default 2.5. ggplot2 tile-label text size. |
| `tile_linewidth` | Nonnegative numeric scalar; default 0.5. Tile border linewidth. |
| `adjusted_only_pass` | Logical scalar; default TRUE. Mask adjusted fluorescence unless the antibody/isotype pair passes group-specific cell thresholds and has finite adjusted signal. FALSE also displays available low-cell pairs. |
| `heatmap_colours` | Character vector of at least two colors for sequential heatmaps. Default eight-color pale blue to purple gradient; saved as cell_qc_palettes$plate_heatmap. Diverging adjusted-expression colors are separate. |
| `verbose` | Logical scalar; default TRUE. Print overall, plate and preliminary-eligibility summaries. |

| Aspect | Description |
|---|---|
| Outputs | `Overall_summary`: One-row counts of displayed plates, groups, well types, missing wells, preliminary eligible wells and total usable cells.<br>`Plate_summary`: Per-plate/type expected, observed, missing, all-group-pass and preliminary-eligible counts with cell summaries.<br>`Plate_group_summary`: Per-plate/group/type counts of missing, empty, technically failed, low-cell and passing wells plus cell summaries.<br>`Eligibility_summary`: Counts by plate, well type and Preliminary_status.<br>`Plate_group_QC`: Complete displayed well/group table with Row/Column coordinates, marker labels, group QC, exploratory fluorescence (PE_* columns), isotype adjustment and preliminary eligibility.<br>`Plate_well_QC`: Per-well count summaries, coverage, antibody/control QC, required-isotype flags and Preliminary_status/eligible.<br>`Problematic_wells`: Nonblank wells failing preliminary eligibility, excluding passing controls that are not required.<br>`Problematic_groups`: Well/group combinations failing current group-specific cell QC.<br>`Eligible_wells`: Wells preliminarily eligible under QC3, including required passing isotypes.<br>`plots`: Named ggplot list: Plate_annotation, Plate_cell_counts, Plate_group_QC, Plate_PE_fluorescence, Plate_adjusted_expression, Plate_coverage and Plate_eligibility.<br>`Settings`: Displayed plates, expected groups, inherited antibody/isotype thresholds, exploratory channel/cofactor, label flags/size/width, adjusted_only_pass and sequential heatmap colors. |

```r
Plate_QC <- qc_plate_layout(Cell_QC, Missing_QC, Isotype_QC, Fluorescence_QC)
Plate_QC$Problematic_wells
print(Plate_QC$plots$Plate_eligibility)
```

### qc-antibody-selection

| Aspect | Description |
|---|---|
| Function | `qc_antibody_selection()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, purrr, ggplot2 and stringr. Re-evaluates antibody/control counts under current thresholds and manual exclusions. Antibodies require an exact valid control and passing counts in every group; retain only the passing isotypes required by selected antibodies. Blank wells are excluded. Duplicate markers and different clones remain separate physical targets. Uses technically usable original exports and validates selected event totals against QC1. Sensitivity analysis varies both thresholds while keeping manual exclusions and the effective total-cell minimum fixed. Empty selection returns empty preparation tables with a warning. Outputs plan future merged filenames; this function does not merge, write FCS files, split cells or run InfinityFlow. No input objects are modified. |
| Naming | Default `use_marker_names = TRUE` uses ASCII-cleaned biological marker names. Mouse/Rat/Armenian Hamster/Syrian Hamster isotypes receive `m`/`r`/`AH`/`SH` prefixes. Duplicate cleaned markers receive clone or well suffixes, with further suffixes for remaining case-insensitive collisions. Names are assigned across the full annotation before selection. Original physical control links are preserved. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_number_QC` | List from qc_cell_number(), with complete Well_group_counts, File_QC (File_usable, FileID, WellID, Group and N_Events), and Settings. All wells/groups must agree with Well_annotation. |
| `Isotype_QC` | List from qc_isotype_availability(), including Antibody_isotype_QC, Isotype_overview and Settings. Exact antibody/control mapping must agree with current Well_annotation. |
| `Well_annotation` | Data.frame containing unique nonmissing WellID, Infinity_target and Filename plus Plate, Well, Marker, Clone, Type, Isotype, Isotype_WellID and Infinity_isotype. Filenames must be unique basename-only .fcs names for planned merged files. |
| `Fluorescence_QC` | NULL (default), or the list from qc_fluorescence() with matching expected groups. Adds fluorescence completeness, above/below-isotype and optional two-group direction flags; these are descriptive and do not change selection. |
| `min_cells` | NULL (default) inherits QC3; otherwise a positive integer scalar giving minimum usable antibody events in every expected group. |
| `min_isotype_cells` | NULL (default) inherits QC3; otherwise a positive integer scalar giving minimum usable control events in every expected group. |
| `min_total_cells` | Nonnegative integer scalar; default 0. Requested minimum total usable events per nonblank well across groups. Effective minimum is max(2, min_total_cells), including isotype controls, to retain at least two events for later splitting; this function does not perform a split. |
| `cell_cutoffs` | Nonempty numeric vector of positive integer antibody thresholds for sensitivity analysis; default c(10, 20, 30, 40, 50, 75, 100, 150, 200). The configured min_cells is included. |
| `isotype_cutoffs` | Nonempty numeric vector of positive integer isotype thresholds; default c(10, 20, 30, 40, 50, 75, 100, 150, 200). The configured min_isotype_cells is included. |
| `exclude_well_ids` | NULL (default), or character vector of physical WellIDs to exclude. Unknown IDs cause an error. Excluding an isotype control also removes antibodies depending on it. |
| `use_marker_names` | Logical scalar; default TRUE. Replace physical target IDs with cleaned biological marker names and standardized isotype names. Preserve original IDs in *_original columns. FALSE retains the input Infinity target/isotype IDs. |
| `append_clone_to_duplicates` | Logical scalar; default TRUE. For duplicate cleaned antibody markers (case-insensitive across the full annotation), append cleaned Clone when available, otherwise WellID. FALSE uses WellID for duplicates. Remaining name collisions receive well and, if necessary, numeric suffixes. Used only with use_marker_names = TRUE. |
| `show_marker` | Logical scalar; default TRUE. Show shortened marker names (renamed targets for isotype controls) on the final plate map. |
| `show_values` | Logical scalar; default TRUE. Show minimum group counts on the final plate map. Both label flags FALSE produces unlabeled tiles. |
| `marker_max_chars` | Integer scalar at least 4; default 12. Maximum final-plate marker-label width including truncation ellipsis. |
| `label_size` | Positive numeric scalar; default 2.5. Text size on the final plate map. |
| `heatmap_colours` | Character vector of colors for the joint-cutoff heatmap. Default eight-color pale blue to purple gradient, also saved as cell_qc_palettes$plate_heatmap. |
| `verbose` | Logical scalar; default TRUE. Print selection counts, exclusions, required controls, group cell totals and annotation preview. |

| Aspect | Description |
|---|---|
| Outputs | `Well_annotation_named`: all annotation rows with biological names, duplicate flags, original IDs and renamed targets/control references.<br>`Target_name_mapping`: per-well original-to-final name audit table, including marker, clone and biological names.<br>`Selection_steps`: three-row counts for expected antibodies, antibody cell QC and combined antibody/isotype QC.<br>`Selection_summary`: One-row thresholds, selected/excluded antibody and marker counts, required isotypes, planned merged files, selected original files/events and retention percentage.<br>`Well_selection_QC`: All expected wells with manual exclusions, own/control QC, exact matches, selected flags, Selection_status and optional descriptive fluorescence fields.<br>`Exclusion_summary`: Excluded antibody counts by selection reason.<br>`Outcome_summary`: Antibody outcome counts in plotting order.<br>`Plate_summary`: Per-plate/type expected, own-QC-pass, selected/excluded and selected-event totals.<br>`Group_summary`: Selected original-file/well/event counts by biological group and selected well type.<br>`Cutoff_summary`: Antibody-threshold sensitivity with the isotype threshold fixed.<br>`Isotype_cutoff_summary`: Isotype-threshold sensitivity with the antibody threshold fixed.<br>`Joint_cutoff_summary`: All antibody/isotype threshold combinations with expected/pass/selected/lost counts, required controls, planned files, events and retention.<br>`Selected_antibodies`: Selected antibody well rows, ordered by plate and well.<br>`Selected_isotypes`: Required selected isotype control rows, ordered by plate and well.<br>`Excluded_antibodies`: Unselected antibodies with reasons.<br>`Excluded_isotypes`: Unselected controls, including passing but unneeded controls.<br>`Antibodies_lost_due_to_isotype`: Own-QC-pass antibodies excluded because exact control requirements fail.<br>`Isotype_selection`: Per-control selection status and counts of associated, cell-pass, lost and selected antibodies.<br>`Isotype_impact`: Per-exact-control antibody association and retention counts.<br>`Marker_selection`: Coverage by normalized biological marker name, with selected clones, targets and wells; does not deduplicate selected physical wells.<br>`Marker_summary`: Counts of fully retained, partially retained and unretained markers.<br>`Selected_markers`: Biological marker summaries with at least one selected antibody.<br>`Excluded_markers`: Biological marker summaries with no selected antibody.<br>`Selected_well_annotation`: Selected antibody and required-control rows with planned merged filenames and target mappings.<br>`FCS_metadata_selected`: Technically usable original file rows for selected wells with Merged_filename, preserved FileID, original target IDs and refreshed well annotations/biological target columns matching the current annotation. Original file names, paths, biological groups and event counts remain file-level metadata.<br>`Infinity_annotation`: Two-column data.frame (Infinity_target, Infinity_isotype), with planned merged .fcs filenames as row names. Includes required self-referencing isotypes; every isotype target is present among selected targets.<br>`targets`: Character vector of selected Infinity targets named by planned merged filenames, in Infinity_annotation row order.<br>`isotypes`: Character vector of matched/control isotype target IDs with the same filenames and order as targets.<br>`Merge_manifest`: Selected original-file identifiers, available paths/annotations, groups, event counts, original/final target IDs and destination Merged_filename. This describes intended merges only.<br>`Merged_file_summary`: Per-planned-file original-file count, biological group count, event total, marker/control annotations and minimum group count.<br>`Event_count_validation`: Selected well/group QC1 usable counts compared with counts summed from selected original files; Counts_match is validated TRUE.<br>`plots`: Named ggplot list: Antibody_cutoff, Isotype_cutoff, Joint_cutoff, Antibody_outcomes, Selection_steps, Marker_selection and Final_plate_selection.<br>`Settings`: Expected groups/group columns, effective antibody/isotype thresholds, requested/effective total-cell minima, cutoff vectors, exclusions, name-handling settings, plate-label options and heatmap colors. |

```r
Selection_QC <- qc_antibody_selection(Cell_QC, Isotype_QC, Well_annotation, Fluorescence_QC = Fluorescence_QC)
Selection_QC$Selection_summary
Selection_QC$Target_name_mapping
Selection_QC$Infinity_annotation
Selection_QC$Merge_manifest
```

- Use `use_marker_names = FALSE` to retain the previous physical target IDs.
- Use `append_clone_to_duplicates = FALSE` to distinguish duplicate markers by well instead of clone.
- `Well_annotation_named` is an audit output; retain the original annotation when reusing existing upstream QC objects.

## 3. InfinityFlow input preparation — notebook 01

### merge-fcs-for-infinityflow

| Aspect | Description |
|---|---|
| Function | `merge_fcs_for_infinityflow()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires flowCore, Biobase, dplyr and tibble. Concatenates events by physical well, aligns channels by name and writes one new numeric FCS file per Infinity_annotation row. Orders output wells by annotation row order and source exports within each well by Group then FileID. Adds EventKey values 1 through total events, globally unique within this invocation; rejects totals above 2^24 for exact float32 storage. Input events must be finite. New FCS headers preserve acquisition-channel descriptions from the first selected flowFrame in metadata order, matched by channel name. The exploratory channel description is set to `Legend`; `EventKey` has no description (NA). Other acquisition-specific headers are not copied. No compensation or transformation is applied. Cell metadata is returned in memory, not saved automatically. Input flowFrames are unchanged. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `FCS_data_selected` | FileID-named list of flowCore flowFrames subset from FCS_data. Names must match FCS_metadata_selected$FileID exactly, with no missing/duplicate entries. |
| `FCS_metadata_selected` | Nonempty data.frame from qc_antibody_selection()$FCS_metadata_selected. Required provenance/annotation columns: FileID, WellID, Group, N_Events, Infinity_target, Infinity_isotype, Type and Merged_filename. Type is always retained for group summaries. Counts must match flowFrames, target mappings must match Infinity_annotation and each well maps to one destination filename. |
| `Infinity_annotation` | Nonempty two-column data.frame from QC6, with columns exactly Infinity_target and Infinity_isotype and unique basename-only filenames ending in .fcs as row names. Targets are unique and all isotype references must point to retained targets. Case-insensitive filename collisions are rejected before export. |
| `output_dir` | Character scalar. Destination directory; created recursively when needed. Uses a clean FCS directory: unrelated FCS files (including in subdirectories) are rejected even with overwrite = TRUE. Non-FCS files are not removed. |
| `exploratory_channel` | Character scalar; default "PE-A". Must exist in the common acquisition-channel set. Input channels may differ in order and are aligned by name; pre-existing EventKey is rejected. |
| `metadata_cols` | Character vector of optional file metadata to repeat for each cell. Default: FileID, WellID, Plate, Well, Sample, Tissue, CellType, Group, Marker, Clone, Type, Isotype, Infinity_target, Infinity_isotype and Merged_filename. Required columns are always retained; requested optional columns absent from metadata are ignored. |
| `overwrite` | Logical scalar; default FALSE. Refuse existing FCS files. TRUE regenerates expected files but still rejects unexpected FCS files. |
| `validate_export` | Logical scalar; default TRUE. Read each exported file back and check dimensions, channels, finite values, exact EventKey and fluorescence agreement within relative float32 tolerance 1e-6 * max(1, abs(value)). FALSE skips read-back and returns NA export-validation flags. |
| `verbose` | Logical scalar; default TRUE. Print progress, counts and destination. |

| Aspect | Description |
|---|---|
| Outputs | `FCS_dir`: Normalized destination path containing the merged FCS files.<br>`Channels`: Acquisition-channel names in reference-file order followed by EventKey.<br>`Cell_metadata`: One row per exported cell. Includes repeated requested/required metadata, numeric EventKey, CellID (Cell_<EventKey>), Source_event (one-based row in original export) and Merged_event (one-based row in merged file). EventKey and CellID are globally unique within the run.<br>`Merge_summary`: Per-well/destination target/control IDs, source-file/group/event/channel counts, EventKey range, Export_pass and Max_absolute_difference.<br>`Group_summary`: Distinct well counts and event totals by Group and Type.<br>`Overall_summary`: Original/merged file counts, antibody/control counts, total events, original/merged channel counts and All_exports_pass (NA when validation is skipped). |

```r
FCS_data_selected <- FCS_data[Selection_QC$FCS_metadata_selected$FileID]
Merged_FCS <- merge_fcs_for_infinityflow(FCS_data_selected, Selection_QC$FCS_metadata_selected, Selection_QC$Infinity_annotation, output_dir = "results/merged_fcs")
Merged_FCS$Merge_summary
head(Merged_FCS$Cell_metadata)
```

### get-backbone-specification

| Aspect | Description |
|---|---|
| Function | `get_backbone_specification(fcs_dir, verbose = TRUE)` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires flowCore and Biobase. Reads the first representative FCS without transformation, truncation or channel-name changes. Retrieves the parameter table; does not validate channel consistency across all files or assign channel roles. No files are written. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `fcs_dir` | directory containing FCS files directly; not searched recursively. Extension matching ignores case, so `.fcs` and `.FCS` are accepted. Errors if no files are found. |
| `verbose` | logical scalar, default TRUE; prints the reference basename, number of channels and retrieved table. |

| Aspect | Description |
|---|---|
| Output | a data.frame in original parameter order with original row names:<br>`name`: unique, nonmissing channel names as character values.<br>`desc`: original descriptions as character values; empty or whitespace-only descriptions become NA.<br>`type`: NA_character_ for every channel, including EventKey if present. |

| Aspect | Description |
|---|---|
| Updated signature | the former `backbone_channels` and `exploratory_channel` arguments have been removed. Assign channel roles manually after retrieval. |

```r
# Retrieve names/descriptions without assigning channel roles.
backbone_specification <- get_backbone_specification(Merged_FCS$FCS_dir)
backbone_specification  # Every type starts as NA, including EventKey.

# Example manual annotation; replace these acquisition-channel names for your panel.
backbone_specification$type <- "discard"
backbone_specification$type[backbone_specification$name %in% c("FITC-A", "APC-A")] <- "backbone"
backbone_specification$type[backbone_specification$name == "PE-A"] <- "exploratory"
# EventKey remains discard in this example; never use it as an input feature.
```

## 4. Prediction QC — after fitting in notebook 02

### qc-cell-recovery

| Aspect | Description |
|---|---|
| Function | `qc_cell_recovery()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble, ggplot2 and scales. Aligns original cell metadata to input/prediction rows by the unmodified event identifier and rejects training/prediction overlap or mismatched event order. Reports original, parsed, training, testing and predicted counts by well/group. Checks a 50 percent per-well training convention (floor(N_Input / 2)) and warns on deviations; this is a diagnostic assumption, not a configurable split rule. Optional transformed and background-corrected matrices receive alignment checks only. Does not run, train or transform an InfinityFlow model. Reads no files, writes no files and does not modify inputs. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `xp` | Nonempty numeric input matrix used by InfinityFlow, with one row per parsed cell and an untransformed unique finite event_col. Its row order defines pe, train_set and sampling_preds. |
| `pe` | Character vector or factor of merged FCS filenames, one per xp row. Must equal Merged_filename after matching Cell_metadata by event identity. |
| `train_set` | Vector with one binary value per xp row: 1 = training, 0 = testing. Prediction indices must select testing cells only. |
| `sampling_preds` | Logical vector of length nrow(xp), or unique one-based integer indices into xp. The selected order must match Pred_raw rows exactly. |
| `Cell_metadata` | Original merged cell metadata from merge_fcs_for_infinityflow(). Required columns: event_col, group_col, Merged_filename, WellID, Infinity_target, Infinity_isotype and Type. Event identities must be unique/nonmissing and group labels nonmissing. |
| `Pred_raw` | Numeric prediction matrix with rows in sampling_preds order and an unchanged event_col. Row count and identity order must match the selected input cells. |
| `Pred_bgc` | NULL (default), or optional background-corrected prediction matrix with the same number of prediction rows. If event_col is present, identity order is checked; if absent, only row count is checked and a warning is issued. |
| `xp_scaled` | NULL (default), or transformed input matrix in exactly the same row order as xp. Its event_col must remain unchanged; this argument validates alignment, not transformation correctness. |
| `group_col` | Character scalar; default "Tissue". Cell_metadata column defining biological groups. Output metadata receives a Group factor in expected_groups order. |
| `event_col` | Character scalar; default "EventKey". Provenance column shared by metadata, input and predictions. Must retain original event identifiers through transformations. |
| `tissue_label_channel` | Character scalar; default "CFSE". Optional channel in xp for descriptive input-versus-predicted group distributions. NULL disables this check; an unavailable channel produces a warning and skips it. |
| `expected_groups` | NULL (default) uses group labels in Cell_metadata encounter order; otherwise a unique nonmissing character vector containing exactly the metadata groups, in desired display order. |
| `min_test_cells` | Positive integer scalar; default 20. Minimum predicted held-out cells per original well/group for recovery support status Pass. |
| `require_all_input` | Logical scalar; default TRUE. Require xp to contain exactly the original metadata event set. FALSE permits a subset, while retaining original-cell reports and unmatched/unparsed counts. |
| `cofactor` | Positive finite numeric scalar; default 150. Used only for asinh(raw tissue-label expression / cofactor) in descriptive fluorescence plots. |
| `colours` | NULL (default) generates a named scales hue palette; otherwise a named color vector covering all expected groups. Resolved colors are returned in Settings. |
| `verbose` | Logical scalar; default TRUE. Print recovery, group composition and validation-support summaries. |

| Aspect | Description |
|---|---|
| Outputs | `Overall_summary`: One-row original/input/training/testing/predicted cell and well counts, recovery percentages, alignment flags and training-split diagnostics.<br>`Group_summary`: Stage cell counts, fractions, composition changes and recovery percentages by biological group.<br>`Group_type_summary`: Stage counts, per-well prediction support and recovery percentages by group and well type.<br>`Well_summary`: Per-well totals, group support, all-group pass flag and expected/observed 50 percent training-split diagnostics.<br>`Well_group_summary`: Per-original-well/group stage counts, unparsed/unpredicted test counts, percentages and QC_status/pass. Does not invent combinations absent from Cell_metadata.<br>`Low_cell_groups`: Well/group rows failing recovery support, including zero input or prediction cells.<br>`Failed_wells`: Wells without passing support in every expected group.<br>`Training_split_failures`: Wells whose training count differs from floor(N_Input / 2).<br>`Tissue_label_summary`: Optional group/stage cell counts, raw/asinh medians and asinh IQR; NULL when disabled or channel absent.<br>`Input_metadata`: Cell_metadata reordered to xp, with Group, Training, Testing, Predicted and InfinityFlow_row.<br>`Predicted_metadata`: Input_metadata in exact prediction-row order, plus Prediction_row; all rows are held out.<br>`pred_idx`: Unique one-based input-row indices in the prediction order.<br>`plots`: Named ggplot list: Cell_numbers, Cells_per_well, Prediction_recovery, Group_composition, Test_cell_support and optional Tissue_label (NULL if disabled/unavailable).<br>`Settings`: Group/event/label channel names, expected-group order, support threshold, full-input policy, cofactor and resolved colors. |

```r
Cell_recovery_QC <- qc_cell_recovery(xp, pe, train_set, sampling_preds, Merged_FCS$Cell_metadata, Pred_raw, Pred_bgc = Pred_bgc, xp_scaled = xp_scaled)
Cell_recovery_QC$Overall_summary
Cell_recovery_QC$Low_cell_groups
```

### qc-prediction-accuracy

| Aspect | Description |
|---|---|
| Function | `qc_prediction_accuracy()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble and ggplot2. Scores raw target predictions only on held-out cells from their original measured FCS well, both pooled (Group = All) and separately for every expected group. All is a reserved group label. Nonfinite pairs are excluded and counted. Reports correlations, predictive R2, RMSE, MAE, signed prediction-minus-measurement bias and predicted/measured SD ratio. Undefined correlations or R2 fail QC; SD ratio below 0.5 is descriptive compression. Optional AUC uses average ranks for ties and requires sufficient positive/negative support. Does not score background-corrected predictions or fit a model. Writes no files and does not modify inputs. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_recovery_QC` | List from qc_cell_recovery(), including aligned Predicted_metadata, pred_idx and Settings. Prediction rows must be testing-only and retain expected groups. |
| `Pred_raw` | Numeric prediction matrix with unchanged event identifier and one prediction column per merged FCS filename in Infinity_annotation. Rows must align exactly with recovery metadata. If exploratory_channel is retained, it must match transformed measured values. |
| `xp_scaled` | Transformed input matrix in original xp order, containing the unchanged event identifier and measured exploratory_channel. Use the same scale as Pred_raw; no transformations are performed here. |
| `Infinity_annotation` | Nonempty data.frame containing Infinity_target and Infinity_isotype with merged filenames as row names. Filenames and targets must be unique/nonmissing; every isotype reference must be among retained targets. Filename columns in Pred_raw identify modeled targets. |
| `exploratory_channel` | Character scalar; default "PE-A". Measured exploratory expression column in xp_scaled, used only for cells originating from each target well. |
| `min_test_cells` | Integer scalar at least 3; default 20. Minimum finite measured/predicted pairs for a group/target to have sufficient validation support. |
| `spearman_cutoff` | Numeric scalar from -1 to 1; default 0.3. Minimum Spearman correlation for QC pass (equality passes). |
| `r2_cutoff` | Numeric scalar; default 0. Predictive R2 must be strictly greater than this value to pass. R2 is 1 - SSE/SST and may be negative; it is not squared correlation. |
| `positivity_thresholds` | NULL (default) skips AUC. Otherwise a uniquely named finite numeric vector keyed by merged FCS filename (not biological target name). Thresholds are on the transformed measured scale; measured > threshold defines positivity. |
| `min_auc_class_cells` | Positive integer scalar; default 5. Minimum finite positive and negative cells for rank-based AUC evaluation. AUC is descriptive and is not a QC-pass criterion. |
| `plot_targets` | NULL (default) selects pooled-data best/worst antibody and best control by finite Spearman among sufficiently supported targets. Otherwise known biological target names for the built-in scatter plot. |
| `colours` | NULL (default) inherits recovery-QC group colors; otherwise a named vector covering all expected groups. |
| `verbose` | Logical scalar; default TRUE. Print accuracy summaries, statuses and target support classes. |

| Aspect | Description |
|---|---|
| Outputs | `Prediction_QC`: One row per target and pooled/expected group: source filename/type, total/finite/nonfinite counts, Pearson, Spearman, R2, RMSE, MAE, Bias, SDs/ratio, threshold/class counts/AUC, QC_status/pass, support and compression flags.<br>`Prediction_summary`: Accuracy medians and pass/support/AUC counts by well type and group; core metric medians use sufficiently supported targets.<br>`QC_status_summary`: Counts of target outcomes by type, group and status.<br>`Target_QC`: Per-target all-group/any-group pass flags, minimum support, passing/insufficient group labels and Support_class.<br>`Target_QC_wide`: Group-specific metric/status columns joined to per-target support summaries.<br>`Group_comparison`: Two-group Spearman comparison table with minimum pair support and sufficient/insufficient class; NULL unless exactly two groups.<br>`Heldout_expression`: One row per predicted cell, assigned to its original target: EventKey, Filename, Target, Isotype, Type, Group, Measured and Predicted. EventKey is the fixed output column name even when recovery uses a custom event_col.<br>`Insufficient_test_cells`: Pooled/group metric rows with fewer than min_test_cells finite pairs.<br>`Failed_predictions`: Sufficiently supported rows failing correlation, accuracy or defined-metric criteria.<br>`Passed_predictions`: Pooled/group metric rows passing QC.<br>`Isotype_prediction_QC`: All pooled/group metric rows for self-referencing controls.<br>`Antibody_prediction_QC`: All pooled/group metric rows for antibody targets.<br>`plots`: Named ggplot list: Prediction_accuracy, optional Group_comparison, QC_status, optional Measured_vs_predicted and Variance_preservation. Accuracy and variance plots are NULL without eligible finite supported metrics; scatter is NULL without finite selected target pairs.<br>`Settings`: Expected groups, exploratory channel, support/correlation/R2 thresholds, optional positivity thresholds, minimum AUC class support, selected scatter targets and resolved colors. |

```r
Prediction_accuracy_QC <- qc_prediction_accuracy(Cell_recovery_QC, Pred_raw, xp_scaled, Selection_QC$Infinity_annotation)
Prediction_accuracy_QC$Prediction_summary
Prediction_accuracy_QC$Target_QC
```

### plot-prediction-targets

| Aspect | Description |
|---|---|
| Function | `plot_prediction_targets()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr and ggplot2; uses theme_cell(). Selects finite held-out measured/predicted pairs, preserves the requested target order and recovery group order, and facets groups by targets. Labels show finite pair count, Pearson, Spearman, predictive R2 and SD ratio from the QC result. Uses equal coordinate scales and a dashed identity line. Returns a plot without saving or altering QC results. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Prediction_accuracy_QC` | List returned by qc_prediction_accuracy(), containing Heldout_expression, Prediction_QC and Settings with expected_groups and colors. |
| `targets` | Character vector of known biological Target names (not merged filenames), in desired facet order. Includes antibody or control targets. Unknown names cause an error. |
| `point_size` | Numeric scalar; default 1. Size of held-out scatter points. |
| `point_alpha` | Numeric scalar from 0 to 1; default 0.5. Point transparency. |
| `colours` | NULL (default) uses prediction-QC Settings$colours; otherwise a named vector of colors for the expected groups. |

| Aspect | Description |
|---|---|
| Outputs | `return value`: A ggplot object with target/group facets, measured/predicted PE-expression points and per-facet QC statistics. No file is written. |

```r
p <- plot_prediction_targets(Prediction_accuracy_QC, targets = c("CD3"), point_size = 0.8, point_alpha = 0.4)
print(p)
```

### qc-background-correction

| Aspect | Description |
|---|---|
| Function | `qc_background_correction()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble and ggplot2. Checks input/raw-prediction identity and optional corrected-prediction identity, then summarizes antibody staining from original well-specific measured cells and correction effects across all predicted cells. Returns pooled (All) and expected-group summaries; All is reserved. Measured staining separation AUC is a rank-based antibody-versus-control comparison, not held-out prediction AUC. Raw/corrected correlations and SD retention are descriptive diagnostics, not significance tests. Optional formula validation uses a globally fitted antibody/isotype regression per target, not separate group fits; it does not perform or replace background correction. Reads/writes no files and leaves matrices unchanged. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_recovery_QC` | List from qc_cell_recovery() for the same model run. Supplies aligned Input_metadata, Predicted_metadata, pred_idx and group/event settings. |
| `Prediction_accuracy_QC` | List from qc_prediction_accuracy() for the same prediction matrices and annotation. Prediction_QC supplies held-out isotype metrics joined by control filename and group. |
| `xp` | Original input matrix in recovery-QC input order, with unchanged event identifier and raw measured exploratory_channel. Raw measured staining is summarized after asinh(x / cofactor). |
| `Pred_raw` | Uncorrected prediction matrix in recovery-QC prediction order. Must include the unchanged event identifier and every annotated merged-filename target column. |
| `Pred_bgc` | Background-corrected prediction matrix with the same rows and all annotated filename columns. Event identifier is checked when present. Without it, caller must preserve row order; optional correction-formula validation provides an additional value consistency check. |
| `Infinity_annotation` | Nonempty data.frame with Infinity_target, Infinity_isotype and unique merged filenames as row names. Targets are unique; references must resolve to self-referencing isotype controls. At least one antibody is required. |
| `exploratory_channel` | Character scalar; default "PE-A". Raw measured exploratory channel in xp. |
| `cofactor` | Positive numeric scalar; default 150. Applies only to measured staining summaries using asinh(raw PE / cofactor), not to prediction-matrix values. |
| `min_measured_cells` | Integer scalar at least 3; default 20. Minimum finite measured antibody and matched-isotype cells per group for measured staining support, quantile and separation AUC. |
| `min_predicted_cells` | Integer scalar at least 3; default 20. Minimum jointly finite raw-antibody, raw-isotype and corrected-antibody predictions for association assessment. |
| `raw_cor_cutoff` | Numeric scalar from 0 to 1; default 0.7. Absolute raw Spearman association at or above this threshold is flagged high. |
| `bgc_cor_cutoff` | Numeric scalar from 0 to 1; default 0.3. Absolute corrected Spearman association at or above this threshold is flagged residual. |
| `signal_cutoff` | Numeric scalar; default 0. Measured antibody-minus-isotype median difference on the arcsinh scale must exceed this value for above-isotype staining. |
| `isotype_quantile` | Numeric scalar strictly between 0 and 1; default 0.95. Matched measured-isotype quantile used for fraction-above-control summaries; output column names retain the suffix 95 even when this parameter changes. |
| `sd_retained_cutoff` | Nonnegative numeric scalar; default 0.2. Corrected/raw prediction SD ratio below this threshold is flagged strong variance reduction. |
| `validate_correction` | Logical scalar; default TRUE. Fit raw antibody on matched raw isotype across all predicted cells, then check corrected values against (antibody - slope * isotype - intercept) / sqrt(slope^2 + 1). Mismatches stop execution. Unverifiable fits produce a warning and NA status. |
| `validation_tolerance` | Positive numeric scalar; default 1e-6. Permitted absolute correction error is this value times max(1, abs(expected corrected value)); finite-value patterns must also agree. |
| `colours` | NULL (default) inherits recovery-QC group colors; otherwise a named vector covering all expected groups. |
| `verbose` | Logical scalar; default TRUE. Print correction validation, staining/background summaries and outcome counts. |

| Aspect | Description |
|---|---|
| Outputs | `Background_QC`: Per-antibody pooled/group diagnostics: matched control, jointly finite predicted counts, raw/corrected Pearson and Spearman, absolute-correlation reduction, medians, SD retention, measured staining, joined isotype prediction QC, correction-fit status and descriptive background/staining flags.<br>`Background_summary`: By-group assessable/high/residual/reduced association counts, median correlations/reduction, SD retention and variance-reduction counts.<br>`Measured_staining_QC`: Per-antibody pooled/group finite measured counts, arcsinh medians/difference, control quantile, Fraction_above_isotype95, Staining_AUC and measured-support/status flags.<br>`Staining_summary`: Group staining support, above/below-control counts, median signal/fraction/AUC and potentially background-dominated counts.<br>`Isotype_prediction_QC`: Held-out isotype support, correlations, predictive R2 and status from prediction-accuracy QC, keyed by control filename and group.<br>`Isotype_summary`: Per-control/group associated-antibody counts, held-out control QC, median raw/corrected associations and staining counts.<br>`Correction_validation`: Per-antibody global regression intercept/slope, maximum correction error and validation pass (NA if disabled or not estimable). A FALSE status stops execution when validation is enabled.<br>`QC_status_summary`: Antibody counts by group and Background_status.<br>`Staining_status_summary`: Antibody counts by group and Staining_background_flag.<br>`Target_QC_wide`: Expected-group-specific diagnostic and staining columns, one row per antibody.<br>`High_background_antibodies`: Pooled/group rows meeting the raw association threshold.<br>`Residual_background_antibodies`: Pooled/group rows meeting the corrected residual-association threshold.<br>`Potential_background_dominated`: Rows combining weak measured staining and high raw background association.<br>`Strong_variance_reduction`: Rows below the configured corrected/raw SD-retention threshold.<br>`plots`: Named ggplot list: Background_correction, Correlation_comparison, Measured_staining, Staining_separation, Variance_retained, Signal_vs_background and Isotype_background. Plots requiring supported finite data are NULL when no eligible rows are available.<br>`Settings`: Expected groups, measured channel/cofactor, support and association/staining/variance thresholds, correction-validation settings, BGC_eventkey_checked and resolved colors. |

```r
Background_correction_QC <- qc_background_correction(Cell_recovery_QC, Prediction_accuracy_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation)
Background_correction_QC$Correction_validation
Background_correction_QC$Background_summary
```

### plot-background-targets

| Aspect | Description |
|---|---|
| Function | `plot_background_targets()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble and ggplot2, plus theme_cell(). Plots predicted matched-isotype values against raw antibody predictions and corrected residuals. Checks corrected event identity when available and filters jointly finite raw-antibody, corrected-antibody and isotype values before creating both states. The same finite cells are shown before and after correction, with target/correction rows faceted by group columns. Spearman labels are taken from the complete QC result, not recomputed on the displayed subsample. Returns a plot; does not save files or modify prediction matrices. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Background_correction_QC` | List from qc_background_correction(), containing Background_QC and Settings with expected groups and colors. |
| `Cell_recovery_QC` | Matching recovery-QC list supplying Predicted_metadata and event-column settings. |
| `Pred_raw` | Uncorrected prediction matrix with rows aligned to recovery metadata, unchanged event identifiers, and selected antibody/control filename columns. |
| `Pred_bgc` | Corrected prediction matrix with the same rows and selected antibody filename columns. Use the same aligned matrix assessed by qc_background_correction(). |
| `targets` | Nonempty character vector of antibody Target names from Background_QC (not filenames or self-referencing control names), in desired facet order. Unknown targets cause an error. |
| `max_cells_per_group` | Positive integer scalar; default 2000. Maximum displayed predicted cells per group. The same sampled row indices are reused for every selected antibody and before/after state. |
| `point_size` | Positive numeric scalar; default 0.8. Scatter-point size. |
| `point_alpha` | Numeric scalar from 0 to 1; default 0.4. Scatter-point transparency. |
| `seed` | Integer scalar; default 1234. Passed to set.seed() before group sampling. The function changes the session RNG state; fixed inputs and seed reproduce sampled points. |

| Aspect | Description |
|---|---|
| Outputs | `return value`: A ggplot object with sampled before/after target panels, group colors and full-data Spearman labels. The plot data contains Target, Group, Isotype, Correction and Expression. |

```r
p <- plot_background_targets(Background_correction_QC, Cell_recovery_QC, Pred_raw, Pred_bgc, targets = c("CD3"), max_cells_per_group = 2000L)
print(p)
```

### qc-group-difference

| Aspect | Description |
|---|---|
| Function | `qc_group_difference()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble and ggplot2. Computes median group2-minus-group1 differences and rank effects. Standardization uses the sample SD of concatenated finite values from both groups, not a within-group pooled SD. Raw held-out predictions are evaluated on paired finite original-well cells and use measured SD for comparison. Measured isotype adjustment subtracts matched-control group medians on an arcsinh scale. Corrected held-out effects require verified identity and complete finite values on those paired target cells. Population effects use all predicted cells in the two groups, not just the target well. Corrected concordance compares direction across different scales; mixed-scale MAE/bias are intentionally not reported. Candidate support requires QC2 pass in both groups and concordant population-corrected direction against full-input measured adjustment. These are descriptive preliminary signatures, not replicate-level differential tests. Writes no files or input matrices. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_recovery_QC` | List from qc_cell_recovery() for the same run, including Input_metadata, Predicted_metadata, pred_idx and event/group/color Settings. |
| `Prediction_accuracy_QC` | Matching qc_prediction_accuracy() result. Heldout_expression is rematched by EventKey, and Prediction_QC supplies group-specific raw-prediction support and pass flags. |
| `Background_correction_QC` | Matching qc_background_correction() result supplying Background_QC and Correction_validation. A prior correction-validation pass and saved intercept/slope are required for keyless corrected inputs; supplied values are rechecked using those coefficients and the QC3 tolerance. |
| `xp` | Original input matrix with raw exploratory_channel and unchanged event identities, in recovery input order. Raw measured values are transformed with asinh(x / cofactor) for control adjustment. |
| `Pred_raw` | Uncorrected prediction matrix in recovery prediction order, containing unchanged event identifiers and all annotated filename columns. Own-well predictions must equal the values stored by prediction-accuracy QC. |
| `Pred_bgc` | Corrected prediction matrix in the same row order, containing all antibody filename columns. If the event column exists, identity order is checked. Otherwise a passing per-antibody correction-validation result is required; unverifiable targets receive Not assessable corrected QC and a warning. |
| `Infinity_annotation` | Data.frame with unique filenames as row names and unique nonmissing Infinity_target values plus Infinity_isotype. References must resolve to self-referencing isotype controls. At least one antibody target is required. |
| `group1` | Character scalar; default "SI". First biological group in the contrast. Must differ from group2 and be present among predicted metadata groups and named colors. |
| `group2` | Character scalar; default "Colon". Second biological group; all signed differences are group2 minus group1. Other groups are omitted from this contrast. |
| `exploratory_channel` | Character scalar; default "PE-A". Raw measured exploratory channel in xp. |
| `cofactor` | Positive numeric scalar; default 150. Applies to measured raw expression before antibody/control median comparisons; does not transform model predictions. |
| `min_test_cells` | Integer scalar at least 3; default 20. Minimum finite cells in each contrast group for target-held-out and population effect support; also used for full-input antibody support. |
| `min_isotype_cells` | Integer scalar at least 3; default 20. Minimum finite measured matched-isotype cells in each group for adjusted measured effects. |
| `min_effect_raw_sd` | Nonnegative numeric scalar; default 0.1. Absolute raw standardized effects at or below this cutoff are Near zero. Raw prediction deltas are standardized by the held-out measured combined-group SD. |
| `min_effect_asinh` | Nonnegative numeric scalar; default 0.1. Near-zero cutoff for measured arcsinh differences and measured isotype-adjusted differences. |
| `min_effect_bgc_sd` | Nonnegative numeric scalar; default 0.1. Near-zero cutoff for corrected prediction differences standardized by their own combined-group SD. |
| `colours` | NULL (default) inherits recovery-QC group colors; otherwise a named vector including both contrast groups. Returned for downstream candidate plots. |
| `verbose` | Logical scalar; default TRUE. Print the contrast, concordance overview, effect summaries, correction direction changes and supported-candidate count. |

| Aspect | Description |
|---|---|
| Outputs | `Group_difference_QC`: One row per antibody with contrast identities; finite target/control support counts; measured/raw/adjusted held-out medians, deltas, standardized/rank effects and errors; BGC identity/completeness-based concordance; full-input adjusted reference and population raw/corrected effects; correction direction changes; joined per-group QC2/QC3 diagnostics and Tissue_difference_supported.<br>`Concordance_summary`: Counts and percentages of Concordant, Direction reversed, near-zero, measured-only, predicted-only, insufficient and not-assessable outcomes for four held-out/population raw/corrected analyses.<br>`Concordance_overview`: Per-analysis assessable and category counts, concordance percentage and direction-agreement percentage; near-zero and one-sided effects remain distinct categories.<br>`Effect_summary`: Across-antibody Pearson/Spearman correlations for five effect comparisons, with assessed counts. Median absolute error/bias are returned only for comparable raw/rank scales; mixed corrected scales have NA error/bias.<br>`Correction_direction_summary`: Counts of measured direction changes after isotype adjustment and predicted direction changes after correction.<br>`Raw_concordant`: Antibody rows with concordant non-negligible raw held-out effects.<br>`Raw_reversed`: Antibody rows with reversed raw held-out directions.<br>`BGC_concordant`: Antibody rows with concordant corrected held-out direction and adequate measured/control support.<br>`BGC_reversed`: Antibody rows with reversed corrected held-out direction.<br>`Measured_reversed_after_adjustment`: Rows whose measured antibody contrast reverses after subtracting measured isotype contrast.<br>`Predicted_reversed_after_correction`: Rows whose population prediction direction reverses after correction.<br>`Supported_tissue_differences`: Rows passing QC2 in both groups and having Population_bgc_concordance equal to Concordant. This is the candidate plot input, not a statistical-significance call.<br>`plots`: Named ggplot list: Raw_concordance, BGC_concordance, Population_raw, Population_bgc, Measured_adjustment, Predicted_adjustment, Concordance_summary and Rank_effect.<br>`Settings`: Contrast groups, measured channel/cofactor, target/control support thresholds, three effect cutoffs, BGC_eventkey_checked and group colors. |

```r
Group_difference_QC <- qc_group_difference(Cell_recovery_QC, Prediction_accuracy_QC, Background_correction_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation, group1 = "SI", group2 = "Colon")
Group_difference_QC$Concordance_overview
Group_difference_QC$Supported_tissue_differences
```

### plot-tissue-signature-candidates

| Aspect | Description |
|---|---|
| Function | `plot_tissue_signature_candidates()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr and ggplot2; uses theme_cell(). Ranks finite standardized population-corrected differences among supported candidates. Positive effects are labeled group2-enriched; nonpositive effects are labeled group1-enriched. Displays signed effects ordered from negative to positive, with italic target labels and inherited group colors. No files are written and the QC result is unchanged. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Group_difference_QC` | List returned by qc_group_difference(), including Supported_tissue_differences and Settings$group1, group2 and colours. |
| `top_n` | Positive integer scalar; default 15. Maximum targets retained per enriched group by absolute Population_bgc_std; ties do not increase the count. |

| Aspect | Description |
|---|---|
| Outputs | `return value`: A ggplot object showing up to top_n candidate targets per enriched group. If no finite supported candidates are available, prints a message and returns NULL. |

```r
p <- plot_tissue_signature_candidates(Group_difference_QC, top_n = 15L)
if (!is.null(p)) print(p)
```

### qc-backbone-robustness

| Aspect | Description |
|---|---|
| Function | `qc_backbone_robustness()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires dplyr, tidyr, tibble and ggplot2. Matches full/screened predictions by event identity rather than row number and compares only common cells held out from both models. Original input event sets must match; different training splits are reported with a warning, since differences then include split effects. Reconstructs each run correction from its own raw antibody/isotype predictions and stops on mismatched or unestimable corrections. Raw accuracy uses paired common own-well cells; corrected stability uses all common predicted cells with joint finite expression. Tissue effects use group2-minus-group1 median differences divided by sample SD of concatenated group values, not a within-group pooled SD. All summaries include all common groups where applicable; group-specific classification uses the two selected contrast groups. Feature sets are descriptive robustness screens, not significance tests or proof that changed backbone channels caused an effect. Does not fit/rerun InfinityFlow, choose screened channels, or modify/write inputs. |
| Validation | common predicted cells must exist and be marked Testing in both input metadata tables. Event-column settings must agree. Staining support requires both contrast groups; missing support remains unassessable and duplicate antibody/group rows are rejected. At least one antibody is required. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `Cell_recovery_QC` | Full-backbone run result from qc_cell_recovery(), with Input_metadata, Predicted_metadata and group/event/color Settings. |
| `Cell_recovery_QC_screened` | Recovery-QC result for an independently fitted screened-backbone run. It must describe the same original input event set; prediction subsets and row order may differ. Common predicted cells must be held out in both runs. |
| `Pred_raw` | Full-run uncorrected prediction matrix in its recovery prediction order. Must contain unchanged event identifiers, the measured exploratory column and all annotated filename prediction columns. |
| `Pred_bgc` | Full-run corrected matrix in the same row order, containing every antibody filename column. If event identifiers are present, their order is checked; correction values are also validated against a freshly fitted full-run antibody/isotype regression. |
| `Pred_raw_screened` | Screened-run uncorrected prediction matrix in its own recovery prediction order, with event identifiers, measured exploratory column and all annotation filename columns. |
| `Pred_bgc_screened` | Screened-run corrected matrix matching Pred_raw_screened rows and antibody columns. Its optional event identities and correction formula are validated independently on that run. |
| `Infinity_annotation` | Common data.frame with unique filenames as row names, unique nonmissing Infinity_target IDs and Infinity_isotype references among retained targets. Antibody and matched-control definitions must agree across runs. |
| `Background_correction_QC` | Full-model qc_background_correction() result. Background_QC supplies per-group measured staining evidence for the conservative feature flags. |
| `Group_difference_QC` | Full-model qc_group_difference() result using exactly group1 and group2. Supplies full-input measured isotype-adjusted reference differences and support flags for every antibody. |
| `exploratory_channel` | Character scalar; default "PE-A". Measured exploratory column retained in both raw prediction matrices. Values on common cells must agree within validation_tolerance. |
| `group1` | Character scalar; default "SI". First contrast group, present in both prediction metadata objects and colors. |
| `group2` | Character scalar; default "Colon". Second contrast group, distinct from group1. Tissue differences are group2 minus group1. |
| `min_test_cells` | Integer scalar at least 3; default 20. Minimum paired finite own-well held-out cells per group for raw prediction support. |
| `min_common_cells` | Integer scalar at least 3; default 100. Minimum jointly finite common predicted cells for within-group corrected-expression stability and per-group tissue-effect support. |
| `spearman_cutoff` | Finite numeric scalar from -1 to 1; default 0.3. Minimum own-well Spearman correlation for model prediction pass; equality passes. |
| `r2_cutoff` | Numeric scalar; default 0. Predictive R2 must exceed this value for model prediction pass. R2 is 1 - SSE/SST and may be negative. |
| `bgc_stability_cutoff` | Finite numeric scalar from -1 to 1; default 0.5. Minimum full-versus-screened corrected-expression Spearman correlation on common cells for BGC_stable. |
| `residual_cor_cutoff` | Finite numeric scalar from 0 to 1; default 0.3. Absolute corrected-expression/isotype correlation at or above this threshold is residual association; conservative features require finite values strictly below it in both models/groups. |
| `min_effect_bgc_sd` | Nonnegative numeric scalar; default 0.1. Near-zero cutoff for each model corrected median contrast standardized by its own combined-group sample SD. |
| `min_effect_asinh` | Nonnegative numeric scalar; default 0.1. Near-zero cutoff for the measured full-input isotype-adjusted arcsinh contrast. |
| `validation_tolerance` | Positive numeric scalar; default 1e-6. Tolerance for common-cell measured-expression agreement and for correction reconstruction: absolute error <= tolerance * max(1, abs(expected)). Nonconstant finite isotype predictions and a valid correction fit are required for every antibody in each model. |
| `colours` | NULL (default) inherits full-run recovery colors; otherwise a named vector containing both contrast groups. Model colors are separately fixed as Full and Screened. |
| `verbose` | Logical scalar; default TRUE. Print overlap, prediction/stability, tissue-effect, robustness and feature-set summaries. |

| Aspect | Description |
|---|---|
| Outputs | `Cell_overlap_summary`: One-row input/training/predicted counts, common counts/percentages, identical-training-split and identical-prediction-set flags.<br>`Group_overlap_summary`: Full, screened and common predicted counts and overlap percentages for each contrast group.<br>`Common_metadata`: Full-run predicted metadata restricted to common event IDs, with Full_prediction_row and Screened_prediction_row mapping each model matrix. Group and original merged-well assignments must agree.<br>`Correction_validation`: Per-model/antibody maximum reconstruction error and Validation_pass. Any failed or unestimable correction stops execution.<br>`Prediction_comparison`: Per-target/model pooled (All) and contrast-group own-well metrics: paired finite N_Test, Pearson, Spearman, predictive R2, RMSE and QC_pass. Both models use the same jointly finite measured/raw prediction pairs.<br>`Prediction_comparison_wide`: Full/Screened model metrics side by side, with Spearman and R2 changes (Screened minus Full).<br>`Prediction_summary`: Model/type/group support counts, accuracy medians and pass percentages.<br>`Stability_QC`: Per-antibody pooled/group common-cell support, raw/corrected/control model correlations, raw/corrected isotype associations and stability/residual flags, using cells finite across all six expression vectors.<br>`Stability_summary`: By-group correlation medians and assessable/stable/residual target counts.<br>`Tissue_effect_QC`: Per-antibody group2-minus-group1 corrected deltas, model-specific standardized and rank effects, measured reference, cell support, direction status and measured-concordance flags.<br>`Tissue_effect_summary`: Antibody counts by full-versus-screened tissue Direction_status.<br>`Effect_correlations`: Across-antibody Spearman correlations for corrected/rank model effects and measured-versus-model corrected effects; undefined or low-target-support correlations are NA.<br>`Isotype_robustness`: Control-class associated-antibody counts, median minimum stability and robust/conservative/tissue-candidate counts.<br>`Target_QC`: Integrated tissue, raw-prediction, stability and staining support with Robustness_class, Conservative_feature and Robust_tissue_candidate.<br>`Robustness_summary`: Counts by robustness class: Robust across models, Screened model supported, Full model dependent, Corrected expression unstable, Insufficient validation or Limited prediction support.<br>`Feature_sets`: Named character vectors All, Full_supported, Screened_supported, Robust, Conservative and Robust_tissue_candidates. Conservative additionally requires low residual association in both models/groups and assessable above-control staining in at least one group; robust tissue candidates also require matching non-negligible measured/model tissue directions.<br>`Feature_set_summary`: Number of antibody targets in each feature set.<br>`plots`: Named ggplot list: Prediction_accuracy, Background, Cell_stability, Tissue_effect, Measured_concordance, Isotype_robustness and Robustness_summary. Supported-data plots are NULL when no eligible rows remain.<br>`Settings`: Contrast groups, support/prediction/stability/residual/effect thresholds, group colors and fixed Full/Screened model colors. |

```r
Backbone_robustness_QC <- qc_backbone_robustness(Cell_recovery_QC, Cell_recovery_QC_screened, Pred_raw, Pred_bgc, Pred_raw_screened, Pred_bgc_screened, Selection_QC$Infinity_annotation, Background_correction_QC, Group_difference_QC, group1 = "SI", group2 = "Colon")
Backbone_robustness_QC$Cell_overlap_summary
Backbone_robustness_QC$Target_QC
Backbone_robustness_QC$Feature_sets$Conservative
```

## 5. Differential protein expression — notebook 03

### limma-protein-pairwise

| Aspect | Description |
|---|---|
| Function | `limma_protein_pairwise()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires limma, SeuratObject and dplyr (plus statmod for robust moderation). Fits group2-minus-group1 contrasts with limma empirical Bayes and BH correction. Removes constant or invalid proteins and checks design rank and residual degrees of freedom. Biological-sample mode averages cells within sample/group; paired mode includes only complete pairs. Cell-level P values do not account for biological replication. Fitted expression differences reflect the assay scale, not an assumed fold-change. No transformations or model imputation are performed. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `obj` | Seurat object containing the selected assay and aligned cell metadata. Required. |
| `assay` | Character assay name. For imputed protein data, use imputed. Default: imputed. |
| `group_col` | Character cell-metadata column defining the comparison or heatmap groups. Default: Tissue. |
| `group1` | Character first group; the fitted contrast is group2 minus group1. Default: SI. |
| `group2` | Character second group, distinct from group1; positive differences indicate this group is higher. Default: Colon. |
| `features` | NULL uses assay VariableFeatures, falling back to all rows; otherwise character protein names intersected with available features. Default: NULL. |
| `subset` | NULL or a logical expression evaluated in cell metadata, with caller-environment fallback. Missing logical entries are excluded; vector length must match cells. Default: NULL. |
| `sample_col` | NULL fits cells as analysis units (exploratory). Otherwise a metadata column identifying independent biological samples; expression is averaged per sample/group before fitting. Default: NULL. |
| `paired` | Logical. Requires sample_col; retains only samples represented in both groups and includes a sample term in the design. Default: FALSE. |
| `fdr_cutoff` | Numeric adjusted-P-value cutoff. NULL disables this filter in the heatmap; DE classification expects a numeric cutoff. Default: 0.05. |
| `effect_cutoff` | Nonnegative numeric minimum absolute fitted expression difference for directional calls. This is on the assay data scale, not necessarily log fold-change. Default: 0.1. |
| `robust` | Logical passed to limma::eBayes; robust moderation requires statmod. Default: TRUE. |
| `verbose` | Logical; print analysis/filtering and ordering summaries. Default: TRUE. |

| Aspect | Description |
|---|---|
| Output | A data.frame, ordered by FDR and keyed by Protein row names. Columns: Protein, Group1/Group2, per-group means/SDs, AveExpr, Expression_difference, Cohen_d, moderated t, P.Value, BH FDR, B and Direction; nonconflicting assay feature metadata are appended. Cohen_d uses pooled between-analysis-unit SD even for paired designs, not paired-difference SD. Settings attribute records assay, contrast, original cell and fitted-unit counts, sample column, pairing, cutoffs and analysis unit. No files are written. |

```r
DE <- limma_protein_pairwise(protein_object, sample_col = "Donor", paired = TRUE, group1 = "SI", group2 = "Colon")
head(DE)
attr(DE, "Settings")
```

### plot-de-heatmap

| Aspect | Description |
|---|---|
| Function | `plot_DE_heatmap()` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |
| Behavior | Requires SeuratObject, Matrix, ComplexHeatmap, circlize and RColorBrewer. Filters DE rows, removes duplicate features, computes cell-weighted group means and optionally clusters within direction blocks. Use mean_expression=as_is for imputed proteins. Heatmap means are cell-weighted even when DE used equally weighted sample means; align the object cell subset and interpret this distinction. Centered/z-scored or negative unscaled matrices use signed color limits. Does not perform DE. |

**Parameters**

| Parameter | Type, meaning, default and constraints |
|---|---|
| `de_result` | DE data.frame or edgeR TopTags object; for the included protein DE function specify gene_col=Protein and logfc_col=Expression_difference. Required. |
| `object` | Seurat object providing expression and cell metadata. Supply the same cells used for the DE analysis when subsetting or pairing. Required. |
| `group_col` | Character cell-metadata column defining the comparison or heatmap groups. Required. |
| `group_order` | Character vector of at least two unique groups, in desired heatmap column order. Each must have cells. Required. |
| `gene_col` | NULL detects common gene-name columns or uses nondefault row names; explicitly use Protein for limma_protein_pairwise output. Default: NULL. |
| `logfc_col` | Character effect column; use Expression_difference for the included protein DE output. Default: logFC. |
| `fdr_col` | NULL detects adj.P.Val, FDR, padj, p_val_adj or adj.P; otherwise name the adjusted-P column. Default: NULL. |
| `direction_col` | Character direction column; if absent, derive two-group direction from effect sign and positive_group. Default: Direction. |
| `direction_order` | NULL preserves factor levels or observed directions; otherwise unique labels covering all retained directions. Default: NULL. |
| `positive_group` | NULL uses group_order[2]; otherwise group whose higher expression corresponds to positive effects when deriving directions. Default: NULL. |
| `fdr_cutoff` | Numeric adjusted-P-value cutoff. NULL disables this filter in the heatmap; DE classification expects a numeric cutoff. Default: 0.05. |
| `logfc_cutoff` | NULL disables effect filtering; otherwise minimum absolute effect value. Default: 0. |
| `expr_cutoff` | NULL disables abundance filtering; otherwise minimum finite abundance from expr_col. Default: NULL. |
| `expr_col` | NULL detects AveExpr or logCPM; otherwise abundance column for expr_cutoff. Default: NULL. |
| `n_genes_per_direction` | NULL keeps all filtered rows; otherwise positive integer cap per direction after ordering and deduplication. Default: NULL. |
| `exclude_directions` | Character direction labels excluded ignoring case; use character() to retain all directions. Default: c("NS", "Not significant", "Non-significant", "Unchanged"). |
| `order_by` | Choice logFC or adj.p. Order within directions by absolute effect or adjusted P value, respectively, before optional clustering. Default: c("logFC", "adj.p"). |
| `cluster_rows` | Logical; reorder rows within each direction block using group means. Columns remain in group_order. Default: TRUE. |
| `clustering_distance` | Choice pearson, spearman or euclidean. Correlation distance is sqrt(2*(1-correlation)); constant rows are appended without correlation clustering. Default: c("pearson", "spearman", "euclidean"). |
| `clustering_method` | Character method passed to stats::hclust. Default: ward.D2. |
| `assay` | Character assay name. For imputed protein data, use imputed. Default: RNA. |
| `layer` | Character assay expression layer. Non-data layers require mean_expression=as_is. Default: data. |
| `mean_expression` | Choice log1p_mean, linear_mean or as_is. First two undo log1p before group averaging; log1p_mean then logs the mean again. For imputed/arcsinh protein data choose as_is. Default: c("log1p_mean", "linear_mean", "as_is"). |
| `row_scaling` | Choice zscore, center, none or minmax, applied across group means per protein. Constant-row denominators are replaced by one. Default: c("zscore", "center", "none", "minmax"). |
| `colour_limit` | NULL derives limits from plotted values; otherwise positive finite scalar. Signed data use symmetric limits, including negative unscaled expression. Default: NULL. |
| `colours` | Character color vector defining a continuous gradient; default BuPu colors are also saved in cell_qc_palettes$de_heatmap. Default: RColorBrewer::brewer.pal(9, "BuPu")[1:8]. |
| `show_gene_names` | Logical; display heatmap row names. Default: FALSE. |
| `show_column_names` | Logical; display group column names. Default: TRUE. |
| `show_direction` | Logical; show direction-block titles. Default: FALSE. |
| `show_legend` | Logical; display the continuous color legend. Default: TRUE. |
| `row_font_size` | Numeric row-name font size in points. Default: 8. |
| `column_font_size` | Numeric column-name font size in points. Default: 11. |
| `column_names_rot` | Numeric rotation of column names in degrees. Default: 90. |
| `direction_font_size` | Numeric direction-block title font size in points. Default: 10. |
| `row_gap` | Numeric direction-block gap in millimeters. Default: 0. |
| `cell_height` | Numeric height per heatmap row in millimeters. Default: 2. |
| `cell_width` | Numeric width per group column in millimeters. Default: 10. |
| `heatmap_name` | NULL generates a scaling-specific legend title; otherwise character heatmap/legend name. Default: NULL. |
| `draw_heatmap` | Logical; TRUE draws on the active graphics device, FALSE returns an undrawn heatmap. No output file is opened automatically. Default: TRUE. |
| `verbose` | Logical; print analysis/filtering and ordering summaries. Default: TRUE. |

| Aspect | Description |
|---|---|
| Output | An invisible list with heatmap (ComplexHeatmap::Heatmap object) and plot_matrix (filtered, ordered, row-scaled group-mean matrix). With draw_heatmap=TRUE, the heatmap is also drawn on the active graphics device. Column ordering is fixed; row ordering is computed within direction blocks. Intermediate gene tables are not returned. |

```r
Heatmap_result <- plot_DE_heatmap(DE, protein_object, "Tissue", c("SI", "Colon"), gene_col = "Protein", logfc_col = "Expression_difference", assay = "imputed", mean_expression = "as_is")
Heatmap_result$plot_matrix
```

## 6. Shared plotting utilities

### theme-cell

| Aspect | Description |
|---|---|
| Function | `theme_cell(base_size = 14)` |
| Source | [InfinityFlow_Inhouse_Pipeline.R](InfinityFlow_Inhouse_Pipeline.R). |

| Aspect | Description |
|---|---|
| Input | `base_size` — positive finite text size in points, default 14. |

| Aspect | Description |
|---|---|
| Output | a ggplot2 theme.<br>no files or global theme settings are changed. |

| Aspect | Description |
|---|---|
| Style | classic axes; centered bold title; centered subtitle; dark axis text; bold x-axis and facet labels; top legend without title. |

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
- QC5 palettes: `plate_type`, `plate_status`, `plate_coverage`; sequential gradient: `plate_heatmap`.
- QC6 palettes: `selection_status`, `selection_cutoff`, `selection_steps`, `marker_selection`.
- Post-InfinityFlow palettes: `prediction_status` and `prediction_accents`; group colors are generated/inherited and returned in Settings.
- Post-InfinityFlow background colors: `background_before_after` and `background_accents`.
- Tissue-difference palettes: `tissue_concordance` and `tissue_rank_support`.
- Backbone comparison palettes: `backbone_models`, `backbone_direction`, `backbone_robustness`, `backbone_screened_support`.
- DE heatmap gradient: `de_heatmap` (BuPu, eight colors).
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
