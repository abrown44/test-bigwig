# RNA-seq volcano plots

This folder contains a simple R workflow for plotting the original DESeq2 RNA-seq results for CD4+ T cells, CD8+ T cells, and CD14+ monocytes.

The data come from the supplementary material associated with:

[Comprehensive epigenomic profiling reveals the extent of disease-specific chromatin states and informs target discovery in ankylosing spondylitis](https://www.sciencedirect.com/science/article/pii/S2666979X23000721)

## Contents

- `02_make_volcano_plot.R` — plotting script.
- `outputs/` — generated PNG volcano plots.

The supplementary workbook is not stored in this repository. Download `1-s2.0-S2666979X23000721-mmc3.xlsx` from the [original manuscript supplementary material](https://www.sciencedirect.com/science/article/pii/S2666979X23000721), then place it in this folder before running the script.

Each workbook sheet contains the original DESeq2-style columns, including `log2FoldChange`, `pvalue`, `padj`, and gene `name`. The script reads those reported statistics directly; it does not rerun DESeq2 or perform additional differential-expression analysis.

## Run the workflow

From the repository root:

```sh
Rscript 2_plot_RNA_Volcano/02_make_volcano_plot.R
```

The script uses `readxl` to read the workbook and `EnhancedVolcano` to create one plot for each cell type:

- `outputs/02_RNA_CD4_volcano.png`
- `outputs/02_RNA_CD8_volcano.png`
- `outputs/02_RNA_CD14_volcano.png`

The script is path-safe: it finds the local workbook and writes outputs relative to its own folder, so it also works when run from inside `2_plot_RNA_Volcano/`:

```sh
cd 2_plot_RNA_Volcano
Rscript 02_make_volcano_plot.R
```

## Required R packages

Install these packages once if needed:

```r
install.packages("readxl")
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install("EnhancedVolcano")
```

The plotted thresholds are `pvalue < 0.05` and absolute `log2FoldChange >= 0.5`, as supplied to `EnhancedVolcano` in the script.
