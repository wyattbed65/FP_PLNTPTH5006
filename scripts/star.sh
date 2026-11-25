#!/bin/bash
#SBATCH --account=PAS2880
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --output=slurm-star-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#Note: These batch jobs were completed using Project PAS2880 instead of PAS3493

#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/star:2.7.11b--d61915af03bd3432

#Genome Index

mkdir -p genome_index

#Code

echo Start Star Genome Index

apptainer exec $CONTAINER STAR \
    --runThreadN 8 \
    --runMode genomeGenerate \
    --genomeDir genome_index \
    --genomeFastaFiles ReferenceGenome/GCF_036512215.1_SLM_r2.1_genomic.fna \
    --sjdbGTFfile ReferenceGenome/genomic.gtf

# --runThreadN 8 means that this will use 8 cpus as requested in the batch job
# --runMode genomeGenerate is the program used by STAR to generate reference genome
# --genomeDir genome_index Lists which directory I want the genome-index to go into
# -- genomeFastaFiles: Lists my Fasta file
# -- sjdbGTFfile: Lists my GTF file

echo End Star Genome Index