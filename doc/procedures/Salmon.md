# **Steps To Create Salmon Quantification Tables**

## There are two steps that need to be completed for Salmon. One is the index step and one is the quantification step. The index step creates an index of transcripts present in *Solanum lycopersicum*, and the quantification steps reads the samples and estimates how many reads align to each transcript. 

### Steps For Salmon Index

#### Note: Before Beginning Salmon Index, A Transcript FASTA File Must Be Downloaded From the Reference Website Listed in the Proposal Markdown File. [Reference](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_036512215.1/) It is important to download the TRanscript FASTA file, Do Not Download The Genomic FASTA file. 
#### This Will Be Done Using Mac Terminal and Mac Commands. The Path (Up to /FP) Will Be Customized For the User. DO NOT USE /fs/ess/PAS3493/people/wyattbed65/ for replication.

```bash
#Make Directory in OSC
mkdir doc/ReferenceGenome
#Downloading Transcript Data into OSC (Run This in Mac Terminal)
scp ~/Desktop/PLNTPTH5006/tomato_transcripts.zip wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/doc/ReferenceGenome
```
```bash
#Separating the FASTA File From the Zip File (Return to OSC)
unzip -l doc/ReferenceGenome/tomato_transcripts.zip
```
```bash
#output
Archive:  doc/ReferenceGenome/tomato_transcripts.zip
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
#Isolating Desired FASTA File (.fna). This Is Important, As Salmon Can Only Run On the FASTA File, The Other Documents Contain Information Not Useful For Salmon. 
unzip -j doc/ReferenceGenome/tomato_transcripts.zip "ncbi_dataset/data/GCF_036512215.1/rna.fna" -d doc/ReferenceGenome/
```
```bash
#Creating Salmon Index
sbatch scripts/salmon_index.sh doc/ReferenceGenome/rna.fna results/Salmon/Index
```


### Steps For Salmon Quantification

#### Note: We use The Files Generated From TrimGalore For This Step


```bash
sbatch scripts/salmon_quant.sh 
```

