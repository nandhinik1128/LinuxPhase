#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Error: No filename provided."
    echo "Usage: $0 <path_to_file>"
    exit 1
fi

FILE="$1"
if [ -e "$FILE" ]; then
    echo "PASS: '$FILE' exists."
    exit 0
else
    echo "FAIL: '$FILE' does not exist."
    exit 2
fi
