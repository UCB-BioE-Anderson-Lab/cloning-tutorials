#!/bin/sh
# Build the two PDFs of one lecture deck: slides, and slides with narration.
#   ./make_pdf.sh <deck-dir> [outdir]      outdir default: ~/Downloads
#   ./make_pdf.sh 01-dna-enzymes
#   ./make_pdf.sh 02-dna-fabrication
# The deck dir is a directory under the deck root (see root.js).  The section list,
# the title and the output filenames all come from that deck's lecture.js,
# so there is no list to keep in step here.
# Needs a running server for the decks (root.js says where), Google Chrome, and
# puppeteer-core (installed into a scratch dir here if missing), and pypdf +
# reportlab (an interpreter that has them, else a venv at tools/.venv).
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
if [ -z "${1:-}" ]; then echo "usage: make_pdf.sh <deck-dir> [outdir]" >&2; exit 2; fi
DECK=$1
OUT=${2:-$HOME/Downloads}
WORK=$(mktemp -d)
cd "$WORK"
npm install --silent --no-fund --no-audit puppeteer-core >/dev/null
node "$DIR/pdf_capture.js" "$WORK/frames" "$DECK"

# Resolve a Python that has pypdf and reportlab.  `python3` is whatever is first
# on the PATH, which is NOT the same interpreter on two machines -- on a stock
# Mac it is Apple's /usr/bin/python3, which has neither module and must not be
# installed into.  So: use an interpreter that already has both if there is one,
# otherwise build a throwaway venv beside this script and install them there,
# exactly as the puppeteer-core line above does for node.  Nothing outside
# tools/.venv is touched.
have() { "$1" -c 'import pypdf, reportlab' >/dev/null 2>&1; }
PY=""
for c in python3.13 python3.12 python3.11 python3 /opt/homebrew/bin/python3; do
  command -v "$c" >/dev/null 2>&1 || continue
  if have "$c"; then PY=$(command -v "$c"); break; fi
done
if [ -z "$PY" ]; then
  VENV="$DIR/.venv"
  if ! have "$VENV/bin/python"; then
    BASE=""
    for c in python3.13 python3.12 python3.11 python3; do
      command -v "$c" >/dev/null 2>&1 && { BASE=$c; break; }
    done
    [ -n "$BASE" ] || { echo "make_pdf: no python3 found" >&2; exit 1; }
    echo "make_pdf: installing pypdf and reportlab into $VENV (first run only)" >&2
    "$BASE" -m venv "$VENV" >/dev/null
    "$VENV/bin/python" -m pip install --quiet --upgrade pip >/dev/null 2>&1 || true
    "$VENV/bin/python" -m pip install --quiet pypdf reportlab >&2
  fi
  PY="$VENV/bin/python"
fi

"$PY" "$DIR/pdf_assemble.py" "$WORK/frames" "$OUT"
echo "PDFs written to $OUT"
