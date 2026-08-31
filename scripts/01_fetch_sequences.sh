#!/bin/bash

echo "Fetching Aspergillus flavus Cyp51A sequences from NCBI..."

esearch -db protein -query "Aspergillus flavus[Organism] AND cyp51A[Gene]" | \
efetch -format fasta > data/raw/a_flavus_cyp51A_ref.fasta

echo "Download complete. Checking file:"
grep ">" data/raw/a_flavus_cyp51A_ref.fasta | head -n 5
