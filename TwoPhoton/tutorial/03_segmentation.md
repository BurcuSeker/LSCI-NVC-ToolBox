# 03 | Vessel segmentation

[Home](../README.md) · [Previous](02_setup_and_registration.md) · [Next](04_diameter_measurement.md)

In `VesselDiameter.m`, each grayscale frame is converted to a binary mask by `imbinarize` (Otsu thresholding), followed by morphological closing and opening with `strel('sphere', filt_size)`. Closing addresses small dark gaps; opening removes small foreground structures. The active source sets `filt_size = 1`, although the manual gives 2. The older manual threshold mode is not included.

![Original GUI showing binary vessels](../examples/images/original_gui_annotated.png)

White pixels are classified as vessel; black pixels as background. Inspect segmentation throughout the time series, especially at narrow vessels, erythrocyte shadows, motion and changing brightness. The morphology can alter small-vessel widths. No newly computed masks or plots are supplied in this tutorial.
