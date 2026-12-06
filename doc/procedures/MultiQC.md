# **Procedures to Generate a MultiQC report following TrimGalore**

## This procedure involves a generation of a MultiQC report following the generation of FastQC reports after trimming. The MultiQC will combine sample FastQC reports that were generated as part of the Trim Galore Steps.

### Note: These commands are written using the multiqc.sh script in the scripts directory. The salmonmutliqc.sh command creates a multiqc report for a **later step**, do not run this until after Salmon Quantification. 

```bash
#Generating a MultiQC report compiling the FastQC reports of both samples. The FastQC reports were generated during TrimGalore Steps
sbatch scripts/multiqc.sh results/TrimGalore results/MultiQC
```