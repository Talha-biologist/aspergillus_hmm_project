![Language](https://img.shields.io/badge/LANGUAGE-BASH_%7C_R-blue?style=for-the-badge)
![Domain](https://img.shields.io/badge/DOMAIN-EVOLUTIONARY_GENOMICS-success?style=for-the-badge)
![Method](https://img.shields.io/badge/METHOD-HMM_%7C_MAXIMUM_LIKELIHOOD-orange?style=for-the-badge)
![University](https://img.shields.io/badge/UNIV-GOETHE_FRANKFURT-darkred?style=for-the-badge)
# Aspergillus Cyp51A Phylogenomic Pipeline

## Project Overview
This repository contains a fully automated command-line pipeline for the discovery and evolutionary analysis of Cyp51A antifungal resistance genes across the *Aspergillus* genus. 

## Analytical Workflow
1. **Data Acquisition:** Automated fetching of Cytochrome P450 datasets from NCBI via EDirect.
2. **HMM Profiling:** Built a custom Hidden Markov Model (using `hmmbuild`) to filter and classify true Cyp51A homologs.
3. **High-Speed Processing:** Extracted 1,118 validated sequences using `seqtk`.
4. **Phylogenetic Inference:** Performed Iterative Refinement alignment (`mafft`) and maximum-likelihood tree generation (`fasttree`).
5. **Visualization:** Rendered a high-resolution circular phylogeny using `Rscript` and the `ape` package.

## Directory Structure
* `scripts/`: Contains all Bash automation and R rendering scripts.
* `data/`: Segregated raw and processed FASTA files.
* `results/`: Contains the HMM profiles, search tables, and final `.tre` / `.pdf` deliverables.
