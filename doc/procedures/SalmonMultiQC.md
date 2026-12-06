# Steps to Generate a MultiQC Report using STAR alignment Outputs

```bash
#Create MultiQC Using Star Alignments
sbatch scripts/salmonmultiqc.sh results/Salmon/Quant results/SalmonMultiQC
```

```bash
#After All SlurmFiles Are Generated, Move Them Into Their Own Directory
mv *slurm-* doc/slurmfiles
```