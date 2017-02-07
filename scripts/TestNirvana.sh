#!/bin/bash

# adjust these paths to reflect where you have downloaded the Nirvana data files
# In this example, we assume that the Cache, References, and SupplementaryDatabase
# folders have been downloaded into the NIRVANA_ROOT folder.

# In addition to downloading the Nirvana data files, make sure you have .NET Core 1.1
# RC3 installed on your computer:
# https://github.com/dotnet/core/blob/master/release-notes/rc3-download.md

NIRVANA_ROOT=~/Nirvana
NIRVANA_BIN=$NIRVANA_ROOT/bin/Release/netcoreapp1.1/Nirvana.dll
DATA_DIR=$NIRVANA_ROOT/Data

CACHE_DIR=$DATA_DIR/Cache/24/GRCh37
SA_DIR=$DATA_DIR/SupplementaryDatabase/36/GRCh37
REF_DIR=$DATA_DIR/References/5

CACHE_TEST=$CACHE_DIR/Ensembl84.transcripts.ndb
SD_TEST=$SA_DIR/chr1.nsa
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
    mkdir -p Data/Cache Data/References Data/SupplementaryDatabase
fi

# do we have our cache files?
if [ ! -f $CACHE_TEST ]
then
    echo "Could not find the Nirvana data files. Did you download them from https://illumina.box.com/v/NirvanaData?"
    echo "Could not find: $CACHE_TEST"
    exit 1
fi

if [ ! -f $SA_TEST ]
then
    echo "Could not find the Nirvana data files. Did you download them from https://illumina.box.com/v/NirvanaData?"
    echo "Could not find: $SA_TEST"
    exit 1
fi

if [ ! -f $REF_TEST ]
then
    echo "Could not find the Nirvana data files. Did you download them from https://illumina.box.com/v/NirvanaData?"
    echo "Could not find: $REF_TEST"
    exit 1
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
