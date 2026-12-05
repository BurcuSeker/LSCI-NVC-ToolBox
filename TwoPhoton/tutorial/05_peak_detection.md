# 05 | Baseline and dilation detection

[Home](../README.md) · [Previous](04_diameter_measurement.md) · [Next](06_export.md)

Malo's manual describes three GUI graphs: diameter with detected events, percentage change, and rise-to-maximum visualization. The historical code uses the following defaults:

| GUI or source setting | Default | Meaning |
| --- | --- | --- |
| Frame interval | 2 s | Acquisition time step; verify manually |
| Interval | 100 ms | Playback delay only |
| % change | 2 | Threshold above local baseline |
| Frame baseline | 10 | Frames averaged for baseline |
| Frame min peaks | 20 | Code accepts strictly more than 20 contiguous above-threshold frames |
| Discarded frames | 10 | Offset from prior peak end before new baseline |
| Frames for mean | 4 | Forward temporal averaging |

The algorithm computes a local baseline, checks for sustained diameter above baseline × (1 + threshold/100), then recursively starts a new baseline after the detected event. It detects positive dilation events, not general vasoconstrictions. The percentage-change graph uses peak max relative to baseline. It displays event-level step values, not the continuous percent-normalized diameter trace.

Compare events with the actual stimulus log; adjust parameters on a working copy according to a prespecified protocol. The active code's last-frame handling and slope/export definitions require caution. See [known limitations](../KNOWN_LIMITATIONS.md).
