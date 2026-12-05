# Original helper functions

This folder contains 19 original MATLAB functions: seven from the pinned GitHub snapshot and 12 recovered from the original analysis files, shared with the developer's permission. All are preserved byte for byte. The original setup adds this folder to the MATLAB path.

| Recovered helper | Purpose |
| --- | --- |
| [remove_trend_using_filter.m](remove_trend_using_filter.m) | Baseline drift removal |
| [smooth_moving_average.m](smooth_moving_average.m) | Moving-average smoothing |
| [find_positive_vector_segments.m](find_positive_vector_segments.m) | Positive signal segments |
| [average_epochs.m](average_epochs.m) | Epoch value extraction |
| [compare_intervals.m](compare_intervals.m) | Interval comparison |
| [grand_means.m](grand_means.m) | Group means |
| [montage_3D_to_2D.m](montage_3D_to_2D.m) | Image montage |
| [plot_grand_means.m](plot_grand_means.m) | Group heat maps |
| [draw_rectangles.m](draw_rectangles.m) | Interval visualization |
| [axis_border.m](axis_border.m) | Axes formatting |
| [glob.m](glob.m) | File discovery |
| [filter_signal.m](filter_signal.m) | Temporal filtering |

The original spelling `analize_detect_perfusion` is retained. External Perimed and visualization dependencies remain required; see [DEPENDENCIES.md](../DEPENDENCIES.md). Source identity does not establish numerical correctness or runtime compatibility.
