# 06 | Excel export and interpretation

[Home](../README.md) · [Previous](05_peak_detection.md) · [Next](07_examples_and_publication.md)

Click **Extraction** after drawing lines. Two timestamped workbooks are written in the current folder:

- `extraction_vessel_diameter_*.xlsx`: rows are frames; columns are numbered measurement lines. LSM data are multiplied by X pixel spacing in µm; TIFF without calibration is in pixels.
- `information_peak_*.xlsx`: one sheet per line, one row per detected peak; remaining rows can be NaN/blank. No header is written.

| Column | Meaning in supplied code |
| --- | --- |
| 1 | Peak start time (s), zero-based frame offset × interval |
| 2 | Peak end time (s) |
| 3 | Event frame count × interval (s) |
| 4 | Baseline diameter (calibrated µm or pixels) |
| 5 | Peak maximum diameter (calibrated µm or pixels) |
| 6 | Peak mean diameter (calibrated µm or pixels) |
| 7 | Legacy percent calculation; **incorrect scaling with LSM calibration** |
| 8 | Legacy calibrated rise / event frame count; **not the published normalized rise rate** |

For interpretation, the physical percentage change is 100 × (Dmax − D0)/D0 using diameters in the same units. The published rise rate is based on time-to-maximum and baseline normalization; do not conflate it with column 8. This documentation does not modify the source or produce any recalculated published results. See [known limitations](../KNOWN_LIMITATIONS.md).

Save original exports in `results/` and separately record settings, recording ID, sampling geometry, line order and stimulus timestamps. The supplied historical 2022 spreadsheets are not included because their line/recording mapping and calibration are unconfirmed.
