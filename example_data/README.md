# Processed demonstration data

- [ROI measurements](roi_measurements.csv): 42 rows; all 36 regional values and the exported maximum response are preserved, with acquisition and epoch-count fields. Group labels A–G correspond to the seven montage rows. Subject IDs follow montage order. Original paths, filenames, dates, group names and random QC identifiers were omitted.
- [Montage index](montage_index.csv): positions and original reported epoch counts from the montage workbook, joined to ROI records by original group and animal identifier. Counts are retained as supplied, including a reported six-epoch entry; reconciliation with the historical five-epoch cap requires the original execution context.
- [Stored maps](perfusion_maps.mat): only the original numeric arrays `ratio` and `ratioSmooth` (120 × 120 × 42 each); the original MATLAB table object was not included. Array values and ordering are unchanged, but correspondence between array slices and public subject IDs has not been independently established. Do not join by position.

The original animal-stock workbook is deliberately excluded. This is pseudonymization, not guaranteed anonymization: the original data may be linkable through Zenodo or other publications. No numerical measurements have been modified.
