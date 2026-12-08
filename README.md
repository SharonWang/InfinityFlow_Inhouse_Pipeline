# InfinityFlow Inhouse Pipeline

- Reusable R functions for in-house InfinityFlow studies.
- Includes twenty-four functions spanning input QC, FCS preparation, prediction QC, differential protein expression and plotting.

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

## Pipeline notebooks

Run the notebooks in numerical order using an **R Jupyter kernel**. These are study-specific worked examples with saved tables and figures; source the reusable functions from the repository root R file.

| Order | Notebook | What it does | Required inputs | Main outputs / next handoff |
|---|---|---|---|---|
| 01 | [Input QC and InfinityFlow preparation](notebooks/01_QC_input.ipynb) | Annotates wells and FCS exports; imports events; runs input QC1–QC6; selects antibodies; merges FCS files; prepares channel roles. | LEGENDScreen Excel layout, per-well FCS exports, tissue/sample labels and exploratory channel. | QC reports/plots, selected metadata and annotations, `merged_fcs/`, `Cell_metadata.rds`, `backbone_specification.csv` for notebook 02. |
| 02 | [InfinityFlow and prediction QC](notebooks/02_InfinityFlow.ipynb) | Fits the full-backbone XGBoost model through `infinityFlow::infinity_flow()`; runs post-fit QC1–QC4; plots prediction accuracy, background correction and tissue concordance. | Notebook 01 merged FCS, channel-role CSV, InfinityFlow annotation and cell provenance. | Corrected predictions, antibody ID table, saved intermediates, prediction metadata, feature QC, background QC and tissue-candidate reports for notebook 03. |
| 03 | [Seurat, limma and protein visualization](notebooks/03_Seurat_Limma.ipynb) | Builds measured `raw` and predicted `imputed` assays; adds feature/cell QC metadata; runs PCA/UMAP; compares SI populations with Colon; subclusters Colon cells and tests cluster markers. | Corrected prediction CSV, antibody ID table, channel-role CSV, predicted-cell metadata, prediction QC and background QC. | Seurat RDS objects, pairwise/cluster DE tables, protein heatmaps, UMAPs and marker/isotype summaries. |

### Configure before running

| Setting | What to check or change |
|---|---|
| R kernel | Install Jupyter and IRkernel in your analysis environment, then select an available R kernel. Saved kernel name `ir542` is the author's environment label, not a package-version requirement. |
| Function source | The first source cell locates `InfinityFlow_Inhouse_Pipeline.R` from the repository root or `notebooks/`. If launched elsewhere, set `PIPELINE_FILE` to its full path. |
| Study paths | Replace the saved HPC paths in `BASE_DIR`, `INPUT_DIR`, `INFINITY_DIR`, `RESULT_DIR` and `OUTDIR`; keep notebook 01 output paths aligned with notebook 02 inputs, and notebook 02 exports aligned with notebook 03 inputs. |
| Panel and groups | Replace SI/Colon, sample/subpopulation labels, workbook/FCS locations, channels, thresholds, exclusions and displayed proteins for your study. Notebook 01's positional channel-role vector is panel-specific: inspect the channel table before assigning it; keep EventKey as `discard`. |
| Model resources | Notebook 02 currently uses seed 1234, four cores, all input events, 1,000 prediction events per well and XGBoost with 500 rounds / eta 0.05. Adapt to allocated resources and study needs; retain intermediate RDS files for prediction QC. |
| Statistical unit | Notebook 03's supplied DE calls use cells as analysis units and are exploratory. For biological inference, supply independent sample IDs through `sample_col`; use `paired = TRUE` only for matched samples. `Sample` in this example labels populations, so it is not automatically a donor identifier. |
| Saved outputs | Outputs show the author's previous study run and are retained for inspection. Re-run sequentially after configuration; these study notebooks have not been re-executed against your data in this update. Notebook 01 currently permits overwriting merged FCS exports. |

### Files passed between notebooks

Paths below are relative to the example study analysis directory (`INPUT_DIR`, currently `BASE_DIR/analysis_v3`), **not** this Git repository.

