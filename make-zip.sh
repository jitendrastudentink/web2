#!/usr/bin/env bash
# Builds the upload zip for the Studentink main site (studentink.octopod.co.in).
# Usage: ./make-zip.sh [output-folder]      (default: ~/Desktop)
# See README.md for what goes in the zip and how to upload it.
set -euo pipefail

cd "$(dirname "$0")"
OUT_DIR="${1:-$HOME/Desktop}"
mkdir -p "$OUT_DIR"

# Tracked files that do NOT go to the main site:
#   community.html, blog/   -> served from octopod.co.in (StudentinkWeb Laravel repo)
#   README.md, make-zip.sh  -> developer files
EXCLUDE='^(community\.html|README\.md|make-zip\.sh)$|^blog/'

if [ -n "$(git status --porcelain)" ]; then
  echo "This folder has changes that are not committed:"
  git status --short
  echo "Edited files go into the zip as they are on your disk."
  echo "New files (marked ??) are left out until you 'git add' them."
  read -r -p "Make the zip anyway? [y/N] " answer
  [[ "$answer" =~ ^[Yy]$ ]] || { echo "Stopped, no zip made."; exit 1; }
fi

# Next version number = highest vN zip already in the output folder + 1
LAST=$(ls "$OUT_DIR" | sed -nE 's/^studentink-main-site-upload-v([0-9]+)-.*\.zip$/\1/p' | sort -n | tail -1)
NEXT=$(( ${LAST:-0} + 1 ))
ZIP="$OUT_DIR/studentink-main-site-upload-v${NEXT}-$(date +%F)-$(git rev-parse --short HEAD).zip"

# Every file git tracks (minus the excluded ones), at the root of the zip.
# -X drops macOS extra attributes, -D leaves out separate folder entries.
git -c core.quotepath=off ls-files | grep -vE "$EXCLUDE" | while IFS= read -r f; do
  if [ -f "$f" ]; then printf '%s\n' "$f"; fi
done | zip -X -D -q "$ZIP" -@

echo "Done: $ZIP"
unzip -l "$ZIP" | tail -1
