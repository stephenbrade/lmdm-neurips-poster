#!/bin/bash
# Render poster-claim.html in every palette to palettes/<name>.pdf + .png, plus palettes/overview.jpg.
# The default (no ?palette) is "vert-anglais". Needs Google Chrome, pdftoppm, ImageMagick montage.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
mkdir -p palettes
for P in white white-orange vert-anglais outremer sienne swiss prussian braun aubergine; do
  "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=10000 \
    --print-to-pdf="$PWD/palettes/$P.pdf" "file://$PWD/poster-claim.html?palette=$P" 2>/dev/null
  pdftoppm -r 36 -png -singlefile "palettes/$P.pdf" "palettes/$P"
  echo "$P: $(pdfinfo "palettes/$P.pdf" | grep Pages)"
done
montage -pointsize 44 -label '%t' palettes/{white,white-orange,vert-anglais,outremer,sienne,swiss,prussian,braun,aubergine}.png \
  -tile 2x -geometry 1400x+30+30 -background white -quality 88 palettes/overview.jpg
