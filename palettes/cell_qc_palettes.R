# Reusable named colors from the supplied QC script.
# Source this file to load cell_qc_palettes; no packages are required.
# Biological-group colors remain study-specific (qc_cell_number(colours = ...)).
cell_qc_palettes <- list(
    well_type = c(Antibody = "#8C96C6", Isotype = "#69A9A4"),
    qc_status = c(Failed = "#D87A91", Passed = "#69A9A4"),
    accents = c(threshold = "#B74758", axis_text = "#333333")
)
