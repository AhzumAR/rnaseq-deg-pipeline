# Dataset Selection

## Recommended Dataset

**GSE152418**: Systems biological assessment of immunity to severe and mild COVID-19 infections

- Organism: Homo sapiens
- Assay: bulk RNA-seq
- Tissue/cell type: peripheral blood mononuclear cells (PBMCs)
- Platform: Illumina NovaSeq 6000
- Main comparison for this project: acute COVID-19 vs healthy control
- Sample size: 16 acute COVID-19 samples and 17 healthy controls, with 1 additional convalescent sample retained for documentation but excluded from the primary two-group contrast
- Count data: raw count matrix available from GEO supplementary files

## Why This Is the Best Starting Choice

This is a better first portfolio RNA-seq project than many tumor-vs-normal datasets because the experimental design is compact, the sample size is reasonably balanced, and the expected biology is interpretable. A DESeq2 result should connect naturally to immune pathways such as interferon signaling, cytokine activity, antigen presentation, and inflammatory response.

The dataset also has a peer-reviewed paper, which gives the final report something important to compare against: whether the analysis recovers the authors' broad biological conclusions.

## Primary Biological Question

Which genes and immune pathways distinguish PBMC transcriptomes from acute COVID-19 subjects versus healthy controls?

## Initial Analysis Design

The first-pass DESeq2 model will use:

```r
design = ~ condition
```

where `condition` is encoded as:

- `healthy`
- `covid19`

The convalescent sample will be excluded from the primary contrast because it is biologically distinct from acute infection and only has one replicate.

During metadata inspection, we will check whether additional covariates such as cohort, severity, draw, age, or sex are available and sufficiently balanced. If a clear, non-confounded batch or cohort variable exists, the model may be updated to:

```r
design = ~ batch + condition
```

That decision will be documented in the QC and DE notebooks.

## Method Comparison Recommendation

Use both edgeR and limma-voom in Phase 7.

- edgeR gives a second negative-binomial count model, conceptually close to DESeq2 but with different normalization and dispersion estimation choices.
- limma-voom gives a different modeling framework: log-counts with precision weights and linear modeling.

Using both makes the project stronger for admissions because it shows methodological awareness without changing the main story. DESeq2 remains the primary result; edgeR and limma-voom are validation/comparison analyses.
