#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --mail-type=FAIL
#SBATCH --output=slurm-salmon_quant-%j.out
set -euo pipefail

#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/multiqc:1.35--562c547b518ebe20

#Variables

star=$1
outdir=$2

#Make directory If Not Already Made

mkdir -p "$2"

#Code

echo Start MultiQC

apptainer exec $CONTAINER multiqc "$star" --outdir "$outdir"

echo End MultiQC
