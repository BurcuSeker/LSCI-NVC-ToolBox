# Run guide

1. Download and extract the [repository ZIP](https://github.com/BurcuSeker/NVC-Analysis-ToolBox/archive/refs/heads/main.zip) into a local working folder. Keep the provided subdirectories intact: `lsmread/`, `imshow3D/`, `bresenham/`.
2. Open MATLAB and set Current Folder to the extracted `TwoPhoton/` directory. The study reports MATLAB R2020a. The supplied code also uses `writematrix` and Image Processing Toolbox functions. See [dependencies](DEPENDENCIES.md).
3. Download example recordings from [Zenodo demonstration dataset — DOI: 10.5281/zenodo.24875367](https://doi.org/10.5281/zenodo.24875367). Make a working copy of a single-channel, single-plane LSM time series in `data/` (or use a compatible TIFF). Keep the original archive intact. The AVI is for viewing only.
4. Inspect the complete sequence in Fiji/Zeiss software first. Check motion, fluorescence, time axis and XY calibration. For the proposed Image7 example, LSM header spacing is approximately 0.456206 µm and nominal time interval 1.938182 s. Verify the actual timestamps if available.
5. Enter `VesselDiameter` in the MATLAB Command Window. Select the input file.
6. Choose **No coregistration** if appropriate. For unstable data, review registration setup and validate results before measurement; the original paths must be adapted locally. Do not apply a second registration to an already registered stack without a reason.
7. Inspect the segmented images. Use the slider to inspect the whole recording, including baseline and stimulation. Click two points to draw one line across a single vessel, perpendicular to its axis and extending into background on both sides. Avoid image boundaries and neighboring vessels. Start with one line only.
8. In the GUI set Frame interval (s), % change, Frame baseline and Frame min peaks according to the actual experimental protocol. Press Enter to apply changes after drawing a line. Playback interval (ms) is display speed only.
9. Inspect traces and detected events against original images and stimulation timing. **Do not interpret the legacy percent/slope export or TIFF graph labels without checking [known limitations](KNOWN_LIMITATIONS.md).** Use LSM with known XY spacing for the first technical test.
10. Use Extraction to write two timestamped `.xlsx` files into the current MATLAB folder. Move outputs to `results/` and save a separate analysis log including line coordinates, settings, file identity, calibration, stimulus timing and QC. The original code does not automatically archive those settings.

The current repository configuration has not been tested in MATLAB. If you encounter a GUI or import error, preserve the original source and record MATLAB version, exact input and error message before changing code.
