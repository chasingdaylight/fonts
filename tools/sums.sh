#!/usr/bin/env bash
# Prints the SHA-256 block of a font folder's PROVENANCE.md: every file in the
# folder but PROVENANCE.md, by path, as sha256sum writes it.
# Usage: bash tools/sums.sh FOLDER
set -euo pipefail
# shellcheck source=sha256.sh
source "$(dirname "$0")/sha256.sh"
[ $# -eq 1 ] && [ -d "$1" ] || { echo "usage: bash tools/sums.sh FOLDER" >&2; exit 2; }
cd "$1"
echo '```text'
find . -type f ! -name PROVENANCE.md | sed 's#^\./##' | LC_ALL=C sort | while read -r path; do
  echo "$(sha256 "$path")  $path"
done
echo '```'
