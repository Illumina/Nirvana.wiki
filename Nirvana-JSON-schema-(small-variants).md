# Contents
1. <a href="#VcfExample">VCF Example</a>
1. <a href="#JsonRepresentation">JSON Representation</a>
  1. <a href="#Header">Header</a>
  1. <a href="#Positions">Positions</a>
  1. <a href="#Samples">Samples</a>
    1. <a href="#EmptySamples"><tt>Empty Samples</tt></a>
  1. <a href="#Variants">Variants</a>
    1. <a href="#RegulatoryRegions"><tt>Regulatory Regions</tt></a>
    1. <a href="#dbSNP"><tt>dbSNP</tt></a>
    1. <a href="#EVS"><tt>EVS</tt></a>
    1. <a href="#ExAC"><tt>ExAC</tt></a>
    1. <a href="#GlobalAllele"><tt>Global Allele</tt></a>
    1. <a href="#1KG"><tt>1000 Genomes Project</tt></a>
    1. <a href="#ClinVar"><tt>ClinVar</tt></a>
    1. <a href="#COSMIC"><tt>COSMIC</tt></a>
    1. <a href="#Transcripts"><tt>Transcripts</tt></a>
  1. <a href="#OMIM">OMIM</a>
  1. <a href="#SpecialCases">Special Cases</a>
  1. <a href="#ReferenceNoCall">Reference No-Call Support</a>
1. <a href="#Consequences">Consequences</a>

<a name="VcfExample" />
# VCF Example

Consider the following VCF line:

```
##fileformat=VCFv4.1
##reference=hg19
#CHROM	POS	ID	REF	ALT	QUAL	FILTER	INFO	FORMAT	NA12878	NA12891	NA12892
chr2	48010488	.	G	A,GT	461	PASS	SNVSB=-56.1;SNVHPOL=4	GT:GQ:GQX:DP:DPF:AD	1/1:105:28:36:0:0,36	1/2:303:7:39:.:4,11,13	0/1:234:12:57:.:17,27
```

In the example above, you are effectively describing two variants:
* G/A at position 48010488
* -/T at position 48010489

in three different samples:
* NA12878
* NA12891
* NA12892

NOTE: We have a heterozygote that uses two alternate alleles in NA12891.

<a name="JsonRepresentation" />
# JSON Representation
Let's examine the JSON representation of this vcf line section by section:

<a name="Header" />
## Header

```javascript
{  
   "header":{  
      "annotator":"Illumina Annotation Engine 1.3.3.1138",
      "creationTime":"2016-06-15 11:26:59",
      "genomeAssembly": "GRCh37",
      "schemaVersion":4,
      "dataVersion":"84.22.30",
      "dataSources":[  
         {  
            "name":"VEP",
            "version":"84",
            "description":"Ensembl",
            "releaseDate":"2016-04-29"
         },
         {  
            "name":"phyloP",
            "version":"hg19",
            "description":"46 way conservation score between humans and 45 other vertebrates",
            "releaseDate":"2009-11-10"
         },
         {  
            "name":"dbSNP",
            "version":"147",
            "description":"Identifiers for observed variants",
            "releaseDate":"2016-06-01"
         },
         {  
            "name":"COSMIC",
            "version":"77",
            "description":"somatic mutation and related details and information relating to human cancers",
            "releaseDate":"2016-04-07"
         },
         {  
            "name":"1000 Genomes Project",
            "version":"Phase 3 v5a",
            "description":"a public catalogue of human variation and genotype data",
            "releaseDate":"2013-05-27"
         },
         {  
            "name":"EVS",
            "version":"2",
            "releaseDate":"2013-11-13"
         },
         {  
            "name":"ExAC",
            "version":"0.3.1",
            "description":"A coalition of investigators seeking to aggregate and harmonize exome sequencing data from a wide variety of large-scale sequencing projects, and to make summary data available for the wider scientific community",
            "releaseDate":"2016-03-16"
         },
         {  
            "name":"ClinVar",
            "version":"unknown",
            "description":"A freely accessible, public archive of reports of the relationships among human variations and phenotypes, with supporting evidence",
            "releaseDate":"2016-05-31"
         },
         {  
            "name":"DGV",
            "version":"unknown",
            "description":"Provides a comprehensive summary of structural variation in the human genome",
            "releaseDate":"2016-05-15"
         },
         {  
            "name":"ClinGen",
            "version":"unknown",
            "releaseDate":"2016-04-14"
         }
      ],
      "samples":[  
         "NA12878",
         "NA12891",
         "NA12892"
      ]
   },
```

