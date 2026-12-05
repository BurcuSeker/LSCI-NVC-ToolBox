# Source and image provenance

- Historical source: `BurcuSeker/LSCI-NVC-ToolBox`, commit `003fe62c5f94714148dcc835b4e02f5f8154c71a`. The initial 14 `.m` files in `scripts/` and `utils/` were copied without executable edits and verified against their Git blob hashes. See `tools/source_manifest.csv`.
- Recovered academic helpers: 12 original `.m` files supplied by the maintainer, shared with the developer's permission as confirmed by the maintainer. Their Git blob hashes match the uploaded originals byte for byte; they are not asserted to belong to the pinned GitHub snapshot. The source manifest records all 26 analysis files. The Perimed vendor package is excluded.
- `example_outputs/acquisition/pimsoft_binary_export.png`: exact crop of slide 13, `Burcu_Progress_report_July_2020.pptx`, excluding title bar and identifiers. Historical menu example; not an age-study recording assertion.
- `example_outputs/roi/interactive_roi.png`: original slide 20 picture from the same technical report; historic interface example.
- `example_outputs/realignment/two_pass_registration.png`: original slide 19 picture from the same report; historic method illustration.
- `example_outputs/epoch_detection/`, `quality_control/` and `spatial_maps/`: supplied original age-study MATLAB exports, copied unchanged. Pre-final-QC montages may contain 28 recordings; final cohort images show 25. Earlier scales differ and are explicitly labeled.
- `results/aging_study/`: original final-cohort archived MATLAB montage (`subject_and_grand_means_smooth3_clim-0-15.webp`, preserved as `whisker_heatmaps_final.webp`). See its README for provenance and the link to the original published Figure 1. No regenerated numerical plots, extracted point tables or downstream plotting script are included in the current version.
- Original raw files are not included; historical outputs are not represented as newly generated. No unrelated seven-group placeholder data were copied. The large internal progress presentations and GraphPad version archive are intentionally omitted.

Remaining image rights, internal identifiers, and applicable license scope require review. The repository preserves the original analysis code and has not been validated end to end.
