# 01 | LSCI acquisition and binary data export

[Home](../README.md) · [Next: project setup](02_project_setup.md)

## Purpose

PeriCam PSI (Perimed AB, Sweden) records cortical perfusion through PIMSoft, the instrument's acquisition software. The MATLAB workflow starts with the binary recording, not an image screenshot, ROI spreadsheet or a thresholded black-and-white image.

## Experimental example

The reference aging study used a chronic cranial window, a recording rate of 4.4 images/s, and three 60-second whisker stimulations at 1–2 Hz separated by 120-second intervals. The stimulation duration is distinct from the analysis window. These are study settings, not requirements for all future experiments.

## Export the recording

1. Open a saved PIMSoft `.psf` recording in review mode.
2. Select **Advanced → Export binary recording**.
3. Save the binary export as a `.dat` file, using a unique recording name.
4. Retain the original `.psf` file unmodified in your archive and record the acquisition frequency, stimulus timings, animal ID and group.

![Original PIMSoft Advanced menu](../example_outputs/acquisition/pimsoft_binary_export.png)

*Actual cropped screenshot from the 2020 technical progress report, slide 13. It illustrates the historical menu location; the underlying recording is not asserted to be an aging-study animal. The full vendor manual and menu behavior in newer PIMSoft versions have not been independently verified.*

The Perimed technical note pictured on slide 14 of the same report identifies `PIMSoftBinary`, `calcPerfusion`, `calcContrast` and `blockAverageDownscale` as MATLAB tools for reading the binary recording and calculating perfusion/contrast. Obtain the original compatible reader from Perimed or the original developer rather than inventing the binary format. Manufacturer support: [Perimed](https://www.perimed-instruments.com/).

## Output and quality check

One readable `.dat` per recording. Confirm the export finished, the file is nonempty, and its metadata correspond to the `.psf` recording. Do not equate DAT export with image binarization. The original acquisition archive is not bundled here.
