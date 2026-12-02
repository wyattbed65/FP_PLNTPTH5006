#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=30
#SBATCH --mem=64G
#SBATCH --output=slurm-staralign2-%j.out
#SBATCH --mail-type=FAIL
set -euo pipefail


#CONTAINER

CONTAINER=oras://community.wave.seqera.io/library/star:2.7.11b--d61915af03bd3432

#Output Directory

mkdir -p results/Star/Star2



#Code

echo Start Star Align

apptainer exec $CONTAINER STAR \
--genomeDir genome_index \
--runThreadN 8 \
--readFilesIn reads/SRR17703599_1.fastq reads/SRR17703599_2.fastq \
--readFilesCommand zcat \
--outSAMtype BAM Unsorted \
--quantMode TranscriptomeSAM \
--outFileNamePrefix results/Star/Star2/ \
 

#genomeDir: Genome Index directory
#runThreadN: Run 8 cores
#readFilesIn: Path to Sample 1 Forward and Reverse Reads
#outFileNamePrefix: Where you want the files to go
#outSAMtype: Creates a BAM file, and the alignments are unsorted
#quantMode TranscriptomeSAM: Aligns transcriptome coordinates on reference genome
#readFilesCommand zcat: Decompresses the Files 

echo End Star Alignment