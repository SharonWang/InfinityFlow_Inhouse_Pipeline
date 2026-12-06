# Export a genuine QC6 selection, then verify provenance and backbone assignment.
test_merge_backbone <- function(selection, frames) {
    stopifnot(is.function(merge_fcs_for_infinityflow), is.function(get_backbone_specification))
    work <- tempfile("merge_test_", tmpdir = tempdir())
    dir.create(work)
    on.exit(unlink(work, recursive = TRUE), add = TRUE)
    selected_metadata <- selection$FCS_metadata_selected
    selected_frames <- frames[selected_metadata$FileID]
    # Acquisition descriptions differ from detector names and must survive export.
    selected_frames[[1]]@parameters$desc <- c("Original exploratory stain", "CD3", "CD19")
    # Input order can differ: merging aligns acquisition channels by their names.
    last <- length(selected_frames)
    mat <- flowCore::exprs(selected_frames[[last]])
    selected_frames[[last]] <- flowCore::flowFrame(mat[, rev(colnames(mat)), drop = FALSE])
    output <- file.path(work, "merged")
    merged <- merge_fcs_for_infinityflow(selected_frames, selected_metadata,
        selection$Infinity_annotation, output, verbose = FALSE)
    stopifnot(nrow(merged$Cell_metadata) == 220L,
        identical(as.numeric(merged$Cell_metadata$EventKey), as.numeric(1:220)),
        all(merged$Merge_summary$Export_pass), merged$Overall_summary$All_exports_pass,
        setequal(list.files(output), rownames(selection$Infinity_annotation)),
        all(merged$Channels == c("PE-A", "FITC-A", "APC-A", "EventKey")))
    for (filename in rownames(selection$Infinity_annotation)) {
        exported_ff <- flowCore::read.FCS(file.path(output, filename),
            transformation = FALSE, truncate_max_range = FALSE, alter.names = FALSE, min.limit = NULL)
        exported <- flowCore::exprs(exported_ff)
        parameter_data <- Biobase::pData(flowCore::parameters(exported_ff))
        stopifnot(identical(as.character(parameter_data$desc[
            match(c("PE-A", "FITC-A", "APC-A"), parameter_data$name)]),
            c("Legend", "CD3", "CD19")),
            is.na(parameter_data$desc[parameter_data$name == "EventKey"]))
        cells <- merged$Cell_metadata[merged$Cell_metadata$Merged_filename == filename, ]
        stopifnot(identical(as.numeric(exported[, "EventKey"]), as.numeric(cells$EventKey)),
            identical(as.numeric(cells$Merged_event), as.numeric(seq_len(nrow(exported)))))
        for (i in seq_len(nrow(cells))) {
            expected <- flowCore::exprs(selected_frames[[cells$FileID[i]]])[
                cells$Source_event[i], c("PE-A", "FITC-A", "APC-A")]
            stopifnot(isTRUE(all.equal(unname(exported[i, names(expected)]),
                unname(expected), tolerance = 1e-6)))
        }
    }
    spec <- get_backbone_specification(output, verbose = FALSE)
    stopifnot(identical(names(spec), c("name", "desc", "type")),
        is.character(spec$type), all(is.na(spec$type)),
        identical(spec$desc[match(c("PE-A", "FITC-A", "APC-A"), spec$name)],
            c("Legend", "CD3", "CD19")),
        is.na(spec$desc[spec$name == "EventKey"]),
        inherits(try(get_backbone_specification(work, verbose = FALSE), silent = TRUE), "try-error"))
    # Uppercase extensions are discovered; blank descriptions become missing values.
    header_dir <- file.path(work, "headers")
    dir.create(header_dir)
    header_frame <- selected_frames[[1]]
    header_frame@parameters$desc <- c("   ", "CD3", NA_character_)
    header_path <- file.path(header_dir, "reference.FCS")
    flowCore::write.FCS(header_frame, header_path)
    header_hash <- tools::md5sum(header_path)
    retrieved <- get_backbone_specification(header_dir, verbose = FALSE)
    stopifnot(identical(retrieved$name, c("PE-A", "FITC-A", "APC-A")),
        is.na(retrieved$desc[1]), retrieved$desc[2] == "CD3", is.na(retrieved$desc[3]),
        all(is.na(retrieved$type)), identical(header_hash, tools::md5sum(header_path)))
    before <- tools::md5sum(list.files(output, full.names = TRUE))
    stopifnot(inherits(try(merge_fcs_for_infinityflow(selected_frames, selected_metadata,
        selection$Infinity_annotation, output, verbose = FALSE), silent = TRUE), "try-error"),
        identical(before, tools::md5sum(list.files(output, full.names = TRUE))))
    rerun <- merge_fcs_for_infinityflow(selected_frames, selected_metadata,
        selection$Infinity_annotation, output, overwrite = TRUE, verbose = FALSE)
    stopifnot(all(rerun$Merge_summary$Export_pass))
    # Required provenance and Type survive even when optional metadata is omitted.
    minimal <- merge_fcs_for_infinityflow(selected_frames, selected_metadata,
        selection$Infinity_annotation, file.path(work, "minimal"),
        metadata_cols = character(), validate_export = FALSE, verbose = FALSE)
    stopifnot("Type" %in% names(minimal$Cell_metadata),
        is.na(minimal$Overall_summary$All_exports_pass),
        all(is.na(minimal$Merge_summary$Export_pass)))
    # Distinct annotation strings must not point to the same Windows filename.
    colliding_annotation <- selection$Infinity_annotation
    rownames(colliding_annotation) <- c("a.fcs", "A.fcs")
    colliding_metadata <- selected_metadata
    colliding_metadata$Merged_filename <- c("a.fcs", "A.fcs")[
        match(selected_metadata$Merged_filename, rownames(selection$Infinity_annotation))]
    stopifnot(inherits(try(merge_fcs_for_infinityflow(selected_frames, colliding_metadata,
        colliding_annotation, file.path(work, "collision"), verbose = FALSE), silent = TRUE), "try-error"),
        !dir.exists(file.path(work, "collision")))
    corrupted <- selected_frames
    corrupted[[1]] <- NULL
    stopifnot(inherits(try(merge_fcs_for_infinityflow(corrupted, selected_metadata,
        selection$Infinity_annotation, file.path(work, "bad"), verbose = FALSE), silent = TRUE), "try-error"),
        !dir.exists(file.path(work, "bad")))
    cat("PASS: selected FCS merging, EventKey/source provenance, export roundtrip, overwrite protection and automatic channel annotation\n")
}
