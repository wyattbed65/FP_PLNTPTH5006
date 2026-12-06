**These Scripts Will Be Run Using R. This Procedure Will Contain The Process of Creating Differential Expression Analysis as Well as Filtering Steps**

# These Are The Steps That Need to Be Taken To Generate a Differential Expression Analysis

## These Steps Are Ran By Running Code Blocks Found in DESeq2.qmd. The following steps will occur by following the DESeq2 steps.

1.) First, count tables must be made using salmon quantification tables. This was accomplished using the tximport R package. Next, a code was run in order to pull only the gene and transcript IDs from the transcript reference genome. The next code block is pointing to all of the quantification tables, and assigning them each to a name. The tximport code was run, which generated count tables.

2.) Next, the differential analysis was run. In the code block, the values should be made into integers. They are double values after quantification because they include decimals, however it requires integers. It is also required to move the row names (gene names) and separate it from the samples so the gene names are not run in differential expression analysis. The conditions were set for the samples, as I labelled the control and experiment samples in which the differential expression could compare these samples as the experiment and control. Then, the results code block creates the table with the log2foldchange values as well as the padjusted.

3.) Finally, I sorted the table into significant upregulated and downregulated tables. The command !is.na will remove values that have N/A attached. Then, I remove values that have a p-adjusted over 0.05 (non-significant) and have a log2foldchange from -1 to 1. Then, I ran a code which seperates upregulated and downregulated genes. I will use these for Go-Term Analysis.