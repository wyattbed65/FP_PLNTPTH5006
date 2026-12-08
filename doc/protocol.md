# **Protocol For The Entire Experiment**

# **For All Code, The Working Directory Must Be FP**

```bash
mkdir FP
cd FP
```

# **Procedure for TrimGalore Steps**

## This procedure involves trimming both samples. After this script is run, adapters, reads of low quality, and reads that are too short will be eliminated. A FastQC report will be produced for each sample, indicating if the TrimGalore was a success.

### **Steps to Download Public Data Into OSC**

#### Note: This Step Must Be Done Using the Mac Terminal App. This Step Is Done Using Mac Computer Commands. The Names of the Files Are Also Subject to Change Based on User Preference. The Path (Up to /FP) Will Be Customized For the User. DO NOT USE /fs/ess/PAS3493/people/wyattbed65/ for replication.

```bash
#Make Directory
mkdir data
#Sample 1: All Samples Located on Mac Computer Desktop in a Folder Named PLNTPTH5006

scp ~/Desktop/PLNTPTH5006/sample_1.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 2

scp ~/Desktop/PLNTPTH5006/sample_2.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 3
scp ~/Desktop/PLNTPTH5006/sample_3.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 4
scp ~/Desktop/PLNTPTH5006/sample_4.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 5
scp ~/Desktop/PLNTPTH5006/sample_5.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 6
scp ~/Desktop/PLNTPTH5006/sample_6.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data
```

#### Note: To complete all steps,these files need to be split into forward and reverse reads. To accomplish this, these next steps need to be taken. Make sure to have backup data that will not be modified just in case, which is what was generated in the previous step. Sample 5 is too large to be downloaded from SRA, but the reads that come from Sample 5 may be generated. This means there will be no backup data for Sample 5 though.

```bash
# Need to Load a Toolkit in Order to Split SRA Files Into Forward and Reverse Reads
module spider sratoolkit
module load sratoolkit/3.0.2
```

```bash
#This Tool Allows Direct Extraction From SRA
mkdir -p data/reads/(one for each sample)
#Sample 1
fasterq-dump --split-files SRR17703590 -O data/reads/1 -t $TMPDIR -e 4
#Sample 2
fasterq-dump --split-files SRR17703591 -O data/reads/2 -t $TMPDIR -e 4
#Sample 3
fasterq-dump --split-files SRR17703592 -O data/reads/3 -t $TMPDIR -e 4
#Sample 4
fasterq-dump --split-files SRR17703599 -O data/reads/4 -t $TMPDIR -e 4
#Sample 5
fasterq-dump --split-files SRR17703596 -O data/reads/5 -t $TMPDIR -e 4
#Sample 6
fasterq-dump --split-files SRR17703600 -O data/reads/6 -t $TMPDIR -e 4
```
### **TrimGalore Steps**

#### Note: The Contents of the Next Steps will be Run Using a Script. This Script is Located in the Script Directory, Named as trimgalore.sh. Note, all forward reads are named S1 (or whatever number sample they are) followed by _1, while the reverse reads are followed by _2. 

```bash
#Perform TrimGalore on Sample 1
sbatch scripts/trimgalore.sh data/reads/1/S1_1.fastq data/reads/1/S1_2.fastq results/TrimGalore
#Perform TrimGalore on Sample 2
sbatch scripts/trimgalore.sh data/reads/2/S2_1.fastq data/reads/2/S2_2.fastq results/TrimGalore
#Perform TrimGalore on Sample 3
sbatch scripts/trimgalore.sh data/reads/3/S3_1.fastq data/reads/3/S3_2.fastq results/TrimGalore
#Perform TrimGalore on Sample 4
sbatch scripts/trimgalore.sh data/reads/4/S4_1.fastq data/reads/4/S4_2.fastq results/TrimGalore
#Perform TrimGalore on Sample 5
sbatch scripts/trimgalore.sh data/reads/5/S5_1.fastq data/reads/5/S5_2.fastq results/TrimGalore
#Exceeds Download Limit
#Perform TrimGalore on Sample 6
sbatch scripts/trimgalore.sh data/reads/6/S6_1.fastq data/reads/6/S6_2.fastq results/TrimGalore
```

