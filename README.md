# Lactose intolerance analysis between Han Chinese and Great Britain populations

Data originally collected by 1000 genomes project.
- Dataset used: 20190312_biallelic_SNV_and_INDEL
- Reference genome used for alignment: GRCh38

## Data overview:
This data was analyzed for term project of BioE Comp Tools Fa2026. This repository contains the scripts needed to download and perform analysis of 80 individuals of Han Chinese and Great British ancestry, specifically examining the presence of lactase persistance variant rs4988235.

genome_downloader.sh downloads all necessary variant, reference, and population files from the 1000 genomes project database.

## Repository structure

```
Homework2/
├── README.md                          <- you are here
├── environment.yml                    <- conda environment (exact versions), named 'termproject'
├── data/                              <- created by genome_downloader.sh, not present in repository
│   ├── populations/                   <- contains metadata about samples
│   ├── reference/                     <- contains nucleotide sequence of chr2 reference genome from GRCh38
│   └── variants/                      <- contains genetic variation of samples relative to reference genome
├── scripts/
│   ├── filter_and_select_samples.py   <- filters and selects individuals from target populations
│   ├── genome_downloader.sbatch       <- SLURM batch script for submitting genome_downloader.sh job to talapas
│   ├── genome_downloader.sh           <- downloads and prepares genomic data for analysis
│   ├── regions.sh                     <- defines genomic region/s of interest as variables
│   ├── term_project.qmd               <- Quarto document containing analysis and interpretation of data
│   └── term_project.html              <- sample rendered HTML report
└── results/
    ├── CHB_genotypes.tsv              <- individual genotypes for the Han Chinese population
    ├── GBR_genotypes.tsv              <- individual genotypes for the British population
    ├── computed_genotype_freq_all_pop.csv <- genotype counts and frequencies for both populations, from qmd analysis
    └── genotype_frequencies.png       <- bar chart comparing genotype frequencies between populations, from qmd analysis

    Recreate the exact environment with:

    ```bash
    conda env create -f environment.yml
    conda activate homework```

    This should be done automatically within slurm job, but will need to be done manually if running locally

    ## Reproducing the results
    ```bash
    ## Locally:

    ### After cloning repo and activating environment, run the following from the main directory:
    scripts/genome_downloader.sh
    quarto render scripts/term_project.qmd

    ## On talapas or other HPC (environment doesn't have to have been created yet for this step):
    #first, make sure your correct PIRG is added. Then run:
    
    sbatch genome_downloader.sbatch
    #after batch job finishes running, you can
    quarto render scripts/term_project.qmd
    ```


    
