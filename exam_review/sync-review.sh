#!/bin/bash
# sync-review.sh -- refresh the vendored review app in this directory.
#
#     bash docs/exam_review/sync-review.sh            # copy
#     bash docs/exam_review/sync-review.sh --check    # report drift, change nothing (exit 1 if any)
#
# review.js and review.css are GENERATED from
# https://github.com/UCB-BioE-Anderson-Lab/lecture-deck and lecture-deck.txt
# beside this script names the commit.  Edit them there and re-run this.
#
# WHAT IS OURS.  Everything else under docs/exam_review is this course's:
# <course>/<exam>/index.html, its data/*.json banks, and the source/ the banks
# are written from.  The app reads those two JSON files and knows nothing else
# about any course, which is the point of the split -- same deal as
# docs/lectures/sync-engine.sh and the deck engine.
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LD="${LECTURE_DECK_HOME:-$HOME/Documents/GitHub/lecture-deck}"
if [ ! -x "$LD/bin/vendor" ]; then
  echo "  sync-review: no lecture-deck at $LD" >&2
  echo "  set LECTURE_DECK_HOME, or clone lecture-deck beside this repo" >&2
  exit 2
fi
exec "$LD/bin/vendor" "$HERE" --set review "$@"
