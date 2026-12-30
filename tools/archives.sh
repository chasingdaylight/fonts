#!/usr/bin/env bash
# Packs each font folder as an archive of its own, for a project that wants one
# family: OUT/NAME.tar.gz (NAME the folder name without its group) holds the
# folder at its path in the repository, as committed at REV (default HEAD), and
# a build.zig.zon at its root; then OUT/SHA256SUMS. The same files give the same
# bytes: fixed times, owner, modes, and order, and gzip without a name or time.
# Usage: bash tools/archives.sh OUT [REV]
# Needs git 2.42 or later, gzip, od, and sha256sum (or shasum).
set -euo pipefail
export LC_ALL=C
[ $# -ge 1 ] && [ $# -le 2 ] || { echo "usage: bash tools/archives.sh OUT [REV]" >&2; exit 2; }
mkdir -p "$1"
out=$(cd "$1" && pwd)
rev=${2:-HEAD}
cd "$(dirname "$0")/.."
# shellcheck source=sha256.sh
source tools/sha256.sh

tree=$(git rev-parse --verify "$rev^{tree}")
version=$(git show "$rev:build.zig.zon" | sed -n 's/^ *\.version = "\(.*\)",$/\1/p')
[ -n "$version" ] || { echo "build.zig.zon at $rev: no .version" >&2; exit 1; }

# crc32 TEXT: the CRC-32 of TEXT in hex, from the trailer gzip writes (read as a
# little-endian number, so on a little-endian machine)
crc32() {
  printf '%s' "$1" | gzip -c | tail -c8 | head -c4 | od -An -tx4 | tr -d ' \n'
}

# zon FOLDER NAME: the build.zig.zon of its archive; the fingerprint is the
# CRC-32 of the name (as Zig checks it) over an ID fixed by the folder name
zon() {
  local id
  id=$(sha256 <(printf 'chasingdaylight/fonts %s' "${1##*/}") | cut -c1-8)
  case $id in 00000000 | ffffffff) echo "$1: no fingerprint ID" >&2; return 1 ;; esac
  printf '%s\n' \
    "// $1 of chasingdaylight/fonts $version, packed by tools/archives.sh" \
    '.{' \
    "    .name = .$2," \
    "    .version = \"$version\"," \
    "    .fingerprint = 0x$(crc32 "$2")$id," \
    "    .paths = .{ \"build.zig.zon\", \"$1\" }," \
    '}'
}

declare -A seen=()
while IFS= read -r folder; do
  base=${folder##*/}
  [ -z "${seen[$base]:-}" ] || { echo "$folder and ${seen[$base]}: one archive name" >&2; exit 1; }
  seen[$base]=$folder
  z=$(zon "$folder" "${base//-/_}")
  # every time 2000-01-01 UTC: git takes a time of 0 for none, and uses the clock
  git -c core.autocrlf=false -c tar.umask=022 archive --format=tar --mtime=@946684800 \
    --add-virtual-file="build.zig.zon:$z" "$tree" -- "$folder" |
    gzip -n -9 >"$out/$base.tar.gz"
done < <(git ls-tree -r --name-only "$tree" | grep -E '/PROVENANCE\.md$' | sed 's#/PROVENANCE\.md$##')

cd "$out"
for base in $(printf "%s\n" "${!seen[@]}" | sort); do
  echo "$(sha256 "$base.tar.gz")  $base.tar.gz"
done >SHA256SUMS
echo "${#seen[@]} archive(s) of $version in $out"
