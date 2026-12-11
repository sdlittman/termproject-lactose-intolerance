#!/usr/bin/env bash

#creating variables that can be easily referred to
ASSEMBLY="GRCh38"
CHROM="chr2"

ALIGN_START=135848576
ALIGN_END=135853576

RS_SNP="rs4988235"
RS_SNP_POS=135851076

ALIGN_REGION="${CHROM}:${ALIGN_START}-${ALIGN_END}"

REFERENCE="data/reference/reference.fa"
VCF="data/variants/chromosome2_renamed.vcf.gz"
