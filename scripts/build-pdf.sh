#!/usr/bin/env bash
# Render every menu in menus/*/index.html to pdf/<name>.pdf (A4, print colors).
# Needs a Chromium-based browser. Override with BROWSER=/path/to/binary.
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -z "${BROWSER:-}" ]]; then
  for b in \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
    "$(command -v chromium || true)" "$(command -v google-chrome || true)"; do
    [[ -n "$b" && -x "$b" ]] && BROWSER="$b" && break
  done
fi
[[ -z "${BROWSER:-}" ]] && { echo "No Chromium-based browser found; set BROWSER=..." >&2; exit 1; }

mkdir -p pdf
for dir in menus/*/; do
  name=$(basename "$dir")
  "$BROWSER" --headless=new --disable-gpu --no-pdf-header-footer \
    --virtual-time-budget=8000 \
    --print-to-pdf="pdf/$name.pdf" "file://$PWD/${dir}index.html" 2>/dev/null
  echo "pdf/$name.pdf"
done
