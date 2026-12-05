# Dependencies and verification status

The fourteen preserved MATLAB files are byte-identical to the GitHub snapshot. They are a historical implementation, not a complete installation. Additional helper functions have been recovered locally but are not yet distributed pending permission and verification.

## Perimed dependency (not distributed)

Request the original Perimed MATLAB example package (Version 1.0, © Perimed 2010) for PeriCam PSI PIMSoft binary recordings from [Perimed](https://www.perimed-instruments.com/). Ask also for the accompanying technical note, *PIMSoft PSI binary file format*. Availability and permission to redistribute have not been established.

The academic workflow requires `PIMSoftBinary.m`, `calcPerfusion.m` and `blockAverageDownscale.m`. The vendor package also includes `calcContrast.m` and the optional visualization GUI `PIMbinPSI.m` with `PIMbinPSI.fig`. Keep the authorized files in a local `LSCI/perimed/` directory, which is ignored by Git. Run setup with MATLAB Current Folder set to `LSCI/`, and verify the required functions using `which functionName -all`.

## MATLAB environment

The manuscript reports MATLAB R2016b. This later repository snapshot uses features such as `xline`, `isfolder` and `imgaussfilt`; release compatibility has not been tested. Image Processing Toolbox and Statistics and Machine Learning Toolbox are used. Signal Processing Toolbox is required by the recovered high-pass filter (`cheby1`, `filtfilt`).

## Included academic helper functions

The following 12 recovered functions are now included in `utils/` alongside the seven previously supplied helpers. The setup script adds them to the MATLAB path automatically.

| Included function | Role |
| --- | --- |
| `glob` | Recursive file discovery |
| `remove_trend_using_filter` | Drift correction (0.004 Hz cutoff in original implementation) |
| `filter_signal` | Chebyshev Type I high-pass filter used by drift correction |
| `smooth_moving_average`, `find_positive_vector_segments`, `average_epochs`, `compare_intervals` | Response detection and epoch handling |
| `grand_means`, `montage_3D_to_2D`, `plot_grand_means` | Group map aggregation and display |
| `draw_rectangles`, `axis_border` | Plot annotations and layout |
## External visualization dependencies

| Function | Role |
| --- | --- |
| `export_fig` | External figure export ([upstream](https://github.com/altmany/export_fig)) |
| `panel` | External figure layout utility; original comments mention panel 2.12 |

Obtain compatible authorized copies of `export_fig` and `panel` and add them to the MATLAB path. Obtain the vendor functions separately from Perimed. Run `check_dependencies` after setup to check both bundled and external functions. The alternative ideal-filter branch in `filter_signal.m` calls `rest_IdealFilter` from REST; it is not required for the active Chebyshev high-pass workflow.

## Known limitations and validation status

- Step 01 uses `pwd`; numbered scripts clear workspace variables. Follow the run guide and restore paths before each script.
- Step 02 duplicate detection uses filename alone. Keep unique names and verify Excel merges.
- Step 03 waits on an empty handle in read-only mode; check MATLAB behavior. Step 04 includes platform-specific path conversion, and the ROI GUI has a suspect initial `D.roiSkull = hr.getPosition` assignment (the temporal rectangle rather than the ellipse). Verify coordinates are saved correctly.
- Detection uses perfusion-response onset, Otsu threshold, a five-sample smoother and fixed frame offsets alongside seconds-based windows. Evaluate detection in nonresponders and adapt all fixed offsets before changing frame rate.
- Step 05 randomization is not seeded; save its mapping. The QC overview is built from `haT(end)` after the last file, so review individual figures. The helper's artifact indexing and frame censoring need testing on representative raw recordings.
- The recovered `average_epochs.m` indexes the same start index at both ends of its median calculation. Verify its role and intended interval behavior before quantitative use; the original function remains unchanged.
- Step 06 may create duplicate exclusion columns on join. Step 07 rejects any non-NaN `exclude`, whereas step 05 excludes only `1`. Epoch exclusions can be applied at two stages. Confirm decisions and retained indices before use.
- Step 07 uses placeholder group names, five-epoch cap and example coordinates; `ratioGrid` is computed but not saved. The recovered group summary helpers have not been tested with the full workflow. Do not claim exact paper reproduction from raw data. The historical code does not establish a complete maximum-response/slope calculation.
- No MATLAB runtime or original study DAT recordings were available for this build; no end-to-end execution was performed. Code hashes, data extraction and relative documentation links were checked in the build environment.
- CO₂ (manual analysis) and two-photon analysis are intentionally excluded.

## Outstanding permissions and validation

The maintainer confirms developer permission for the recovered helpers. Confirm the scope of applicable licenses, any remaining institutional or third-party rights, vendor reader availability and figure reuse rights. Review filenames shown in the archived signal montage for sensitive/internal identifiers. Any future corrections should be documented and validated separately from the preserved original code.
