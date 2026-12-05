# NVC-Analysis-ToolBox

**Analysis tools for neurovascular reactivity using laser speckle contrast imaging and two-photon microscopy**

This repository brings together two MATLAB-based analysis workflows associated with our study of neurovascular reactivity in the aging mouse brain. The tutorials introduce the original analysis tools, their individual processing steps and representative experimental imaging outputs.

## Analysis workflows

| Imaging modality | Analysis | Original developer | Documentation | Demonstration data |
| --- | --- | --- | --- | --- |
| Laser speckle contrast imaging (LSCI) | Relative cerebral blood flow responses to whisker stimulation, response detection and spatial quantification | Benno Gesierich | [LSCI tutorial](LSCI/README.md) | [Zenodo](https://doi.org/10.5281/zenodo.24832185) |
| In vivo two-photon microscopy | Cerebral vessel diameter dynamics, image segmentation and vascular response detection | Malo Gaubert | [Two-photon tutorial](TwoPhoton/README.md) | [Zenodo](https://doi.org/10.5281/zenodo.24875367) |

## Getting started

Choose the imaging modality above and follow its README and run guide. Each workflow has its own MATLAB entry points, dependencies, tutorial and example outputs. Set the MATLAB Current Folder to the respective `LSCI/` or `TwoPhoton/` directory before running its analysis code.

The raw demonstration recordings are hosted separately on Zenodo. The four LSCI recordings were acquired independently of the published aging study. The two-photon recordings are supplied for familiarization with the analysis workflow; their relationship to the published cohort has not been established here. Neither demonstration dataset is presented as a means of reproducing the complete quantitative results of the paper.

## Scope and limitations

This is an educational resource, not a new analysis of the published study. Original analysis code and archived example outputs are retained. The historical workflows have not been independently validated end to end in their current repository configuration. Consult the modality-specific documentation for dependencies, calibration requirements and known limitations before using the tools for quantitative research. The two-photon implementation and its redistribution permissions remain under review.

## Citation

Seker, F. B., Fan, Z., Gesierich, B., Gaubert, M., Sienel, R. I. & Plesnila, N. (2021). Neurovascular Reactivity in the Aging Mouse Brain Assessed by Laser Speckle Contrast Imaging and 2-Photon Microscopy: Quantification by an Investigator-Independent Analysis Tool. *Frontiers in Neurology*, **12**, 745770. [https://doi.org/10.3389/fneur.2021.745770](https://doi.org/10.3389/fneur.2021.745770).

## Attribution and licensing

The original LSCI analysis tool was developed by Benno Gesierich and the two-photon vessel diameter analysis tool by Malo Gaubert at the Institute for Stroke and Dementia Research (ISD), LMU University Hospital, Munich, Germany. Consult the respective workflow documentation and license notices for third-party software attribution and applicable permissions. No new repository-wide software license is assigned by this README.
