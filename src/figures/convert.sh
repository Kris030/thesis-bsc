#!/bin/bash

if [[ $# -ge 1 ]]; then
    rsvg-convert -f pdf -o $1.pdf $1
else
    SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
    find $SCRIPT_DIR -name "*.svg" -exec rsvg-convert -f pdf -o {}.pdf {} \;
fi
