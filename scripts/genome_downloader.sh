#!/usr/bin/env bash

#stop script from continuing after failed command
set -euo pipefail
#ensure directory is set to the location of this script can run no matter where it is run from
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

#make sure that destination directories exist as well
mkdir -p ../data/{reference,variants,populations}

echo "Ensure termproject environment is loaded before running (unless from slurm job)"
echo "-----------------------------------------------------"
echo "Downloading GRCh38 reference genome"
#first downloading the GRCh38 ref genome
curl -L https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/chr2.fa.gz -o ../data/reference/chr2.fa.gz
gunzip ../data/reference/chr2.fa.gz
mv ../data/reference/chr2.fa ../data/reference/reference.fa
echo "Download complete"
echo "creating reference FASTA index"
samtools faidx ../data/reference/reference.fa 
echo "Reference FASTA index created"

echo "-----------------------------------------------------"
echo "Downloading variant files for chromosome 2"
VAR_URL_BASE="https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/data_collections/1000_genomes_project/release/20190312_biallelic_SNV_and_INDEL/"
VAR_FILE="ALL.chr2.shapeit2_integrated_snvindels_v2a_27022019.GRCh38.phased.vcf.gz"

curl -L "$VAR_URL_BASE$VAR_FILE" -o ../data/variants/chromosome2.vcf.gz
#download index as well
curl -L "$VAR_URL_BASE$VAR_FILE.tbi" -o ../data/variants/chromosome2.vcf.gz.tbi

echo "-----------------------------------------------------"
echo "Downloading population files for all individuals in the study"

curl -L https://ftp.1000genomes.ebi.ac.uk/vol1/ftp/release/20130502/integrated_call_samples_v3.20130502.ALL.panel \
-o ../data/populations/samples.panel

echo "-----------------------------------------------------"
echo "Saving list of individuals in the variant cell file (VCF)"
bcftools query -l ../data/variants/chromosome2.vcf.gz > ../data/populations/vcf_samples.txt

echo "-----------------------------------------------------"
echo "Renaming chromosomes to ensure compatability between reference and variants"
echo "This will likely take a while. Grab a coffee"
printf '2\tchr2\n' > ../data/variants/chr_mapping.txt

#rename chromosome to chr2, use additional threads if running on talapas
bcftools annotate --rename-chrs ../data/variants/chr_mapping.txt -Oz \
--threads "$(( ${SLURM_CPUS_PER_TASK:-1} - 1))" \
-o ../data/variants/chromosome2_renamed.vcf.gz ../data/variants/chromosome2.vcf.gz
#create index file for renamed chromosome 2 file
bcftools index -t ../data/variants/chromosome2_renamed.vcf.gz

echo "-----------------------------------------------------"
echo "Matching individuals from variant data to population data (only keeping samples present in both)"
echo "Selecting 10 individuals from GBR and CHB populations"
python3 filter_and_select_samples.py

echo "-----------------------------------------------------"
echo "retriving DNA sequence only corresponding to +/- 2500 bp around rs4988235 mutation (LCT region)"

#make sure that region variables are accessible here
source regions.sh

samtools faidx ../data/reference/reference.fa \
"$ALIGN_REGION" > ../data/reference/regulatory_reference.fa

echo "-----------------------------------------------------"
echo "Extracting variants for selected individuals from two populations within LCT region"
#extract variants for selected individuals from the two populations

#what each line does:
#-r restrict analysis to alignment region
#-S file with sample IDs
#-f retains passing records for variants
#-m2 -M2 two alleles
#-v keeps snps and indels
#"$VCF" original input VCF
#-Oz produce compressed CVF

bcftools view \
    -r "$ALIGN_REGION" \
    -S ../data/populations/all_samples.txt \
    -f PASS,. \
    -m2 -M2 \
    -v snps,indels \
    "../$VCF" \
    -Oz \
    -o ../data/variants/LCT_region.vcf.gz

#index the new limited VCF
bcftools index -t ../data/variants/LCT_region.vcf.gz

echo "-----------------------------------------------------"
echo "Extracting genotype for all individuals at RS4988235 site (Chr2:135851076)"

#for gbr samples
bcftools query \
    -r "${CHROM}:${RS_SNP_POS}-${RS_SNP_POS}" \
    -S ../data/populations/GBR_samples.txt \
    -f '[%SAMPLE\t%GT\n]' \
    ../data/variants/LCT_region.vcf.gz \
    > ../results/GBR_genotypes.tsv

bcftools query \
    -r "${CHROM}:${RS_SNP_POS}-${RS_SNP_POS}" \
    -S ../data/populations/CHB_samples.txt \
    -f '[%SAMPLE\t%GT\n]' \
    ../data/variants/LCT_region.vcf.gz \
    > ../results/CHB_genotypes.tsv