# **Procedures to Generate a MultiQC report following TrimGalore**

## This procedure involves a generation of a MultiQC report following the generation of FastQC reports after trimming. The MultiQC will combine sample FastQC reports that were generated as part of the Trim Galore Steps.

### Note: These commands are written using the multiqc.sh script in the scripts directory. The salmonmutliqc.sh command creates a multiqc report for a **later step**, do not run this until after Salmon Quantification. 

```bash
#Generating a MultiQC report compiling the FastQC reports of both samples. The FastQC reports were generated during TrimGalore Steps
sbatch scripts/multiqc.sh results/TrimGalore results/MultiQC
```

# **Steps To Create Salmon Quantification Tables**

## There are two steps that need to be completed for Salmon. One is the index step and one is the quantification step. The index step creates an index of transcripts present in *Solanum lycopersicum*, and the quantification steps reads the samples and estimates how many reads align to each transcript. 

### Steps For Salmon Index

#### Note: Before Beginning Salmon Index, A Transcript FASTA File Must Be Downloaded From the Reference Website Listed in the Proposal Markdown File. [Reference](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_036512215.1/) It is important to download the TRanscript FASTA file, Do Not Download The Genomic FASTA file. 
#### This Will Be Done Using Mac Terminal and Mac Commands. The Path (Up to /FP) Will Be Customized For the User. DO NOT USE /fs/ess/PAS3493/people/wyattbed65/ for replication.

```bash
#Make Directory In OSC
mkdir -p doc/ReferenceGenome
#Downloading Transcript Data into OSC (Run This Code In Mac Terminal)
scp ~/Desktop/PLNTPTH5006/tomato_transcripts.zip wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/doc/ReferenceGenome
```
```bash
#Separating the FASTA File From the Zip File (Reutrn to OSC)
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

# **Steps to Generate a MultiQC Report using Salmon Outputs**

```bash
#Create MultiQC Using Star Alignments
sbatch scripts/salmonmultiqc.sh results/Salmon/Quant results/SalmonMultiQC
```

```bash
#After All SlurmFiles Are Generated, Move Them Into Their Own Directory
mkdir doc/slurmfiles
mv *slurm-* doc/slurmfiles
```

# **Steps to Generate Differential Expression Analysis**

## **Run In R, This Information Is Found in DESeq2.qmd, Which Will Be Used to Run R Code Blocks**

## Count Tables
```{r}
#Install Package To Make Gene Count Tables
install.packages("BiocManager")
BiocManager::install("tximport")
```

```{r}
#Use Libraries in BiocManager
library(tximport)
```
```{r}
#Creating Needed Directories (Only Run Once)
dir.create("results/DEseq2/counts")
dir.create("results/DEseq2/dds")
dir.create("results/DEseq2/downregulated")
dir.create("results/DEseq2/upregulated")
dir.create("results/DEseq2/res")
```
 ```{r}
#This is the Transcript Database Used For Salmon Quantification Tables, We Will Use These Commands To Extract Headers, Or Transcript and Gene IDs
 lines <- readLines("/doc/ReferenceGenome/rna.fna")
headers <- sub("^>", "", lines[grepl("^>", lines)])

# This Command Will Effectively Extract Transcript IDs 
tx_id <- sub(" .*", "", headers)

# This Command Will Effectively Extract Gene IDs
gene_id <- sub(".*\\(([^()]+)\\),.*", "\\1", headers)

