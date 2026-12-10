#!/bin/bash
#SBATCH --job-name=genome_download
#SBATCH --account=bioe610
#SBATCH --partition=compute
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --output=logs/genome_download_%j.out
#SBATCH --error=logs/genome_download_%j.err

set -eo pipefail

#create conda env
module load miniconda3/20240410
conda env create -f ../environment.yml

#activate conda env
conda activate termproject

#move to project root
cd "$SLURM_SUBMIT_DIR"

#run downloader
bash scripts/genome_downloader.sh
