#!/bin/bash

filename=$@


# Stop if no filename was given
if [[ -z "$filename" ]]; then
    echo "Usage: $0 <filename> [more filenames..]"
    exit 1
fi

status=0
for f in "$@"; do


    # Never touch a file that already exists
    if [[ -e "$f" ]]; then
        echo "Error: '$f' already exists, not overwriting it"
        status=1
        continue
    fi

    if touch "$f"; then
        echo "The file '$f' is created"
    else
        echo "Error: could not create '$f'"
        status=1
    fi
done
exit $status
