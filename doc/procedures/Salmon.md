# Steps To Create Salmon Count Tables

## There are two steps that need to be completed for Salmon. One is the index step and one is the quantification step. 

### Steps For Salmon Index

#### Note: Before Beginning Salmon Index, A Transcript FASTA File Must Be Downloaded From the Same Reference Webiste That Was Used in The Star Alignment Steps. This Will Be Done Using Mac Terminal and Mac Commands

```bash
#Downloading Transcript Data into OSC
scp ~/Desktop/PLNTPTH5006/tomato_transcripts.zip wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/ReferenceGenome
```

```bash
#Separating the FASTA File From the Zip File
unzip -l ReferenceGenome/tomato_transcripts.zip
```

```bash
#output
Archive:  ReferenceGenome/tomato_transcripts.zip
  Length      Date    Time    Name
---------  ---------- -----   ----
     1593  11-25-2026 14:34   README.md
      364  11-25-2026 14:34   ncbi_dataset/data/data_summary.tsv
     4071  11-25-2026 14:34   ncbi_dataset/data/assembly_data_report.jsonl
130198436  11-25-2026 14:34   ncbi_dataset/data/GCF_036512215.1/rna.fna
      515  11-25-2026 14:34   ncbi_dataset/data/dataset_catalog.json
      297  11-25-2026 14:34   md5sum.txt
---------                     -------
130205276                     6 files
```

```bash
#Isolating Desired FASTA File (.fna)
unzip -j ReferenceGenome/tomato_transcripts.zip "ncbi_dataset/data/GCF_036512215.1/rna.fna" -d ReferenceGenome/
```

```bash
#Creating Salmon Index
sbatch scripts/salmon_index.sh ReferenceGenome/rna.fna results/Salmon/Index
```

### Steps For Salmon Quantification

#### Note: Salmon Quant Will Not Take a Paired End Dataset. The Data Downloaded Is Paired End Data, So It Must Be Split Into Forward and Reverse Reads Before Salmon Quant. 

