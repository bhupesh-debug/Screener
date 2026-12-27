#!/usr/bin/env bash
# check_sync.sh — verify the screener HTML here matches the Muse snapshot.
#
# Compares sha256 of:
#   1. ~/workspace/your_files/Top1_Screener.html   (Muse's latest snapshot)
#   2. <repo>/index.html                           (this repo's copy)
#   3. origin/main:index.html                      (only inside a git clone
#                                                   with a fetched origin)
#
# Usage:  bash scripts/check_sync.sh [path-to-Top1_Screener.html]
# Exit:   0 = in sync, 1 = out of sync / missing file.

set -u

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SNAPSHOT="${1:-$HOME/workspace/your_files/Top1_Screener.html}"
INDEX="$REPO_DIR/index.html"

sha() { sha256sum "$1" 2>/dev/null | awk '{print $1}'; }

fail=0

if [ -f "$SNAPSHOT" ]; then
  SNAP_SHA="$(sha "$SNAPSHOT")"
  echo "snapshot  $SNAP_SHA  $SNAPSHOT"
else
  echo "snapshot  MISSING     $SNAPSHOT"
  SNAP_SHA=""
  fail=1
fi

if [ -f "$INDEX" ]; then
  INDEX_SHA="$(sha "$INDEX")"
  echo "repo      $INDEX_SHA  $INDEX"
else
  echo "repo      MISSING     $INDEX"
  INDEX_SHA=""
  fail=1
fi

if [ -n "$SNAP_SHA" ] && [ -n "$INDEX_SHA" ]; then
  if [ "$SNAP_SHA" = "$INDEX_SHA" ]; then
    echo "OK: repo index.html matches the Muse snapshot."
  else
    echo "OUT OF SYNC: copy the snapshot over index.html and push."
    fail=1
  fi
fi

# Optional: compare against origin/main when run inside a clone.
if git -C "$REPO_DIR" rev-parse --git-dir >/dev/null 2>&1 \
   && git -C "$REPO_DIR" rev-parse --verify -q origin/main >/dev/null 2>&1; then
  ORIGIN_SHA="$(git -C "$REPO_DIR" show origin/main:index.html 2>/dev/null | sha256sum | awk '{print $1}')"
  echo "origin    $ORIGIN_SHA  origin/main:index.html"
  if [ -n "$INDEX_SHA" ] && [ "$ORIGIN_SHA" != "$INDEX_SHA" ]; then
    echo "OUT OF SYNC: origin/main differs from local index.html (push or pull)."
    fail=1
  fi
else
  echo "origin    (skipped — not a clone with fetched origin/main)"
fi

exit "$fail"
