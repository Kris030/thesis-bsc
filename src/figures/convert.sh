#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

mkdir -p "$SCRIPT_DIR/out"

if [[ $# -ge 1 ]]; then
    echo "Converting $1"...
    rsvg-convert -f pdf -o "$SCRIPT_DIR/out/$(basename "$1").pdf" "$1"
else
    for f in $(find "$SCRIPT_DIR" -name '*.svg'); do
        rsvg-convert -f pdf -o "$SCRIPT_DIR/out/$(basename "$f").pdf" "$f"
    done
fi
