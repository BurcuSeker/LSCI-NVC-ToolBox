# Dependencies and verification status

The fourteen preserved MATLAB files are byte-identical to the GitHub snapshot. They are a historical implementation, not a complete installation. Additional helper functions have been recovered locally but are not yet distributed pending permission and verification.

## Perimed vendor dependency (not distributed)

Request the original Perimed MATLAB example package (Version 1.0, © Perimed 2010) for PeriCam PSI PIMSoft binary recordings from [Perimed](https://www.perimed-instruments.com/). Ask also for the accompanying technical note, *PIMSoft PSI binary file format*. Availability and permission to redistribute have not been established.

The academic workflow requires `PIMSoftBinary.m`, `calcPerfusion.m` and `blockAverageDownscale.m`. The vendor package also includes `calcContrast.m` and the optional visualization GUI `PIMbinPSI.m` with `PIMbinPSI.fig`. Keep the authorized files in a local `LSCI/perimed/` directory, which is ignored by Git. Run setup with MATLAB Current Folder set to `LSCI/`, and verify the required functions using `which functionName -all`.

## MATLAB environment

The manuscript reports MATLAB R2016b. This later repository snapshot uses features such as `xline`, `isfolder` and `imgaussfilt`; release compatibility has not been tested. Image Processing Toolbox and Statistics and Machine Learning Toolbox are used. Signal Processing Toolbox is required by the recovered high-pass filter (`cheby1`, `filtfilt`).

## Additional dependencies

The functions below are not bundled in the current repository. Obtain compatible authorized copies before running the relevant analysis steps.

| External or missing function | Role |
| --- | --- |
| `PIMSoftBinary`, `calcPerfusion`, `blockAverageDownscale` | Request from Perimed as described above |
| `glob` | Recursive file discovery |
| `remove_trend_using_filter` | Drift correction (0.004 Hz cutoff in recovered original; not distributed here) |
| `filter_signal` | Chebyshev Type I high-pass filter used by drift correction |
| `smooth_moving_average`, `find_positive_vector_segments`, `average_epochs`, `compare_intervals` | Response detection and epoch handling |
| `grand_means`, `montage_3D_to_2D`, `plot_grand_means` | Group map aggregation and display |
| `draw_rectangles`, `axis_border` | Plot annotations and layout |
| `export_fig` | External figure export ([upstream](https://github.com/altmany/export_fig)) |
| `panel` | External figure layout utility; original comments mention panel 2.12 |

Check via `which functionName -all` or use `tools/check_dependencies.m`. The 12 recovered academic helpers listed above (from `glob` through `axis_border`, including `filter_signal`) are awaiting redistribution clearance; contact the repository maintainer about availability. Obtain the vendor functions separately from Perimed. No third-party reader or invented binary specification is included.

## Known limitations and validation status

- Step 01 uses `pwd`; numbered scripts clear workspace variables. Follow the run guide and restore paths before each script.
- Step 02 duplicate detection uses filename alone. Keep unique names and verify Excel merges.
- Step 03 waits on an empty handle in read-only mode; check MATLAB behavior. Step 04 includes platform-specific path conversion, and the ROI GUI has a suspect initial `D.roiSkull = hr.getPosition` assignment (the temporal rectangle rather than the ellipse). Verify coordinates are saved correctly.
- Detection uses perfusion-response onset, Otsu threshold, a five-sample smoother and fixed frame offsets alongside seconds-based windows. Evaluate detection in nonresponders and adapt all fixed offsets before changing frame rate.
- Step 05 randomization is not seeded; save its mapping. The QC overview is built from `haT(end)` after the last file, so review individual figures. The helper's artifact indexing and frame censoring need testing on representative raw recordings.
- Step 06 may create duplicate exclusion columns on join. Step 07 rejects any non-NaN `exclude`, whereas step 05 excludes only `1`. Epoch exclusions can be applied at two stages. Confirm decisions and retained indices before use.
- Step 07 uses placeholder group names, five-epoch cap and example coordinates; `ratioGrid` is computed but not saved. The recovered group summary helpers have not been tested with the full workflow. Do not claim exact paper reproduction from raw data. The historical code does not establish a complete maximum-response/slope calculation.
- No MATLAB runtime or original study DAT recordings were available for this build; no end-to-end execution was performed. Code hashes, data extraction and relative documentation links were checked in the build environment.
- CO₂ (manual analysis) and two-photon analysis are intentionally excluded.

## Outstanding permissions and validation

Confirm collaborator code redistribution permission, compatible vendor reader availability, license and figure reuse rights. Review filenames shown in the archived signal montage for sensitive/internal identifiers. Any future corrections should be documented and validated separately from the preserved original code.
