# TNFRSF1A ATAC-seq tracks in the WASHU Epigenome Browser

This folder contains small, locus-specific ATAC-seq BigWig tracks for CD4+, CD8+, and CD14+ cells. The tracks cover the TNFRSF1A region on human chromosome 12.

The workflow is:

**GitHub BigWig → WASHU Remote Tracks → Interactive epigenome browser**

No downstream analysis is required. WASHU reads each BigWig directly from GitHub.

## Important: choose the correct genome

These files use the **human hg19 / GRCh37** genome assembly.

When you open the browser, select:

```text
Human / hg19
```

Using hg38 or another assembly will place the tracks at the wrong coordinates or prevent them from loading correctly.

## Open the browser

1. Go to the [WASHU Epigenome Browser](http://epigenomegateway.wustl.edu).
2. Choose **GO TO THE BROWSER**.
3. Select the **Human / hg19** genome.
4. Open **Tracks → Remote Tracks**.
5. Paste the three BigWig URLs below, one per line.
6. Add or load the remote tracks.

### Remote track URLs

### CD4
```text
https://github.com/abrown44/genomics-plotting-workshop/raw/refs/heads/main/1_plot_TNFRSF1A/ATAC_HV_CD4_TNFRSF1A_hg19_chr12_5438500-7452500.bw
```

### CD8
```text
https://github.com/abrown44/genomics-plotting-workshop/raw/refs/heads/main/1_plot_TNFRSF1A/ATAC_HV_CD8_TNFRSF1A_hg19_chr12_5438500-7452500.bw
```

### CD14
```text
https://github.com/abrown44/genomics-plotting-workshop/raw/refs/heads/main/1_plot_TNFRSF1A/ATAC_HV_CD14_TNFRSF1A_hg19_chr12_5438500-7452500.bw
```

## View the TNFRSF1A region

The tracks cover this broad region:

```text
chr12:5438500-7452500
```

For a closer view around the TNFRSF1A locus, enter:

```text
chr12:6436000-6452000
```

The browser should show the CD4+, CD8+, and CD14+ accessibility tracks aligned to the same hg19 genomic coordinates.

## Data source

The ATAC-seq BigWig was derived from [Zenodo record 15792065](https://zenodo.org/records/15792065).

## Track scope

These are visualization tracks only. The files are restricted to the TNFRSF1A locus window to make remote loading practical; they are not whole-genome BigWigs and should not be interpreted as genome-wide data.
