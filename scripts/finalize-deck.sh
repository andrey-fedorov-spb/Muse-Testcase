#!/bin/bash
# Finalize a Muse OS deck render: copy version N to index.html, keep only the
# last 10 versions, and open index.html. Usage: bash scripts/finalize-deck.sh <N>
# Self-locating: DIR is the Muse-Testcase folder (this script's parent dir).
set -e
DIR="$(cd "$(dirname "$0")/.." && pwd)"
V="$1"
cp "$DIR/presentations/muse-os-case-response-v$V.html" "$DIR/index.html"
ls -1t "$DIR/presentations"/*.html | tail -n +11 | tr '\n' '\0' | xargs -0 rm -f
open "$DIR/index.html"
echo "index.html = v$V | versions kept: $(ls -1 "$DIR/presentations"/*.html | wc -l | tr -d ' ')"
