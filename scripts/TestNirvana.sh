#!/bin/bash

# adjust these paths to reflect where you have downloaded the Nirvana data files
# In this example, we assume that the Cache, References, and SupplementaryDatabase
# folders have been downloaded into the NIRVANA_ROOT folder.

# In addition to downloading the Nirvana data files, make sure you have .NET Core
# installed on your computer (https://www.microsoft.com/net/core)

NIRVANA_ROOT=~/Nirvana
NIRVANA_BIN=$NIRVANA_ROOT/bin

# create our directories
if [ ! -d $NIRVANA_ROOT ]
then
	mkdir -p $NIRVANA_ROOT
fi

if [ ! -d $NIRVANA_BIN ]
then
	mkdir -p $NIRVANA_BIN
fi

# download the Nirvana source
cd $NIRVANA_ROOT

if [ ! -d src ]
then
	git clone https://github.com/Illumina/Nirvana.git src
fi

# build Nirvana
if [ ! -f $NIRVANA_BIN/Nirvana.dll ]
then
	pushd src
	dotnet restore

	pushd Nirvana
	dotnet build -c Release
	rsync -a bin/Release/netcoreapp1.0/* $NIRVANA_BIN
	popd
	popd
fi

# download a test vcf file
if [ ! -f HiSeq.10000.vcf ]
then
	wget https://github.com/samtools/htsjdk/raw/master/src/test/resources/htsjdk/variant/HiSeq.10000.vcf
fi

# check if we have the Nirvana data files
if [ ! -d Cache ] || [ ! -d References ] || [ ! -d SupplementaryDatabase ]
then
	echo "Could not find the Nirvana data files. Did you download them from https://illumina.box.com/v/NirvanaData"
	exit 1
fi

# analyze it with Nirvana
dotnet bin/Nirvana.dll -d Cache/22/GRCh37/Ensembl/84 --sd SupplementaryDatabase/32/GRCh37 -r References/5/Homo_sapiens.GRCh37.Nirvana.dat -i HiSeq.10000.vcf -o HiSeq.10000.annotated
