# Installing

Nirvana is written in C# using [.NET Core](https://www.microsoft.com/net/download/core) (an amazing runtime environment that currently runs on Windows, Linux, Mac OS X, and in Docker images). Once .NET Core has been downloaded, all you need to do is grab the source, compile it, and grab the data files.

**NOTE:** Nirvana 2.0.1 uses .NET Core 2.0 or later. Please make sure that you have the most current runtime from the [.NET Core 2.0 downloads](https://www.microsoft.com/net/download/core) page.

# Downloading the data files

Nirvana uses two different sets of files, **cache files** and **supplementary annotation** files. Cache files contain all the gene models and data that's associated with them, such as protein function prediction methods like SIFT and PolyPhen. The cache files are used by the core annotation engine. Supplementary annotation files contain data from external data sources such as the 1000 Genomes Project, dbSNP, ClinVar, etc.

Here are the relative file sizes for each of the data sets (cache v24, SA v41):

| Type  | Description              | Genome Assembly | Disk Space |
|-------|--------------------------|-----------------|------------|
| Cache | Ensembl                  | GRCh37          | 0.58 GB    |
| Cache | RefSeq                   | GRCh37          | 0.39 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh37          | 0.94 GB    |
| Cache | Ensembl                  | GRCh38          | 0.59 GB    |
| Cache | RefSeq                   | GRCh38          | 0.40 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh38          | 0.96 GB    |
| SA    | Supplementary annotation | GRCh37          | 19.5 GB    |
| SA    | Supplementary annotation | GRCh38          | 19.5 GB    |

For example, if you're only interested in using Ensembl transcripts with GRCh37 and in supplementary annotations, you would need 20.1 GB of disk space.

## Download Link

For the moment, our data files are located on the Box content management platform. Please download the Nirvana data files for v2.0.3 here: 

| Description/Link                                                                         | Version | Genome Assembly | Disk Space |
|-------------------------------------------------------------------------------------|---------|-----------------|------------|
| [Cache](https://illumina-annotation.s3.amazonaws.com/Cache/v24.tar.gz) | 24      | GRCh37 & GRCh38 | 3.9 GB     |
| [References](https://illumina-annotation.s3.amazonaws.com/References/v5.tar.gz) | 5 | GRCh37 & GRCh38 | 1.3 GB | 
| [SupplementaryDatabase GRCh37](https://illumina-annotation.s3.amazonaws.com/SA/41/v41_GRCh37.tar.gz) | 41 | GRCh37 | 19.5 GB |
| [SupplementaryDatabase GRCh38](https://illumina-annotation.s3.amazonaws.com/SA/41/v41_GRCh38.tar.gz) | 41 | GRCh38 | 19.5 GB |

At the moment, the versions for the reference, cache, and supplementary annotation database files are tightly coupled with the Nirvana release version. I.e. when running Nirvana 2.0.1, you would only need to download the cache files for v24 and the supplementary annotation files for v40.

| Release | Reference version | Cache version | SA version |
|---------|-------------------|---------------|------------|
| 1.4.2   | 5                 | 22            | 32.4       |
| 1.5.4   | 5                 | 24            | 36         |
| 1.6.2   | 5                 | 24            | 39         |
| 2.0.1   | 5                 | 24            | 40         |
| 2.0.3   | 5                 | 24            | 41         |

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

# In addition to downloading the Nirvana data files, make sure you have .NET Core 2.0
# installed on your computer:
# https://www.microsoft.com/net/download/core

NIRVANA_ROOT=~/Nirvana
NIRVANA_BIN=$NIRVANA_ROOT/bin/Release/netcoreapp2.0/Nirvana.dll
DATA_DIR=$NIRVANA_ROOT/Data

CACHE_DIR=$DATA_DIR/Cache/24/GRCh37
SA_DIR=$DATA_DIR/SupplementaryDatabase/41
REF_DIR=$DATA_DIR/References/5

CACHE_TGZ=$DATA_DIR/v24.tar.gz
REF_TGZ=$DATA_DIR/v5.tar.gz
SD_GRCH37_TGZ=$DATA_DIR/v41_GRCh37.tar.gz
SD_GRCH38_TGZ=$DATA_DIR/v41_GRCh38.tar.gz

CACHE_TEST=$CACHE_DIR/Ensembl84.transcripts.ndb
SD_GRCH37_TEST=$SA_DIR/GRCh37/chr1.nsa
SD_GRCH38_TEST=$SA_DIR/GRCh38/chr1.nsa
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

URL_LIST=""

if [ ! -f $REF_TEST ]
then
	URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/References/v5.tar.gz"
fi

if [ ! -f $CACHE_TEST ]
then
    URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/Cache/v24.tar.gz"
fi

if [ ! -f $SD_GRCH37_TEST ]
then
    URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/SA/40/v40_GRCh37.tar.gz"
fi

if [ ! -f $SD_GRCH38_TEST ]
then
    URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/SA/40/v40_GRCh38.tar.gz"
fi

if [ ! -z "$URL_LIST" ]
then
	echo "- downloading data files in parallel... "
	echo $URL_LIST | xargs -n 1 -P 8 wget -qcP Data
	echo "finished."
fi

# =====================
# unpack the data files
# =====================

unpack_file() {
	if [ -f $3 ]
	then
		echo "- unpacking $1 files:"
		pushd $2
		tar xfz $3
		popd
		rm $3
	fi
}

unpack_file "reference" $DATA_DIR $REF_TGZ
unpack_file "cache" $DATA_DIR $CACHE_TGZ
unpack_file "supplementary annotation GRCh37" $SA_DIR $SD_GRCH37_TGZ
unpack_file "supplementary annotation GRCh38" $SA_DIR $SD_GRCH38_TGZ

# =============
# build Nirvana
# =============

if [ ! -f $NIRVANA_BIN ]
then
    pushd Nirvana
    dotnet restore
    dotnet build -c Release
    popd
fi

# ==============================
# run Nirvana on a test VCF file
# ==============================

# download a test vcf file
if [ ! -f HiSeq.10000.vcf ]
then
    wget https://github.com/samtools/htsjdk/raw/master/src/test/resources/htsjdk/variant/HiSeq.10000.vcf
fi

# analyze it with Nirvana
dotnet $NIRVANA_BIN -c $CACHE_DIR/Ensembl84 --sd $SA_DIR/GRCh37 -r $REF_TEST -i HiSeq.10000.vcf -o HiSeq.10000.annotated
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
dotnet bin/Release/netcoreapp2.0/Nirvana.dll \
     -c Cache/latest/GRCh37/Ensembl84 \
     --sd SupplementaryDatabase/latest/GRCh37 \
     -r References/latest/Homo_sapiens.GRCh37.Nirvana.dat \
     -i Data/NA12878/NA12878.vcf \
     -o NA12878
```

When running Nirvana, performance metrics are shown as it evaluates each chromosome in the input VCF file:

```
---------------------------------------------------------------------------
Nirvana                                             (c) 2017 Illumina, Inc.
Stromberg, Roy, Lajugie, Jiang, Li, and Kang                          2.0.3
---------------------------------------------------------------------------

---------------------------------------------------------------------------
reference:  00:00:00.0                                                 chrM
cache & sa: 00:00:00.0
annotation: 00:00:00.0 (1,604 variants/s)
---------------------------------------------------------------------------
reference:  00:00:44.7                                                 chr1
cache & sa: 00:00:44.7
annotation: 00:00:44.7 (6,542 variants/s)
---------------------------------------------------------------------------
reference:  00:00:44.6                                                 chr2
cache & sa: 00:00:44.6
annotation: 00:00:44.6 (6,862 variants/s)
---------------------------------------------------------------------------
reference:  00:00:39.0                                                 chr3
cache & sa: 00:00:39.0
annotation: 00:00:39.0 (6,449 variants/s)
---------------------------------------------------------------------------
reference:  00:00:36.9                                                 chr4
cache & sa: 00:00:36.9
annotation: 00:00:36.9 (7,285 variants/s)
---------------------------------------------------------------------------
reference:  00:00:32.4                                                 chr5
cache & sa: 00:00:32.4
annotation: 00:00:32.4 (7,057 variants/s)
---------------------------------------------------------------------------
reference:  00:00:31.2                                                 chr6
cache & sa: 00:00:31.2
annotation: 00:00:31.2 (7,517 variants/s)
---------------------------------------------------------------------------
reference:  00:00:30.4                                                 chr7
cache & sa: 00:00:30.4
annotation: 00:00:30.4 (6,791 variants/s)
---------------------------------------------------------------------------
reference:  00:00:28.4                                                 chr8
cache & sa: 00:00:28.4
annotation: 00:00:28.4 (6,875 variants/s)
---------------------------------------------------------------------------
reference:  00:00:22.1                                                 chr9
cache & sa: 00:00:22.1
annotation: 00:00:22.1 (7,164 variants/s)
---------------------------------------------------------------------------
reference:  00:00:25.1                                                chr10
cache & sa: 00:00:25.1
annotation: 00:00:25.1 (7,401 variants/s)
---------------------------------------------------------------------------
reference:  00:00:27.3                                                chr11
cache & sa: 00:00:27.3
annotation: 00:00:27.3 (6,792 variants/s)
---------------------------------------------------------------------------
reference:  00:00:25.8                                                chr12
cache & sa: 00:00:25.8
annotation: 00:00:25.8 (6,923 variants/s)
---------------------------------------------------------------------------
reference:  00:00:17.9                                                chr13
cache & sa: 00:00:17.9
annotation: 00:00:17.9 (8,080 variants/s)
---------------------------------------------------------------------------
reference:  00:00:18.2                                                chr14
cache & sa: 00:00:18.2
annotation: 00:00:18.2 (6,521 variants/s)
---------------------------------------------------------------------------
reference:  00:00:17.6                                                chr15
cache & sa: 00:00:17.6
annotation: 00:00:17.6 (6,268 variants/s)
---------------------------------------------------------------------------
reference:  00:00:19.7                                                chr16
cache & sa: 00:00:19.7
annotation: 00:00:19.7 (5,881 variants/s)
---------------------------------------------------------------------------
reference:  00:00:17.9                                                chr17
cache & sa: 00:00:17.9
annotation: 00:00:17.9 (5,671 variants/s)
---------------------------------------------------------------------------
reference:  00:00:15.6                                                chr18
cache & sa: 00:00:15.6
annotation: 00:00:15.6 (7,092 variants/s)
---------------------------------------------------------------------------
reference:  00:00:15.0                                                chr19
cache & sa: 00:00:15.0
annotation: 00:00:15.0 (5,103 variants/s)
---------------------------------------------------------------------------
reference:  00:00:11.3                                                chr20
cache & sa: 00:00:11.3
annotation: 00:00:11.3 (6,859 variants/s)
---------------------------------------------------------------------------
reference:  00:00:07.9                                                chr21
cache & sa: 00:00:07.9
annotation: 00:00:07.9 (7,372 variants/s)
---------------------------------------------------------------------------
reference:  00:00:08.3                                                chr22
cache & sa: 00:00:08.3
annotation: 00:00:08.3 (6,107 variants/s)
---------------------------------------------------------------------------
reference:  00:00:20.5                                                 chrX
cache & sa: 00:00:20.5
annotation: 00:00:20.5 (5,630 variants/s)
---------------------------------------------------------------------------
reference:  00:00:00.4                                                 chrY
cache & sa: 00:00:00.4

Peak memory usage: 1.011 GB
Time: 00:09:22.7
```