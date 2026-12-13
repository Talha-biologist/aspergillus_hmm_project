![Language](https://img.shields.io/badge/LANGUAGE-BASH_%7C_R-blue?style=for-the-badge)
![Domain](https://img.shields.io/badge/DOMAIN-EVOLUTIONARY_GENOMICS-success?style=for-the-badge)
![Method](https://img.shields.io/badge/METHOD-HMM_%7C_MAXIMUM_LIKELIHOOD-orange?style=for-the-badge)

# *Aspergillus* Cyp51A Phylogenomic Pipeline

## Overview
An automated command-line pipeline that identifies homologs of **Cyp51A** (lanosterol 14α-demethylase, the target of azole antifungals) among *Aspergillus* cytochrome P450 proteins and reconstructs their evolutionary relationships.

## Workflow
1. **Data acquisition:** download *A. flavus* Cyp51A reference proteins (`scripts/01_fetch_sequences.sh`) and 2,000 *Aspergillus* cytochrome P450 proteins (`scripts/02_fetch_targets.sh`) from NCBI with EDirect.
2. **HMM profiling:** build a custom profile HMM from the reference sequences (`hmmbuild`) and search the P450 dataset (`hmmsearch`) to separate Cyp51A homologs from other P450s.
3. **Sequence extraction:** extract the 1,118 sequences passing the HMM threshold with `seqtk`.
4. **Phylogenetic inference:** multiple sequence alignment with MAFFT and an approximate maximum-likelihood tree with FastTree.
5. **Visualization:** circular phylogeny rendered in R with `ape` (`scripts/03_plot_tree.R`).

## Repository structure
```
scripts/    Bash automation and R plotting scripts
data/       processed FASTA files
results/    hmm_profiles/, hmm_search/ (search tables), trees/ (.tre and .pdf)
```

## Requirements
EDirect, HMMER 3, seqtk, MAFFT, FastTree, R with `ape`.

## Note
Sequences are classified as Cyp51A homologs by profile-HMM similarity only; resistance-associated mutations (e.g. TR34/L98H) are not assessed in this pipeline.

## Author
Talha · M.Sc. student, Goethe University Frankfurt · ta357026@gmail.com
