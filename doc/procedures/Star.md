# **STAR Procedure** 

## This procedure involves using a reference genome and aligning reads to the reference genome. There are two steps to this procedure. One is to create the genome index, which pre-processes the reference genome. The next step is mapping the reads to the genome. To guide my workflow on this step, I used this website [STAR] (https://hbctraining.github.io/Intro-to-rnaseq-hpc-O2/lessons/03_alignment.html)


### Steps to Create Genome Index

#### Note: The reference genome comes from NCBI. It is a FASTA and a GTF file from *Solanum lycopersicum*. These commands were done using the terminal application on the Mac computer and through using Mac commands. Make sure Genomic Sequences data is downloaded, not only genomic coding sequences.

```bash
#Downloading Reference Genome to Computer
#FASTA
scp ~/Desktop/PLNTPTH5006/tomato_reference_fasta.zip wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/ReferenceGenome
#GTF
scp ~/Desktop/PLNTPTH5006/tomato_reference_gtf.zip wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/ReferenceGenome
```

#### Note: The Star Command Will Not Take Downloaded Files, as they contain files that are not FASTA and GTF Files. These Specific Files Need to Be Seperated. The GTF Annotations Come From RefSeq, So RefSeq FASTA Files Also Need to be Utilized.

```bash
#Seperating RefSeq FASTA Files
unzip -l ReferenceGenome/tomato_reference_fasta.zip
#This is listing the files listed in the reference genome downloaded from NCBI
```

```bash
#output
Length      Date    Time    Name
---------  ---------- -----   ----
     1593  11-25-2026 10:37   README.md
      518  11-25-2026 10:37   ncbi_dataset/data/data_summary.tsv
     6880  11-25-2026 10:37   ncbi_dataset/data/assembly_data_report.jsonl
843184007  11-25-2026 10:37   ncbi_dataset/data/GCA_036512215.2/GCA_036512215.2_SLM_r2.1_genomic.fna
843793077  11-25-2026 10:37   ncbi_dataset/data/GCF_036512215.1/GCF_036512215.1_SLM_r2.1_genomic.fna
      780  11-25-2026 10:38   ncbi_dataset/data/dataset_catalog.json
      431  11-25-2026 10:38   md5sum.txt
---------                     -------
1686987286                     7 files
```
#### Note: We want to use RefSeq, which are annotated files that contain GCF. We want to isolate ncbi_dataset/data/GCF_036512215.1/GCF_036512215.1_SLM_r2.1_genomic.fna

```bash
#Isolating desired FASTA File
unzip -j ReferenceGenome/tomato_reference_fasta.zip "ncbi_dataset/data/GCF_036512215.1/GCF_036512215.1_SLM_r2.1_genomic.fna" -d ReferenceGenome/
#-j This extracts the data and removes the previous folder ncbi_dataset/data so the data is directly in the intended folder
#-d Places the data in the intended folder, not the current working directory.
```

```bash
#Repeating Steps on GTF Files
unzip -l ReferenceGenome/tomato_reference_gtf.zip
```

```bash
#output
Length      Date    Time    Name
---------  ---------- -----   ----
     1593  11-25-2026 10:38   README.md
      518  11-25-2026 10:38   ncbi_dataset/data/data_summary.tsv
     6880  11-25-2026 10:38   ncbi_dataset/data/assembly_data_report.jsonl
303410264  11-25-2026 10:38   ncbi_dataset/data/GCF_036512215.1/genomic.gtf
      502  11-25-2026 10:38   ncbi_dataset/data/dataset_catalog.json
      301  11-25-2026 10:38   md5sum.txt
---------                     -------
303420058                     6 files
```

```bash
#Extracting GTF File
unzip -j ReferenceGenome/tomato_reference_gtf.zip "ncbi_dataset/data/GCF_036512215.1/genomic.gtf" -d ReferenceGenome/
```

```bash
#Create Genome Index
sbatch scripts/star.sh
```

### Steps to Align Reads

#### Note: Files Must Be Uncompressed for Star Alignment to Work

```bash
#Decompressing Samples
gunzip data/sample_1.fastq.gz
gunzip data/sample_2.fastq.gz
```

#### Note: To map transcriptome coordinates, I will use star align. However, these files need to be split into forward and reverse reads. To accomplish this, these next steps need to be taken. Make sure to have backup data that will not be modified. Transcriptome alignments need to be made for Salmon Quantification Steps.

```bash
# Need to Load a Toolkit in Order to Split SRA Files Into Forward and Reverse Reads
module spider sratoolkit
module load sratoolkit/3.0.2
```

```bash
#This Tool Allows Direct Extraction From SRA
mkdir reads
#Sample 1
fasterq-dump --split-files SRR17703590 -O reads/ -t $TMPDIR -e 4
#Sample 2
fasterq-dump --split-files SRR17703599 -O reads/ -t $TMPDIR -e 4
```

```bash
#Create Star Alignment for Sample 1
sbatch scripts/staralign.sh
```

```bash
#Create Star Alignment for Sample 2
sbatch scripts/staralign2.sh
```