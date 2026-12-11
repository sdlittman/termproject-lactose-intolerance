#!/usr/bin/env python3
'''
Filters population panel and selects 10 sequences from both GBR and CHB samples
'''
import pandas as pd
from pathlib import Path
import random


#set appropriate root. Should resolve to termproject
PROJECT_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_ROOT / "data"
POPULATIONS_DIR = DATA_DIR / "populations"
SEED = 21
NUMBER_PER_POPULATION = 10
POPULATIONS = ['GBR', "CHB"]

panel = pd.read_csv(POPULATIONS_DIR/"samples.panel", sep="\t")

sample_ids = (POPULATIONS_DIR / "vcf_samples.txt").read_text().splitlines()

#ensuring only individuals present in sample_ids from variant file are present in the samples.panel file
matched = panel[panel["sample"].isin(sample_ids)]

print("Filtered sample counts with GBR and CHB populations:")
#counting remaining GBR and CHB samples
for population in ["GBR", "CHB"]:
    count = len(matched[matched["pop"] == population])
    print(population, count)

matched.to_csv(
    POPULATIONS_DIR / "matched_samples.panel",
    sep="\t",
    index=False
)
#matched = the panel that I want
rng = random.Random(SEED)

all_samples = []

#select individuals from each of the two populations
for population in POPULATIONS:
    eligible = sorted(
        matched.loc[
            matched["pop"] == population, "sample"
        ].tolist()
    )

    selected = sorted(
        rng.sample(eligible, NUMBER_PER_POPULATION)
    )

    #save list for population
    with open(
        POPULATIONS_DIR / f"{population}_samples.txt", "w"
    ) as f:
        f.write("\n".join(selected) + "\n")
    
    all_samples.extend(selected)

    print(f"Selected individuals for {population}:")
    for individual in selected:
        print(f"{individual}")

#write all samples txt as well
with open(POPULATIONS_DIR / "all_samples.txt", "w"
) as f:
    f.write("\n".join(all_samples) + "\n")