| Field                 | Type         | Required | Notes |
|-----------------------|--------------|----------|-------|
| <tt>header</tt>       | object       | yes      ||
| <tt>annotator</tt>     | string       | yes      | the name of the annotator and the current version |
| <tt>creationTime</tt>  | string       | yes      | yyyy-MM-dd hh:mm:ss |
| <tt>schemaVersion</tt> | int          | yes      | non-zero value |
| <tt>dataVersion</tt>   | string       | yes      | 84.22.28 means that we were using:<br><br>• VEP 84 cache data<br>• cache version 22<br>• Supplementary annotation version 28 |
| <tt>dataSources</tt>   | object array | yes      ||	
| • <tt>name</tt>        | string       | yes      ||
| • <tt>version</tt>     | string       | yes      ||
| • <tt>description</tt> | string       | no       ||
| • <tt>releaseDate</tt> | string       | no       |yyyy-MM-dd|
| <tt>samples</tt>       | string array | no       |the order of these sample names will be used throughout the JSON file when enumerating samples|

<a name="Positions" />
## Positions

```javascript

   "positions":[  
      {  
         "chromosome":"chr2",
         "refAllele":"G",
         "position":48010488,
         "altAlleles":[  
            "A",
            "GT"
         ],
         "cytogeneticBand":"2p16.3",
         "quality":461,
         "filters":[  
            "PASS"
         ],
         "jointSomaticNormalQuality":29, /* not in actual example, typical for strelka */
         "copyNumber":1, /* not in actual example, typical for SENECA vcf files */
         "strandBias":1.23, /* not in actual example, typical for SENECA vcf files */
         "recalibratedQuality":2.42, /* not in actual example, typical for strelka */
```

| Field                              | Type         | Required | Notes |
|------------------------------------|--------------|----------|-------|
| <tt>positions</tt>                 | object array | yes      ||
| <tt>chromosome</tt>                | string       | yes      | exactly as displayed in the vcf |
| <tt>refAllele</tt>                 | string       | yes      | exactly as displayed in the vcf |
| <tt>position</tt>                  | int          | yes      | exactly as displayed in the vcf (1-based notation). Range: 1 - 250 million. |
| <tt>altAlleles</tt>                | string array | yes      | exactly as displayed in the vcf |
| <tt>cytogeneticBand</tt>           | string       | no       | e.g. 17p13.1 |	
| <tt>quality</tt>                   | float        | yes      | exactly as displayed in the vcf<br>Normally an integer, but some variant callers using floating point.<br>Has been observed as high as 500k.<br>|
| <tt>filters</tt>                   | string array | no       | exactly as displayed in the vcf|
| <tt>jointSomaticNormalQuality</tt> | int          | no       | provided by the strelka variant caller (from QSI_NT or QSS_NT)|
| <tt>copyNumber</tt>                | int          | no       | provided by the SENECA CNV caller (from CN)|
| <tt>strandBias</tt>                | float        | no       | provided by GATK (from SB)|
| <tt>recalibratedQuality</tt>       | float        | no       | provided by the strelka variant caller (from VQSR)|

<a name="Samples" />
## Samples

```javascript
         "samples":[  
            {  
               "variantFreq":1,
               "totalDepth":36,
               "genotypeQuality":28,
               "alleleDepths":[  
                  0,
                  36
               ],
               "genotype":"1/1"
            },
            {  
               "variantFreq":0.8571,
               "totalDepth":39,
               "genotypeQuality":7,
               "alleleDepths":[  
                  4,
                  11,
                  13
               ],
               "genotype":"1/2"
            },
            {  
               "variantFreq":0.6136,
               "totalDepth":57,
               "genotypeQuality":12,
               "alleleDepths":[  
                  17,
                  27
               ],
               "genotype":"0/1",
               "failedFilter":"LowGQX", /* not in actual example */
               "copyNumber":3, /* not in actual example */
               "lossOfHeterozygosity":true /* not in actual example */
            }
         ],
```

