#!/bin/bash

echo "Fetching 2000 Cytochrome P450 family proteins from NCBI..."

esearch -db protein -query "Aspergillus[Organism] AND cytochrome P450[Title]" | \
efetch -format fasta -stop 2000 > data/raw/aspergillus_p450_family.fasta

echo "P450 family database downloaded. Checking file:"
grep ">" data/raw/aspergillus_p450_family.fasta | wc -l
