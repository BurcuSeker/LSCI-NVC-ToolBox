# 03 | Identify datasets and create the subject table

[Home](../README.md) · [Previous](02_project_setup.md) · [Next](04_roi_definition.md)

**Script:** [`02_find_datasets.m`](../scripts/02_find_datasets.m)

The script recursively discovers `.dat` files using `glob`, records their containing folders, derives the group from the immediate parent directory, records filename/date and initializes the sampling frequency and exclusion fields. If `subjects.xlsx` exists, it checks for previously indexed filenames and attempts to merge new records.

| Field | Meaning |
| --- | --- |
| `folder` | Source directory |
| `group` | Immediate parent folder name |
| `fnameDat` | Recording filename |
| `dateAdded` | Date of indexing |
| `fps` | Acquisition rate (Hz) |
| `exclude` | Recording exclusion field, initialized as NaN |
| `excludeStimulation` | Stimulation exclusion field, initialized as NaN |

**Output:** `data/subjects.xlsx`. Open this workbook and check each path, group, sampling rate and animal mapping. Filenames must be unique across groups, as the duplicate check uses filename alone. `glob` is not bundled; the original function has been recovered locally but is awaiting redistribution clearance. See [dependencies](../DEPENDENCIES.md). Do not enter zero as a universal code for inclusion before resolving the exclusion convention in the final summary. Back up the workbook before rerunning.
