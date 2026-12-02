#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-salmon-quant2-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#CONTAINERS

CONTAINER=oras://community.wave.seqera.io/library/salmon:2.12.0--380dc7a003260909

#Make Directory If Not Present

mkdir -p results/Salmon/Quant/Sample2

#Code

echo Start Salmon Quant

apptainer exec $CONTAINER salmon quant \
    --index results/Salmon/Index \
    --libType A \
    --mates1 reads/SRR17703599_1.fastq \
    --mates2 reads/SRR17703599_2.fastq \
    --threads 8 \
    --output results/Salmon/Quant/Sample2

#libTYPE A: The software will infer the sequencing library type for the data
#index: This is for the reference transcriptome Fasta File
#alignments: This is the transcriptome file generated from Star Alignment
#output: Where I want the results to go

echo End Salmon Quant