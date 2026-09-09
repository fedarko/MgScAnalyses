#! /usr/bin/env bash

BORDERCOLOR="red"

echo "$(date) Adding border to MgSc zoom..."
convert \
    -border 20 \
    -bordercolor $BORDERCOLOR \
    orig/mgsc-zoom.png \
    prep/mgsc-zoom.png

echo "$(date) Adding border to Bandage zoom..."
convert \
    -border 10 \
    -bordercolor $BORDERCOLOR \
    orig/bandage-zoom.png \
    prep/bandage-zoom.png

echo "$(date) Trimming MgSc orig..."
# Run multiple times to account for the semitransparent border:
# https://github.com/cytoscape/cytoscape.js/issues/3518
convert -trim prep/mgsc-all.png prep/mgsc-all.png
convert -trim orig/mgsc-all.png prep/mgsc-all.png
convert -trim prep/mgsc-all.png prep/mgsc-all.png
convert -trim prep/mgsc-all.png prep/mgsc-all.png

echo "$(date) Trimming Bandage orig..."
convert -trim orig/bandage-all.png prep/bandage-all.png
