# Lactose intolerance analysis between Han Chinese and Great Britian populations

Data originally collected by 1000 genomes project.
- Dataset used: 20190312_biallelic_SNV_and_INDEL
- Reference genome used for alignment: GRCh38

This data was analyzed for term project of BioE Comp Tools Fa2026. This repository contains the script needed to do basic dataset exploration and more in-depth analysis on variance of four selected genes (280, 212, 174, and 483), which have the highest variance in the dataset.

## Data overview:
For original dataset collection as noted in Doe et al., researchers raised 80 threespine stickleback (*Gasterosteus aculeatus*) from two host genotypes under two microbiota treatments (conventional vs. mono-associated; n = 20 per group) and profiled gut gene expression with RNA-seq.

## Data availability
| Data | Repository | Accession |
|------|------------|-----------|
| Raw sequencing reads (FASTQ) | [NCBI SRA](https://www.ncbi.nlm.nih.gov/sra) | BioProject [PRJNA000000](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA000000) |
| Processed gene counts | [NCBI GEO](https://www.ncbi.nlm.nih.gov/geo/) | Series [GSE000000](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE000000) |
| Sample metadata | NCBI BioSample | SAMN00000001–SAMN00000080 |
| Reference genome | [NCBI Assembly](https://www.ncbi.nlm.nih.gov/assembly) | [GCF_016920845.1](https://www.ncbi.nlm.nih.gov/assembly/GCF_016920845.1/) (GAculeatus_UGA_version5) |

Raw reads can be downloaded from the SRA BioProject above. Stickle_RNAseq.tsv was processed for this dataset, see in data/

## Repository structure

```
Homework2/
├── README.md              <- you are here
├── environment.yml        <- conda environment (exact versions)
├── data/
│   └── Stickle_RNAseq.tsv    <- 80 fish x 600 genes, raw counts
├── scripts/
│   └── analyze_stickleback.R   <- script to generate figures in results
└── results/
    └── figures/           <- output figures from analyze_stickleback.R

    ## Requirements

    - R >= 4.3 with `tidyverse`

    Recreate the exact environment with:

    ```bash
    conda env create -f environment.yml
    conda activate homework```


    ## Reproducing the results
    ```bash
    # 1. After cloning repo, run the following:
    Rscript analyze_stickleback.R
    ```
    
