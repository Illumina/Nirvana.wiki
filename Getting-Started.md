# Running Nirvana

In the following command-line, we're specifying a number of items:

| argument | value | description |
|:--------:|-------|-------------|
| -d   | Cache/latest/GRCh37/Ensembl/84                    | Use the latest cache files corresponding to Ensembl transcripts from release 84 |
| --sd | SupplementaryDatabase/latest/GRCh37               | Use the latest supplementary annotation files for GRCh37 |
| -r   | References/latest/Homo_sapiens.GRCh37.Nirvana.dat | Use the latest compressed reference file for GRCh37 |
| -i   | Data/NA12878/NA12878.vcf                          | The input VCF file |
| -o   | NA12878                                           | The output file stub<br />(e.g. NA12878.json.gz, NA12878.vcf.gz, etc,) |

```
mono Releases/latest/Nirvana.exe -d Cache/latest/GRCh37/Ensembl/84 \
     --sd SupplementaryDatabase/latest/GRCh37 \
     -r References/latest/Homo_sapiens.GRCh37.Nirvana.dat \
     -i Data/NA12878/NA12878.vcf -o NA12878
  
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