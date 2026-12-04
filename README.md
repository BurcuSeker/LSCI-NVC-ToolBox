# Investigator-independent analysis of cerebrovascular reactivity using LSCI

*MATLAB workflow for spatial and temporal quantification of cortical perfusion responses*

This repository documents the laser speckle contrast imaging analysis methodology described by Seker et al. (2021). The method detects functional hyperemia from perfusion time series and quantifies the spatial distribution of baseline-relative perfusion changes. The example outputs use seven pseudonymized groups (A–G); no biological group interpretation is intended.

**Review draft:** the historical raw-processing workflow requires missing dependencies and has not been independently run end to end. The processed-data demonstration provides a separate starting point.

## 1. Acquisition and response detection

The historical example uses Perimed binary recordings at 4.4 Hz. After spatial and temporal ROI selection, central signals from a 4 × 4 grid are used for response detection with detrending, smoothing and Otsu thresholding. The workflow retains baseline (−40 to −10 s) and response (+10 to +30 s) windows relative to detected response onset. See the [run guide](HOW_TO_USE.md) and [dependencies](DEPENDENCIES.md).

## 2. Spatial perfusion response maps

Relative perfusion changes are expressed as `(Pstim / Pbaseline − 1) × 100`. The archived results contain 120 × 120 response maps.

![Original high-resolution response maps](example_outputs/high_resolution.webp)

*Original MATLAB montage. Rows from top to bottom correspond to Groups A–G; the rightmost column contains the supplied group summary maps. Color scale as supplied: 0–15.*

![Original smoothed response maps with contours](example_outputs/contours.webp)

*Original spatially smoothed and contoured output. The precise contour settings must be confirmed from the generating script.*

## 3. Regional quantification

The final 6 × 6 grid is distinct from the 4 × 4 grid used for response detection.

<table><tr><td width="40%"><img src="example_outputs/grid6.png" alt="Original 6 by 6 ROI grid"></td><td width="60%"><img src="example_outputs/grid6_response.png" alt="Original regional response montage"></td></tr></table>

*Original MATLAB grid and regional response maps. The grey corners in the grid illustration indicate masked regions; the deposited ROI table retains all supplied values.*

## 4. Quantitative outputs

![Regional perfusion response distributions](example_outputs/roi_distributions.png)

*New display of the original exported measurements, using Groups A–G. This is not an original MATLAB plot or a new statistical comparison. No genotype or inherited stroke-time labels are displayed.*

## Explore the analysis

| Resource | Contents |
| --- | --- |
| [Historical MATLAB workflow](HOW_TO_USE.md) | Raw-recording processing sequence |
| [Main scripts](scripts/) | Seven original scripts |
| [Helper functions](utils/) | Seven supplied helpers |
| [Dependencies](DEPENDENCIES.md) | Missing functions and static review findings |
| [Processed example data](example_data/README.md) | Relabeled ROI table, montage index and numeric response arrays |
| [Plot ROI distributions](processed_demo/plot_roi_distributions.m) | Standalone MATLAB demonstration from CSV (Statistics Toolbox for boxplot) |
| [Inspect response maps](processed_demo/inspect_maps.m) | Standalone MATLAB map visualization |
| [Original example outputs](example_outputs/) | Supplied montages and grid; also the new relabeled distribution plot |
| [Raw-data resource](data/README.md) | Four raw .dat recordings for testing the MATLAB workflow |

## Citation and attribution

Seker, F. B., Fan, Z., Gesierich, B., Gaubert, M., Sienel, R. I. & Plesnila, N. Neurovascular reactivity in the aging mouse brain assessed by laser speckle contrast imaging and 2-photon microscopy: quantification by an investigator-independent analysis tool. *Front. Neurol.* **12**, 745770 (2021). [DOI](https://doi.org/10.3389/fneur.2021.745770).

The original MATLAB analysis tool was developed by Dr. Benno Gesierich. Confirm redistribution permissions and licensing before publication. No software license has been assigned in this review draft. Historical MATLAB files have been cleaned of internal path examples and identifying comments. Executable statements are unchanged.
