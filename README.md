# Genomics plotting workshop

This repository contains three self-contained plotting demonstrations for human functional-genomics data. Coordinates use human hg19 / GRCh37.

## Workflows

### 1. TNFRSF1A regional BigWigs

See [`1_plot_TNFRSF1A/`](1_plot_TNFRSF1A/) for CD4+, CD8+, and CD14+ ATAC-seq BigWigs and WASHU Epigenome Browser instructions.

### 2. RNA-seq volcano plots

[`2_plot_RNA_Volcano/`](2_plot_RNA_Volcano/) reads the original CD4, CD8, and CD14 DESeq2 results and plots them with `EnhancedVolcano`.

```sh
Rscript 2_plot_RNA_Volcano/02_make_volcano_plot.R
```

Outputs are written to `2_plot_RNA_Volcano/outputs/`.

The data come from the supplementary material for [Comprehensive epigenomic profiling reveals the extent of disease-specific chromatin states and informs target discovery in ankylosing spondylitis](https://www.sciencedirect.com/science/article/pii/S2666979X23000721). The supplementary workbook is not stored in the repository; download it from the original manuscript before running the script.

### 3. B3GNT2 / rs4672505 locus plot

[`3_plot_B3GNT2/`](3_plot_B3GNT2/) contains the Gviz script and JPEG output. The script embeds the rs4672505 coordinates and downloads the regional CD8+ ATAC BigWig temporarily from GitHub.

```sh
Rscript 3_plot_B3GNT2/03_plot_B3GNT2_locus.R
```

The current view is hg19 `chr2:62,400,000-62,600,000`. Output is written to `3_plot_B3GNT2/outputs/`.

## R packages

```r
install.packages("readxl")
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(c("EnhancedVolcano", "Gviz"))
```

## Scope

The regional ATAC BigWigs came from [Zenodo record 15792065](https://zenodo.org/records/15792065) and are reduced visualization tracks, not whole-genome files, and are intended for browser display and teaching rather than downstream quantitative analysis.
