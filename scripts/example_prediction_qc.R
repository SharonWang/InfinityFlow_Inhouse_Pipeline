# Run after your InfinityFlow analysis has produced these aligned objects:
# xp, pe, train_set, sampling_preds, Pred_raw, xp_scaled, and Pred_bgc for background-correction QC.
# This example does not fit or execute the InfinityFlow model.
source("InfinityFlow_Inhouse_Pipeline.R")

# Preserve EventKey unchanged in raw/scaled/prediction matrices.
Cell_recovery_QC <- qc_cell_recovery(xp, pe, train_set, sampling_preds,
    Cell_metadata = Merged_FCS$Cell_metadata, Pred_raw = Pred_raw,
    xp_scaled = xp_scaled, group_col = "Tissue", event_col = "EventKey",
    tissue_label_channel = "CFSE") # Use NULL if your panel has no tissue-label channel.
Cell_recovery_QC$Overall_summary
Cell_recovery_QC$Low_cell_groups

Prediction_accuracy_QC <- qc_prediction_accuracy(Cell_recovery_QC, Pred_raw,
    xp_scaled, Infinity_annotation = Selection_QC$Infinity_annotation,
    exploratory_channel = "PE-A", min_test_cells = 20L)
Prediction_accuracy_QC$Prediction_summary
Prediction_accuracy_QC$Target_QC

# Select biological target names from the returned table, not merged filenames.
targets_to_plot <- head(Prediction_accuracy_QC$Target_QC$Target, 3)
p <- plot_prediction_targets(Prediction_accuracy_QC, targets_to_plot)
print(p)
# Optional AUC thresholds are transformed-scale values named by merged filenames:
# positivity_thresholds = c("PlateA_A01.fcs" = 0.5)

# Post-InfinityFlow QC3 uses existing corrected predictions; it does not compute them.
# Pred_bgc must come from the same model run and preserve the prediction row order.
Background_correction_QC <- qc_background_correction(Cell_recovery_QC,
    Prediction_accuracy_QC, xp, Pred_raw, Pred_bgc,
    Infinity_annotation = Selection_QC$Infinity_annotation)
Background_correction_QC$Correction_validation
Background_correction_QC$Background_summary
Background_correction_QC$Measured_staining_QC
background_targets <- head(unique(Background_correction_QC$Background_QC$Target), 3)
print(plot_background_targets(Background_correction_QC, Cell_recovery_QC,
    Pred_raw, Pred_bgc, targets = background_targets))

# Post-InfinityFlow QC4: replace contrast labels with the two groups in your study.
Group_difference_QC <- qc_group_difference(Cell_recovery_QC,
    Prediction_accuracy_QC, Background_correction_QC, xp, Pred_raw, Pred_bgc,
    Infinity_annotation = Selection_QC$Infinity_annotation,
    group1 = "SI", group2 = "Colon")
Group_difference_QC$Concordance_overview
Group_difference_QC$Supported_tissue_differences
p_signature <- plot_tissue_signature_candidates(Group_difference_QC, top_n = 15L)
if (!is.null(p_signature)) print(p_signature)
# Positive effects mean group2 > group1; candidates are descriptive, not replicate-level tests.

# Post-InfinityFlow QC5 compares existing Full and Screened runs; it does not refit models.
# First fit the screened-backbone model independently, then run qc_cell_recovery()
# on that run to create Cell_recovery_QC_screened. Retain the same original event IDs.
# Required screened outputs: Pred_raw_screened and Pred_bgc_screened.
Backbone_robustness_QC <- qc_backbone_robustness(Cell_recovery_QC,
    Cell_recovery_QC_screened, Pred_raw, Pred_bgc, Pred_raw_screened, Pred_bgc_screened,
    Infinity_annotation = Selection_QC$Infinity_annotation,
    Background_correction_QC = Background_correction_QC,
    Group_difference_QC = Group_difference_QC,
    group1 = "SI", group2 = "Colon") # Match the QC4 contrast labels.
Backbone_robustness_QC$Cell_overlap_summary
Backbone_robustness_QC$Robustness_summary
Backbone_robustness_QC$Feature_sets
