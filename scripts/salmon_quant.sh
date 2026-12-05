#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-salmon-quant-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#CONTAINERS

CONTAINER=oras://community.wave.seqera.io/library/salmon:2.12.0--380dc7a003260909

#Listing Samples

SAMPLE=(S1 S2 S3 S4 S5 S6)

#Code

for SAMPLE in "${SAMPLE[@]}"; do

echo Start Salmon Quant

mkdir -p results/Salmon/Quant/"$SAMPLE"
apptainer exec $CONTAINER salmon quant \
    --index results/Salmon/Index \
    --libType A \
    --mates1 results/TrimGalore/"$SAMPLE"_1_val_1.fq \
    --mates2 results/TrimGalore/"$SAMPLE"_2_val_2.fq \
    --threads 8 \
    --output results/Salmon/Quant/"$SAMPLE"

#libTYPE A: The software will infer the sequencing library type for the data
#index: This is for the reference transcriptome Fasta File
#mates 1 and 2: This is R1 and R2 of Sample 1. 
#output: Where I want the results to go

echo End Salmon Quant

done