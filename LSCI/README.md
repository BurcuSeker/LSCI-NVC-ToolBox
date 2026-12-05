# LSCI-NVC-ToolBox

**Investigator-independent analysis of neurovascular responses using laser speckle contrast imaging (LSCI)**

A tutorial-oriented MATLAB workflow for processing PeriCam PSI recordings acquired with Perimed PIMSoft. Follow the historical analysis from binary export through region-of-interest (ROI) definition, perfusion-response detection, two-pass realignment, blinded quality control and spatial quantification. Original experimental outputs from the published aging study illustrate the individual processing steps.

![Aging study: individual and group-level response maps](results/aging_study/whisker_heatmaps_final.webp)

*Archived study output: rows show 6–8-week, 1-year and 2-year groups; rightmost column shows group means. The display is a processed image, not raw perfusion data. Color scale: 0–15%.*

> **Compatibility and scope:** This workflow covers whisker stimulation. The seven original main scripts and 19 supporting functions are preserved unchanged, including 12 recovered original helpers shared with the developer's permission. Additional dependencies are required and the current repository configuration has not been tested end to end in MATLAB. Read [software requirements and known limitations](DEPENDENCIES.md) before quantitative use. Manual CO₂ analysis is not included; see the [two-photon toolbox](../TwoPhoton/README.md) for vessel diameter analysis.

## Analysis at a glance

```mermaid
flowchart TD
    A[PIMSoft binary export] --> B[Perfusion calculation]
    B --> C[ROI definition]
    C --> D[Response detection]
    D --> E[Realignment and epoch averaging]
    E --> F[Blinded quality control and unblinding]
    F --> G[Spatial response maps]
```

## Start here

| Tutorial chapter | MATLAB entry point |
| --- | --- |
| [01 · Acquisition and PIMSoft binary export](tutorial/01_PIMSoft_binary_export.md) | PIMSoft |
| [02 · Project setup](tutorial/02_project_setup.md) | [01_setup_project.m](scripts/01_setup_project.m) |
| [03 · Dataset identification](tutorial/03_dataset_identification.md) | [02_find_datasets.m](scripts/02_find_datasets.m) |
| [04 · ROI preparation and definition](tutorial/04_roi_definition.md) | [03_define_ROI_prepare.m](scripts/03_define_ROI_prepare.m), [04_define_ROI_manually.m](scripts/04_define_ROI_manually.m) |
| [05 · Response detection](tutorial/05_epoch_detection.md) | [analize_detect_perfusion.m](utils/analize_detect_perfusion.m) (called by step 04) |
| [06 · Realignment and epoch averaging](tutorial/06_realignment_and_averaging.md) | [05_average_epochs.m](scripts/05_average_epochs.m) |
| [07 · Blinded quality control and unblinding](tutorial/07_quality_control.md) | [06_unblind_QC.m](scripts/06_unblind_QC.m) |
| [08 · Spatial response quantification and heat maps](tutorial/08_spatial_quantification.md) | [07_summarize_results.m](scripts/07_summarize_results.m) |
| [09 · Application: neurovascular coupling in aging](tutorial/09_aging_study.md) | Archived heat maps and [published Figure 1](https://doi.org/10.3389/fneur.2021.745770) |

## How to use this repository

Set the MATLAB Current Folder to the `LSCI/` directory. Follow [HOW_TO_USE.md](HOW_TO_USE.md) and each chapter in order, reviewing intermediate outputs. The raw pipeline needs binary `.dat` recordings exported from PIMSoft and the external reader and processing dependencies. The `data/` folder is intentionally empty of actual DAT files. Use copies of recordings, not your original archive. To see the final example without DAT files, open [the aging study results](results/aging_study/README.md).

## Required Perimed MATLAB package

The original LSCI analysis was developed using Perimed's MATLAB example functions for importing PIMSoft binary recordings, visualizing the recorded images and calculating perfusion from intensity and variance data. These vendor-supplied functions are separate from the academic analysis scripts.

The required files are:

- `PIMSoftBinary.m` — binary recording reader.
- `calcPerfusion.m` — perfusion calculation.
- `blockAverageDownscale.m` — spatial averaging of intensity and variance.

The original package also includes `calcContrast.m`, `PIMbinPSI.m` and `PIMbinPSI.fig` for contrast calculation and interactive visualization.

The files carry a Perimed 2010 copyright notice and are not redistributed here. Contact [Perimed](https://www.perimed-instruments.com/) to request the original MATLAB example package for PeriCam PSI / PIMSoft PSI binary file format version 1 and its technical note, *PIMSoft PSI binary file format*. Package availability and redistribution terms have not been confirmed.

Create a local `perimed/` folder inside `LSCI/` and place the authorized vendor files there. The original setup script adds subfolders to the MATLAB path. This folder is excluded from Git tracking. See [DEPENDENCIES.md](DEPENDENCIES.md) for additional requirements.

## Repository structure

- `scripts/` – original numbered MATLAB entry points
- `utils/` – 19 original supporting MATLAB functions (including filtering, epoch handling and group-map visualization)
- `perimed/` – local, user-supplied vendor MATLAB package (not distributed)
- `tutorial/` – illustrated explanations, inputs, settings, outputs and QC
- `example_outputs/` – original processing screenshots and age-study intermediate outputs
- `results/aging_study/` – original archived final-cohort heat map and link to the published study
- `data/` – local input folder for user recordings (not a deposited raw dataset)
- `tools/` – dependency checker and source hash verifier


## Example raw data

Four original laser speckle contrast imaging (LSCI) recordings in PIMSoft binary format (`.dat`) are available through Zenodo for exploring and testing the MATLAB analysis workflow.

**Download the raw recordings:** [Zenodo data repository – DOI: 10.5281/zenodo.24832185](https://doi.org/10.5281/zenodo.24832185)

After downloading, place the recordings in the `data/` directory, organized into group-specific subfolders, and follow the [step-by-step MATLAB workflow](HOW_TO_USE.md).

The four recordings are provided solely for demonstration and familiarization with the MATLAB analysis workflow. They were acquired independently of the published aging study and do not correspond to the data presented in the publication.


## Citation and attribution

Seker, F. B., Fan, Z., Gesierich, B., Gaubert, M., Sienel, R. I. & Plesnila, N. Neurovascular reactivity in the aging mouse brain assessed by laser speckle contrast imaging and 2-photon microscopy: quantification by an investigator-independent analysis tool. *Front. Neurol.* **12**, 745770 (2021). [DOI: 10.3389/fneur.2021.745770](https://doi.org/10.3389/fneur.2021.745770).

The original MATLAB analysis tool was developed by Dr. Benno Gesierich. The source snapshot is [commit 003fe62c5f94714148dcc835b4e02f5f8154c71a](https://github.com/BurcuSeker/LSCI-NVC-ToolBox/tree/003fe62c5f94714148dcc835b4e02f5f8154c71a). No executable changes were made to these fourteen files or the 12 subsequently recovered helpers. The maintainer confirms the original developer's permission to share the recovered functions. See [source and image provenance](PROVENANCE.md). The scope of the existing license and remaining collaborator and image redistribution permissions require confirmation; no additional license is assigned by this documentation.
