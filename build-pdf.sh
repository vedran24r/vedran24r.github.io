#!/usr/bin/env bash
# Rebuild Vedran-Ristic-CV.pdf from index.html with headless Chrome (A4, no browser header/footer).
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$(mktemp -d)" --virtual-time-budget=5000 \
  --print-to-pdf=Vedran-Ristic-CV.pdf "file://$PWD/index.html"
echo "Wrote $PWD/Vedran-Ristic-CV.pdf"
