#!/bin/bash

writeFile=$1
writeStr=$2

if [ "$#" -ne 2 ]; then
    echo "Error:Arguments count is not proper"
    exit 1
fi

dirName=$( dirname "${writeFile}" )
if [ ! -d  dirName ]; then
	echo "Directory is not present"
	mkdir -p $dirName
fi

echo $writeStr > $writeFile

if [ ! -f $writeFile ]; then
   echo "Error:File write failure"
   exit 1
fi

