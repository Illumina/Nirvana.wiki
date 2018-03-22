# Installing

Nirvana is written in C# using [.NET Core](https://www.microsoft.com/net/download/core) (an amazing runtime environment that currently runs on Windows, Linux, Mac OS X, and in Docker images). Once .NET Core has been downloaded, all you need to do is grab the source, compile it, and grab the data files.

**NOTE:** Nirvana 2.0.5 uses .NET Core 2.0 or later. Please make sure that you have the most current runtime from the [.NET Core 2.0 downloads](https://www.microsoft.com/net/download/core) page.

# Downloading the data files

Nirvana uses two different sets of files, **cache files** and **supplementary annotation** files. Cache files contain all the gene models and data that's associated with them, such as protein function prediction methods like SIFT and PolyPhen. The cache files are used by the core annotation engine. Supplementary annotation files contain data from external data sources such as the 1000 Genomes Project, dbSNP, ClinVar, etc.

Here are the relative file sizes for each of the data sets (cache v26, SA v44):

| Type  | Description              | Genome Assembly | Disk Space |
|-------|--------------------------|-----------------|------------|
| Cache | Ensembl                  | GRCh37          | 0.58 GB    |
| Cache | RefSeq                   | GRCh37          | 0.39 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh37          | 0.99 GB    |
| Cache | Ensembl                  | GRCh38          | 0.59 GB    |
| Cache | RefSeq                   | GRCh38          | 0.40 GB    |
| Cache | Both Ensembl & RefSeq    | GRCh38          | 1.03 GB    |
| SA    | Supplementary annotation | GRCh37          | 22.1 GB    |
| SA    | Supplementary annotation | GRCh38          | 24.8 GB    |

For example, if you're only interested in using Ensembl transcripts with GRCh37 and in supplementary annotations, you would need 22.7 GB of disk space.

## Download Link

Please download the Nirvana data files for v2.0.5 here: 

| Description/Link                                                                         | Version | Genome Assembly | Disk Space |
|-------------------------------------------------------------------------------------|---------|-----------------|------------|
| [Cache](https://illumina-annotation.s3.amazonaws.com/Cache/v26.tar.gz) | 26      | GRCh37 & GRCh38 | 4.3 GB     |
| [References](https://illumina-annotation.s3.amazonaws.com/References/v5.tar.gz) | 5 | GRCh37 & GRCh38 | 1.3 GB | 
| [SupplementaryDatabase GRCh37](https://illumina-annotation.s3.amazonaws.com/SA/44/v44_GRCh37.tar.gz) | 44 | GRCh37 | 21.0 GB |
| [SupplementaryDatabase GRCh38](https://illumina-annotation.s3.amazonaws.com/SA/44/v44_GRCh38.tar.gz) | 44 | GRCh38 | 23.8 GB |

At the moment, the versions for the reference, cache, and supplementary annotation database files are tightly coupled with the Nirvana release version. I.e. when running Nirvana 2.0.1, you would only need to download the cache files for v24 and the supplementary annotation files for v40.

| Release | Reference version | Cache version | SA version |
|---------|-------------------|---------------|------------|
| 1.4.2   | 5                 | 22            | 32.4       |
| 1.5.4   | 5                 | 24            | 36         |
| 1.6.2   | 5                 | 24            | 39         |
| 2.0.1   | 5                 | 24            | 40         |
| 2.0.3   | 5                 | 24            | 41         |
| 2.0.4   | 5                 | 26            | 43         |
| 2.0.5   | 5                 | 26            | 44         |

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
NIRVANA_TAG=v2.0.5

# just change this to GRCh38 if you want to set everything up for hg38
GENOME_ASSEMBLY=GRCh37
SA_VERSION=44
CACHE_VERSION=26
REF_VERSION=5

CACHE_DIR=$DATA_DIR/Cache/$CACHE_VERSION/$GENOME_ASSEMBLY
SA_DIR=$DATA_DIR/SupplementaryDatabase/$SA_VERSION
REF_DIR=$DATA_DIR/References/$REF_VERSION

CACHE_TGZ=$DATA_DIR/v${CACHE_VERSION}.tar.gz
SA_TGZ=$DATA_DIR/v${SA_VERSION}_${GENOME_ASSEMBLY}.tar.gz
REF_TGZ=$DATA_DIR/v${REF_VERSION}.tar.gz

CACHE_TEST=$CACHE_DIR/Ensembl.transcripts.ndb
SA_TEST=$SA_DIR/$GENOME_ASSEMBLY/chr1.nsa
REF_TEST=$REF_DIR/Homo_sapiens.${GENOME_ASSEMBLY}.Nirvana.dat
SOURCE_TEST=$NIRVANA_ROOT/Nirvana.sln

# =====================================================================

YELLOW='\033[1;33m'
RESET='\033[0m'

echo -ne $YELLOW
echo " _   _ _                             "
echo "| \ | (_)                            "
echo "|  \| |_ _ ____   ____ _ _ __   __ _ "
echo "| . \` | | '__\ \ / / _\` | '_ \ / _\` |"
echo "| |\  | | |   \ V / (_| | | | | (_| |"
echo "|_| \_|_|_|    \_/ \__,_|_| |_|\__,_|"
echo -e $RESET

# create the data directories
create_dir() {
    if [ ! -d $1 ]
    then
	mkdir -p $1
    fi
}

create_dir $CACHE_DIR
create_dir $REF_DIR
create_dir $SA_DIR

cd $NIRVANA_ROOT

# ==============================
# download all of the data files
# ==============================

URL_LIST=""

if [ ! -f $REF_TEST ] && [ ! -f $REF_TGZ ]
then
	URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/References/v${REF_VERSION}.tar.gz"
fi

if [ ! -f $CACHE_TEST ] && [ ! -f $CACHE_TGZ ]
then
    URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/Cache/v${CACHE_VERSION}.tar.gz"
fi

if [ ! -f $SA_TEST ] && [ ! -f $SA_TGZ ]
then
    URL_LIST="$URL_LIST http://illumina-annotation.s3.amazonaws.com/SA/$SA_VERSION/v${SA_VERSION}_${GENOME_ASSEMBLY}.tar.gz"
fi

if [ ! -z "$URL_LIST" ]
then
    echo -n "- downloading up to ~27 GB of data files in parallel (this will probably take a while)... "
    echo $URL_LIST | xargs -n 1 -P 8 wget -qcP Data
    echo "finished."
fi

# =====================
# unpack the data files
# =====================

unpack_file() {
    if [ ! -f $4 ]
    then
	pushd $2 > /dev/null
	echo -n "- unpacking $1 files... "
	tar xfz $3
	echo "finished."
	popd > /dev/null
	rm $3
    fi
}

unpack_file "reference" $DATA_DIR $REF_TGZ $REF_TEST
unpack_file "cache" $DATA_DIR $CACHE_TGZ $CACHE_TEST
unpack_file "supplementary annotation $GENOME_ASSEMBLY" $SA_DIR $SA_TGZ $SA_TEST

# download the Nirvana source
if [ ! -f $SOURCE_TEST ]
then
    # need to dance a little bit since git will complain this is a non-empty directory
    git init
    git remote add origin https://github.com/Illumina/Nirvana.git
    git fetch
    git checkout $NIRVANA_TAG
fi

# =============
# build Nirvana
# =============

if [ ! -f $NIRVANA_BIN ]
then
    pushd Nirvana > /dev/null
    dotnet build -c Release
    popd > /dev/null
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
dotnet $NIRVANA_BIN -c $CACHE_DIR/Ensembl --sd $SA_DIR/$GENOME_ASSEMBLY -r $REF_TEST -i HiSeq.10000.vcf -o HiSeq.10000.annotated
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
     -c Cache/latest/GRCh37/Ensembl \
     --sd SupplementaryDatabase/latest/GRCh37 \
     -r References/latest/Homo_sapiens.GRCh37.Nirvana.dat \
     -i Data/NA12878/NA12878.vcf \
     -o NA12878
```

When running Nirvana, performance metrics are shown as it evaluates each chromosome in the input VCF file:

[[images/Nirvana_output.png]]