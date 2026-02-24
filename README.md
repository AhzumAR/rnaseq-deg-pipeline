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

## Key Findings

After filtering low-count genes, 36,885 genes were tested. DESeq2 identified:

- 9,880 genes at FDR < 0.05
- 4,216 genes at FDR < 0.05 and |shrunken log2FC| >= 1
- 6,794 genes up-regulated in COVID-19 at FDR < 0.05
- 3,086 genes down-regulated in COVID-19 at FDR < 0.05

Pathway enrichment highlighted immune and host-response biology, including humoral immune response, B-cell mediated immunity, antimicrobial response, cytokine/immune regulation, and related KEGG immune pathways.

Method comparison supported the main signal:

- DESeq2 thresholded genes: 4,216
- edgeR thresholded genes: 5,997
- limma-voom thresholded genes: 5,412
- shared by all three methods: 3,837

## Key Figures

### PCA QC

![PCA of VST counts](figures/phase3_pca_condition.png)

### DESeq2 Volcano Plot

![DESeq2 volcano plot](figures/phase5_volcano_deseq2.png)

### Selected Gene Counts

![Selected gene normalized counts](figures/phase5_selected_gene_counts.png)

### GO Enrichment

![GO enrichment dotplot](figures/phase6_go_up_dotplot.png)

### Method Comparison

![Method overlap Venn diagram](figures/phase7_method_overlap_venn.png)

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
