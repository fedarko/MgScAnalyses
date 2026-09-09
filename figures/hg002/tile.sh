#! /usr/bin/env bash
# Uses ImageMagick's "montage" utility to tile 4 screenshots together nicely

OUTFILE=fig-hg002.png

echo "$(date) Running montage..."
montage \
    -geometry 1351x904^+5+5 \
    prep/mgsc-all.png \
    prep/bandage-all.png \
    prep/mgsc-zoom.png \
    prep/bandage-zoom.png \
    $OUTFILE
  
echo "$(date) Running trim..."
mogrify -trim $OUTFILE
