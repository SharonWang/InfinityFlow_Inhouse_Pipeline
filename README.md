# InfinityFlow Inhouse Pipeline

- Reusable R functions for in-house InfinityFlow studies.
- Includes seven functions for layout annotation, FCS import, technical QC, cell-count QC, and consistent plotting.

## Function guide

- **[All functions and individual usage examples](FUNCTIONS.md)**
- Functions are listed in workflow order, with inputs, outputs, dependencies, and examples.

## Getting started

- Clone this repository.
- Open R in the repository directory.
- Install the required packages, then source the R files:

```r
install.packages(c("readxl", "stringr", "dplyr", "tidyr", "tibble",
                   "purrr", "ggplot2", "scales"))
# flowCore is distributed through Bioconductor:
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("flowCore")
for (file in sort(list.files("R", pattern = "\\.R$", full.names = TRUE))) source(file)
```

- Use ggplot2 >= 3.4.0 for `linewidth` support.
- This repository is a sourced function collection; it does not require package installation.
- Follow the [example workflow](scripts/example_workflow.R), replacing its input paths and study labels.

## Workflow

1. `get_well_annotation(layout_file)` — read the manufacturer Excel layout and match isotypes.
2. `get_fcs_metadata(folder_dir)` — discover exports and assign well and study labels.
3. `get_fcs_data(FCS_metadata)` — import raw flowFrames once and retain read logs.
4. `get_fcs_qc(FCS_metadata, FCS_data)` — add technical QC and channel medians.
5. `annotate_fcs_metadata(FCS_metadata, Well_annotation)` — join antibody annotations and report missing wells.
6. `qc_cell_number(FCS_metadata, Well_annotation, expected_groups = ...)` — summarize counts, retention, missing groups and QC plots.

- Add `theme_cell(base_size = 14)` to a ggplot for the supplied plotting style.
- [Individual function calls and output details](FUNCTIONS.md).
- [Reusable named colors](palettes/cell_qc_palettes.R): well types, pass/fail status, and plot accents.
- Supply expected groups explicitly to detect groups absent from all files.
- Export names must follow `export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs`; plate IDs must match the layout.
- Multiple exports per well/group are summed; confirm that exported populations do not overlap.

## Organization

- `FUNCTIONS.md`: function inventory and individual usage instructions.
- `AGENTS.md`: conventions for maintaining this project.
- Source folders:
  - `R/`: reusable functions grouped by workflow step.
  - `scripts/`: short examples that call the reusable functions.
  - `palettes/`: reusable named palettes and their descriptions.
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