| Field                         | Type         | Required | Notes |
|-------------------------------|--------------|----------|-------|
| <tt>samples</tt>              | object array | no       ||
| <tt>variantFreq</tt>          | float        | no       | Range: 0 - 1.0 |
| <tt>totalDepth</tt>           | int          | no       | non-negative integer values |
| <tt>alleleDepths</tt>         | int array    | no       | non-negative integer values |
| <tt>genotype</tt>             | string       | no       ||
| <tt>genotypeQuality</tt>      | int          | no       | non-negative integer values. Typically maxes out at 99. |	
| <tt>failedFilter</tt>         | string       | no       | Not typically used. Only used by Illumina vcf merging tools.|
| <tt>isEmpty</tt>              | bool         | yes*     | See the empty "sample sections" below.|
| <tt>copyNumber</tt>           | int          | no       | non-negative integer values|
| <tt>lossOfHeterozygosity</tt> | bool         | no       | true when CANVAS copy number and major chromosome count are equal.|

<a name="EmptySamples" />
### Empty samples

In the event that a sample does not contain any entries, we will create a sample object that contains the <tt>isEmpty</tt> key. This prevents an issue where sample ordering is preserved while indicating that a sample is intentionally empty.

```javascript
         "samples":[  
            {  
               "isEmpty":1,
            }
         ],
```

<a name="Variants" />
## Variants

```javascript
         "variants":[  
            {  
               "altAllele":"A",
               "refAllele":"G",
               "begin":48010488,
               "chromosome":"chr2",
               "end":48010488,
               "variantType":"SNV",
               "vid":"2:48010488:A",
               "isReferenceMinor":true, /* not in this example */ 
```

| Field                     | Type         | Required | Notes |
|---------------------------|--------------|----------|-------|
| <tt>variants</tt>         | object array | yes      ||
| <tt>altAllele</tt>        | string       | yes      | parsimonious representation of the alternate allele.|
| <tt>refAllele</tt>        | string       | yes      | parsimonious representation of the alternate allele.|
| <tt>chromosome</tt>       | string       | yes      ||
| <tt>begin</tt>            | int          | yes      | 1-based non-negative integer values. Range: 1 - 250 million.|
| <tt>end</tt>              | int          | yes      | 1-based non-negative integer values. Range: 1 - 250 million.|	
| <tt>phylopScore</tt>      | float        | no       | PhyloP conservation score. Range: -12.0 to 7.0|
| <tt>isReferenceMinor</tt> | bool         | no       | true when this is a reference minor allele|
| <tt>variantType</tt>      | string       | yes      | Any of the sequence alterations defined here.|
| <tt>vid</tt>              | string       | yes      | Illumina Variant IDentifier|

<a name="RegulatoryRegions" />
### Regulatory Regions

```javascript
               "regulatoryRegions":[  
                  {  
                     "id":"ENSR00001542175",
                     "type":"promoter",
                     "consequence":[  
                        "regulatory_region_variant"
                     ]
                  }
               ],
```

| Field                      | Type         | Required | Notes |
|----------------------------|--------------|----------|-------|
| <tt>regulatoryRegions</tt> | object array | no       ||
| <tt>id</tt>                | string       | yes      | parsimonious representation of the alternate allele.|
| <tt>type</tt>              | string       | yes      | parsimonious representation of the alternate allele.|
| <tt>consequence</tt>       | string array | yes      |Any of the following values:<br>• regulatory_region_variant<br>• regulatory_region_ablation<br>• regulatory_region_amplification<br>• regulatory_region_truncation|

<a name="dbSNP" />
### dbSNP

```javascript
               "dbsnp": 
                  {
                     "ids": ["rs1042821"]
                  },
```

| Field                      | Type         | Required | Notes |
|----------------------------|--------------|----------|-------|
| <tt>dbsnp</tt>             | object       | no       ||
| <tt>ids</tt>               | string array | yes      ||

<a name="EVS" />
### EVS (ESP)

```javascript
               "evs": {
                  "sampleCount": 5828,
                  "coverage": 10,
                  "allAf": 0.17965,
                  "afrAf": 0.193961,
                  "eurAf": 0.172432
               },
```

| Field                      | Type         | Required | Notes |
|----------------------------|--------------|----------|-------|
| <tt>evs</tt>               | object array | no       ||
| <tt>sampleCount</tt>       | int          | yes      ||
| <tt>coverage</tt>          | int          | yes      ||
| <tt>allAf</tt>             | float        | yes      ||
| <tt>afrAf</tt>             | float        | yes      ||
| <tt>eurAf</tt>             | float        | yes      ||

<a name="ExAC" />
### ExAC

