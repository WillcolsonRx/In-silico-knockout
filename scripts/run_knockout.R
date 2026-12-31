# Run scTenifoldKnk virtual knockouts in GitHub Codespaces.
# Usage (from the repo root, inside the Codespace terminal):
#   Rscript scripts/run_knockout.R SPI1 IRF8
# (gene names are optional; default is SPI1 IRF8)
suppressPackageStartupMessages({ library(Matrix); library(scTenifoldKnk) })

genes <- readLines("data/genes.txt")
counts <- readMM("data/counts_genes_x_cells.mtx")   # genes x cells
rownames(counts) <- genes
cat("count matrix (genes x cells):", nrow(counts), "x", ncol(counts), "\n")
cat("scTenifoldKnk version:", as.character(packageVersion("scTenifoldKnk")), "\n")
cat("cores available:", parallel::detectCores(), "\n")

args <- commandArgs(trailingOnly = TRUE)
ko_genes <- if (length(args)) args else c("SPI1", "IRF8")

dir.create("results", showWarnings = FALSE)
for (gko in ko_genes) {
  cat("\n=== Virtual knockout:", gko, "===\n")
  res <- scTenifoldKnk(countMatrix = counts, gKO = gko, qc = TRUE,
                       nc_nCells = 500, nc_nNet = 10, seed = 42)
  for (nm in names(res)) {
    obj <- res[[nm]]
    if (is.data.frame(obj) || is.matrix(obj)) {
      out <- file.path("results", paste0("sctenifoldknk_", gko, "_", nm, ".csv"))
      write.csv(as.data.frame(obj), out, row.names = FALSE)
      cat("wrote", out, "\n")
    }
  }
}
cat("\nDONE. Download the files in the results/ folder.\n")
