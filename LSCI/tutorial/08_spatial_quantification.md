# 08 | Quantify regional perfusion responses and generate heat maps

[Home](../README.md) · [Previous](07_quality_control.md) · [Next](09_aging_study.md)

**Script:** [`07_summarize_results.m`](../scripts/07_summarize_results.m); helpers [`create_spherical_mask.m`](../utils/create_spherical_mask.m), [`plot_ROI_boxplot.m`](../utils/plot_ROI_boxplot.m).

Load the QC-reviewed table and paired baseline/stimulation maps. The code calculates a pixelwise ratio for each epoch, averages ratios across epochs within each recording, converts to percent change, and optionally smooths the resulting maps with a Gaussian kernel (`sigma = 3` pixels). It also resizes the epoch-averaged ratio to a 6 × 6 grid.

```matlab
DD(i).imgRatio = DD(i).imgStim ./ DD(i).imgBl;
% Relative change (%), rather than absolute perfusion units
percentChange = (mean(DD(i).imgRatio,3) - 1) * 100;
```

The final grid is separate from the 4 × 4 detection grid and the four-quadrant QC signals. The archived mask illustration excludes four corners.

![Original 6 × 6 grid mask](../example_outputs/spatial_maps/grid6.png)

![Original regional response montage](../example_outputs/spatial_maps/subject_and_grand_means_grid6_clim-0-15.png)

*Archived 6 × 6 output with 9, 6 and 10 animals. Each cell represents a regional response value; rightmost maps are group means.*

![High-resolution maps](../example_outputs/spatial_maps/subject_and_grand_means_highRes_clim-0-16.webp)

![Smoothed maps](../example_outputs/spatial_maps/subject_and_grand_means_smooth3_clim-0-16.webp)

*Earlier pre-final-QC maps with 12, 6 and 10 recordings. Display limits are 0–16%, so do not compare colors quantitatively to the final 0–15% figure without accounting for the scales.*

**Output:** `results/ratio.mat` contains `ratio`, `ratioSmooth` and `DS`; group-map rendering uses the included [`grand_means`](../utils/grand_means.m), [`montage_3D_to_2D`](../utils/montage_3D_to_2D.m), and [`plot_grand_means`](../utils/plot_grand_means.m). The current script includes placeholder group names and a five-epoch cap from the historical workflow; configure for the three-stimulation paradigm only after reviewing the data and exclusions. `ratioGrid` is computed but not saved by this script, and the listed ROI coordinates are not used in the visible downstream code. The exact publication-level maximum ROI statistic, smoothing/masking and per-animal averaging still require verification against the original analysis and experimental data. Do not imply that this snapshot generates all supplied maps or the published peak/slope statistics automatically.

**Check:** avoid dividing by zero/nonfinite baselines; check spatial mask and orientation, use consistent display limits, preserve intermediate numeric values, and average within animal before comparing groups if multiple recordings belong to one animal. The final biological unit is the animal, not the ROI or epoch.
