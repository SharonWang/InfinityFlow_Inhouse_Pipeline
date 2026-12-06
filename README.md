# InfinityFlow Inhouse Pipeline

- Reusable R functions for in-house InfinityFlow studies.
- Includes seven functions for layout annotation, FCS import, technical QC, cell-count QC, and consistent plotting.

## Function guide

- **[All functions and individual usage examples](FUNCTIONS.md)**
- Functions are listed in workflow order, with inputs, outputs, dependencies, and examples.

## Getting started

- Clone this repository.
- Open R in the repository directory.
- Install the required packages, then source the single R file:

```r
install.packages(c("readxl", "stringr", "dplyr", "tidyr", "tibble",
                   "purrr", "ggplot2", "scales"))
# flowCore is distributed through Bioconductor:
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("flowCore")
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
```

- [Individual function calls and output details](FUNCTIONS.md).
- [Reusable named colors](InfinityFlow_Inhouse_Pipeline.R): well types, pass/fail status, and plot accents.
- Supply expected groups explicitly to detect groups absent from all files.
- Export names must follow `export_Plate_RowIndex_ColIndex_WellIndex_Sample.fcs`; plate IDs must match the layout.
- Multiple exports per well/group are summed; confirm that exported populations do not overlap.

## Organization

- `FUNCTIONS.md`: function inventory and individual usage instructions.
- `AGENTS.md`: conventions for maintaining this project.
- `InfinityFlow_Inhouse_Pipeline.R`: all seven documented functions and saved palettes, organized into sections.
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
