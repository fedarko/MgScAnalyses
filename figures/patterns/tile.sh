#! /usr/bin/env bash
# Uses ImageMagick's "montage" utility to tile 4 screenshots together nicely

OUTFILE=fig-patterns.png

date
echo "Making border..."
# Make a border the way I want it; we can just use ImageMagick to create
# colored rectangles so we can control this precisely
# https://stackoverflow.com/a/7772288
convert -size 9396x20 xc:#000000 black-border.png
convert -size 9396x300 xc:#ffffff white-gap.png

date
echo "Running montage..."

montage \
    -geometry +15+15 -tile 1x \
    patterns_sillysort_noports_ranksep0.8_fontsize2.5-scale5.png \
    white-gap.png \
    black-border.png \
    white-gap.png \
    aug1cc116_fontsize7-scale5.png \
    $OUTFILE

date
echo "Trimming..."
  
mogrify -trim $OUTFILE

date
echo "Done."
