# 04 | Interactive vessel diameter measurements

[Home](../README.md) · [Previous](03_segmentation.md) · [Next](05_peak_detection.md)

The main window shows the preprocessed binary stack. Scroll through frames. Left-click two endpoints in background on opposite sides of one vessel, perpendicular to its local longitudinal axis. The interface numbers each line and matches the plot color. Inspect the full stack so the line covers the lumen without hitting adjacent vessels or image boundaries.

The modified `imshow3D.m` samples the drawn line using Bresenham coordinates. For the active single-line trace, the count of foreground samples estimates diameter. The displayed/exported trace averages the current and next three frames (last three unaveraged). The code also computes three-line estimates but does not use them in the active display/export. The published four-voxel-wide description differs; see [known limitations](../KNOWN_LIMITATIONS.md).

LSM calibration is obtained from the header; the implementation multiplies counts by X pixel size, assuming isotropic pixels, without correcting diagonal sample spacing. For TIFF, the default is pixel counts and the displayed µm scale is unreliable. Do not assume absolute diameter is validated.

Start with a single vessel. Keep an independent record of line coordinates, segment identity and QC.
