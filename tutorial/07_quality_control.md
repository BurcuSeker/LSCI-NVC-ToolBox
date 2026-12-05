# 07 | Blinded quality control and unblinding

[Home](../README.md) · [Previous](06_realignment_and_averaging.md) · [Next](08_spatial_quantification.md)

**Scripts:** [`05_average_epochs.m`](../scripts/05_average_epochs.m), [`06_unblind_QC.m`](../scripts/06_unblind_QC.m).

After epoch averaging, step 05 assigns random IDs and writes `subjects_rnd.xlsx` with `rnd`, `exclude` and `excludeStimulation`, and `subjects_rnd.mat` with the original mapping. Keep this mapping inaccessible to the blinded reviewer. Inspect randomized figures for cranial-window quality, registration failure, artifacts, incomplete epochs and baseline problems. Predefine exclusion criteria independently of response magnitude, maintain a reason log, and check that all original recording/epoch IDs are preserved.

![Quadrant perfusion time courses](../example_outputs/quality_control/overview_signal_in_quadrants_k120.webp)

![Epochwise relative perfusion maps](../example_outputs/quality_control/overview_epochs_ratio_k120.webp)

*Archived randomized QC montages from the age study. The number of epochs varies across recordings.*

Step 06 merges decisions with original recording metadata using the random IDs and saves `subjects_withQC.xlsx`. The original `join` can produce duplicate exclusion columns, and the summary discards any non-NaN `exclude` value (even zero). Confirm correct columns, uniqueness, one-to-one mappings and exclusion conventions before proceeding. Avoid applying the same epoch exclusion twice; keep original versus retained-epoch indices distinct.

The age-study input montage shows 28 recordings (12/6/10). The final Figure 1B includes 25 animals (9/6/10). The recovered Prism table is labeled `w/o bad windows_whisker`. The exact excluded recording IDs and individual reasons are not assigned in this tutorial because the supplied figures alone do not establish that mapping. Retain both the pre-QC and final cohorts in your records.
