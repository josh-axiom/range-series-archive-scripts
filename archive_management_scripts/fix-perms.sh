#!/bin/bash

THIS_SCRIPT="$0"
INPUT_FILE="$1"

if [ "$THIS_SCRIPT" -ef "$INPUT_FILE" ]; then
    echo "Cannot modify $THIS_SCRIPT" 1>&2;
    exit 2;
fi

if [ -r "$INPUT_FILE" ]; then
    # No work to be done, already readable
    exit 0;
fi

if [[ "$INPUT_FILE" =~ \.(plist|txt|rs)$ ]]; then
    doas /usr/bin/chmod o+r "$INPUT_FILE"
    exit 0;
else
    echo "$INPUT_FILE has unexpected extension" 1>&2;
    exit 3;
fi