# This Command Will Match Transcript IDs to Genes IDs (Matches Format Required for DEseq2)
tx2gene <- data.frame(
  TXNAME = tx_id,
  GENEID = gene_id,
  stringsAsFactors = FALSE
)
```

```{r}
#Subfolders Names Pointing to Each Sample
samples <- c("Sample1", "Sample2", "Sample3", "Sample4", "Sample5", "Sample6")
#Point To Each Quant Subdirectory
sample_directory <- c(
  Sample1 = "results/Salmon/Quant/S1",
  Sample2 = "results/Salmon/Quant/S2",
  Sample3 = "results/Salmon/Quant/S3",
  Sample4 = "results/Salmon/Quant/S4",
  Sample5 = "results/Salmon/Quant/S5",
  Sample6 = "results/Salmon/Quant/S6"
)
#Point to Each Salmon Quantification Table
files <- file.path(sample_directory[samples], "quant.sf")
#This Will Name the File Paths 
names(files) <- samples
#Checks to See If All PAths Exist
all(file.exists(files))
```
```{r}
#Creating Gene Count Tables (ignoreTxVersion = False Means That Genes that Have .1 and .2 Are Read Separatly)
txi <- tximport(
  files, 
  type = "salmon", 
  tx2gene = tx2gene, 
  ignoreTxVersion = FALSE
)
```
```{r}
#Renaming Gene Counts and Inlucing Only Counts In The New Table
gene_counts <- txi$counts
#Saving Count Table Into Directory
write.csv(gene_counts, file = "results/DEseq2/counts/count_table.csv", row.names = TRUE)
```

## Differential Expression Analysis

```{r}
#Installing DESeq2 Package
install.packages("BiocManager")
BiocManager::install("DESeq2")
#Installing TidyVerse
install.packages("tidyverse")
install.packages("here")
```
```{r}
#Load Libraries
library(DESeq2)
library(here)
library(tidyverse)
```

```{r}
#Establishes Differential Results Directories And a Differential Data Set Directories
res_file <- here("results/DEseq2/res/res.csv")
dds_file <- here("results/DEseq2/dds/dds.rds")
```
```{r}
#Reloading Count Tables
counts_raw <- read_csv(here("results/DEseq2/counts/count_table.csv"))
#Moving Gene IDs Into A Separate Column So They Are Not Picked Up By DEseq2 (Moves Frst Column Out of Data Cell to Become the Row Names)
gene_count <- counts_raw |>
  column_to_rownames(var = "...1")
#Creating an Integer Matrix, Rounding the Decimals (Moing From Double to Integer, DEseq2 Requires Whole Numbers (integers))
count_mat <- round(as.matrix(gene_count))
#Assigning Each Sample to Control or Experiment
coldata <- data.frame(
  condition = factor(c("Control", "Control", "Control", "Experiment", "Experiment", "Experiment"),
  levels = c("Control", "Experiment")
  ),
  row.names = colnames(count_mat))
#Verify Order Matches
all(rownames(coldata) == colnames(count_mat))
#Creating DDS Data Set (coldata= I framed each sample as control or experimental conditions, which is why design = ~condition is used as well)
dds <- DESeqDataSetFromMatrix(
  countData = count_mat,
  colData = coldata,
  design = ~ condition
)
#Running DE Analysis
dds <- DESeq(dds)
#Saving dds File
saveRDS(dds, file = dds_file)
```

```{r}
#Saving Results
res <- results(
  dds,
  contrast = c("condition", "Control", "Experiment")
)
#Saves Data in the Directory As a Data Frame (Second Command Takes Row Names, Moves It Into a New Column Called Gene)
res_df <- as.data.frame(res) |>
  rownames_to_column(var = "gene")
write_csv(res_df, file.path(res_file))
```

## Creating Different Tables Representing Upregulated and Downregulated Genes

```{r}
#Load Libraries Needed
library(dplyr)
library(readr)
#These Commands Will Filter Out Non-Significant Genes (!is.na excludes reads that have N/A)
significant_genes <- res_df |>
  filter(
    !is.na(padj),
    !is.na(log2FoldChange),
    padj <= 0.05,
    abs(log2FoldChange) > 1
  )
