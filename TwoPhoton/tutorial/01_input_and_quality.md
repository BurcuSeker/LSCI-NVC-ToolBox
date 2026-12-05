# 01 | Input recordings and quality control

[Home](../README.md) · [Next](02_setup_and_registration.md)

The paper describes in vivo imaging of plasma-labeled cerebral vessels and 2 s/frame time series. The supplied `lsmread` expects Zeiss LSM; the active main script squeezes and permutes the data assuming one channel, one Z plane and multiple time points. Multipage grayscale TIFF is also supported, without automatic physical calibration. The AVI is a visual example, not an input stack.

Example input recordings: [Zenodo demonstration dataset — DOI: 10.5281/zenodo.24875367](https://doi.org/10.5281/zenodo.24875367).

![Supplied baseline image](../examples/images/2ph_whisker_baseline.webp)

Inspect the entire sequence before analysis: motion, signal-to-background contrast, focus, vessel visibility and any saturation. Exclude or document unreliable intervals/recordings according to the planned experimental QC. A line must continue to cross the same vessel across frames.

Record the XY pixel size, time interval, actual stimulus timestamps and source file. Do not assume the nominal 2 s/frame is exact. See [example metadata](../examples/README.md). These files have not been mapped to the published cohort.
