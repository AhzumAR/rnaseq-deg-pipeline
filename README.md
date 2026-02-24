# RNA-seq Differential Expression Pipeline

Reproducible bulk RNA-seq differential expression analysis using public GEO data, DESeq2, pathway enrichment, and method comparison.

## Biological Question

How does peripheral blood mononuclear cell (PBMC) gene expression differ between acute COVID-19 samples and healthy controls, and which immune pathways are implicated by the differentially expressed genes?

## Dataset

Primary dataset: **GSE152418**, "Systems biological assessment of immunity to severe and mild COVID-19 infections".

- Organism: human
- Assay: bulk RNA-seq
- Cell type: PBMC
- Primary comparison: 16 acute COVID-19 samples vs 17 healthy controls
- Additional sample: 1 convalescent sample retained in metadata but excluded from the primary contrast
- Count data: GEO supplementary raw count matrix

Sources:

- GEO accession: <https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE152418>
- Publication: <https://pubmed.ncbi.nlm.nih.gov/32788292/>

## Results Snapshot

The pipeline filters low-count genes, runs DESeq2 with shrunken log2 fold
changes, annotates genes, performs GO/KEGG enrichment, and compares the primary
result against edgeR and limma-voom.

| Output | Result |
|:---|---:|
| Genes tested after filtering | 36,885 |
| DESeq2 genes at FDR < 0.05 | 9,880 |
| DESeq2 genes at FDR < 0.05 and `abs(log2FC) >= 1` | 4,216 |
| Up-regulated in acute COVID-19 at FDR < 0.05 | 6,794 |
| Down-regulated in acute COVID-19 at FDR < 0.05 | 3,086 |
| Shared DE genes across DESeq2, edgeR, and limma-voom | 3,837 |

The strongest biological signal is immune and host-response activation in acute
COVID-19 PBMCs, including humoral immune response, B-cell mediated immunity,
antimicrobial response, cytokine/immune regulation, and related KEGG immune
pathways.

## Selected Outputs

The README includes representative outputs for quick review. The full
reproducible analysis is in `notebooks/final_report.Rmd`, which renders to
`reports/final_report.html`.

| QC and differential expression | Enrichment and validation |
|:---:|:---:|
| ![PCA of VST counts](figures/phase3_pca_condition.png) | ![DESeq2 volcano plot](figures/phase5_volcano_deseq2.png) |
| PCA separates most acute COVID-19 and healthy control samples after variance-stabilizing transformation. | DESeq2 identifies broad expression shifts, with top genes labeled on the volcano plot. |
| ![GO enrichment dotplot](figures/phase6_go_up_dotplot.png) | ![Method overlap Venn diagram](figures/phase7_method_overlap_venn.png) |
| GO enrichment summarizes the immune pathways represented among up-regulated genes. | The primary signal is robust across DESeq2, edgeR, and limma-voom. |

## Reproducibility

This project is designed to run on macOS, Windows, and Linux.

Recommended requirements:

- R 4.6.0 for exact `renv.lock` restoration
- RStudio or command-line R with Pandoc
- Windows users: install Rtools if package compilation is required
- Internet access for GEO and Bioconductor downloads

Setup from a fresh clone:

```r
install.packages("renv")
renv::restore()
```

If packages need to be installed from scratch:

```r
source("scripts/install_packages.R")
```

Render notebooks in order:

```r
rmarkdown::render("notebooks/01_data_loading.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/02_qc.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/03_de_analysis.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/04_visualization.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/05_enrichment.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/06_method_comparison.Rmd", output_dir = "reports")
rmarkdown::render("notebooks/final_report.Rmd", output_dir = "reports")
```

The analysis uses `here::here()` for portable paths. Raw GEO downloads, processed R objects, result tables, and rendered HTML reports are generated locally and excluded from git. Portfolio PNG figures are committed so the README renders correctly on GitHub.

## Repository Structure

```text
.
├── data/
│   ├── raw/              # Downloaded GEO files, not committed
│   └── processed/        # Generated R objects and cleaned inputs, not committed
├── figures/              # Portfolio figures committed for README/report browsing
├── notebooks/            # Phase-specific and final R Markdown reports
├── references/           # Dataset notes and planning
├── reports/              # Rendered HTML reports, not committed
├── results/              # Generated CSV result tables, not committed
└── scripts/              # Setup scripts
```

## Notebook Pipeline

- `notebooks/01_data_loading.Rmd`: GEO metadata/count acquisition and exploration
- `notebooks/02_qc.Rmd`: low-count filtering, DESeq2 object construction, VST, PCA, distances, library QC
- `notebooks/03_de_analysis.Rmd`: DESeq2 model fitting, shrunken log2 fold changes, annotated result tables
- `notebooks/04_visualization.Rmd`: volcano plot, MA plot, heatmap, selected gene plots
- `notebooks/05_enrichment.Rmd`: GO, KEGG, and GSEA-style enrichment analysis
- `notebooks/06_method_comparison.Rmd`: edgeR and limma-voom comparison
- `notebooks/final_report.Rmd`: polished end-to-end summary report

## Limitations

This is a bulk PBMC analysis, so expression differences may reflect both transcriptional regulation and changes in immune-cell composition. The design uses `~ condition` because available covariates are limited and some disease-related variables are biologically tied to COVID-19 status. A deeper follow-up would include cell-type deconvolution, external validation, and comparison to the original publication's full reported gene sets.

## Resume Framing

**RNA-seq Differential Expression Pipeline** - Built a reproducible end-to-end RNA-seq analysis pipeline in R for GEO dataset GSE152418, including QC, normalization, differential expression with DESeq2, cross-validation with edgeR and limma-voom, and GO/KEGG pathway enrichment via clusterProfiler. Identified 4,216 high-confidence differentially expressed genes and immune pathway enrichment consistent with acute COVID-19 PBMC immune activation. Packaged the analysis as R Markdown notebooks with `renv` for reproducibility.
