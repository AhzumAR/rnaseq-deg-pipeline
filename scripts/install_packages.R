options(repos = c(CRAN = "https://cloud.r-project.org"))

if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}

if (!file.exists("renv/activate.R")) {
  renv::init(bare = TRUE, restart = FALSE)
} else {
  renv::activate()
}

renv::settings$snapshot.type("all")

if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}

cran_packages <- c(
  "ashr",
  "dplyr",
  "forcats",
  "ggplot2",
  "ggrepel",
  "glue",
  "here",
  "janitor",
  "knitr",
  "patchwork",
  "pheatmap",
  "readr",
  "rmarkdown",
  "stringr",
  "tibble",
  "tidyr",
  "UpSetR",
  "VennDiagram"
)

bioc_packages <- c(
  "AnnotationDbi",
  "apeglm",
  "BiocParallel",
  "clusterProfiler",
  "DESeq2",
  "edgeR",
  "EnhancedVolcano",
  "enrichplot",
  "GEOquery",
  "limma",
  "org.Hs.eg.db"
)

install_cran_if_missing <- function(packages) {
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing) > 0) {
    install.packages(missing)
  }
}

install_bioc_if_missing <- function(packages) {
  missing <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing) > 0) {
    BiocManager::install(missing, ask = FALSE, update = FALSE)
  }
}

install_cran_if_missing(cran_packages)
install_bioc_if_missing(bioc_packages)

renv::snapshot(type = "all", prompt = FALSE)
