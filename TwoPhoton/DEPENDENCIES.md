# Dependencies and setup

| Component | Role | Status |
| --- | --- | --- |
| MATLAB R2020a | Reported study version; desktop GUI | Compatibility not independently tested |
| Image Processing Toolbox | `imbinarize`, `imclose`, `imopen`, `strel`, `imshow` | Required |
| `lsmread/lsmread.m` | Zeiss LSM input | Supplied, original MIT notice retained |
| `imshow3D/imshow3D.m` | Historical modified GUI and diameter/peak analysis | Supplied; [2018 upstream BSD-style notice](imshow3D/LICENSE.txt) retained; maintainer confirms developer permission to share |
| `bresenham/bresenham.m` | Discrete line coordinates | Supplied, Aaron Wetzler notice retained; confirm matching upstream implementation |
| elastix + MATLAB wrapper | Optional frame registration | Not supplied; exact wrapper revision unknown |
| yamlmatlab | Added by historical registration routine | Not supplied; only needed if required by wrapper |

From the `TwoPhoton/` directory, `VesselDiameter.m` adds the three dependency directories itself. Do not replace the modified `imshow3D.m` with the upstream GUI: it contains Malo's measurement implementation.

The optional registration function inside `VesselDiameter.m` contains absolute Windows installation paths for the wrapper and yamlmatlab. Install the authorized dependencies separately and adapt those paths in a local working copy. Check `which elastix -all`, verify the required wrapper calling convention, and confirm the parameter-file path before use. `parameters_Rigid.txt` is supplied as received; its Euler transform is 2-D. A registration named `Image7_coregElastixAffine_prev.tif` was also supplied, but the name indicates an affine example, not proof it was created by this rigid setting. Do not substitute it as evidence of rigid registration.

`legacy/` contains the separate ImageJ macro and unused coordinate helper for historical review, not dependencies of the current MATLAB workflow. The manual's older `VesselDiameter_with_manual_thresholding.m` was not supplied.
