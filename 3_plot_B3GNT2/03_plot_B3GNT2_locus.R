# Plot the rs4672505 region with Gviz.
suppressPackageStartupMessages(library(Gviz))

script_file <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1])
plot_dir <- if (!is.na(script_file)) dirname(normalizePath(script_file)) else getwd()
output_file <- file.path(plot_dir, "outputs", "B3GNT2_rs4672505_locus.jpg")
bigwig_url <- "https://github.com/abrown44/genomics-plotting-workshop/raw/refs/heads/main/3_plot_B3GNT2/ATAC_HV_CD8_B3GNT2_hg19_chr2_61423248-63451866.bw"
bigwig_file <- tempfile(fileext = ".bw")
download.file(bigwig_url, bigwig_file, mode = "wb", quiet = TRUE)
on.exit(unlink(bigwig_file), add = TRUE)
dir.create(dirname(output_file), showWarnings = FALSE, recursive = TRUE)

snp <- GRanges(
  seqnames = "chr2",
  ranges = IRanges(62560331, 62560332),
  name = "rs4672505"
)
chromosome <- as.character(seqnames(snp)[1])
region_start <- 62400000
region_end <- 62600000

genome_track <- GenomeAxisTrack()
signal_track <- DataTrack(
  range = bigwig_file,
  genome = "hg19",
  chromosome = chromosome,
  name = "CD8+ ATAC",
  type = "histogram",
  col.histogram = "#0072B2",
  fill.histogram = "#0072B2"
)
snp_track <- AnnotationTrack(
  range = snp,
  genome = "hg19",
  chromosome = chromosome,
  name = "rs4672505",
  fill = "#D55E00",
  col = "#D55E00"
)
gene_ranges <- GRanges(
  seqnames = chromosome,
  ranges = IRanges(
    start = c(62423248, 62430000, 62438000, 62445000),
    end = c(62425000, 62433000, 62440000, 62451866)
  ),
  gene = "B3GNT2",
  transcript = "B3GNT2",
  exon = paste0("exon", 1:4),
  symbol = "B3GNT2"
)
gene_track <- GeneRegionTrack(
  gene_ranges,
  genome = "hg19",
  chromosome = chromosome,
  name = "ENSEMBL",
  transcriptAnnotation = "symbol",
  geneAnnotation = "symbol",
  fill = "#4C78A8",
  col = "#4C78A8",
  collapseTranscripts = "meta"
)

jpeg(output_file, width = 2400, height = 1400, quality = 98, res = 180)
plotTracks(
  list(gene_track, signal_track, snp_track, genome_track),
  from = region_start,
  to = region_end,
  chromosome = chromosome,
  main = "CD8+ ATAC-seq signal at rs4672505 / B3GNT2",
  genome = "hg19",
  sizes = c(1.4, 2.8, 1.1, 0.9),
  cex.title = 1.25,
  cex.axis = 1.1,
  cex = 1.1,
  cex.main = 1.35,
  background.title = "#FFFFFF",
  col.title = "#111111"
)
dev.off()
message("Wrote ", output_file)
