#!/bin/bash

set -eux

#1. Extract all lines where column 3 is gene
#2. Extract all lines where the feature is exon

#1. Extract all lines where column 3 is gene
awk '$3 == "gene" {print $0}' sample_data.gff > genes.gff

#2. Extract all lines where the feature is exon
awk '$3 == "exon" {print $0}' sample_data.gff > exons.gff
