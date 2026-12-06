# Run selected lines from the repository root; replace these example paths.
# CRAN: install.packages(c("readxl", "stringr", "dplyr", "tidyr", "tibble",
#                         "purrr", "ggplot2", "scales", "ggridges"))
# Bioconductor: install.packages("BiocManager"); BiocManager::install(c("flowCore", "Biobase"))
source("InfinityFlow_Inhouse_Pipeline.R")

# 1. Manufacturer layout: four columns and the complete expected plate grid.
Well_annotation <- get_well_annotation("data/LEGENDScreen.xlsx")
# For custom sheet names: plate_sheets = c(PlateA = "My plate sheet").

# 2. Discover files; plate labels must agree with the layout mapping.
# Filename example: export_PlateA_1_1_A01_Lung.fcs
FCS_metadata <- get_fcs_metadata("data/fcs",
    tissue_patterns = c(Lung = "Lung", Spleen = "Spleen"), cell_type = "Immune")
attr(FCS_metadata, "Excluded_files")

# 3. Import once and reuse the resulting flowFrames.
FCS_data <- get_fcs_data(FCS_metadata)
attr(FCS_data, "Read_log")

# 4. Technical QC and per-channel medians.
FCS_metadata <- get_fcs_qc(FCS_metadata, FCS_data)
attr(FCS_metadata, "Failed_QC")

# 5. Join well annotations; unmatched files remain available for inspection.
FCS_metadata <- annotate_fcs_metadata(FCS_metadata, Well_annotation)
attr(FCS_metadata, "Missing_antibodies")

# 6. Provide expected groups explicitly so entirely missing groups are detected.
Cell_QC <- qc_cell_number(FCS_metadata, Well_annotation,
    group_cols = "Tissue", expected_groups = c("Lung", "Spleen"),
    min_cells = 50L, min_isotype_cells = 50L,
    colours = c(Lung = "#8C96C6", Spleen = "#69A9A4"))
Cell_QC$Group_summary
Cell_QC$Failed_cell_wells
print(Cell_QC$plots$Cell_counts)
# Optional, with an existing output directory:
# saveRDS(Cell_QC, "results/Cell_QC.rds")

# QC2: antibody/marker coverage (independent of minimum cell counts).
Missing_QC <- qc_missing_antibodies(Cell_QC)
# QC3: exact isotype matching, control QC and antibody retention.
Isotype_QC <- qc_isotype_availability(Cell_QC, Well_annotation)
# QC4: pooled-cell fluorescence summaries and background/isotype comparisons.
# Replace PE-A with the exploratory channel in your acquisition.
Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC,
    FCS_data = FCS_data, exploratory_channel = "PE-A")
print(Fluorescence_QC$plots$All_channels)

# Metadata-only alternative (no within-well cellular correlations):
# Fluorescence_QC <- qc_fluorescence(Cell_QC, Isotype_QC, exploratory_channel = "PE-A")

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

# Optional QC6 naming/display controls:
# use_marker_names = FALSE keeps physical target IDs.
# append_clone_to_duplicates = FALSE uses well suffixes for duplicate markers.
# show_marker = FALSE, show_values = FALSE hides final plate tile labels.

# 7. Merge the QC6-selected exports. This step writes FCS files.
FCS_data_selected <- FCS_data[Selection_QC$FCS_metadata_selected$FileID]
Merged_FCS <- merge_fcs_for_infinityflow(FCS_data_selected,
    Selection_QC$FCS_metadata_selected, Selection_QC$Infinity_annotation,
    output_dir = "results/merged_fcs", exploratory_channel = "PE-A")
Merged_FCS$Merge_summary
# Channel descriptions come from the first selected flowFrame; exploratory = Legend, EventKey = NA.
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
