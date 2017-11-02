## Install Hail framework  

Please refer to [Hail’s getting started page](https://hail.is/docs/stable/getting_started.html) for the details of installation. 


## Prepare the properties file  

The following things need to be specified in the properties file:  
* The home directory of .NET Core  
* The path to Nirvana executable (Nirvana.dll)  
* The directory of the cache files followed by the prefix of cache file names  
* The directory of supplementary annotations  
* The path to compressed Nirvana reference file   

Here is an example of the property file:  
```
hail.nirvana.dotnet=/home/nirvana/dotnet/latest/dotnet
hail.nirvana.location=/data/nirvana/Releases/2.0.1/Nirvana.dll
hail.nirvana.cache=/data/nirvana/Cache/24/GRCh37/Ensembl84
hail.nirvana.supplementaryAnnotationDirectory=/data/nirvana/SupplementaryDatabase/38/GRCh37
hail.nirvana.reference=/data/nirvana/References/5/Homo_sapiens.GRCh37.Nirvana.dat
```

## Run Nirvana in Hail framework
It is simple to call Nirvana from Hail. A Python example is given below:  
```
from hail import *
hc = HailContext()
start = time.time()
vcfVds = hc.import_vcf('/Data/Mother/Mother.vcf.bgz',  min_partitions=8)
vds = vcfVds.nirvana('/Data/hail/nirvana.properties')
```
Where **min_partitions** is the number of partitions used to load the VCF file. We get the best balance between throughput and scalability when setting it to 8 on our server, but the this may vary on your own machine.

## Solve the out-of-memory issue when processing large VCF files
If you are running Spark in local mode and encounter the out-of-memory issue, the default memory limit can be changed by setting **spark.driver.memory** to a larger value. Simply adding the following line to the Spark properties file (**spark-defaults.conf** by default) would increase the memory used for the driver process to 45g:  

`spark.driver.memory              45g`

You would need to change the setting of **spark.executor.memory** instead, in case you are running Spark on a cluster. But we haven't tested this yet.
