#!/usr/bin/env bash
# Checks every font folder: its PROVENANCE.md has the required fields, its
# license files are there, every file in it is listed with its SHA-256 and
# matches it, and the readme's table links it. Also checks that every file of
# the repository outside its own scripts and text is in a font folder.
# Reads the files git tracks or would add (not ignored ones). Needs bash 4 or
# later. Lists every problem found and exits 1 if there was one.
set -euo pipefail
cd "$(dirname "$0")/.."

# shellcheck source=sha256.sh
source tools/sha256.sh
# shellcheck source=provenance.sh
source tools/provenance.sh

errors=0
fail() {
  echo "error: $*" >&2
  errors=$((errors + 1))
}

# The repository's own files: at the root, and in these folders (a recipe
# folder, named for its font, holds the recipe of a font built from font
# folders).
is_own() {
  case "$1" in
    */*) ;;
    *) return 0 ;;
  esac
  case "$1" in
    .github/* | tools/* | .vscode/* | RHyperCommitNerdMono/*) return 0 ;;
  esac
  return 1
}

mapfile -t tracked < <(git ls-files --cached --others --exclude-standard)
mapfile -t folders < <(folders)

declare -A covered=()
for folder in "${folders[@]}"; do
  prov="$folder/PROVENANCE.md"
  for field in Upstream Release Fetched License "License files" Track; do
    grep -qE "^- $field: " "$prov" || fail "$prov: no '- $field:' line"
  done

  # the SHA-256 block: lines "<hash>  <path>"
  declare -A listed=()
  while read -r hash path; do
    [ -n "$hash" ] || continue
    file="$folder/$path"
    listed["$file"]=1
    if [ ! -f "$file" ]; then
      fail "$prov: lists $path, which is not there"
    elif [ "$(sha256 "$file")" != "$hash" ]; then
      fail "$file: SHA-256 differs from $prov"
    fi
  done < <(sums "$folder")
  [ "${#listed[@]}" -gt 0 ] || fail "$prov: no SHA-256 block"

  while IFS= read -r lic; do
    [ -n "${listed[$folder/$lic]:-}" ] || fail "$prov: license file $lic is not listed with its SHA-256"
  done < <(list_field "$folder" "License files")

  for file in "${tracked[@]}"; do
    case "$file" in "$folder"/*) ;; *) continue ;; esac
    [ "$file" = "$prov" ] && continue
    [ -n "${listed[$file]:-}" ] || fail "$file: not listed in $prov"
    [ -z "${covered[$file]:-}" ] || fail "$file: in two font folders"
    covered["$file"]=1
  done
  unset listed

  grep -qF "]($folder/)" README.md || fail "README.md: no link to $folder/ in the table"
done

for file in "${tracked[@]}"; do
  is_own "$file" && continue
  case "$file" in */PROVENANCE.md) continue ;; esac
  [ -n "${covered[$file]:-}" ] || fail "$file: in no font folder (no PROVENANCE.md above it)"
done

if [ "$errors" -gt 0 ]; then
  echo "$errors problem(s) in ${#folders[@]} font folder(s)" >&2
  exit 1
fi
echo "${#folders[@]} font folder(s) checked"
