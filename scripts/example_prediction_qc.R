# Run after your InfinityFlow analysis has produced these aligned objects:
# xp, pe, train_set, sampling_preds, Pred_raw, xp_scaled, and optionally Pred_bgc.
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
