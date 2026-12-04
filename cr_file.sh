#!/bin/bash

filename=$1

# Stop if no filename was given
if [[ -z "$filename" ]]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

# Never touch a file that already exists
if [[ -e "$filename" ]]; then
    echo "Error: '$filename' already exists, not overwriting it"
    exit 1
fi

if touch "$filename"; then
    echo "The file '$filename' is created"
else
    echo "Error: could not create '$filename'"
    exit 1
fi
