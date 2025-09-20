#!/bin/bash

filesdir=$1
searchstr=$2

if [ "$#" -ne 2 ]; then
        echo "Error:Arguments count is not proper"
	exit 1
fi
if [ -d "$filesdir" ]; then
	echo "Directory exists"
        File_Count=$(find "$filesdir" -maxdepth 1 -type f | wc -l)
        Num_Of_Lines=$(grep -r -o "$searchstr" $filesdir | wc -l)
        echo "The number of files are $File_Count and the number of matching lines are $Num_Of_Lines"
else
        echo "Error:Directory donot exists"
        exit 1
fi
