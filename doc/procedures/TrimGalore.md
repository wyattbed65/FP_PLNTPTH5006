# **Procedure for TrimGalore Steps**

## This procedure involves trimming both samples. After this script is run, adapters, reads of low quality, and reads that are too short will be eliminated. A FastQC report will be produced for each sample, indicating if the TrimGalore was a success.

### **Steps to Download Public Data Into OSC**

#### Note: This Step Must Be Done Using the Mac Terminal App. This Step Is Done Using Mac Computer Commands. The Names of the Files Are Also Subject to Change Based on User Preference. The Path (Up to /FP) Will Be Customized For the User. DO NOT USE /fs/ess/PAS3493/people/wyattbed65/ for replication.

```bash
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
mkdir data/reads/(one for each sample)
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
#Make Directory
mkdir data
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
