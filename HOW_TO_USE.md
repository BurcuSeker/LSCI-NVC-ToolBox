# Run guide

The preserved historical MATLAB workflow is not a self-contained, tested turnkey package. Read [DEPENDENCIES.md](DEPENDENCIES.md) first. Use working copies of your `.dat` files, in group subfolders under `data/`. The supplied results can be viewed without any raw recordings.

## Start MATLAB at the project root

The original setup uses `pwd`. MATLAB's `run` may temporarily switch to the script's folder, so the safest instructional approach for the archived numbered script is to open it and execute its sections with the Current Folder explicitly set to the project root, or evaluate its content from the root:

```matlab
baseDir = pwd;  % confirm this is LSCI-NVC-ToolBox
assert(isfolder(fullfile(baseDir,'scripts')) && isfolder(fullfile(baseDir,'utils')));
eval(fileread(fullfile(baseDir,'scripts','01_setup_project.m')));
```

This evaluates trusted local code only. It clears the workspace as the original does. Add your authorized external tool folders to the path. Review the dependency checker in `tools/check_dependencies.m`.

Before each next script, restore the required variables because `clearvars -except` in the archived scripts can remove path variables. Do not rerun setup merely to restore paths; it clears the workspace.

```matlab
baseDir = pwd;
dirData = fullfile(baseDir,'data');
dirResults = fullfile(baseDir,'results');
dirQC = fullfile(dirResults,'QC');
fnameSubjects = fullfile(dirData,'subjects.xlsx');
fps = 4.4;  % change to the actual acquisition rate
```

Run scripts interactively, in the order documented in the tutorial. For example, from the root, `eval(fileread(fullfile(baseDir,'scripts','02_find_datasets.m')));` (only after the required original `glob` function is installed). Check input and output at every stage; do not batch-run unattended. Confirm the Current Folder before resetting paths.

## No raw recordings available?

Run the new downstream descriptive example in `results/aging_study/plot_aging_results.m`. It reads only the two small recovered Prism CSV files and makes individual-point/mean ± SEM plots. This does not execute or validate raw LSCI processing.
