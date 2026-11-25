#!/bin/bash
#SBATCH --account=PAS2880
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --mem=64G
#SBATCH --output=slurm-staralign-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail

#Note: This batch jobs were created using PAS2880, not PAS3493

#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/star:2.7.11b--d61915af03bd3432

#Output Directory

mkdir -p results/Star



#Code

echo Start Star Align

apptainer exec $CONTAINER STAR \
--genomeDir genome_index \
--runThreadN 8 \
--readFilesIn data/sample_2.fastq \
--outFileNamePrefix results/Star/Star2/ \
--outSAMtype BAM Unsorted \
--outSAMunmapped Within \
--outSAMattributes Standard 

#genomeDir: Genome Index directory
#runThreadN: Run 8 cores
#readFilesIn: Path to FastQ Files
#outFileNamePrefix: Where you want the files to go
#outSAMtype: Creates a BAM file, and the alignments are unsorted
#outSAMunmapped: Keeps unmapped reads in the document
#outSAMattributes: Include standard BAM file tags 

echo End Star Alignment