# Nirvana Variant Annotator

<img align="right" src="https://github.com/Illumina/Nirvana/wiki/images/NirvanaCartoon.png" width="256" />

Nirvana provides **clinical-grade annotation of genomic variants** (SNVs, MNVs, insertions, deletions, indels, and SVs (including CNVs). It can be run as a stand-alone package or integrated into larger software tools that require variant annotation.

The input to Nirvana are VCFs and the output is a structured JSON representation of all annotation and sample information (as extracted from the VCF). Optionally, a subset of the annotated data is available in VCF and/or gVCF files. Nirvana handles multiple alternate alleles and multiple samples with ease.

The software is being developed under a rigorous SDLC and testing process to ensure accuracy of the results and enable embedding in other software with regulatory needs. Nirvana uses a continuous integration pipeline where millions of variant annotations are monitored against baseline values on a daily basis.

Backronym: **NI**mble and **R**obust **VA**riant a**N**not**A**tor
![analytics](https://ga-beacon.appspot.com/UA-82078326-1/Nirvana/wiki?pixel)

<br clear=left>

## Table of Contents

| Link                                                                          | Description                                          |
| ------------------------------------------------------------------------------| -----------------------------------------------------|
| [Getting Started](https://github.com/Illumina/Nirvana/wiki/Getting-Started)   | Everything you need to know about using Nirvana      |
| [Release Notes](https://github.com/Illumina/Nirvana/releases)                 | Release notes for each build                         |
| [Design Documents](https://github.com/Illumina/Nirvana/wiki/Design-Documents) | Documentation on output file formats, etc.           |
| [Developer Guide](https://github.com/Illumina/Nirvana/wiki/Developer-Guide)   | Development protocols and special build instructions |

## What does Nirvana annotate?

<table>
<tr><th colspan="2"><img src="https://github.com/Illumina/Nirvana/wiki/images/NirvanaConsequences.png" style="max-width:850px;" /></th></tr>
<tr><th>For each alternate allele:</th><th>For each sample:</th></tr>
<tr><td valign="top">
<ul>
<li>positional information</li>
<ul>
<li>chromosome & position</li>
<li>cDNA</li>
<li>CDS</li>
<li>protein</li>
</ul>
<li style="margin-top: 20px;">allelic information</li>
<ul>
<li>reference & alternate alleles</li>
<li>ancestral allele</li>
<li>global minor allele & frequency</li>
<li>flag if this is a reference minor allele</li>
</ul>
<li style="margin-top: 20px;">identifiers</li>
<ul>
<li>transcript</li>
<li>protein</li>
<li>gene</li>
<li>HGNC gene symbols</li>
</ul>
<li style="margin-top: 20px;">consequence (sequence ontology)</li>
<li>variant type (e.g. SNV, MNV, indel, etc.)</li>
<li>regulatory regions</li>
<li>protein function prediction (SIFT & PolyPhen)</li>
<li>affected introns & exons</li>
<li>HGVS coding and protein nomenclature</li>
</ul>
</td><td valign="top">
<ul>
<li>genotype</li>
<li>genotype quality</li>
<li>allele depths</li>
<li>total depth</li>
<li>variant frequency</li>
<li style="margin-top: 20px;">Using the CANVAS CNV caller:</li>
<ul>
<li>copy number</li>
<li>loss of heterozygosity</li>
</ul>
</ul>
</td></tr>
</table>

In addition we include data from the following **external data sources**:

<ul>
<li>dbSNP</li>
<li>1000 Genomes Project</li>
<li>EVS</li>
<li>ExAC</li>
<li>phyloP conservation score</li>
<li>ClinVar</li>
<li>COSMIC</li>
<li>DGV</li>
</ul>

## Licensing

### Code

Nirvana source code is provided under the [GPLv3](https://github.com/Illumina/Nirvana/blob/master/LICENSE.txt) license. Nirvana includes several third party packages provided under other open source licenses, please see [COPYRIGHT.txt](https://github.com/Illumina/Nirvana/blob/master/COPYRIGHT.txt) for additional details.

### Data

The data used by Nirvana is largely publicly available, however some data sources have special restrictions on use by non-academic entities. 

## Team Members

| [[images/Michael.jpg]] | [[images/Rajat.jpg]] | [[images/Yu.jpg]] | [[images/Julien.jpg]] |
| :-------------------: |:----------------:| :-----------:|:------------------:|
| **[Michael Strömberg](https://www.linkedin.com/in/michaelstromberg)** | **[Rajat Shuvro Roy](https://www.linkedin.com/in/rajatshuvro)**    | **[Yu Jiang](https://www.linkedin.com/in/yu-jiang-87a06b3a)** | **[Julien Lajugie](https://www.linkedin.com/in/julienlajugie)** |
| _Project Lead_        | _Lead Developer_ | _Developer_  | _Lead Tester_      |
![analytics](https://ga-beacon.appspot.com/UA-82078326-1/Nirvana/wiki?pixel)