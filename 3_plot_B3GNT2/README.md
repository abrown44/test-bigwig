# B3GNT2 / rs4672505 locus plot

This folder contains everything needed to plot the supplied CD8+ ATAC-seq signal around `rs4672505` and the candidate target gene `B3GNT2` using the Bioconductor `Gviz` package.

## Files

- `rs4672505.bed` — the supplied BED interval for rs4672505.
- `ATAC_HV_CD8_B3GNT2_hg19_chr2_61423248-63451866.bw` — the regional CD8+ ATAC BigWig.
- `03_plot_B3GNT2_locus.R` — the plotting script.

The BigWig uses the human **hg19 / GRCh37** assembly and covers `chr2:61,423,248-63,451,866`. The figure uses a focused view of `chr2:62,400,000-62,600,000`, keeping B3GNT2, rs4672505, and the open-ATAC peak visible together.

## Run

From the repository root:

```sh
Rscript 3_plot_B3GNT2/03_plot_B3GNT2_locus.R
```

Or from inside this folder:

```sh
cd 3_plot_B3GNT2
Rscript 03_plot_B3GNT2_locus.R
```

The output is written to:

```text
3_plot_B3GNT2/outputs/B3GNT2_rs4672505_locus.jpg
```

The script reads the BigWig and BED directly; it does not perform downstream statistical analysis.

## R requirement

The script requires Bioconductor’s `Gviz` and `rtracklayer` packages. Install them once with:

```r
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(c("Gviz", "rtracklayer"))
```
