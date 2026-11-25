#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-trimgalore-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/trim-galore:2.6.0--0e9c0efe356600f7

#Variables

fastq=$1
outdir=$2

#Make directory if not present

mkdir -p "$outdir"

#Code To Run the Script

echo Start TrimGalore

apptainer exec $CONTAINER trim_galore --fastqc "$fastq" --output_dir "$outdir"

echo End TrimGalore