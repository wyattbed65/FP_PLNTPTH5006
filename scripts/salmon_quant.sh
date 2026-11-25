#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-salmon-quant-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#CONTAINERS

CONTAINER=oras://community.wave.seqera.io/library/salmon:2.12.0--380dc7a003260909

#Variables

fastq=$1
index=$2
outdir=$3

#Make Directory If Not Present

mkdir -p "$3"

#Code

echo Start Salmon Quant

apptainer exec $CONTAINER salmon quant \
    --index "$index" \
    --libType A \
    --mates1  \
    --mates2  \
    --threads 8 \
    --output "$outdir"

#libTYPE A: The software will infer the sequencing library type for the data
