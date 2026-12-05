# 2PM-VesselDiameter-ToolBox

**Interactive MATLAB analysis of cerebral vessel diameter from in vivo two-photon microscopy time series**

Developed by Malo Gaubert at the Institute for Stroke and Dementia Research (ISD), LMU University Hospital Munich, beginning in summer 2020. This tutorial organizes the supplied historical MATLAB implementation of vessel diameter and dilation detection and accompanies the neurovascular reactivity study by Seker et al. (2021). The companion [LSCI toolbox](../LSCI/README.md) covers laser speckle contrast imaging.

![Original two-photon image during baseline](examples/images/2ph_whisker_baseline.webp)

*Supplied illustrative baseline image. The recording-to-publication correspondence has not been established for the example assets.*

> **Compatibility and scope:** The original code is preserved unchanged. Its exact correspondence to the published analysis version has not been established, and the current configuration has not been tested in MATLAB. Read the [known calibration, export and registration limitations](KNOWN_LIMITATIONS.md) before quantitative use.

## Analysis at a glance

1. Load a single-channel, single-plane LSM time series or multipage TIFF stack.
2. Inspect motion and signal quality; optionally register frames with elastix.
3. Segment vessels frame by frame (Otsu threshold; morphological closing and opening).
4. Draw lines perpendicular to selected vessel segments in the graphical interface.
5. Calculate diameter traces, identify dilation events and export Excel tables.

![Original annotated GUI from Malo's manual](examples/images/original_gui_annotated.png)

*Original GUI illustration from the developer's 2020–2021 manual, composited onto white for readability.*

## Workflow overview

```mermaid
flowchart TD
    A[LSM or TIFF time series] --> B[Image quality check and optional motion correction]
    B --> C[Vessel segmentation]
    C --> D[Interactive diameter measurement]
    D --> E[Baseline and dilation detection]
    E --> F[Diameter traces and Excel export]
```

## Start here

| Chapter | Topic |
| --- | --- |
| [01](tutorial/01_input_and_quality.md) | Input recordings, calibration and quality control |
| [02](tutorial/02_setup_and_registration.md) | MATLAB setup and optional motion correction |
| [03](tutorial/03_segmentation.md) | Automated vessel segmentation |
| [04](tutorial/04_diameter_measurement.md) | Interactive lines and diameter traces |
| [05](tutorial/05_peak_detection.md) | Baselines, peak detection and graphs |
| [06](tutorial/06_export.md) | Export, units and interpretation |
| [07](tutorial/07_examples_and_publication.md) | Illustrative recordings and original publication |

## Quick start

Read [HOW_TO_USE.md](HOW_TO_USE.md) and [DEPENDENCIES.md](DEPENDENCIES.md). Download and extract the [repository ZIP](https://github.com/BurcuSeker/NVC-Analysis-ToolBox/archive/refs/heads/main.zip). Set the MATLAB Current Folder to the extracted `TwoPhoton/` directory and enter:

```matlab
VesselDiameter
```

Select a suitable LSM or TIFF recording. Choose **No coregistration** for a motion-stable or independently registered stack. Registration requires additional setup and the original installation paths are not portable. The GUI has not been tested in the current repository configuration.

## Example recordings

- [Original AVI viewing example](examples/videos/2ph_whisker_video.avi) — not a quantitative input to `VesselDiameter.m`.
- **Download the example recordings:** [Zenodo demonstration dataset — DOI: 10.5281/zenodo.24875367](https://doi.org/10.5281/zenodo.24875367). Place working copies of suitable LSM or TIFF stacks in `data/`.
- [Example images and data instructions](examples/README.md) — baseline/stimulation images and metadata for the supplied example stacks. The raw recordings are not bundled with the code.

The examples teach the workflow; their relationship to the published cohort is not established. Do not treat them as a deposited dataset for reproducing Figure 3.

## Citation and credit

Seker, F. B., Fan, Z., Gesierich, B., Gaubert, M., Sienel, R. I. & Plesnila, N. Neurovascular reactivity in the aging mouse brain assessed by laser speckle contrast imaging and 2-photon microscopy: quantification by an investigator-independent analysis tool. *Front. Neurol.* **12**, 745770 (2021). [DOI: 10.3389/fneur.2021.745770](https://doi.org/10.3389/fneur.2021.745770). See original Figure 3 for the published results.

Original vessel analysis implementation: **Malo Gaubert**. The GUI builds on Maysam Shahedi's `imshow3D` and the LSM reader by Chao-Yuan Yeh. Bresenham sampling and optional elastix registration use third-party components. See [REFERENCES.md](REFERENCES.md), [PROVENANCE.md](PROVENANCE.md) and [LICENSING.md](LICENSING.md).
