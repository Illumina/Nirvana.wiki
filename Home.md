# Nirvana Variant Annotator

<img src="https://github.com/Illumina/Nirvana/wiki/images/NirvanaCartoon.png" width="256" style="float: left; margin: 0px 10px 10px 0px" />

Nirvana provides clinical-grade annotation of genomic variants (SNVs, MNVs, insertions, deletions, indels, and SVs (including CNVs). It can be run as a stand-alone package or integrated into larger software tools that require variant annotation.

The input to Nirvana are VCFs and the output is a structured JSON representation of all annotation and sample information (as extracted from the VCF). Optionally, a subset of the annotated data is available in VCF and/or gVCF files. Nirvana handles multiple alternate alleles and multiple samples with ease.

The software is being developed under a rigorous SDLC and testing process to ensure accuracy of the results and enable embedding in other software with regulatory needs. Nirvana uses a continuous integration pipeline where millions of variant annotations are monitored against baseline values on a daily basis.

Backronym: **NI**mble and **R**obust **VA**riant a**N**not**A**tor

<br clear=left>

## What does Nirvana annotate?

For **each alternate allele** in a variant, we annotate:

* positional information (chromosome & position)
* allelic information
	* reference & alternate alleles
	* ancestral allele
	* global minor allele & frequency
	* flag if this is a reference minor allele
* identifiers
	* transcript
	* protein
	* gene
	* HGNC gene symbols
* positions
	* cDNA
	* CDS
	* protein
* consequence (sequence ontology)
* variant type (e.g. SNV, MNV, indel, etc.)
* regulatory regions
* protein function prediction (SIFT & PolyPhen)
* affected introns & exons
* HGVS coding and protein nomenclature

In addition we include data from the following **external data sources**:

* dbSNP
	* rsID
* 1000 Genomes Project
	* allele count, number, and frequency for all super-populations
* EVS
	* allele frequency for the global, European, and African populations
* ExAC
	* allele count, number, and frequency for all populations
* phyloP conservation score
* ClinVar
* COSMIC
* DGV

For **each sample** at a given variant position, we annotate:

* genotype
* genotype quality
* allele depths
* total depth
* variant frequency
* copy number (when using CANVAS)
* exhibits loss of heterozygosity (when using CANVAS)

## Licensing

### Code

Nirvana source code is provided under the [GPLv3](https://github.com/Illumina/Nirvana/blob/master/LICENSE.txt) license. Nirvana includes several third party packages provided under other open source licenses, please see [COPYRIGHT.txt](https://github.com/Illumina/Nirvana/blob/master/COPYRIGHT.txt) for additional details.

### Data

The data used by Nirvana is largely publicly available, however some data sources have special restrictions on use by non-academic entities. 

## Getting Started

For linux users, it is recommended to start from the most recent binary distribution on the Manta releases page, this distribution can be unpacked, moved to any convenient directory and tested by running a small demo included with the release distribution. Manta can also be installed and run on OS X. Please see the installation instructions for full build and installation details of all supported cases.

## Nirvana Code Development

For Nirvana code development and debugging details, see the [Nirvana developer guide](Developer-Guide.md). This includes details on Nirvana's development protocols, special build instructions, and internal documentation details.