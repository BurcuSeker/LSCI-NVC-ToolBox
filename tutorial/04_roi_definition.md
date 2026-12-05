# 04 | Prepare and define spatial and temporal ROIs

[Home](../README.md) · [Previous](03_dataset_identification.md) · [Next](05_epoch_detection.md)

**Scripts:** [`03_define_ROI_prepare.m`](../scripts/03_define_ROI_prepare.m), [`04_define_ROI_manually.m`](../scripts/04_define_ROI_manually.m); helpers [`visualize_perfusion_raw.m`](../utils/visualize_perfusion_raw.m) and [`manage_ROI_editing.m`](../utils/manage_ROI_editing.m).

The preparation step calls the helper with `readOnly = true`. It opens the binary recording with `PIMSoftBinary`, uses `calcPerfusion` to reconstruct perfusion from variance and DC frames with recording-specific gain/coherence, rotates frames, divides the field into a 4 × 4 grid and extracts the four central traces. It saves the temporal mean perfusion image, trace matrix `I2`, initial spatial/temporal ROI coordinates and frame count in a file ending `_ROI.mat` alongside each recording.

The interactive stage opens the prepared recording and permits adjustment of the circular cranial-window ROI (`roiSkull`) and selected time interval (`roiSignal`). Select a consistent orientation and exclude setup/transient segments. The lower plot displays automatically detected response and baseline intervals; changing the temporal ROI recomputes them. Mouse release saves changes. The workflow tracks editing progress in a companion MAT file.

![Historical ROI selection interface](../example_outputs/roi/interactive_roi.png)

*Archived technical workflow screenshot (2020 report, slide 20); shown for interface teaching, not as a verified aging-study subject.*

**Check:** the circle covers the usable window without surrounding tissue, the temporal rectangle covers the intended stimulation sequence and baseline, and the response detection is plausible. Record exclusions rather than forcing a response. The 4 × 4 detection grid is different from the final 6 × 6 quantification grid. The historical Windows-to-Mac path conversion and `waitfor` on an empty read-only handle need review before running these scripts.
