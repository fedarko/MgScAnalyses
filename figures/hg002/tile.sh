#! /usr/bin/env bash
# Uses ImageMagick's "montage" utility to tile 4 screenshots together nicely

OUTFILE=fig-hg002.png

montage \
    -geometry 1369x904^+15+15 \
    mgsc-all.svg \
    bandage-all.png \
    mgsc-zoom.svg \
    bandage-zoom.png \
    -border 5 \
    -bordercolor black \
    $OUTFILE
  
mogrify -trim $OUTFILE
