test_de_heatmap <- function() {
    cells <- paste0("cell", 1:24)
    groups <- rep(c("SI", "Colon"), each = 12)
    mat <- outer(1:8, 1:24, function(i, j) sin(i * j * .31))
    mat[1, groups == "Colon"] <- mat[1, groups == "Colon"] + 3
    mat[2, groups == "Colon"] <- mat[2, groups == "Colon"] - 3
    dimnames(mat) <- list(paste0("P", 1:8), cells)
    meta <- data.frame(Tissue = groups, Donor = rep(rep(paste0("donor-", 1:4), each = 3), 2),
        CellType = rep(c("keep", "other"), 12), row.names = cells)
    obj <- SeuratObject::CreateSeuratObject(counts = abs(round(mat * 10)), meta.data = meta)
    obj[["imputed"]] <- SeuratObject::CreateAssayObject(data = mat)
    result <- limma_protein_pairwise(obj, group1 = "SI", group2 = "Colon", verbose = FALSE)
    stopifnot(result$Expression_difference[result$Protein == "P1"] > 0,
        result$Expression_difference[result$Protein == "P2"] < 0)
    paired <- limma_protein_pairwise(obj, group1 = "SI", group2 = "Colon",
        sample_col = "Donor", paired = TRUE, verbose = FALSE)
    stopifnot(all(attr(paired, "Settings")$Analysis_counts == 4L))
    selected <- limma_protein_pairwise(obj, group1 = "SI", group2 = "Colon",
        subset = CellType == "keep", verbose = FALSE)
    stopifnot(all(attr(selected, "Settings")$Cell_counts == 6L))
    heat <- plot_DE_heatmap(result, obj, "Tissue", c("SI", "Colon"), gene_col = "Protein",
        logfc_col = "Expression_difference", assay = "imputed", mean_expression = "as_is",
        fdr_cutoff = NULL, exclude_directions = character(), cluster_rows = FALSE,
        row_scaling = "none", draw_heatmap = FALSE, verbose = FALSE)
    expected <- cbind(SI = rowMeans(mat[, groups == "SI"]), Colon = rowMeans(mat[, groups == "Colon"]))
    stopifnot(isTRUE(all.equal(heat$plot_matrix, expected[rownames(heat$plot_matrix), ], check.attributes = FALSE)),
        heat$heatmap@matrix_color_mapping@col_fun(-.1) != heat$heatmap@matrix_color_mapping@col_fun(0))
    plot_file <- tempfile(fileext = ".pdf", tmpdir = tempdir())
    on.exit(unlink(plot_file), add = TRUE)
    grDevices::pdf(plot_file)
    tryCatch({
        ComplexHeatmap::draw(heat$heatmap)
        clustered <- plot_DE_heatmap(result, obj, "Tissue", c("SI", "Colon"),
            gene_col = "Protein", logfc_col = "Expression_difference", assay = "imputed",
            mean_expression = "as_is", fdr_cutoff = NULL, exclude_directions = character(),
            clustering_distance = "euclidean", draw_heatmap = TRUE, verbose = FALSE)
        stopifnot(nrow(clustered$plot_matrix) == nrow(result))
    }, finally = grDevices::dev.off())
    stopifnot(file.info(plot_file)$size > 0)
    cat("PASS: limma paired/sample analysis, metadata subset, protein means and signed heatmap rendering\n")
}
