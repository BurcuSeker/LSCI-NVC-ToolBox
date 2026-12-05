# References and software attribution

## Study

1. Seker FB, Fan Z, Gesierich B, Gaubert M, Sienel RI, Plesnila N. Neurovascular reactivity in the aging mouse brain assessed by laser speckle contrast imaging and 2-photon microscopy: quantification by an investigator-independent analysis tool. *Front Neurol.* 2021;12:745770. https://doi.org/10.3389/fneur.2021.745770

## Original developer and software

- Malo Gaubert (2020–2021), original `VesselDiameter` implementation and internal user manual, ISD, LMU University Hospital Munich. The published author contribution credits him with writing the 2-PM vessel analysis script.
- Maysam Shahedi. `imshow3D` (2013; supplied header lists revision 1.6.1, 2018, modified for VesselDiameter 2020). https://www.mathworks.com/matlabcentral/fileexchange/41334-imshow3d — [2018 upstream license notice](imshow3D/LICENSE.txt) retained.
- Chao-Yuan Yeh (Joe Yeh). `lsmread`, v1.7 (2016). https://github.com/joe-of-all-trades/lsmread — supplied MIT license preserved. Header also acknowledges Peter Li's LSM File Toolbox and Francois Nedelec's tiffrd.
- `bresenham.m`: supplied companion notice credits Aaron Wetzler (2010); confirm correspondence with the exact upstream file before release.
- elastix and MATLAB wrapper: optional external dependency; exact wrapper version and original parameter-file source require confirmation.

## Algorithm background

These are references for algorithms used in the code, not an assertion that the developer explicitly cited them in the internal manual.

2. Otsu N. A threshold selection method from gray-level histograms. *IEEE Trans Syst Man Cybern.* 1979;9:62–66. https://doi.org/10.1109/TSMC.1979.4310076
3. Bresenham JE. Algorithm for computer control of a digital plotter. *IBM Syst J.* 1965;4:25–30. https://doi.org/10.1147/sj.41.0025
4. Klein S, Staring M, Murphy K, Viergever MA, Pluim JPW. elastix: a toolbox for intensity-based medical image registration. *IEEE Trans Med Imaging.* 2010;29:196–205. https://doi.org/10.1109/TMI.2009.2035616
