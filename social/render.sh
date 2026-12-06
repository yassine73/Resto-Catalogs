#!/usr/bin/env bash
# Render every social/*.html design to social/out/<name>.png at its exact size.
# The size comes from <meta name="size" content="WIDTHxHEIGHT"> in each file.
# Needs a Chromium-based browser (Chrome, Brave or Edge). Override with BROWSER=...
set -euo pipefail
cd "$(dirname "$0")"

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

mkdir -p out
for f in [0-9]*.html; do
  size=$(grep -o 'name="size" content="[0-9]*x[0-9]*"' "$f" | grep -o '[0-9]*x[0-9]*')
  w=${size%x*}; h=${size#*x}
  "$BROWSER" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$w,$h" --virtual-time-budget=8000 \
    --screenshot="$PWD/out/${f%.html}.png" "file://$PWD/$f" 2>/dev/null
  echo "out/${f%.html}.png  (${w}x${h})"
done
