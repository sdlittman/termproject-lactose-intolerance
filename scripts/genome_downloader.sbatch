#!/bin/bash
#SBATCH --job-name=genome_download
#SBATCH --account=[[PIRG_HERE]]
#SBATCH --partition=compute
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=02:00:00
#SBATCH --output=logs/genome_download_%j.out
#SBATCH --error=logs/genome_download_%j.err

set -eo pipefail

#make sure to run this script from the project directory
#create conda env
module load miniconda3/20240410

ENV_NAME="termproject"
if conda env list | grep -qE "^${ENV_NAME}"; then
	conda env update -n "$ENV_NAME" -f environment.yml --prune #environment exists, update only
else
	conda env create -f environment.yml #if environment doesn't exist, create from yml
fi

#activate conda env
conda activate "$ENV_NAME"

#move to project root
cd "$SLURM_SUBMIT_DIR"

#run downloader
bash scripts/genome_downloader.sh