```javascript
               "exac": {
                  "coverage": 26,
                  "allAf": 0.21409,
                  "afrAf": 0.266124,
                  "amrAf": 0.112603,
                  "easAf": 0.290489,
                  "finAf": 0.146317,
                  "nfeAf": 0.218846,
                  "sasAf": 0.225761,
                  "othAf": 0.221386,
                  "allAn": 91130,
                  "afrAn": 6388,
                  "amrAn": 9014,
                  "easAn": 6792,
                  "finAn": 5078,
                  "nfeAn": 48404,
                  "sasAn": 14790,
                  "othAn": 664,
                  "allAc": 19510,
                  "afrAc": 1700,
                  "amrAc": 1015,
                  "easAc": 1973,
                  "finAc": 743,
                  "nfeAc": 10593,
                  "sasAc": 3339,
                  "othAc": 147
               },
```

| Field                      | Type         | Required | Notes |
|----------------------------|--------------|----------|-------|
| <tt>exac</tt>              | object array | no       ||
| <tt>coverage</tt>          | int          | yes      | ExAC average coverage. Non-negative integer.|
| <tt>allAf</tt>             | float        | yes      | ExAC allele frequency for all populations. Range: 0 - 1.0|
| <tt>allAc</tt>             | int          | yes      | ExAC allele count for all populations.|
| <tt>allAn</tt>             | int          | yes      | ExAC allele number for all populations. Non-zero integer.|
| <tt>afrAf</tt>             | float        | yes      | ExAC allele frequency the African / African American population. Range: 0 - 1.0|
| <tt>afrAc</tt>             | int          | yes      | ExAC allele count for the African / African American population.|
| <tt>afrAn</tt>             | int          | yes      | ExAC allele number for the African / African American population. Non-zero integer.|
| <tt>amrAf</tt>             | float        | yes      | ExAC allele frequency for the Latino population. Range: 0 - 1.0|
| <tt>amrAc</tt>             | int          | yes      | ExAC allele count for the Latino population.|
| <tt>amrAn</tt>             | int          | yes      | ExAC allele number for the Latino population. Non-zero integer.|
| <tt>easAf</tt>             | float        | yes      | ExAC allele frequency for the East Asian population. Range: 0 - 1.0|
| <tt>easAc</tt>             | int          | yes      | ExAC allele count for the East Asian population.|
| <tt>easAn</tt>             | int          | yes      | ExAC allele number for the East Asian population. Non-zero integer.|
| <tt>finAf</tt>             | float        | yes      | ExAC allele frequency for the Finnish population. Range: 0 - 1.0|
| <tt>finAc</tt>             | int          | yes      | ExAC allele count for the Finnish population.|
| <tt>finAn</tt>             | int          | yes      | ExAC allele number for the Finnish population. Non-zero integer.|
| <tt>nfeAf</tt>             | float        | yes      | ExAC allele frequency for the Non-Finnish European population. Range: 0 - 1.0|
| <tt>nfeAc</tt>             | int          | yes      | ExAC allele count for the Non-Finnish European population.|
| <tt>nfeAn</tt>             | int          | yes      | ExAC allele number for the Non-Finnish European population. Non-zero integer.|
| <tt>othAf</tt>             | float        | yes      | ExAC allele frequency for the Other population. Range: 0 - 1.0|
| <tt>othAc</tt>             | int          | yes      | ExAC allele count for the Other population.|
| <tt>othAn</tt>             | int          | yes      | ExAC allele number for the Other population. Non-zero integer.|
| <tt>sasAf</tt>             | float        | yes      | ExAC allele frequency for the South Asian population. Range: 0 - 1.0|
| <tt>sasAc</tt>             | int          | yes      | ExAC allele count for the South Asian population.|
| <tt>sasAn</tt>             | int          | yes      | ExAC allele number for the South Asian population. Non-zero integer.|

<a name="GlobalAllele" />
### Global Allele

```javascript
               "globalAllele": {
                  "globalMajorAllele": "G",
                  "globalMajorAlleleFrequency": 0.7991,
                  "globalMinorAllele": "A",
                  "globalMinorAlleleFrequency": 0.2009
               },
```

| Field                               | Type         | Required | Notes |
|-------------------------------------|--------------|----------|-------|
| <tt>globalAllele</tt>               | object array | no       ||
| <tt>globalMajorAllele</tt>          | string       | yes      ||
| <tt>globalMajorAlleleFrequency</tt> | float        | yes      ||
| <tt>globalMinorAllele</tt>          | string       | yes      ||
| <tt>globalMinorAlleleFrequency</tt> | float        | yes      ||

<a name="1KG" />
### 1000 Genomes Project
<a name="ClinVar" />
### ClinVar
<a name="COSMIC" />
### COSMIC
<a name="Transcripts" />
### Transcripts
<a name="OMIM" />
## OMIM