| Producer → consumer | Relative path | Contents / use |
|---|---|---|
| 01 → 02 | `merged_fcs/` | Selected per-well merged FCS, including EventKey provenance. |
| 01 → 02 | `QC6_Antibody_selection/Infinity_annotation.rds` | Target/isotype mapping used for model annotation. |
| 01 → 02 | `Cell_metadata.rds` | Original event identity and biological metadata. |
| 01 → 02 and 03 | `backbone_specification.csv` | Channel descriptions and manually reviewed roles. |
| 02 → 03 | `InfinityFlow/Full_backbone/predicted_data_background_corrected.csv` | Corrected proteins, measured backbone and existing UMAP coordinates. |
| 02 → 03 | `InfinityFlow/Full_backbone/Exploratory_Ab_ID_table.csv` | Protein IDs, names and source-file mapping. |
| 02 → 03 | `InfinityFlow/QC1_Cell_recovery/Predicted_metadata.rds` | Identity-aligned predicted-cell metadata. |
| 02 → 03 | `InfinityFlow/QC2_Prediction_accuracy/Prediction_QC.rds` | Held-out feature QC used to select supported proteins. |
| 02 → 03 | `InfinityFlow/QC3_Background_correction/Background_QC.rds` | Background/isotype diagnostics for marker interpretation. |
| 02 → prediction QC | `InfinityFlow/Full_backbone_intermediary/rds/` | Measurements, transformed data, train/test sampling and raw/corrected predictions; retain alongside model outputs. |

### Notebook packages and scope

| Notebook | Packages in addition to the shared function dependencies |
|---|---|
| 01 | `tidyverse`, `ggridges`, `patchwork`. |
| 02 | `infinityFlow`, its model/runtime dependencies, `tidyverse`, `flowCore`, `patchwork`. |
| 03 | Seurat v5-compatible `Seurat` / `SeuratObject`, `limma`, `statmod`, `Matrix`, `ComplexHeatmap`, `circlize`, `RColorBrewer`, `dplyr`, `tidyr`, `ggplot2`, `patchwork`. |

The notebooks provide orchestration around the single R function file. Notebook 02 fits one full-backbone model and runs post-fit QC1–QC4; the optional `qc_backbone_robustness()` function requires a separately fitted screened model and is not demonstrated there. Raw FCS, workbook inputs and external study result files are not bundled. If a large notebook preview is unavailable on GitHub, download it and open it in Jupyter.

## Function summary

Use the tables in workflow order. Function links open the complete parameter tables and individual examples in [FUNCTIONS.md](FUNCTIONS.md). InfinityFlow fitting and Seurat-object construction are demonstrated in the notebooks.

