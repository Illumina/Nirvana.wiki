# Installing

Nirvana is written in C# using [.NET Core](https://www.microsoft.com/net/download/core) (an amazing runtime environment that currently runs on Windows, Linux, Mac OS X, and in Docker images). Once .NET Core has been downloaded, all you need to do is grab the source, compile it, and grab the data files.

**NOTE:** Nirvana 1.5.4 uses .NET Core 1.1 RC3 or later. Please make sure that you have the most current runtime from the [.NET Core 1.1 RC4 downloads](https://github.com/dotnet/core/blob/master/release-notes/rc4-download.md) page.

# Downloading the data files

Nirvana uses two different sets of files, **cache files** and **supplementary annotation** files. Cache files contain all the gene models and data that's associated with them, such as protein function prediction methods like SIFT and PolyPhen. The cache files are used by the core annotation engine. Supplementary annotation files contain data from external data sources such as the 1000 Genomes Project, dbSNP, ClinVar, etc.

Here are the relative file sizes for each of the data sets (cache v24, SA v36):

| Type  | Description              | Genome Assembly | Disk Space |
|-------|--------------------------|-----------------|------------|
| Cache | Ensembl                  | GRCh37          | 0.58 GB    |
| Cache | RefSeq                   | GRCh37          | 0.39 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh37          | 0.94 GB    |
| Cache | Ensembl                  | GRCh38          | 0.59 GB    |
| Cache | RefSeq                   | GRCh38          | 0.40 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh38          | 0.96 GB    |
| SA    | Supplementary annotation | GRCh37          | 11.2 GB    |
| SA    | Supplementary annotation | GRCh38          | 10.4 GB    |

For example, if you're only interested in using Ensembl transcripts with GRCh37 and in supplementary annotations, you would need 11.8 GB of disk space.

## Download Link

For the moment, our data files are located on the Box content management platform. Please download the Nirvana data files for v1.5.4 here: 

| Description/Link                                                                         | Version | Genome Assembly | Disk Space |
|-------------------------------------------------------------------------------------|---------|-----------------|------------|
| [Cache](https://illumina.box.com/shared/static/y0fpr9vnq71sipxbi5x5i48e2oxvm3gj.gz) | 24      | GRCh37 & GRCh38 | 3.9 GB     |
| [References](https://illumina.box.com/shared/static/puz40mc6hhntpooohrwm4lj639jucwus.gz) | 5 | GRCh37 & GRCh38 | 1.3 GB | 
| [SupplementaryDatabase GRCh37 part 1](https://illumina.box.com/shared/static/7r5x2z1qsumgjl4a8vcoi3fnld6b1wut.gz) | 36 | GRCh37 | 2.9 GB |
| [SupplementaryDatabase GRCh37 part 2](https://illumina.box.com/shared/static/mjgezyze0p68r3iixt1z8f0e4s9gioxj.gz) | 36 | GRCh37 | 2.7 GB |
| [SupplementaryDatabase GRCh38 part 1](https://illumina.box.com/shared/static/jgjrw8xhp4hq7irascxa1o9x2yokrtxg.gz) | 36 | GRCh38 | 2.8 GB |
| [SupplementaryDatabase GRCh38 part 2](https://illumina.box.com/shared/static/5opyy3cfgwevyubablp2lu4edz255u0x.gz) | 36 | GRCh38 | 2.6 GB |

Annotation data files for older versions of Nirvana can be found here:
[https://illumina.box.com/v/NirvanaData](https://illumina.box.com/v/NirvanaData)

At the moment, the versions for the reference, cache, and supplementary annotation database files are tightly coupled with the Nirvana release version. I.e. when running Nirvana 1.5.4, you would only need to download the cache files for v24 and the supplementary annotation files for v36.

| Release | Reference version | Cache version | SA version |
|---------|-------------------|---------------|------------|
| 1.4.2   | 5                 | 22            | 32.4       |
| 1.5.4   | 5                 | 24            | 36         |

# Quick Start

The following script contains all the details required to download Nirvana, compile it, and start annotating a test file: 

| Description/Link                                                                                 | Disk Space |
|--------------------------------------------------------------------------------------------------|------------|
| [TestNirvana.sh](https://raw.githubusercontent.com/wiki/Illumina/Nirvana/scripts/TestNirvana.sh) | 4 KB       |

We have verified that Nirvana works on Windows, Linux, and Mac OS X. **NOTE:** Mac OS X users may need to install wget via [brew](http://brew.sh/):

```Bash
brew install wget
```

.NET core binaries are also available on [our Releases page](https://github.com/Illumina/Nirvana/releases).

```Bash
#!/bin/bash

# adjust these paths to reflect where you have downloaded the Nirvana data files
# In this example, we assume that the Cache, References, and SupplementaryDatabase
# folders have been downloaded into the NIRVANA_ROOT folder.

# In addition to downloading the Nirvana data files, make sure you have .NET Core 1.1
# RC4 installed on your computer:
# https://github.com/dotnet/core/blob/master/release-notes/rc4-download.md

NIRVANA_ROOT=~/Nirvana
NIRVANA_BIN=$NIRVANA_ROOT/bin/Release/netcoreapp1.1/Nirvana.dll
DATA_DIR=$NIRVANA_ROOT/Data

CACHE_DIR=$DATA_DIR/Cache/24/GRCh37
SA_DIR=$DATA_DIR/SupplementaryDatabase/36
REF_DIR=$DATA_DIR/References/5

CACHE_TGZ=$DATA_DIR/Cache_24.tar.gz
REF_TGZ=$DATA_DIR/References_5.tar.gz
SD_GRCH37_1_TGZ=$SA_DIR/SD_36_GRCh37_part1.tar.gz
SD_GRCH37_2_TGZ=$SA_DIR/SD_36_GRCh37_part2.tar.gz
SD_GRCH38_1_TGZ=$SA_DIR/SD_36_GRCh38_part1.tar.gz
SD_GRCH38_2_TGZ=$SA_DIR/SD_36_GRCh38_part2.tar.gz

CACHE_TEST=$CACHE_DIR/Ensembl84.transcripts.ndb
SD_TEST=$SA_DIR/GRCh37/chr1.nsa
REF_TEST=$REF_DIR/Homo_sapiens.GRCh37.Nirvana.dat

# download the Nirvana source
if [ ! -d $NIRVANA_ROOT ]
then
    git clone https://github.com/Illumina/Nirvana.git $NIRVANA_ROOT
fi

cd $NIRVANA_ROOT

# create the data directories
if [ ! -d Data ]
then
    mkdir -p Data/Cache Data/References $SA_DIR 
fi

# ==============================
# download all of the data files
# ==============================

HASDOWNLOADS=false

if [ ! -f $CACHE_TEST ]
then
    echo "- starting cache download (v24 - 3.9 GB)"
    wget --content-disposition -qc -P Data https://illumina.box.com/shared/static/y0fpr9vnq71sipxbi5x5i48e2oxvm3gj.gz &
    HASDOWNLOADS=true
fi

if [ ! -f $SD_TEST ]
then
    echo "- starting supplementary annotation download (v36 - 11 GB)"
    wget --content-disposition -qc -P Data/SupplementaryDatabase/36 https://illumina.box.com/shared/static/7r5x2z1qsumgjl4a8vcoi3fnld6b1wut.gz  &
    wget --content-disposition -qc -P Data/SupplementaryDatabase/36 https://illumina.box.com/shared/static/mjgezyze0p68r3iixt1z8f0e4s9gioxj.gz  &
    wget --content-disposition -qc -P Data/SupplementaryDatabase/36 https://illumina.box.com/shared/static/jgjrw8xhp4hq7irascxa1o9x2yokrtxg.gz  &
    wget --content-disposition -qc -P Data/SupplementaryDatabase/36 https://illumina.box.com/shared/static/5opyy3cfgwevyubablp2lu4edz255u0x.gz  &
    HASDOWNLOADS=true
fi

if [ ! -f $REF_TEST ]
then
    echo "- starting reference download (v5 - 1.3 GB)"
    wget --content-disposition -qc -P Data https://illumina.box.com/shared/static/puz40mc6hhntpooohrwm4lj639jucwus.gz &
    HASDOWNLOADS=true
fi

wait

# =====================
# unpack the data files
# =====================

if [ HASDOWNLOADS=true ]
then
    echo "- downloads completed."

    pushd $DATA_DIR > /dev/null
    
    if [ -f $CACHE_TGZ ]
    then
	echo -n "- unpacking cache files... "
	tar xfz $CACHE_TGZ
	echo "finished."
	rm $CACHE_TGZ
    fi

    if [ -f $REF_TGZ ]
    then
	echo -n "- unpacking reference files... "
	tar xfz $REF_TGZ
	echo "finished."
	rm $REF_TGZ
    fi

    popd > /dev/null
    pushd $SA_DIR > /dev/null

    if [ -f $SD_GRCH37_1_TGZ ]
    then
	echo -n "- unpacking supplementary annotation files... "
	tar xfz $SD_GRCH37_1_TGZ
	tar xfz $SD_GRCH37_2_TGZ
	tar xfz $SD_GRCH38_1_TGZ
	tar xfz $SD_GRCH38_2_TGZ
	echo "finished."
	
	rm $SD_GRCH37_1_TGZ
	rm $SD_GRCH37_2_TGZ
	rm $SD_GRCH38_1_TGZ
	rm $SD_GRCH38_2_TGZ
    fi
    
    popd > /dev/null
fi

# build Nirvana
if [ ! -f $NIRVANA_BIN ]
then
    pushd Nirvana
    dotnet restore
    dotnet build -c Release
    popd
fi

# download a test vcf file
if [ ! -f HiSeq.10000.vcf ]
then
    wget https://github.com/samtools/htsjdk/raw/master/src/test/resources/htsjdk/variant/HiSeq.10000.vcf
fi

# analyze it with Nirvana
dotnet $NIRVANA_BIN -c $CACHE_DIR/Ensembl84 --sd $SA_DIR -r $REF_TEST -i HiSeq.10000.vcf -o HiSeq.10000.annotated
```

# Running Nirvana

Once you have downloaded the data sets, all you need to do is specify the following:

* cache prefix (-c)
* supplementary annotation directory (--sd)
* compressed reference file (-r)
* input VCF filename (-i)
* output filename prefix (-o)

The following command-line specifies all of these parameters:

```Bash
dotnet Releases/latest/Nirvana.dll \
     -c Cache/latest/GRCh37/Ensembl84 \
     --sd SupplementaryDatabase/latest/GRCh37 \
     -r References/latest/Homo_sapiens.GRCh37.Nirvana.dat \
     -i Data/NA12878/NA12878.vcf \
     -o NA12878
```

When running Nirvana, performance metrics are shown as it evaluates each chromosome in the input VCF file:

```
---------------------------------------------------------------------------
Nirvana                                             (c) 2016 Illumina, Inc.
Stromberg, Roy, Lajugie, and Jiang                                    1.4.2
---------------------------------------------------------------------------

Running Nirvana on Mother.vcf.gz:
---------------------------------------------------------------------------
reference:  00:00:00.0                                                 chrM
cache & sa: 00:00:00.0
annotation: 00:00:00.0 (2,397 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                 chr1
cache & sa: 00:00:00.7
annotation: 00:00:36.8 (7,951 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.3                                                 chr2
cache & sa: 00:00:01.6
annotation: 00:00:40.3 (7,581 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                 chr3
cache & sa: 00:00:01.6
annotation: 00:00:33.9 (7,409 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.2                                                 chr4
cache & sa: 00:00:00.7
annotation: 00:00:33.8 (7,958 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                 chr5
cache & sa: 00:00:00.7
annotation: 00:00:29.4 (7,787 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.3                                                 chr6
cache & sa: 00:00:00.8
annotation: 00:00:31.8 (7,364 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                 chr7
cache & sa: 00:00:00.7
annotation: 00:00:27.3 (7,578 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.4                                                 chr8
cache & sa: 00:00:01.0
annotation: 00:00:25.3 (7,724 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.3                                                 chr9
cache & sa: 00:00:01.1
annotation: 00:00:20.5 (7,701 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.3                                                chr10
cache & sa: 00:00:01.3
annotation: 00:00:23.4 (7,927 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                chr11
cache & sa: 00:00:01.1
annotation: 00:00:24.9 (7,429 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                chr12
cache & sa: 00:00:00.9
annotation: 00:00:24.7 (7,238 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr13
cache & sa: 00:00:00.4
annotation: 00:00:16.3 (8,869 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                chr14
cache & sa: 00:00:00.4
annotation: 00:00:15.7 (7,570 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr15
cache & sa: 00:00:00.6
annotation: 00:00:15.6 (7,102 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.2                                                chr16
cache & sa: 00:00:00.8
annotation: 00:00:17.4 (6,662 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr17
cache & sa: 00:00:00.9
annotation: 00:00:15.1 (6,706 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr18
cache & sa: 00:00:00.5
annotation: 00:00:13.2 (8,386 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr19
cache & sa: 00:00:01.1
annotation: 00:00:12.9 (5,933 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr20
cache & sa: 00:00:00.4
annotation: 00:00:10.5 (7,390 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr21
cache & sa: 00:00:00.1
annotation: 00:00:06.7 (8,660 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                chr22
cache & sa: 00:00:00.4
annotation: 00:00:07.6 (6,676 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.1                                                 chrX
cache & sa: 00:00:00.9
annotation: 00:00:15.3 (7,538 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.0                                                 chrY
cache & sa: 00:00:00.0
annotation: 00:00:00.4 (7,519 variants/s)

Peak memory usage: 864.6 MB
Time: 00:09:04.2
```