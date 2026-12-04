**These Scripts Will Be Run Using R. This Procedure Will Contain The Process of Creating Differential Expression Analysis as Well as Filtering Steps**

# These Are The Steps That Need to Be Taken To Generate a Differential Expression Analysis

## First, Count Tables Need to Be Generated Using Salmon Quantification Tables For Both Samples

```{r}
#Install Package To Make Gene Count Tables
install.packages("BiocManager")
BiocManager::install("tximport")
```
### Library Command Used to Activate Installed Packages

```{r}
#Use Libraries in BiocManager
library(tximport)
```
### Commands Are Used to Map Transcripts to Gene Names

 ```{r}
#This is the Transcript Database Used For Salmon Quantification Tables
 lines <- readLines("/fs/ess/PAS3493/people/wyattbed65/FP/ReferenceGenome/rna.fna")
headers <- sub("^>", "", lines[grepl("^>", lines)])

# This Command Will Effectively Extract Transcript IDs (Commands Deletes Headers Except for The Transcript IDs)
tx_id <- sub(" .*", "", headers)

# This Command Will Effectively Extract Gene IDs, and Will Delete Headers
gene_id <- sub(".*\\(([^()]+)\\),.*", "\\1", headers)

# This Command Will Rename The Data
tx2gene <- data.frame(
  TXNAME = tx_id,
  GENEID = gene_id,
  stringsAsFactors = FALSE
)
```
### These Commands Point to the Salmon Quantification Paths

```{r}
#Subfolders Names Pointing to Each Sample
samples <- c("Sample1", "Sample2")
#Point to The File Path In Which the Salmon Quantification Tables Are Located
files <- file.path("/fs/ess/PAS3493/people/wyattbed65/FP/results/Salmon/Quant", samples, "quant.sf")
#This Will Name the File Paths 
names(files) <- samples
#Checks to See If All PAths Exist
all(file.exists(files))
```
### Creating Gene Count Tables

```{r}
#Creating Gene Count Tables
txi <- tximport(
  files, 
  type = "salmon", 
  tx2gene = tx2gene, 
  ignoreTxVersion = FALSE
)
```
```{r}
#Renaming Gene Counts
gene_counts <- txi$counts
```

## Second, Gene Count Tables Will Be Used in Order to Make Differential Expression Analysis