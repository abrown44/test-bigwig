# Plot the original DESeq2 RNA results from the supplementary workbook.
suppressPackageStartupMessages({
  library(readxl)
  library(EnhancedVolcano)
})

script_file <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1])
project_dir <- if (!is.na(script_file)) dirname(normalizePath(script_file)) else getwd()
input_file <- file.path(project_dir, "1-s2.0-S2666979X23000721-mmc3.xlsx")
output_dir <- file.path(project_dir, "outputs")

if (!file.exists(input_file)) stop("Missing workbook: ", input_file, "\nDownload it from the original manuscript supplementary material: https://www.sciencedirect.com/science/article/pii/S2666979X23000721")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

for (cell_type in c("CD4", "CD8", "CD14")) {
  results <- as.data.frame(readxl::read_excel(input_file, sheet = cell_type, skip = 1))
  results$name <- ifelse(is.na(results$name) | results$name == "", results$EnsemblID, results$name)

  plot <- EnhancedVolcano(
    results,
    lab = results$name,
    x = "log2FoldChange",
    y = "pvalue",
    pCutoff = 0.05,
    FCcutoff = 0.5,
    title = paste(cell_type, "RNA-seq: AS versus healthy control"),
    subtitle = "Original DESeq2 results from the supplementary workbook",
    xlab = "log2 fold change (AS / healthy control)",
    legendPosition = "right",
    drawConnectors = TRUE,
    widthConnectors = 0.3,
    maxoverlaps = 15
  )

  ggsave(file.path(output_dir, paste0("02_RNA_", cell_type, "_volcano.png")),
         plot = plot, width = 10, height = 7, dpi = 180, bg = "white")
}
