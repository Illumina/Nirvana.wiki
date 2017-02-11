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
