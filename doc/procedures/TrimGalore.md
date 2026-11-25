# **Procedure for TrimGalore Steps**

## This procedure involves trimming both samples. After this script is run, adapters, reads of low quality, and reads that are too short will be eliminated. A FastQC report will be produced for each sample, indicating if the TrimGalore was a success.

### **Steps to Download Public Data Into OSC**

#### Note: This Step Must Be Done Using the Mac Terminal App. This Step Is Done Using Mac Computer Commands. The Names of the Files Are Also Subject to Change Based on User Preference

```bash
#Sample 1: Located on Mac Computer Desktop in a Folder Named PLNTPTH5006

scp ~/Desktop/PLNTPTH5006/sample_1.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data

#Sample 2

scp ~/Desktop/PLNTPTH5006/sample_2.fastq.gz wyattbed65@sftp.osc.edu:/fs/ess/PAS3493/people/wyattbed65/FP/data
```
### **TrimGalore Steps**

#### Note: The Contents of the Next Steps will be Run Using a Script. This Script is Located in the Script Directory, Named as trimgalore.sh. The directory for the output results/TrimGalore was created prior to running the code, using command mkdir TrimGalore while being in the results directory. A loop was not used as there are only two samples. The sbatch command will run a slurm batch job. 

```bash
#Step 1: Perform TrimGalore on Sample 1
sbatch scripts/trimgalore.sh data/sample_1.fastq.gz results/TrimGalore
```
```bash
#Step 2: Perform TrimGalore on Sample 2
sbatch scripts/trimgalore.sh data/sample_2.fastq.gz results/TrimGalore
```
