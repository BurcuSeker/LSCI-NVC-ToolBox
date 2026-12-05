# 06 | Realign frames and average matched epochs

[Home](../README.md) · [Previous](05_epoch_detection.md) · [Next](07_quality_control.md)

**Script:** [`05_average_epochs.m`](../scripts/05_average_epochs.m); helper [`average_stimulation_period_compare.m`](../utils/average_stimulation_period_compare.m).

Inputs are the DAT recordings, subject workbook and saved `_ROI.mat` files. The script restricts response windows to +10–30 s from detected onset and standardizes the image size to 120 × 120 pixels. The helper reconstructs perfusion, crops the selected time interval and performs two-pass rigid registration using normalized, smoothed frames and histogram matching. It selects a reference from candidate frames, estimates translations and rotation, identifies extreme transforms, and aligns to a mean image in the second pass. It then crops the cranial-window ROI, resizes, detrends and extracts four quadrant traces. The historical artifact logic censors spikes and problematic realignment frames; it averages retained frames within paired baseline and stimulation intervals with `omitnan`.

![Two-pass realignment diagnostic](../example_outputs/realignment/two_pass_registration.png)

*Archived technical realignment example, slide 19 of the 2020 progress report. The top images compare reference/mean frames; the lower plots show estimated motion parameters. This illustration is not asserted to represent a particular age-study animal.*

![Averaged baseline perfusion](../example_outputs/quality_control/overview_epochs_baseline_k120.webp)

![Averaged stimulation perfusion](../example_outputs/quality_control/overview_epochs_stimulation_k120.webp)

*Original age-study intermediate outputs; each row/subject block shows the available accepted candidate epochs prior to the final cohort selection. These are already averaged maps, not raw stacks.*

**Outputs:** `<recording>_realignment_QC.png/.fig`, `<recording>_results_realigned_k120.mat` (`imgBl`, `imgStim`), individual QC figures, randomized workbook and MAT mapping.

**Check:** confirm registration sharpens rather than distorts vessels, no implausible motion spikes remain, the crop is consistent, each retained epoch has sufficient noncensored frames, and baseline/response image dimensions match. Inspect individual QC figures; the archived montage code may only export one axes handle. Preserve the random mapping and do not rerun randomization after QC begins. The original academic helpers are included; install the Perimed and visualization dependencies before running.
