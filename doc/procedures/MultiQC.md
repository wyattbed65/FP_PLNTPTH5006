# **Procedures to Generate a MultiQC report following TrimGalore**

## This procedure involves a generation of a MultiQC report following the generation of FastQC reports after trimming. The MultiQC will combine both sample FastQC reports into one report

### Note: These commands are written using the multiqc.sh script in the scripts directory. The salmonmutliqc.sh command creates a multiqc report for a **later step**. 

```bash
#Generating a MultiQC report compiling the FastQC reports of both samples. The FastQC reports were generated during TrimGalore Steps
sbatch scripts/multiqc.sh results/TrimGalore results/MultiQC
```