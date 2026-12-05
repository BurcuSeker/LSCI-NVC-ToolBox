# Run guide

The current MATLAB workflow requires external dependencies and has not been tested end to end in this repository configuration. Read [DEPENDENCIES.md](DEPENDENCIES.md) first. Use working copies of your `.dat` files, in group subfolders under `data/`. The supplied results can be viewed without any raw recordings.

## 1. Download and prepare the toolbox

Download and extract the [repository ZIP](https://github.com/BurcuSeker/NVC-Analysis-ToolBox/archive/refs/heads/main.zip). Open the extracted `LSCI/` directory in MATLAB. Download the [demonstration recordings](https://doi.org/10.5281/zenodo.24832185) and place working copies in group-specific subfolders under `data/`. The recording filenames must be unique across groups.

## 2. Obtain the external Perimed MATLAB package

Contact [Perimed](https://www.perimed-instruments.com/) for the original MATLAB example package for PeriCam PSI PIMSoft binary recordings. It is not redistributed here. Create a local `LSCI/perimed/` folder and copy the authorized vendor files into it. At minimum, the workflow requires `PIMSoftBinary.m`, `calcPerfusion.m` and `blockAverageDownscale.m`. The original academic helpers are included in `utils/`. Obtain the external visualization libraries listed in [DEPENDENCIES.md](DEPENDENCIES.md) separately.

## 3. Start MATLAB in the LSCI folder

The original setup uses `pwd`. MATLAB's `run` may temporarily switch to the script's folder, so the safest instructional approach for the archived numbered script is to open it and execute its sections with the Current Folder explicitly set to the `LSCI/` directory, or evaluate its content from `LSCI/`:

```matlab
baseDir = pwd;  % confirm this is the LSCI/ directory
assert(isfolder(fullfile(baseDir,'scripts')) && isfolder(fullfile(baseDir,'utils')));
eval(fileread(fullfile(baseDir,'scripts','01_setup_project.m')));
```

This evaluates trusted local code only. It clears the workspace as the original does. Add your authorized external tool folders to the path. Run the dependency checker before proceeding:

```matlab
check_dependencies
```

If required functions are reported missing, obtain compatible authorized copies before processing.

## 4. Run the numbered analysis scripts

Before each next script, restore the required variables because `clearvars -except` in the archived scripts can remove path variables. Do not rerun setup merely to restore paths; it clears the workspace.

```matlab
baseDir = pwd;
dirData = fullfile(baseDir,'data');
dirResults = fullfile(baseDir,'results');
dirQC = fullfile(dirResults,'QC');
fnameSubjects = fullfile(dirData,'subjects.xlsx');
fps = 4.4;  % change to the actual acquisition rate
```

Run scripts interactively, in the order documented in the tutorial. For example, from `LSCI/`, `eval(fileread(fullfile(baseDir,'scripts','02_find_datasets.m')));` (the original `glob` helper is now included). Check input and output at every stage; do not batch-run unattended. Confirm the Current Folder before resetting paths.

## No raw recordings available?

Download the raw demonstration recordings from [Zenodo](https://doi.org/10.5281/zenodo.24832185) and organize working copies in group-specific subfolders under `data/`. The four recordings are provided solely for demonstration and familiarization with the MATLAB analysis workflow. They were acquired independently of the published aging study and do not correspond to the data presented in the publication. Alternatively, view the [archived aging-study heat maps](results/aging_study/README.md) and [published Figure 1](https://doi.org/10.3389/fneur.2021.745770) without running MATLAB. Viewing these outputs does not validate or reproduce the raw-data workflow. The availability of the Zenodo downloads has not been independently verified.
