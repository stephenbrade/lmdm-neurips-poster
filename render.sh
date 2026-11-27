#!/bin/bash
# Render $N.html to $N.pdf (140 x 90 cm, one page, for print) and $N.png (preview) with headless Chrome.
# Usage: ./render.sh [name]   (default "poster"; e.g. ./render.sh poster-claim) (needs Google Chrome, or set CHROME=/path/to/chrome; pdftoppm for the preview)
set -euo pipefail
cd "$(dirname "$0")"
N="${1:-poster}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
[ -x "$CHROME" ] || CHROME="$(command -v google-chrome || command -v chromium || true)"
[ -n "$CHROME" ] || { echo "Chrome not found; set CHROME=/path/to/chrome"; exit 1; }
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=10000 \
  --print-to-pdf="$PWD/$N.pdf" "file://$PWD/$N.html" 2>/dev/null
# preview: 140 cm at 72 dpi = 3969 px wide
pdftoppm -r 72 -png -singlefile "$N.pdf" "$N"
echo "wrote $PWD/$N.pdf and $PWD/$N.png"
