# Downloading the data files

Nirvana uses two different sets of files, **cache files** and **supplementary annotation** files. Cache files contain all the gene models and data that's associated with them, such as protein function prediction methods like SIFT and PolyPhen. The cache files are used by the core annotation engine. Supplementary annotation files contain data from external data sources such as the 1000 Genomes Project, dbSNP, ClinVar, etc.

Here are the relative file sizes for each of the data sets:

| Type  | Description              | Genome Assembly | Disk Space |
|-------|--------------------------|-----------------|------------|
| Cache | Ensembl                  | GRCh37          | 1.42 GB    |
| Cache | RefSeq                   | GRCh37          | 0.96 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh37          | 1.61 GB    |
| Cache | Ensembl                  | GRCh38          | 1.41 GB    |
| Cache | RefSeq                   | GRCh38          | 1.08 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh38          | 1.70 GB    |
| SA    | Supplementary annotation | GRCh37          | 13.5 GB    |
| SA    | Supplementary annotation | GRCh38          | 12.4 GB    |

For example, if you're only interested in using Ensembl transcripts with GRCh37 and in supplementary annotations, you would need 14.9 GB of disk space.

## Installing

Nirvana is written in C# and targeted for 64-bit operating systems.

### Linux

Many Linux distributions already have mono installed. If you need to install it, however, please refer to the [Install Mono on Linux](http://www.mono-project.com/docs/getting-started/install/linux/) page.

For example, the following should suffice on Ubuntu:

```Bash
sudo apt-get install mono-complete
```

### Windows

No additional dependencies are required. Nirvana can be executed at the command-line.

# Running Nirvana

Now that we have downloaded the data sets, all we need to do is specify the following:

* cache directory (-d)
* supplementary annotation directory (--sd)
* compressed reference file (-r)
* input VCF filename (-i)
* output filename prefix (-o)

The following command-line specifies all of these parameters:

```Bash
mono Releases/latest/Nirvana.exe \
     -d Cache/latest/GRCh37/Ensembl/84 \
     --sd SupplementaryDatabase/latest/GRCh37 \
     -r References/latest/Homo_sapiens.GRCh37.Nirvana.dat \
     -i Data/NA12878/NA12878.vcf \
     -o NA12878
```

When running Nirvana, performance metrics are shown as it evaluates each chromosome in the input VCF file:

```
---------------------------------------------------------------------------
Nirvana                                             (c) 2015 Illumina, Inc.
Stromberg, Roy, Lajugie, and Jiang                        v1.4.0-2-g98a1ad1
---------------------------------------------------------------------------
 
Running Nirvana on NA12878.vcf:
---------------------------------------------------------------------------
reference:  00:00:00.8                                                 chr1
cache & sa: 00:00:02.2
annotation: 00:00:00.1 (212 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.6                                                 chr3
cache & sa: 00:00:01.4
annotation: 00:00:00.1 (1,090 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.3                                                 chr4
cache & sa: 00:00:01.0
annotation: 00:00:00.2 (1,558 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.5                                                 chr7
cache & sa: 00:00:00.8
annotation: 00:00:00.3 (733 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.6                                                 chr9
cache & sa: 00:00:00.5
annotation: 00:00:00.0 (107 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.2                                                chr10
cache & sa: 00:00:01.2
annotation: 00:00:00.1 (9 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                chr12
cache & sa: 00:00:01.6
annotation: 00:00:00.0 (608 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.4                                                chr14
cache & sa: 00:00:01.0
annotation: 00:00:00.1 (7 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                chr17
cache & sa: 00:00:01.4
annotation: 00:00:06.5 (498 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.2                                                chr19
cache & sa: 00:00:00.9
 
Peak memory usage: 0.980 GB
Time: 00:00:50.5
```