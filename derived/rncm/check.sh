#!/usr/bin/env bash
# cspell:ignore rncm fpgm calt
# Checks the fonts build.sh made: TrueType with hinting, one style group of
# four by its names and style bits, monospaced, with the icons of Nerd Fonts,
# and the alternates of settings.json baked in, each glyph against the font
# converted without settings. Lists every problem and exits 1 if there was one.
# Usage: bash derived/rncm/check.sh OUT (the OUT of build.sh); ZIG names the
# Zig to run tools/fontinfo.zig with (zig by default).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
[ $# -eq 1 ] || { echo "usage: bash derived/rncm/check.sh OUT" >&2; exit 2; }
out=$1
zig=${ZIG:-zig}
family=RNerdCommitMono
settings=$here/settings.json
version=$(cut -d- -f2 "$here/release.txt")

errors=0
fail() {
  echo "error: $*" >&2
  errors=$((errors + 1))
}

# fontinfo FONT [GLYPH...]: the report of tools/fontinfo.zig
fontinfo() {
  "$zig" run "$root/tools/fontinfo.zig" -- "$@"
}

# hash GLYPH REPORT: the outline hash of GLYPH
hash() {
  sed -n "s/^glyph $1 //p" <<<"$2"
}

# value KEY REPORT: the rest of the line of KEY
value() {
  sed -n "s/^$1 //p" <<<"$2"
}

# For each alternate, a character it changes and the glyph upstream swaps in.
declare -A char=([cv01]=U+0061 [cv02]=U+0067 [cv03]=U+002E [cv04]=U+0069 [cv05]=U+0040 [cv06]=U+0036
  [cv07]=U+0030 [cv08]=U+0061 [cv09]=U+002A [cv10]=U+006C [cv11]=U+0031)
declare -A alt=([cv01]=a.cv01 [cv02]=g.cv02 [cv03]=period.square [cv04]=i.cv04 [cv05]=at.cv05 [cv06]=six.cv06
  [cv07]=zero.cv07 [cv08]=a.cv08 [cv09]=asterisk.cv09 [cv10]=l.cv10 [cv11]=one.cv11)
mapfile -t on < <(jq -r '.alternates | to_entries[] | select(.value) | .key' "$settings")
mapfile -t off < <(jq -r '.alternates | to_entries[] | select(.value | not) | .key' "$settings")
features=$(jq -r '[.features | to_entries[] | select(.value) | .key] | join(",")' "$settings")
declare -A taken=()
for cv in "${on[@]}"; do taken[${char[$cv]}]=$((${taken[${char[$cv]}]:-0} + 1)); done

for entry in "Regular|400|64|0" "Italic|400|1|2" "Bold|700|32|1" "Bold Italic|700|33|3"; do
  IFS='|' read -r style weight fs mac <<<"$entry"
  name=$family-${style// /}
  font=$out/fonts/$name.ttf
  [ -f "$font" ] || { fail "$name.ttf: not built"; continue; }

  glyphs=()
  for cv in "${on[@]}"; do glyphs+=("${char[$cv]}" "${alt[$cv]}"); done
  for cv in "${off[@]}"; do glyphs+=("${char[$cv]}"); done
  report=$(fontinfo "$font" "${glyphs[@]}")
  control=$(fontinfo "$out/control/$name.ttf" "${glyphs[@]}")

  for t in glyf fpgm prep cvt gasp; do
    [[ " $(value tables "$report") " == *" $t "* ]] || fail "$name: no $t table"
  done
  [ "$(value name1 "$report")" = "$family" ] || fail "$name: name 1 is $(value name1 "$report")"
  [ "$(value name2 "$report")" = "$style" ] || fail "$name: name 2 is $(value name2 "$report")"
  [ "$(value name4 "$report")" = "$family $style" ] || fail "$name: name 4 is $(value name4 "$report")"
  [ "$(value name6 "$report")" = "$name" ] || fail "$name: name 6 is $(value name6 "$report")"
  case $(value name16 "$report") in "$family" | -) ;; *) fail "$name: name 16 is $(value name16 "$report")" ;; esac
  case $(value name17 "$report") in "$style" | -) ;; *) fail "$name: name 17 is $(value name17 "$report")" ;; esac
  case $(value name5 "$report") in "Version $version" | "Version $version;"*) ;; *) fail "$name: name 5 is $(value name5 "$report"), not of $version" ;; esac
  [ "$(value weight "$report")" = "$weight" ] || fail "$name: weight $(value weight "$report"), not $weight"
  [ $(($(value fs_selection "$report") & 97)) = "$fs" ] || fail "$name: fsSelection $(value fs_selection "$report")"
  [ $(($(value mac_style "$report") & 3)) = "$mac" ] || fail "$name: macStyle $(value mac_style "$report")"
  [ "$(value fixed_pitch "$report")" != 0 ] || fail "$name: isFixedPitch is 0"
  [ "$(value advances "$report")" = 600 ] || fail "$name: advance widths $(value advances "$report"), not all 600"
  [ "$(value pua "$report")" -ge 5000 ] || fail "$name: only $(value pua "$report") private use code points"
  if [ -n "$features" ]; then
    [[ " $(value features "$report") " == *" calt "* ]] || fail "$name: no calt feature"
  fi

  # an alternate swaps the outlines of the character and its alternate glyph
  for cv in "${on[@]}"; do
    c=${char[$cv]} a=${alt[$cv]}
    [ "${taken[$c]}" = 1 ] || continue
    [ "$(hash "$c" "$report")" = "$(hash "$a" "$control")" ] || fail "$name: $cv: $c is not the outline of $a"
    [ "$(hash "$a" "$report")" = "$(hash "$c" "$control")" ] || fail "$name: $cv: $a is not the outline of $c"
  done
  for cv in "${off[@]}"; do
    c=${char[$cv]}
    [ -z "${taken[$c]:-}" ] || continue
    [ "$(hash "$c" "$report")" = "$(hash "$c" "$control")" ] || fail "$name: $cv is off, but $c changed"
  done
  echo "$name: $(value glyphs "$report") glyphs, $(value pua "$report") private use code points, weight $weight, fsSelection $(value fs_selection "$report"), macStyle $(value mac_style "$report")"
done

if [ "$errors" -gt 0 ]; then
  echo "$errors problem(s)" >&2
  exit 1
fi
echo "the four fonts of $(cat "$here/release.txt") checked"
