# Example images and recordings

![Baseline image](images/baseline.webp)

[Original AVI viewing example](videos/2ph_whisker_video.avi): 269 × 162 pixels, 256 encoded frames, 12 playback fps (~21.3 s viewing duration). This is an unchanged presentation video. Its encoded frame rate is not the biological acquisition rate, and the historical MATLAB tool does not read AVI.

The supplied LSM headers were inspected without running the MATLAB analysis. All five are 512 × 512, single channel, one Z plane, uint8 time series with isotropic XY spacing. Nominal interval is from the LSM header, not a verification of individual timestamps.

| File | Frames | XY µm/pixel | Nominal seconds/frame |
| --- | ---: | ---: | ---: |
| Image1.lsm | 281 | 0.389776 | 1.938182 |
| Image4.lsm | 238 | 0.922518 | 1.938182 |
| Image5.lsm | 256 | 0.484077 | 1.938182 |
| Image6.lsm | 225 | 1.186094 | 1.938182 |
| Image7.lsm | 256 | 0.456206 | 1.938182 |

For the first local test, use `Image7.lsm`. It has 256 frames and preserves header calibration. The separately supplied TIFF pair contains 100 grayscale pages each (512 × 512, uint8). Pixel comparison of all 100 pages shows that the unregistered `Image7.tif` matches the first 100 LSM frames. The `Image7_coregElastixAffine_prev.tif` name suggests an affine previous-frame registration; its actual transform history is not verified. Do not use the pair as proof of the supplied rigid implementation or as calibrated output.

Only the AVI and stills are bundled with the code. The separate demonstration dataset is identified by [Zenodo demonstration dataset — DOI: 10.5281/zenodo.24875367](https://doi.org/10.5281/zenodo.24875367). The table above describes the locally supplied recordings; the exact file list in the Zenodo record has not been independently verified. Confirm recording origin, stimulus timing and calibration before quantitative use. No data are claimed to be independent of or part of the published study until confirmed.
