
# **Overview of Scripts**

1.) In the TrimGalore Script and Protocol, I plan to process my fastq files into TrimGalore. I will output TrimGalore files into the results directory, specifically under the TrimGalore directory. The trimgalore.sh script will be used to run this project. This step will also include the process of creating FastQC files for each sample. 

2.) The prcoedure for MultiQC creates a MutliQC report from the FastQC reports that were generated from the TrimGalore procedure. This will allow me to check for data quality, ensure that the TrimGalore worked. 

3.) The procedure for STAR alignment has been completed. I ran STAR alignment for each sample. To complete this, I had to create a reference genome index using a tomato reference genome. After the genome_index was created, I wrote two seperate Star Alignment scripts, one for Sample 1 and Sample 2. Then, I routed the results to two seperate directories. I then created a MultiQC report using STAR Alignment outputs. 

4.) I have successfully run the procedure to create a Salmon Index. I downloaded a reference transcript for tomato. I need to figure out how to use Salmon Quant, as I can not figure out how to split my paired end reads into forward and reverse to run my Salmon Quant. 

5.) I will use R to use a DEseq2 package. I am still uncertain how to do this, however the lecture on Monday will help clear this up.

6.)I will use R to seperate the genes into upregulated and downregulated genes. I will use the tidy verse, and seperate the upregulated (log2fold > 1) and downregulated (log2fold < -1) into two seperate data sets (only looking at singificant change). Then, I will seperate the data into significant (p < 0.05) and non-significant (p > 0.05). 

7.)I will use the clusterProfiler package in R to run a GO-Term Enrichment Analysis. I will download the package BioCManager, which contains the clusterProfiler feature. I will use library to access the clusterProfiler functions. I will use ORA, as I will already have a list of filtered differenitaly expressed genes. The ORA is an over-representation analysis, which determines what biological functions are significantly over represented. Then, I will be able to make a plot to show genes that represent specific functions. 

# **To-Do List**

1.) I can not figure out how to seperate my paired end reads into Forward and Reverse reads. I need to do this to perform Salmon Quantification. 

2.) Create scripts for the differential analysis steps. I want to wait until we go over this in lecture before I attempt to create a script for it.

3.) Following differential analysis steps, I need to create scripts to filter differential analysis data. I will create scripts to first filter out genes that have little change and are non-significant. Then, I will create scripts to create a list of upregulate genes and downregulated genes.

4.) I will create scripts for Go-Term Enrichment analysis. I want to have a solid understanding of the differential analysis software before I begin to create these scripts. 


# **Changes to Proposal**

1.) After talking to the instructors, I made many changes to my proposal. One of these changes was to include R in my proposal. This is because packages I am trying to use, such as DEseq2 and clusterProfiler, are used in R. Before, my plan was to only use the Ohio Super Computer and batch jobs.

2.) Another change that was made is I will be looking at two samples instead of 1. The sample I picked was only one sample of the experiment. It was an experimental sample for roots infected by Meloidogyne incognita after 7 days. However, I thought the control was included in this sample, but after discussions, I realized my mistake. I added a second sample that is the control for 7 dpi. Now I will be writing scripts to analyze both samples.

3.) I also added a step in the proposal that states I will be using commands to filter out genes of no interest (log -1 to 1 or with no significance p > 0.05). 

4.) Finally, I changed the way I will be checking data quality. I included the FastQC report step in TrimGalore. I will be creating two MultiQC files now, one after the TrimGalore steps to ensure there are not adapters and low quality DNA. I will also be completing a MultiQc after Star to make sure that the reads are properly aligning. 