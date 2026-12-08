**These Scripts Will Be Run Using R. This Will Contain Steps Used For Go-Term Enrichment Analysis Steps Using clusterProfiler**

## Steps For clusterProfiler were accomplished using clusterProfiler Quarto document.

1.) The first step is to install all of the packages and then load the library. The clusterProfiler requires an i graph, otherwise it will not run.

2.) The clusterProfiler requires a reference genome to work, so the next code block is searching for the tomato reference genome for use.

3.) The next code block is loading my saved upregulated and downregulated differential expression analyses.

4.) The next code block is running the GO-Term Enrichment for Both Up and Down Regulated Genes
#Run Go-Term Enrichment for Up Regulated Genes
ego_up <- enrichGO(
  gene          = up_genes$gene, (this will pull the gene column from the upregulated differential expression analysis)
  OrgDb         = org, (this is the tomato reference genome pulled in the ealier steps)
  keyType       = "SYMBOL", (our differential expression analysis contains gene symbols, it does not contain ENSEMBL or ENTREZID)
  ont           = "BP", (This will output biological processes)
  pAdjustMethod = "BH", (This command helps nullify false positives)
  pvalueCutoff  = 0.05, (P-values over this value are non-significant, cuts them off)
  qvalueCutoff  = 0.05, (Also filtering for significance)
  readable      = FALSE (Instructs It to Keep Original Symbols)

5.) The next block involves saving GO-Term Files into my directory.

6.) The second to last block involves making a dot plot to visualize the top 15 functions of both up and down regulated, in which i can change in order to see more functions.

7.) The last block searches for specific functions and identifies the genes that cause these functions.