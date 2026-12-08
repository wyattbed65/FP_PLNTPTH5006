**General Description of This Project**

The data used from this project comes from the public database NCBI SRA. 

[Sample 1](https://www.ncbi.nlm.nih.gov/sra/?term=SRR17703590)

[Sample 2](https://www.ncbi.nlm.nih.gov/sra/?term=SRR17703591)

[Sample 3](https://www.ncbi.nlm.nih.gov/sra/?term=SRR17703592)

[Sample 4](https://www.ncbi.nlm.nih.gov/sra/SRX13866635[accn]])

[Sample 5](https://www.ncbi.nlm.nih.gov/sra/?term=SRR17703596)

[Sample 6](https://www.ncbi.nlm.nih.gov/sra/?term=SRR17703600)

**Key**

Samples 1-3 are the control

Samples 4-6 are the infected roots

**Accessions**

Experiment Accession: PRJNA799360

Sample 1 Accession: SRR17703590

Sample 2 Accession: SRR17703591

Sample 3 Accession: SRR17703592

Sample 4 Accession: SRR17703599 

Sample 5 Accession: SRR17703596

Sample 6 Accession: SRR17703600



I will be working with raw reads from a RNA-seq data set. This RNA data set was dervied from a tomato infected with Meloidogyne incognita, commonly known as root-knot nematode. Samples 1-3 consist of a tomato that has not been infected, or the control. Samples 4-6 represent RNA sequencing data of roots that have been infected. Both of these were taken 7 days after inoculation of the nematodes, the control samples were not infected. For my thesis project in graduate school, I will be working with Meloidogyne incognita RNA and I wanted to have practice working with this data. This data is paired end Illumina NextSeq 500 RNA-seq reads. 

1.) Sample 1: 4.3 gigabases, 1.4 Gb

2.) Sample 2: 4.1 giga bases, 1.3 Gb

3.) Sample 3: 4.7 gigabases, 1.6 Gb 

4.) Sample 4: 4.0 gigabases, 1.4 Gb 

5.) Sample 5: 5.6 gigabases, 1.9 Gb 

6.) Sample 6: 4 gigabases, 1.3 Gb 

This data was published on 2023-02-01.

The output of the data will be a Go-Term Enrichment analysis, which is used to determine biological functions of a set of genes. Before the Go-Term Enrichment analysis, the raw reads will have to be trimmed and placed into count tables. While in the count tables, as the RNA-sequnecing data is a comparison between the infected and control tomato roots, a differential expression analysis can be performed to look at differences of RNA expression. After the differential expression is performed, the genes that show differing RNA expression levels will be put into a GO-Term Enrichment analysis in order to understand the biological function of the differing genes active or repressed in root-knot nematode infection. This is from a public database and I have access to the data.

**Work Flow Steps**

1.) Transfer the public data in OSC for both the control and 7 days post infection roots.

2.) I will first use TrimGalore to trim down the FASTQ data

3.) A MultiQC report will be created to ensure that reads that are not of quality have been properly trimmed by TrimGalore. FastQC reports will be created as a part of TrimGalore.

4.) I will download a Solanum lycopersicum transcript reference data set in order to run the Salmon Index. 
[Reference Genome](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_036512215.1/)

5.) I will run a Salmon Index followed by a Salmon Quantification to track the abundance of RNA TRanscripts

6.) I will run a MultiQC after Salmon Quantification Steps to Ensure Quality.

7.) I will create count tables and use them to perform a differenital expression analysis using a downloaded R package (DEseq2).

8.) I will then sort the genes from the differential expression analysis into those that are upregulated and downregulated, filtering out genes little change (log2fold -1 to 1) and genes that are non-signficant (padjusted < 0.05) 

9.) Using downloaded packages (such as clusterProfiler) I will use the sorted table and perform a Gene Enrichment Analysis to determine biological function of these genes.

All scripts before Salmon will be performed using shell scripts in the form of a Slurm batch job. 
All of the scripts while generating the count tables, differential expression analysis, and Go-Term Analysis will be performed using packages in R. 
I will organize a distinct directory for each step, and the results will go into the specific directory related to the step. I do not plan to run a nf core-pipeline for this project. 

**Uncertain Aspects of My Project**

I am unsure how to perform the differential analysis and Go-Term analysis. I looked up both downloaded packages, but I am not completely sure how to get these packages or if they even work as expected. I am also unsure how to filter the data into only upregulated and downregulated genes. I will be able to get to the count tables using the information provided during the class. I will also be able to trim the data using TrimGalore. Regarding the rubric, I will use Slurm batch jobs, make sure my code is of quality, and will take copius notes to make sure my code is well documented and reproducible. 

**Why I Chose This Project**

For my graduate school project, I will be performing the same analysis as this project, but it will be with data that I have collected regarding developemnt of both root-knot nematode galls and maize transfer cells. I need to know how to generate GO-Term Enrichment analyses from this project in order to complete my project successfully. This will be amazing practice and a great reference for when I need to analyze my experimental data. 

