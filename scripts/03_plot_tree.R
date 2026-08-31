# Install the phylogenetic package if missing
if (!requireNamespace("ape", quietly = TRUE)) {
  install.packages("ape", repos="http://cran.us.r-project.org")
}
library(ape)

cat("Loading phylogenetic tree...\n")
tree <- read.tree("results/trees/cyp51A_phylogeny.tre")

cat("Generating high-resolution PDF...\n")
pdf("results/trees/cyp51A_phylogeny_plot.pdf", width=20, height=20)

# Plot a circular tree for large datasets
plot(tree, type="fan", show.tip.label=FALSE, edge.width=0.5, edge.color="blue")
title("Evolutionary Divergence of Aspergillus Cyp51A Resistance Genes", cex.main=2)

dev.off()
cat("Plot successfully saved to results/trees/cyp51A_phylogeny_plot.pdf\n")
