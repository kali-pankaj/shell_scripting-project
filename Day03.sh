#!/bin/bash

# check file exiest or not 
FILE="/home/pankaj/index.html"

if [ -f $FILE ]; then
    echo "file is exisest"
else
    echo "file is not exiest"
fi