# 02 | Initialize the MATLAB project

[Home](../README.md) · [Previous](01_PIMSoft_binary_export.md) · [Next](03_dataset_identification.md)

**Script:** [`01_setup_project.m`](../scripts/01_setup_project.m)

Set MATLAB's Current Folder to the `LSCI/` directory. Organize exported recordings into group subfolders, because the next script assigns the group using the immediate parent directory:

```text
data/
    young/recording_001.dat
    one_year/recording_002.dat
    two_years/recording_003.dat
```

These filenames are illustrative. For your experiment use globally unique names, record the animal-to-recording mapping separately and retain the original files outside the working directory. Before processing, obtain required external functions and review [DEPENDENCIES.md](../DEPENDENCIES.md).

```matlab
eval(fileread(fullfile(pwd,'scripts','01_setup_project.m')))
```

The original script clears the workspace, adds project subfolders to the path, sets `baseDir`, `dirData`, `dirResults`, `dirQC`, `fnameSubjects`, and `fps = 4.4`, and creates the result/QC directories. Set `fps` to the actual recording frequency; mixed rates require individual metadata. Subsequent scripts may clear workspace variables; see the [run guide](../HOW_TO_USE.md) for restoring paths.

**Check:** `dirData` points to the correct working copies and `dirResults`/`dirQC` exist. No perfusion values have been analyzed yet. The code assumes it starts from `LSCI/`; the invocation above preserves the current folder. Use only the trusted local script.
