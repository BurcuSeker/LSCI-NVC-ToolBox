# Final application example: aging study, Figure 1

The map `whisker_heatmaps_final.webp` is the supplied `subject_and_grand_means_smooth3_clim-0-15.webp`, showing 9/6/10 animals, consistent with the final reference figure. `Figure_1_reference.pdf` is the user's supplied figure PDF, retained unchanged. These images are archival visual outputs, not regenerated from DAT files in this repository build.

The two CSVs contain the actual point values from the user's GraphPad Prism `Aging_laser_speckle_last_version.pzfx`: Table13 (`w/o bad windows_whisker`) and Table68 (`slope of whisker`). For Table13, values were checked against all four supplied Prism versions. Each table contains 9, 6 and 10 points per age group. The first table is maximum relative CBF change in percent; the second is slope in arbitrary units. The `point_index_within_group` denotes row order within the original table, not a verified common animal identifier. Do not join the two files by point index without the original subject mapping.

PNG and SVG charts were newly generated from the extracted values (mean ± SEM, no inferential testing). The MATLAB script `plot_aging_results.m` creates comparable descriptive plots independently of the raw pipeline; it is a new example, not original analysis code, and has not been executed in MATLAB here. Significance annotations and exact reproduction of the paper's statistical procedure remain outside this illustrative example.

All original GraphPad workbooks, CO₂ Excel data, two-photon data and earlier draft figures remain in the private working archive rather than this tutorial repository.
