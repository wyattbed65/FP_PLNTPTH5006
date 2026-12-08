# Wyatt Bednar Final Project


**Project Description:**

This project consists of an analysis of a Meloidogyne incognita tomato infection RNA-seq raw read dataset seven days post-inoculation, in which the data will be trimmed and placed into a count table, a differential expression analysis will be perfomred, and then the data will be put through a Go Term Enrichment to determine the biological function of the differentially expressed sequences. 

**Data Set Used In This Project:**

From NCBI SRA: [Experiment](https://www.ncbi.nlm.nih.gov/sra/?term=PRJNA799360)

RNA-seq of roots of Solanum lycopersicum control group compared to galls induced by Meloidogyne incognita 7 days post infection

Sample 1 Accession: SRR17703590

Sample 2 Accession: SRR17703591

Sample 3 Accession: SRR17703592

RNA-seq of galls of Solanum lycopersicum induced by Meloidogyne incognita 7 days post infection

Sample 4 Accession: SRR17703599 

Sample 5 Accession: SRR17703596

Sample 6 Accession: SRR17703600

Protocol: To recreate this project, procedures are listed in doc/procedures. The README.md file located in this directory lists the order that the user should complete the protocol documents in. They are listed in the following order. 

1.) TrimGalore.md

2.) MultiQC.md

3.) Salmon.md

4.) SalmonMultiQC.md

5.) DEseq2.md (this is an explanation of steps found in DESeq2.qmd)

6.) clusterProfiler.md (this is an explanation of steps found in clusterProfiler.qmd)

Note, steps 5 and 6 are comleted using Positron. These steps will need to be completed in R. 

**However, the document protocol.md contains all steps for the experiment in order. The individual procedures are available in case the user wants to run a singular step or doesn't want to be overwhelmed.**

**It Is Vital That All Steps Are Conducted in FP Working Directory**

GenAI Usage:

Generative AI was used in the creation of this project. Google Gemini was the AI used. Generative AI was needed to draft initial procedures for clusterProfiler and making count tables, as these were not covered in class in depth. I had AI draft an intial script, in which I would change to match the data of choice. Google Gemini was also used to troubleshoot errors throughout the process. Prompts used throughout the project in generative AI are documented in doc/AI/README.md. 

Files to Ignore:

The progress-reports document progress of the project, they are not relevant to running of the project. 