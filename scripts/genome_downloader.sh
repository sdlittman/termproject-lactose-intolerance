#!/usr/bin/env bash
echo "confirm that termproject env is loaded and running"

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
