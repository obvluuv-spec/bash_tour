#! /bin/bash/

filename=$1

if [ -f "$filename" ] && [ -w "$filename" ]
then
        echo "the filename already exists" > $filename

else
        touch "$filename"
        echo "the file is created" > $filename
fi
