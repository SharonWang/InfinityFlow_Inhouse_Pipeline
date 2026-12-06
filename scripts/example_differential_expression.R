# Run from repository root on an existing Seurat object; no imputation is run here.
source("InfinityFlow_Inhouse_Pipeline.R")
# Donor identifies independent biological samples; paired=TRUE needs complete pairs.
DE <- limma_protein_pairwise(protein_object, assay = "imputed", group_col = "Tissue",
    group1 = "SI", group2 = "Colon", sample_col = "Donor", paired = TRUE)
# For metadata subsets, use subset = CellType == "T_cells" and supply the same
# filtered Seurat object to the heatmap. Heatmap means remain cell-weighted.
Heatmap_result <- plot_DE_heatmap(DE, protein_object, "Tissue", c("SI", "Colon"),
    gene_col = "Protein", logfc_col = "Expression_difference", assay = "imputed",
    mean_expression = "as_is", row_scaling = "zscore", show_gene_names = TRUE)
Heatmap_result$plot_matrix
