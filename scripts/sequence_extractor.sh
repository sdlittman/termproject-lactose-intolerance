#!/usr/bin/env bash

set -euo pipefail
#ensure directory is set to the location of this script can run no matter where it is run from
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

#retrive and save DNA sequence corresponding to +/- 2500  bp around rs4988235 mutation
samtools faidx ../data/reference/reference.fa \
chr2:135848576-135853576 > ../data/reference/regulatory_reference.fa