#Seperating Up Regulated Genes
up_reg <- significant_genes |>
  filter(log2FoldChange >= 1)

#Seperating Down Regulated Genes
down_reg <- significant_genes |>
  filter(log2FoldChange <= -1)
#Saving Upregulated Genes In Directory
write_csv(up_reg, file.path("results/DEseq2/upregulated/upregulated.csv"))
#Saving Downregulated Genes
write_csv(down_reg, file.path("results/DEseq2/downregulated/downregulated.csv"))
```

# **Steps For GO-Term Enrichment Analysis**

## **Run In R, This Information Is Found in clusterProfiler.qmd, Which Will Be Used to Run R Code Blocks**

## Steps For Go-Term Enrichment Analysis

```{r}
#Install Packages
install.packages("BiocManager")
BiocManager::install(c("clusterProfiler", "enrichplot", "AnnotationHub"))
#Package Needed For clusterProfiler to Work
install.packages("igraph", type = "source", repos = "https://cloud.r-project.org")
```

```{r}
#Load Libraries
library(clusterProfiler)
library(enrichplot)
library(AnnotationHub)
library(dplyr)
library(tidyverse)
```

```{r}
#Searching For Tomato Data Base for clusterProfiler
ah <- AnnotationHub()
query(ah, c("OrgDb", "Solanum lycopersicum"))
ah
org <- ah[["AH119847"]]
```

```{r}
#Loading Up Regulated Genes
up_genes <- read_csv("results/DEseq2/upregulated/upregulated.csv")
#Loading Down Regulated Genes
down_genes <- read_csv("results/DEseq2/downregulated/downregulated.csv")
```

```{r}
#Run Go-Term Enrichment for Up Regulated Genes
ego_up <- enrichGO(
  gene          = up_genes$gene,
  OrgDb         = org,
  keyType       = "SYMBOL",
  ont           = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff  = 0.05,
  qvalueCutoff  = 0.05,
  readable      = FALSE
)
```
```{r}
#Run Down Regulated Genes Go Term Enrichment
ego_down <- enrichGO(
  gene          = down_genes$gene,
  OrgDb         = org,
  keyType       = "SYMBOL",
  ont           = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff  = 0.05,
  qvalueCutoff  = 0.05,
  readable      = FALSE
)
```
```{r}
#Creating Directories (Only Run Once)
dir.create("results/clusterProfiler/upregulated")
dir.create("results/clusterProfiler/downregulated")
```
```{r}
#Saving Up Regulated Genes to Directory
write_csv(
  as.data.frame(ego_up),
  file.path("results/clusterProfiler/upregulated/up_goterm.csv")
)
#Saving Down Regulated to Directory
write_csv(
  as.data.frame(ego_down),
  file.path("results/clusterProfiler/downregulated/down_goterm.csv")
)
```
```{r}
#Looking At Top Functions For Both Up and Down Regulated Genes
library(ggplot2)
#Dot Plot Formation Up Regulated
dotplot(ego_up, showCategory = 15) +
  ggtitle("Top Upregulated GO Biological Processes")
#Dot Plot Formation Down Regulated
dotplot(ego_down, showCategory = 15) +
  ggtitle("Top Downregulated GO Biological Processes")
```
```{r}
library(dplyr)
#GO: 0008643 Carbohydrate transport
#GO: 0009915 Phloem Sucrose Loading
target_go <- c("GO:0008643", "GO:0009915")
#Up Regulated GO-Term Tables
up_go_id <- read.csv("results/clusterProfiler/upregulated/up_goterm.csv")
#Find GO IDs in Up Regulated Tables
go_terms <- up_go_id |>
  filter(ID %in% target_go)
#Shows If the Functions Are There Or Not
print(go_terms)
```