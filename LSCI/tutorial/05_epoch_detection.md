# 05 | Detect functional hyperemia and define analysis windows

[Home](../README.md) · [Previous](04_roi_definition.md) · [Next](06_realignment_and_averaging.md)

**Helper:** [`analize_detect_perfusion.m`](../utils/analize_detect_perfusion.m), called during interactive ROI definition.

The helper crops the selected temporal ROI, removes slow trends using the included original filter, averages the four central perfusion traces, smooths the signal over five samples, applies Otsu thresholding (`multithresh`) and locates contiguous above-threshold segments. It rejects short candidate responses (minimum 25 seconds), candidates too close to the recording start and candidates not exceeding a preceding comparison interval. It then defines a paired baseline relative to the detected response onset.

| Parameter | Historical setting |
| --- | --- |
| Sampling frequency | 4.4 Hz in the reference experiment |
| Nominal stimulation | 60 s, repeated 3 times |
| Minimum detected response width | 25 s |
| Baseline window | −40 to −10 s |
| Quantification window (applied in step 05 script) | +10 to +30 s |
| Initial comparison interval | 160 to 40 frames before candidate onset |

The code uses perfusion-response onset, not a recorded hardware trigger. The included [`remove_trend_using_filter.m`](../utils/remove_trend_using_filter.m) and [`filter_signal.m`](../utils/filter_signal.m) implement a 0.004-Hz cutoff by default, using a second-order Chebyshev Type I high-pass filter (0.5 dB ripple) with forward-backward `filtfilt` filtering. The current workflow has not been tested end to end. Fixed frame offsets (170, 160, 40) also need revision and validation before changing `fps`.

![Detected responses across 28 recordings](../example_outputs/epoch_detection/overview_average_signal.webp)

*Original pre-final-QC age-study processing montage; colored intervals show detected baseline/response windows. Recording filenames are present in this local draft, and should be reviewed/redacted before public release.*

![Detected stimulation window durations](../example_outputs/epoch_detection/overview_stimulation_duration.png)

*Archived 28-recording overview; duration varies because detected responses need not exactly match the programmed stimulus.*

**Check:** compare detected intervals with acquisition notes, verify sufficient baseline and response coverage, and flag missing, unexpected or spurious detections. Response-defined epochs may fail in nonresponders, so preserve the denominator and avoid preferential exclusion of weak responders. Do not treat detection as proof of biological responsiveness.