### 1. Input annotation and import

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 01 | [`get_well_annotation()`](FUNCTIONS.md#get-well-annotation) | Before FCS annotation | LEGENDScreen Excel layout | Well annotation, isotype matches and layout reports |
| 02 | [`get_fcs_metadata()`](FUNCTIONS.md#get-fcs-metadata) | Before reading events | FCS export folder and study-label patterns | File metadata, well coordinates and discovery reports |
| 03 | [`get_fcs_data()`](FUNCTIONS.md#get-fcs-data) | After file discovery | FCS metadata | FileID-named flowFrames and read logs |
| 04 | [`get_fcs_qc()`](FUNCTIONS.md#get-fcs-qc) | After event import | FCS metadata and flowFrames | Technical QC, channel medians and failure reports |
| 05 | [`annotate_fcs_metadata()`](FUNCTIONS.md#annotate-fcs-metadata) | Before input QC | FCS metadata and well annotation | Antibody-annotated metadata and unmatched-well reports |

### 2. Input QC and antibody selection — notebook 01

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 06 | [`qc_cell_number()`](FUNCTIONS.md#qc-cell-number) | Input QC1: assess cell retention | Annotated metadata, layout and expected groups | Cell-count tables, retention summaries and plots |
| 07 | [`qc_missing_antibodies()`](FUNCTIONS.md#qc-missing-antibodies) | Input QC2: check coverage | Cell-number QC | Antibody/marker availability reports and plots |
| 08 | [`qc_isotype_availability()`](FUNCTIONS.md#qc-isotype-availability) | Input QC3: verify matched controls | Cell-number QC and layout | Isotype availability, control QC and retention reports |
| 09 | [`qc_fluorescence()`](FUNCTIONS.md#qc-fluorescence) | Input QC4: inspect background | Cell-number QC, isotype QC and optional flowFrames | Fluorescence summaries, background associations and plots |
| 10 | [`qc_plate_layout()`](FUNCTIONS.md#qc-plate-layout) | Input QC5: inspect spatial patterns | Cell-number, missing-antibody, isotype and fluorescence QC | Plate maps and preliminary eligibility |
| 11 | [`qc_antibody_selection()`](FUNCTIONS.md#qc-antibody-selection) | Input QC6: finalize selected wells | Cell-number QC, isotype QC and layout; optional fluorescence QC | Selected metadata, target mapping, required controls and merge manifest |

### 3. InfinityFlow input preparation — notebook 01

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 12 | [`merge_fcs_for_infinityflow()`](FUNCTIONS.md#merge-fcs-for-infinityflow) | After final antibody selection | Selected flowFrames, selected metadata and InfinityFlow annotation | Merged FCS files, EventKey provenance and export validation |
| 13 | [`get_backbone_specification()`](FUNCTIONS.md#get-backbone-specification) | Before InfinityFlow fitting | Merged FCS directory | Channel/marker table; manually assign backbone, exploratory and discard roles |

### 4. Prediction QC — after fitting in notebook 02

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 14 | [`qc_cell_recovery()`](FUNCTIONS.md#qc-cell-recovery) | Post-fit QC1: verify event identity | InfinityFlow intermediates, cell provenance and raw predictions | Recovery, train/test separation and group-composition reports |
| 15 | [`qc_prediction_accuracy()`](FUNCTIONS.md#qc-prediction-accuracy) | Post-fit QC2: assess held-out predictions | Recovery QC, raw predictions, transformed measurements and annotation | Held-out correlations, predictive R2, errors, SD ratios and optional AUC |
| 16 | [`plot_prediction_targets()`](FUNCTIONS.md#plot-prediction-targets) | After prediction accuracy QC | Prediction-accuracy QC and selected targets | Measured-versus-predicted target plots |
| 17 | [`qc_background_correction()`](FUNCTIONS.md#qc-background-correction) | Post-fit QC3: inspect isotype correction | Recovery/accuracy QC, measurements, raw/corrected predictions and annotation | Correction validation, staining support, residual association and variance reports |
| 18 | [`plot_background_targets()`](FUNCTIONS.md#plot-background-targets) | After background correction QC | Background/recovery QC, raw/corrected predictions and targets | Matched-cell plots before and after correction |
| 19 | [`qc_group_difference()`](FUNCTIONS.md#qc-group-difference) | Post-fit QC4: compare tissue effects | Recovery/accuracy/background QC, measurements, predictions and annotation | Measured/predicted effect concordance and supported candidate tables |
| 20 | [`plot_tissue_signature_candidates()`](FUNCTIONS.md#plot-tissue-signature-candidates) | After tissue-difference QC | Group-difference QC and top_n | Ranked preliminary tissue-associated protein plot |
| 21 | [`qc_backbone_robustness()`](FUNCTIONS.md#qc-backbone-robustness) | Optional post-fit QC5: compare two models | Full and independently fitted screened runs, their QC and predictions | Shared-held-out robustness classes and supported feature sets |

### 5. Differential protein expression — notebook 03

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 22 | [`limma_protein_pairwise()`](FUNCTIONS.md#limma-protein-pairwise) | After constructing the Seurat protein object | Seurat assay, groups and optional biological-sample/pairing metadata | Limma effect estimates, BH FDR, direction and analysis settings |
| 23 | [`plot_DE_heatmap()`](FUNCTIONS.md#plot-de-heatmap) | After selecting DE proteins | DE results and matching Seurat cells | Direction-organized heatmap and scaled group-mean matrix |

### 6. Shared plotting utilities

| Order | Function | When to use | Main inputs | Returns / writes |
|---|---|---|---|---|
| 24 | [`theme_cell()`](FUNCTIONS.md#theme-cell) | When styling ggplot figures at any stage | Base font size | Reusable ggplot2 theme |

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
- `notebooks/`: three ordered R study notebooks, with saved example outputs.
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
- Present function descriptions and parameters as tables, grouped in workflow order; keep setup notes concise.
