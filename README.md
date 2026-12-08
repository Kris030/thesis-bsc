# Thesis

## Build instructions

### Build svgs

```bash
# build all at once
bash src/figures/convert.sh

# rebuild new/changed svgs
inotifywait -m -r -e close_write --format '%w%f' src/figures |
while read -r file; do
    if [[ "${file##*.}" == "svg" ]]; then
        echo "Converting $file"...
        bash src/figures/convert.sh $file
    fi
done
```

<!-- TODO: resize svg in browser script -->

### Build document

```bash
# -pvc for continuous rebuild and preview in system default pdf viewer
latexmk -cd -pdf -pvc -outdir=build -synctex=1 -quiet ~/bme/thesis-bsc/src/thesis.tex
```
