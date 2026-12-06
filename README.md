# InfinityFlow Inhouse Pipeline

- Reusable R functions for in-house InfinityFlow studies.
- Includes twenty-four functions for layout annotation, FCS import, technical QC, cell-count QC, and consistent plotting.

## Function guide

- **[All functions and individual usage examples](FUNCTIONS.md)**
- Functions are listed in workflow order, with inputs, outputs, dependencies, and examples.

## Getting started

- Clone this repository.
- Open R in the repository directory.
- Install the required packages, then source the single R file:

```r
install.packages(c("readxl", "stringr", "dplyr", "tidyr", "tibble",
                   "purrr", "ggplot2", "scales", "ggridges"))
# flowCore is distributed through Bioconductor:
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(c("flowCore", "Biobase"))
source("InfinityFlow_Inhouse_Pipeline.R")
```

- You can copy this one R file into another study and source it using its full path; no other repository files are needed at runtime.
- Sourcing defines the functions and `cell_qc_palettes`; it does not read study data or run analyses.

- Use ggplot2 >= 3.4.0 for `linewidth` support.
- This repository is a sourced function collection; it does not require package installation.
- Follow the [example workflow](scripts/example_workflow.R), replacing its input paths and study labels.

## Function summary

- `get_well_annotation(layout_file)` — returns a well annotation table with marker, clone, isotype matches, and layout reports.
- `get_fcs_metadata(folder_dir)` — returns a file metadata table with well coordinates, study labels, paths, and excluded-file reports.
- `get_fcs_data(FCS_metadata)` — returns a FileID-named list of raw flowFrames with read logs; failed reads retain NULL entries.
- `get_fcs_qc(FCS_metadata, FCS_data)` — returns metadata with technical QC, channel medians, and failed-QC reports.
- `annotate_fcs_metadata(FCS_metadata, Well_annotation)` — returns metadata joined to antibody annotations, with unmatched-file and missing-well reports.
- `qc_cell_number(FCS_metadata, Well_annotation, expected_groups = ...)` — returns a list of cell-count tables, retention summaries, QC reports, plots, and settings.
- `qc_missing_antibodies(Cell_QC)` — QC2: antibody and marker availability; see the [function guide](FUNCTIONS.md#qc-missing-antibodies) for inputs, reports and plots.
- `qc_isotype_availability(Cell_QC, Well_annotation)` — QC3: matched-isotype availability and retention; see the [function guide](FUNCTIONS.md#qc-isotype-availability) for inputs, reports and plots.
- `qc_fluorescence(Cell_QC, Isotype_QC, FCS_data)` — QC4: fluorescence background and isotype adjustment; see the [function guide](FUNCTIONS.md#qc-fluorescence) for inputs, reports and plots.
- `qc_plate_layout(Cell_QC, Missing_QC, Isotype_QC, Fluorescence_QC)` — QC5: returns plate maps, spatial QC tables and preliminary eligibility.
- `qc_antibody_selection(Cell_QC, Isotype_QC, Well_annotation)` — QC6: returns final selection, biological target names, original-to-final mappings, required controls, InfinityFlow annotations and a merge manifest.
- `merge_fcs_for_infinityflow(...)` — writes selected per-well merged FCS files with global EventKey and returns cell-level provenance and export validation reports.
- `get_backbone_specification(fcs_dir)` — retrieves channel names and marker descriptions; leaves `type` as `NA` for manual annotation.
- `qc_cell_recovery(...)` — post-InfinityFlow QC1: validates cell identity, train/test separation, recovery and group composition.
- `qc_prediction_accuracy(...)` — post-InfinityFlow QC2: scores original-well held-out predictions with correlation, predictive R2, errors, SD ratios and optional AUC.
- `plot_prediction_targets(Prediction_accuracy_QC, targets)` — plots chosen biological targets with group-specific held-out accuracy statistics.
- `qc_background_correction(...)` — post-InfinityFlow QC3: checks the correction formula, measured staining, residual isotype association and retained variance.
- `plot_background_targets(...)` — plots selected antibodies before/after correction using matched sampled cells and full-data correlation labels.
- `qc_group_difference(...)` — post-InfinityFlow QC4: compares measured and predicted tissue effects before/after isotype correction.
- `plot_tissue_signature_candidates(Group_difference_QC, top_n = 15L)` — ranks preliminary supported candidates per enriched group.
- `qc_backbone_robustness(...)` — post-InfinityFlow QC5: compares full/screened models on shared held-out cells and returns robustness classes and feature sets.
- `limma_protein_pairwise(...)` — limma group contrasts with optional biological-sample aggregation and pairing.
- `plot_DE_heatmap(...)` — direction-organized group-mean expression heatmaps.
- `theme_cell(base_size = 14)` — returns the supplied ggplot2 theme for consistent figures.

## Quick usage

```r
source("InfinityFlow_Inhouse_Pipeline.R")

# Replace paths and biological group labels with your study inputs.
Well_annotation <- get_well_annotation("data/LEGENDScreen.xlsx")
FCS_metadata <- get_fcs_metadata("data/fcs",
    tissue_patterns = c(Lung = "Lung", Spleen = "Spleen"))
FCS_data <- get_fcs_data(FCS_metadata)
FCS_metadata <- get_fcs_qc(FCS_metadata, FCS_data)
FCS_metadata <- annotate_fcs_metadata(FCS_metadata, Well_annotation)
Cell_QC <- qc_cell_number(FCS_metadata, Well_annotation,
    expected_groups = c("Lung", "Spleen"))
Cell_QC$Group_summary
print(Cell_QC$plots$Cell_counts)

# QC2: antibody/marker coverage (independent of minimum cell counts).
Missing_QC <- qc_missing_antibodies(Cell_QC)
# QC3: exact isotype matching, control QC and antibody retention.
Isotype_QC <- qc_isotype_availability(Cell_QC, Well_annotation)
# QC4: pooled-cell fluorescence summaries and background/isotype comparisons.
# Replace PE-A with the exploratory channel in your acquisition.
Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC,
    FCS_data = FCS_data, exploratory_channel = "PE-A")
print(Fluorescence_QC$plots$All_channels)

# QC5: inspect spatial patterns and preliminary eligibility.
Plate_QC <- qc_plate_layout(Cell_QC, Missing_QC, Isotype_QC, Fluorescence_QC)
print(Plate_QC$plots$Plate_eligibility)
# QC6: select antibody wells and required controls; prepare future merge inputs.
Selection_QC <- qc_antibody_selection(Cell_QC, Isotype_QC, Well_annotation,
    Fluorescence_QC = Fluorescence_QC)
Selection_QC$Selection_summary
Selection_QC$Target_name_mapping
Selection_QC$Infinity_annotation
Selection_QC$Merge_manifest
# No FCS files are merged or written by QC6.

# 7. Merge the QC6-selected exports. This step writes FCS files.
FCS_data_selected <- FCS_data[Selection_QC$FCS_metadata_selected$FileID]
Merged_FCS <- merge_fcs_for_infinityflow(FCS_data_selected,
    Selection_QC$FCS_metadata_selected, Selection_QC$Infinity_annotation,
    output_dir = "results/merged_fcs", exploratory_channel = "PE-A")
Merged_FCS$Merge_summary
# Original channel descriptions are preserved; exploratory description = Legend.
# Save Merged_FCS$Cell_metadata explicitly if needed for downstream provenance.

# 8. Retrieve channel annotation, then assign roles manually.
# Retrieve names/descriptions without assigning channel roles.
backbone_specification <- get_backbone_specification(Merged_FCS$FCS_dir)
backbone_specification  # Every type starts as NA, including EventKey.

# Example manual annotation; replace these acquisition-channel names for your panel.
backbone_specification$type <- "discard"
backbone_specification$type[backbone_specification$name %in% c("FITC-A", "APC-A")] <- "backbone"
backbone_specification$type[backbone_specification$name == "PE-A"] <- "exploratory"
# EventKey remains discard in this example; never use it as an input feature.
```

- [Individual function calls and output details](FUNCTIONS.md).
- [Reusable named colors](InfinityFlow_Inhouse_Pipeline.R): well types, pass/fail status, and plot accents.
- QC2 checks availability even for low-cell wells; QC3 applies antibody and isotype count thresholds.
- QC4 requires at least two channels. Supply `FCS_data` for pooled-cell medians and cellular blank-well correlations; omit it for descriptive median-of-file-medians summaries.
- Fluorescence correlations are descriptive background associations; adjusted signals do not change the original events.
- QC5 visualizes preliminary eligibility; QC6 applies final thresholds and manual well exclusions.
- QC6 defaults to biological marker names, standardized isotype names and clone/well suffixes for duplicates; original IDs remain in `*_original` columns.
- Set `use_marker_names = FALSE` for the previous target IDs; use `show_marker` and `show_values` to control final plate labels.
- QC6 retains separate antibody clones, includes only required passing controls, and excludes blanks.
- QC6 fluorescence flags are descriptive; they do not filter selection. No FCS merging or InfinityFlow analysis is performed.
- Supply expected groups explicitly to detect groups absent from all files.
- Export names must follow `export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs`; plate IDs must match the layout.
- Merged FCS channel descriptions come from the first selected file; the exploratory description is `Legend` and `EventKey` has no description.
- Multiple exports per well/group are summed; confirm that exported populations do not overlap.

## Post-InfinityFlow prediction QC

- These steps follow model fitting/prediction; they are separate from pre-analysis QC1--QC6 above.
- [Complete example and required upstream objects](scripts/example_prediction_qc.R).
- Keep EventKey unchanged through parsing, transformation and prediction; metadata is matched by identity and prediction row order is verified.
- Recovery QC diagnoses a 50 percent per-well training split; other split conventions produce diagnostic warnings.
- Accuracy uses original-well held-out cells only; transformed measurements and raw model predictions must share the same scale.
- Predictive R2 is `1 - SSE/SST`, so it can be negative. Optional AUC thresholds are named by merged filename and use the measured transformed scale.
- These functions inspect existing outputs; they do not fit or run InfinityFlow.

```r
Cell_recovery_QC <- qc_cell_recovery(xp, pe, train_set, sampling_preds,
    Merged_FCS$Cell_metadata, Pred_raw, xp_scaled = xp_scaled)
Prediction_accuracy_QC <- qc_prediction_accuracy(Cell_recovery_QC, Pred_raw,
    xp_scaled, Selection_QC$Infinity_annotation)
print(plot_prediction_targets(Prediction_accuracy_QC, targets = c("CD3")))
```

- Background QC compares raw measured staining on an arcsinh scale with matched controls; predicted association metrics use the supplied model scale.
- With `validate_correction = TRUE`, corrected values must match the per-antibody global regression formula; mismatches stop the QC function.
- The target visualization resets the RNG seed for reproducible group sampling and uses the same cells across targets and correction states.

```r
Background_correction_QC <- qc_background_correction(Cell_recovery_QC,
    Prediction_accuracy_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation)
print(plot_background_targets(Background_correction_QC, Cell_recovery_QC,
    Pred_raw, Pred_bgc, targets = c("CD3")))
```

- Tissue differences are always `group2 - group1`; specify the two group labels explicitly.
- Raw effects share the measured combined-group SD scale. Corrected effects use different measurement/prediction scales, so concordance assesses direction.
- Supported candidates require QC2 pass in both groups and concordant population-corrected direction. They are preliminary signatures, not replicate-level significance tests.

```r
Group_difference_QC <- qc_group_difference(Cell_recovery_QC, Prediction_accuracy_QC,
    Background_correction_QC, xp, Pred_raw, Pred_bgc, Selection_QC$Infinity_annotation,
    group1 = "SI", group2 = "Colon")
p_signature <- plot_tissue_signature_candidates(Group_difference_QC, top_n = 15L)
if (!is.null(p_signature)) print(p_signature)
```

- Backbone robustness requires an independently fitted screened run and its own recovery-QC object. Use the same original event set and preserve event identities across both runs.
- Only cells held out from both models enter comparisons. Training-split differences are reported and affect interpretation.
- Both corrected matrices must match their own run-specific correction formula. Conservative features additionally require stable corrected expression, low residual isotype association, and measured staining support.

```r
Backbone_robustness_QC <- qc_backbone_robustness(Cell_recovery_QC,
    Cell_recovery_QC_screened, Pred_raw, Pred_bgc, Pred_raw_screened, Pred_bgc_screened,
    Selection_QC$Infinity_annotation, Background_correction_QC, Group_difference_QC,
    group1 = "SI", group2 = "Colon")
Backbone_robustness_QC$Feature_sets$Conservative
```

## Differential protein expression

- [Complete limma and protein heatmap example](scripts/example_differential_expression.R).
- Additional dependencies: `SeuratObject` (v5 for DE LayerData), `limma`, `statmod`, `Matrix`, `ComplexHeatmap`, `circlize`, `RColorBrewer`.
- Prefer biological-sample analysis with `sample_col`; cell-level mode is exploratory and does not account for biological replication.
- Paired analysis retains complete sample pairs. Positive expression differences mean `group2 - group1`.
- For imputed proteins, specify `gene_col = "Protein"`, `logfc_col = "Expression_difference"`, `assay = "imputed"`, `mean_expression = "as_is"` in the heatmap.
- Supply matching filtered cells to both functions. Heatmap group means are cell-weighted, while sample-level DE uses equally weighted sample means.

```r
DE <- limma_protein_pairwise(protein_object, sample_col = "Donor", paired = TRUE)
Heatmap_result <- plot_DE_heatmap(DE, protein_object, "Tissue", c("SI", "Colon"),
    gene_col = "Protein", logfc_col = "Expression_difference", assay = "imputed",
    mean_expression = "as_is")
```

## Organization

- `FUNCTIONS.md`: function inventory and individual usage instructions.
- `AGENTS.md`: conventions for maintaining this project.
- `InfinityFlow_Inhouse_Pipeline.R`: all twenty-four documented functions and saved palettes, organized into sections.
- `scripts/`: example workflow calling the functions.
- `tests/`: synthetic integration and standalone-source checks.
- Keep study-specific data and generated results outside the reusable source folders.

## Verification

- Run `Rscript --vanilla tests/run_tests.R` from the repository root.
- Tests require the runtime packages above plus `openxlsx` for synthetic Excel fixtures.
- Tests create and remove temporary synthetic inputs; no study data is required.
- On Windows, set `TMP` and `TEMP` to a writable D: directory before launching R to keep temporary writes on D:.

## Documentation conventions

- Convert supplied analysis scripts into reusable functions.
- Document every function with Roxygen comments:
  - Purpose and assumptions.
  - Every input parameter using `@param`.
  - Output type, structure, and meaning using `@return`.
  - Usage examples using `@examples`.
  - Dependencies and file-writing side effects, where applicable.
- Update this README and the function guide whenever functions change.
- Save supplied palettes with stable names for reuse across studies.
- Keep instructions short, logical, and organized with bullet points.
