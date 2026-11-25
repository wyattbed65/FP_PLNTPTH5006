#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-salmon-index-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/salmon:2.12.0--380dc7a003260909

#Variables

transcripts=$1
index=$2

#Make Directory If Non-Existent

mkdir -p "$2"

#Code

echo Start Salmon Index

apptainer exec $CONTAINER salmon index \
    --transcripts "$transcripts" \
    --index "$index" \
    --threads 8 

echo End Salmon Index

