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
#SBATCH --error=longs/genome_download_%j.err

set -eo pipefail

#activate conda env
source"$(conda info --base)/etc/profile.d/conda.sh"
conda activate termproject

#move to project root
cd "$SLURM_SUBMIT_DIR"

#run downloader
bash scripts/genome_downloader.sh