```javascript
   "omim":[  
      {  
         "mimNumber":"191170",
         "hgnc":"TP53",
         "description":"Tumor protein p53",
         "phenotypes":[  
            {  
               "mimNumber":"202300",
               "phenotype":"Adrenal cortical carcinoma",
               "mapping":"molecular basis of the disorder is known",
               "inheritances":[  
                  "Autosomal recessive"
               ]
            },
            {  
               "mimNumber":"614740",
               "phenotype":"Basal cell carcinoma 7",
               "mapping":"molecular basis of the disorder is known",
               "comments":"contribute to susceptibility to multifactorial disorders or to susceptibility to infection"
            },
            {  
               "mimNumber":"114480",
               "phenotype":"Breast cancer",
               "mapping":"molecular basis of the disorder is known",
               "inheritances":[  
                  "Autosomal dominant"
               ]
            },
            {  
               "mimNumber":"137800",
               "phenotype":"Glioma susceptibility 1",
               "mapping":"molecular basis of the disorder is known",
               "inheritances":[  
                  "Autosomal dominant",
                  "Somatic mutation"
               ],
               "comments":"contribute to susceptibility to multifactorial disorders or to susceptibility to infection"
            },
            {  
               "description":"Chromosome 1p36 deletion syndrome",
               "mimNumber":607872,
               "referenceName":"chr1",
               "referenceBegin":12700000,
               "referenceEnd":28000000,
               "phenotypes":[  
                  {  
                     "mimNumber":607872,
                     "phenotype":"Chromosome 1p36 deletion syndrome",
                     "mapping":"disorder is a chromosome deletion or duplication syndrome"
                  }
               ]
            }
         ]
      }
   ]
}
```

| Field                  | Type         | Required | Notes |
|------------------------|--------------|----------|-------|
| <tt>omim</tt>          | object array | no       ||
| <tt>mimNumber</tt>     | int          | yes      ||
| <tt>hgnc</tt>          | string       | yes      ||
| <tt>description</tt>   | string       | yes      ||
| <tt>phenotypes</tt>    | object array | no       ||
| • <tt>mimNumber</tt>   | int          | yes      ||
| • <tt>phenotype</tt>   | string       | yes      ||
| • <tt>mapping</tt>     | string       | yes      ||
| • <tt>inheritance</tt> | string array | yes      ||
| • <tt>comments</tt>    | string       | yes      ||

<a name="ReferenceNoCall" />
# Reference No-Call Support

Let's assume that we want to annotate the following reference no-call vcf line:

```javascript
chr1    10243   .       A       .       .       LowGQX  END=10247;BLOCKAVG_min30p3a     GT:GQX:DP:DPF   0/0:5:2:1
```

We would encode the vcf line as the following JSON line:

```javascript
{  
   "positions":[  
      {  
         "chromosome":"chr1",
         "refAllele":"A",
         "position":10243,
         "filters":[  
            "LowGQX"
         ],
         "samples":[  
            {  
               "totalDepth":2,
               "genotypeQuality":5,
               "genotype":"0/0"
            }
         ],
         "variants":[  
            {  
               "refAllele":"A",
               "begin":10243,
               "chromosome":"chr1",
               "end":10247,
               "variantType":"reference_no_call",
               "vid":"1:10243:10247:NC"
            }
         ]
      }
   ]
}
```

<a name="Consequences" />
# Consequences

The consequences provided in the JSON schema are from the Sequence Ontology web site. At the moment Nirvana supports the following consequences:

1. 3_prime_UTR_variant
1. 5_prime_UTR_variant
1. coding_sequence_variant
1. copy_number_gain
1. copy_number_loss
1. copy_number_variation
1. downstream_gene_variant
1. feature_elongation
1. feature_truncation
1. frameshift_variant
1. incomplete_terminal_codon_variant
1. inframe_deletion
1. inframe_insertion
1. intergenic_variant
1. intron_variant
1. mature_miRNA_variant
1. missense_variant
1. NMD_transcript_variant
1. non_coding_transcript_exon_variant
1. non_coding_transcript_variant
1. protein_altering_variant
1. regulatory_region_ablation
1. regulatory_region_amplification
1. regulatory_region_variant
1. splice_acceptor_variant
1. splice_donor_variant
1. splice_region_variant
1. start_lost
1. stop_gained
1. stop_lost
1. stop_retained_variant
1. synonymous_variant
1. transcript_ablation
1. transcript_amplification
1. transcript_truncation
1. upstream_gene_variant