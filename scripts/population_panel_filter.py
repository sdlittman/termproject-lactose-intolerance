#!/usr/bin/env python3

import pandas as pd
from pathlib import Path

#set appropriate root. Should resolve to termproject
PROJECT_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_ROOT / "data"
POPULATIONS_DIR = DATA_DIR / "populations"

panel = pd.read_csv(POPULATIONS_DIR/"samples.panel", sep="\t")

sample_ids = (POPULATIONS_DIR / "vcf_samples.txt").read_text().splitlines()

#ensuring only individuals present in sample_ids from variant file are present in the samples.panel file
matched = panel[panel["sample"].isin(sample_ids)]

print("Filtered sample counts with GBR and CHB ethnicity:")
#counting remaining GBR and CHB samples
for population in ["GBR", "CHB"]:
    count = len(matched[matched["pop"] == population])
    print(population, count)

matched.to_csv(
    POPULATIONS_DIR / "matched_samples.panel",
    sep="\t",
    index=False
)

print("Saved updated panel in data/populations/")
