# RNA-seq Differential Expression Pipeline

Portfolio-ready, reproducible RNA-seq analysis project using public GEO data, DESeq2 differential expression, visualization, pathway enrichment, and method comparison.

## Biological Question

How does PBMC gene expression differ between people with COVID-19 and healthy controls, and which immune pathways are implicated by the differentially expressed genes?

## Selected Dataset

Primary dataset: **GSE152418**, "Systems biological assessment of immunity to severe and mild COVID-19 infections".

Why this dataset is a good fit:

- Human bulk RNA-seq from peripheral blood mononuclear cells (PBMCs)
- Clear primary comparison: 16 acute COVID-19 samples vs 17 healthy controls
- One additional convalescent sample is retained in metadata but excluded from the primary two-group contrast
- Raw count matrix available as a GEO supplementary file
- Strong biological signal expected in immune, interferon, cytokine, antigen presentation, and inflammatory pathways
- Associated publication available for comparison and interpretation

Key sources:

- GEO accession: <https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE152418>
- Publication: <https://pubmed.ncbi.nlm.nih.gov/32788292/>

## Planned Analysis

1. Acquire GEO metadata and raw gene counts.
2. Inspect sample metadata, library sizes, and gene-level count summaries.
3. Filter low-count genes and construct a DESeq2 dataset.
4. Run QC using variance-stabilized counts, PCA, sample distance heatmaps, and library-size diagnostics.
5. Run differential expression with DESeq2 and shrunken log2 fold changes.
6. Visualize results with volcano plots, MA plots, top-gene heatmaps, and gene-level count plots.
7. Run GO, KEGG, and optional GSEA enrichment with clusterProfiler.
8. Compare DESeq2 results with edgeR and limma-voom.
9. Knit a final R Markdown report and summarize biological findings.

## Reproducibility

This project is designed to run on macOS, Windows, and Linux.

Requirements:

- R 4.3 or newer
- Pandoc, or RStudio with its bundled Pandoc
- Internet access for GEO and package installation

Setup:

```r
source("scripts/install_packages.R")
```

After packages are installed, restore the locked environment with:

```r
renv::restore()
```

The analysis uses `here::here()` for portable paths. Downloaded raw data, generated figures, generated result tables, and rendered reports are ignored by git so the repository stays lightweight.

## Repository Structure

```text
.
├── R/                    # Shared helper functions
├── data/
│   ├── raw/              # Downloaded GEO files, not committed
│   └── processed/        # Cleaned analysis inputs, not committed
├── figures/              # Generated figures, not committed by default
├── notebooks/            # Phase-specific R Markdown notebooks
├── references/           # Dataset notes and project planning
├── reports/              # Rendered final reports, not committed by default
├── results/              # Generated CSV/TSV result tables, not committed by default
└── scripts/              # Setup and reproducibility scripts
```

## Phase Deliverables

- `notebooks/01_data_loading.Rmd`: data acquisition and exploratory inspection
- `notebooks/02_qc.Rmd`: QC and preprocessing
- `notebooks/03_de_analysis.Rmd`: DESeq2 differential expression
- `notebooks/04_visualization.Rmd`: publication-style figures
- `notebooks/05_enrichment.Rmd`: GO/KEGG/GSEA enrichment
- `notebooks/06_method_comparison.Rmd`: edgeR and limma-voom comparison
- `notebooks/final_report.Rmd`: polished end-to-end report

## Resume Framing

**RNA-seq Differential Expression Pipeline** - Built a reproducible end-to-end RNA-seq analysis pipeline in R for GEO dataset GSE152418, including QC, normalization, differential expression with DESeq2, cross-validation with edgeR and limma-voom, and GO/KEGG pathway enrichment via clusterProfiler. Packaged the analysis as a knitted R Markdown report with `renv` for reproducibility.
