#!/usr/bin/env bash
# Prints where smart kerning brings the glyph after GLYPH (the glyph of the
# character CODE, or one of its moved copies) closer to it than GAP and closer
# than with calt off: "TEXT: A B GAP, with calt off C D GAP", once per pair.
# The texts put the character before every printable ASCII character, alone and
# with one more character on either side. The gap of two glyphs is the least
# horizontal distance between their ink below the baseline, in rows 2 units
# apart, the second a cell (600) to the right. WORK/gaps.txt gets "LINE A B
# GAP C D GAP" for every text and position. Needs hb-shape and FontForge.
# Usage: bash RHyperCommitNerdMono/collisions.sh FONT GLYPH CODE GAP WORK
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
[ $# -eq 5 ] || { echo "usage: bash RHyperCommitNerdMono/collisions.sh FONT GLYPH CODE GAP WORK" >&2; exit 2; }
font=$1 target=$2 code=$3 gap=$4 work=$5
mkdir -p "$work"

char=$(printf %b "\\u${code#U+}")
# every text, written by awk, which does it far faster than a shell loop
CHAR=$char awk 'BEGIN {
  q = ENVIRON["CHAR"]; n = 0; chars[n++] = " "
  for (c = 33; c < 127; c++) chars[n++] = sprintf("%c", c)
  for (i = 0; i < n; i++) {
    b = q chars[i]; print b
    for (j = 0; j < n; j++) print chars[j] b "\n" b chars[j]
    for (j = 0; j < n; j++) for (k = 0; k < n; k++) print chars[j] b chars[k]
  }
}' >"$work/texts.txt"

# with calt on and off at once
hb-shape --text-file="$work/texts.txt" --no-clusters --no-positions "$font" | sed 's/^\[//; s/\]$//' >"$work/on.txt" &
on=$!
hb-shape --text-file="$work/texts.txt" --no-clusters --no-positions --features=-calt "$font" | sed 's/^\[//; s/\]$//' >"$work/off.txt"
wait "$on"
# the pairs of a form of TARGET and the glyph after it, with calt on and off
paste "$work/on.txt" "$work/off.txt" | awk -F'\t' -v t="$target" '{
  n = split($1, on, "|"); m = split($2, off, "|")
  if (n != m) { print "collisions.sh: calt changes the glyph count of line " NR > "/dev/stderr"; exit 1 }
  for (i = 1; i < n; i++) if (on[i] == t || index(on[i], t ".") == 1) print NR, on[i], on[i + 1], off[i], off[i + 1]
}' >"$work/at.txt"
awk '{ print $2; print $3; print $4; print $5 }' "$work/at.txt" | sort -u | tr '\n' ' ' >"$work/names.txt"
fontforge -quiet -lang=ff -script "$here/profile.ff" "$font" "$work/names.txt" -300 -2 2 >"$work/profiles.txt" 2>/dev/null
awk -v gap="$gap" -v all="$work/gaps.txt" '
  FILENAME == ARGV[1] { l[$1, $2] = $3; r[$1, $2] = $4; ys[$2] = 1; next }
  FILENAME == ARGV[2] { text[FNR] = $0; next }
  function between(a, b,   y, g, best) {
    if ((a, b) in memo) return memo[a, b]
    best = 9999
    for (y in ys) if ((a, y) in r && (b, y) in l) {
      g = 600 + l[b, y] - r[a, y]
      if (g < best) best = g
    }
    return memo[a, b] = int(best)
  }
  {
    on = between($2, $3); off = between($4, $5)
    print $1, $2, $3, on, $4, $5, off > all
    if (on < gap && on < off && !(($2, $3) in told)) {
      printf "%s: %s %s %d, with calt off %s %s %d\n", text[$1], $2, $3, on, $4, $5, off
      told[$2, $3] = 1
    }
  }' "$work/profiles.txt" "$work/texts.txt" "$work/at.txt"
