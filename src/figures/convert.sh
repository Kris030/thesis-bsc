#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

if [[ $# -ge 1 ]]; then
    rsvg-convert -f pdf -o "$SCRIPT_DIR/out/$(basename "$f").pdf" "$f"
else
    for f in $(find "$SCRIPT_DIR" -name '*.svg'); do
        rsvg-convert -f pdf -o "$SCRIPT_DIR/out/$(basename "$f").pdf" "$f"
    done
fi
