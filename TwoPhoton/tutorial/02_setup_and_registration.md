# 02 | Setup and motion correction

[Home](../README.md) · [Previous](01_input_and_quality.md) · [Next](03_segmentation.md)

Set the MATLAB Current Folder to the `TwoPhoton/` directory and run `VesselDiameter`. Select an LSM or TIFF. Three registration choices are available: first frame, previous frame, or none. Choose none for suitable motion-stable or independently registered input. Original registration uses elastix with a 2-D Euler (rigid) transform, mutual information and three resolutions. The wrapper and its paths need local setup; see [dependencies](../DEPENDENCIES.md).

The previous-frame mode uses adjacent raw frames rather than accumulated transformations to a fixed reference. Inspect motion after registration; rigid transforms can still interpolate intensity and change segmented boundaries. Avoid affine scaling for quantitative diameter work unless its effects are justified and validated.

Two supplied 100-frame TIFF stacks (unregistered and filename-labeled affine/previous registration) are described in [examples](../examples/README.md). They are not evidence of the rigid pipeline's performance.
