#!/usr/bin/env bash
# Checks the fonts build.sh made, RHyperCommitNerdMono and RHyperCommitMono:
# TrueType with hinting, each one style group of four by its names and style
# bits, both copyright notices, monospaced; RHyperCommitNerdMono with the icons
# of Nerd Fonts, and RHyperCommitMono the same font without them, glyph for
# glyph the font before the patch; the alternates of settings.json baked in,
# against the font converted without settings; the glyphs of borrowed.txt and
# small.txt, the only ones changed from the font built without them, kept
# through the patch and hinted; each borrowed glyph and its moved copies the
# same shape, and smart kerning keeping the glyphs after one with an APART
# gap that far from its ink below the baseline (collisions.sh);
# and each small figure changed and in the box of the glyph of Commit. Lists
# every problem and exits 1 if there was one.
# Usage: bash RHyperCommitNerdMono/check.sh OUT (the OUT of build.sh); ZIG
# names the Zig to run tools/fontinfo.zig with (zig by default).
# cspell:ignore rhcm
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
[ $# -eq 1 ] || { echo "usage: bash RHyperCommitNerdMono/check.sh OUT" >&2; exit 2; }
out=$1
zig=${ZIG:-zig}
# each family and the folder build.sh puts it in; the controls are named for
# the first
families=(RHyperCommitNerdMono RHyperCommitMono)
declare -A dir_of=([RHyperCommitNerdMono]=rhcnm [RHyperCommitMono]=rhcm)
nerd_family=${families[0]}
settings=$here/settings.json
version=$(cut -d- -f2 "$here/release.txt")

errors=0
fail() {
  echo "error: $*" >&2
  errors=$((errors + 1))
}

# fontinfo FONT [GLYPH... | all]: the report of tools/fontinfo.zig
fontinfo() {
  "$zig" run "$root/tools/fontinfo.zig" -- "$@"
}

# field GLYPH N REPORT: field N of the glyph line of GLYPH (1 its id, 2 the
# hash, 3 the shape, 4 to 7 the box, 8 the bytes of instructions)
field() {
  awk -v g="$1" -v n="$2" '$1 == "glyph" && $2 == g { print $(n + 2) }' <<<"$3"
}

# hash GLYPH REPORT: the outline hash of GLYPH
hash() {
  field "$1" 2 "$2"
}

# value KEY REPORT: the rest of the line of KEY
value() {
  sed -n "s/^$1 //p" <<<"$2"
}

# private_use: the private use code points (U+E000 to U+F8FF, planes 15 and
# 16) of the report of fontinfo chars on its input
private_use() {
  grep -E '^char U\+(E[0-9A-F]{3}|F[0-8][0-9A-F]{2}|F[0-9A-F]{4}|10[0-9A-F]{4}) ' | awk '{ print $2 }' || true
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

# The borrowed glyphs: each target (by its code point where it has one), its
# depth, its APART gap, and its moved copies.
targets=() variants=()
declare -A name_of=() depth_of=() apart_of=() copies_of=()
while read -r target code _ _ depth _ apart copies; do
  [ "$code" = - ] && code=$target
  targets+=("$code")
  depth_of[$code]=$depth
  apart_of[$code]=$apart
  name_of[$code]=$target
  copies_of[$code]=
  if [ "$copies" != - ]; then
    IFS=, read -r -a list <<<"$copies"
    variants+=("${list[@]}")
    copies_of[$code]=${list[*]}
  fi
done < <(grep -v '^#' "$here/borrowed.txt" | grep .)
declare -A borrowed=()
for g in "${targets[@]}"; do borrowed[$g]=1; done
# The small figures and fractions, by their code points, and whether each is
# a fraction.
smalls=()
declare -A fraction_of=()
while read -r target code figure _; do
  smalls+=("$code")
  fraction_of[$code]=$([ "$figure" = - ] && echo 1 || echo)
done < <(grep -v '^#' "$here/small.txt" | grep .)

# both notices, as the fonts of upstream give them
notice_commit=$(value name0 "$(fontinfo "$root/text-fonts/commit-mono/src/fonts/fontlab/CommitMonoV143-400Regular.otf")")
notice_atk=$(value name0 "$(fontinfo "$root/text-fonts/atkinson-hyperlegible-mono/fonts/otf/AtkinsonHyperlegibleMono-Regular.otf")")

# The scans of collisions.sh, the longest checks, start first and run for
# every style of both families at once; the loop below reads them.
declare -A scan=()
mkdir -p "$out/check"
for family in "${families[@]}"; do
  for style in Regular Italic Bold "Bold Italic"; do
    name=$family-${style// /}
    font=$out/${dir_of[$family]}/$name.ttf
    [ -f "$font" ] || continue
    for g in "${targets[@]}"; do
      [ "${apart_of[$g]}" != - ] && [[ $g == U+* ]] || continue
      bash "$here/collisions.sh" "$font" "${name_of[$g]}" "$g" "${apart_of[$g]}" "$out/check/$name-$g" \
        >"$out/check/$name-$g.hits" 2>"$out/check/$name-$g.err" &
      scan[$name $g]=$!
    done
  done
done

for family in "${families[@]}"; do
  for entry in "Regular|400|64|0" "Italic|400|1|2" "Bold|700|32|1" "Bold Italic|700|33|3"; do
    IFS='|' read -r style weight fs mac <<<"$entry"
    name=$family-${style// /}
    # the controls and the font with the Nerd Fonts glyphs, of this style
    control=$nerd_family-${style// /}
    font=$out/${dir_of[$family]}/$name.ttf
    [ -f "$font" ] || { fail "$name.ttf: not built"; continue; }

    glyphs=("${targets[@]}" "${variants[@]}" "${smalls[@]}")
    for cv in "${on[@]}"; do glyphs+=("${char[$cv]}" "${alt[$cv]}"); done
    for cv in "${off[@]}"; do glyphs+=("${char[$cv]}"); done
    report=$(fontinfo "$font" "${glyphs[@]}")
    plain=$(fontinfo "$out/control/plain/$control.ttf" "${glyphs[@]}")
    hybrid=$(fontinfo "$out/control/hybrid/$control.ttf" "${targets[@]}" "${variants[@]}" "${smalls[@]}")
    commit=$(fontinfo "$out/control/commit/$control.ttf" "${targets[@]}" "${variants[@]}" "${smalls[@]}")

    for t in glyf fpgm prep cvt gasp; do
      [[ " $(value tables "$report") " == *" $t "* ]] || fail "$name: no $t table"
    done
    [ "$(value name0 "$report")" = "$notice_commit; $notice_atk" ] || fail "$name: name 0 is $(value name0 "$report")"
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
    if [ "$family" = "$nerd_family" ]; then
      [ "$(value pua "$report")" -ge 5000 ] || fail "$name: only $(value pua "$report") private use code points"
    else
      # no glyph of Nerd Fonts: the private use code points of Commit only, and
      # glyph for glyph the font before the patch
      chars=$(fontinfo "$font" chars)
      [ "$(private_use <<<"$chars")" = "$(fontinfo "$out/control/plain/$control.ttf" chars | private_use)" ] ||
        fail "$name: private use code points other than those of Commit Mono: $(private_use <<<"$chars" | tr '\n' ' ')"
      [ "$(value glyphs "$report")" = "$(value glyphs "$hybrid")" ] ||
        fail "$name: $(value glyphs "$report") glyphs, not the $(value glyphs "$hybrid") before the patch"
      diff -q <(fontinfo "$font" all | grep '^id ') <(fontinfo "$out/control/hybrid/$control.ttf" all | grep '^id ') >/dev/null ||
        fail "$name: its glyphs are not those of the font before the patch"
      # Nerd Fonts draws some characters of Commit again (box drawing, block
      # elements, braille, powerline): those keep the glyphs of Commit here.
      # Every other glyph, with a code point or none, is as in the font with
      # them.
      nerd=$out/${dir_of[$nerd_family]}/$control.ttf
      nerd_chars=$(fontinfo "$nerd" chars)
      drawn=$(LC_ALL=C comm -23 <(awk '$1 == "char" { print $2, $4 }' <<<"$chars" | LC_ALL=C sort) \
        <(awk '$1 == "char" { print $2, $4 }' <<<"$nerd_chars" | LC_ALL=C sort))
      missing=$(LC_ALL=C comm -23 <(fontinfo "$font" all | awk '$1 == "id" { print $3 }' | LC_ALL=C sort -u) \
        <(fontinfo "$nerd" all | awk '$1 == "id" { print $3 }' | LC_ALL=C sort -u))
      others=$(LC_ALL=C comm -23 <(echo "$missing") <(awk '{ print $2 }' <<<"$drawn" | LC_ALL=C sort -u) | grep -c . || true)
      [ "$others" = 0 ] || fail "$name: $others glyphs without a character redrawn in $control"
      echo "  $name: $(grep -c . <<<"$drawn" || true) characters that $control has from Nerd Fonts keep the glyphs of Commit Mono, every other glyph the same as in $control"
    fi
    if [ -n "$features" ]; then
      [[ " $(value features "$report") " == *" calt "* ]] || fail "$name: no calt feature"
    fi

    # an alternate swaps the outlines of the character and its alternate glyph
    for cv in "${on[@]}"; do
      c=${char[$cv]} a=${alt[$cv]}
      [ "${taken[$c]}" = 1 ] && [ -z "${borrowed[$c]:-}" ] || continue
      [ "$(hash "$c" "$report")" = "$(hash "$a" "$plain")" ] || fail "$name: $cv: $c is not the outline of $a"
      [ "$(hash "$a" "$report")" = "$(hash "$c" "$plain")" ] || fail "$name: $cv: $a is not the outline of $c"
    done
    for cv in "${off[@]}"; do
      c=${char[$cv]}
      [ -z "${taken[$c]:-}" ] && [ -z "${borrowed[$c]:-}" ] || continue
      [ "$(hash "$c" "$report")" = "$(hash "$c" "$plain")" ] || fail "$name: $cv is off, but $c changed"
    done

    # the borrowed glyphs are the only ones that differ from the font built
    # without them (both before the Nerd Fonts patch)
    declare -A expected=()
    for g in "${targets[@]}" "${variants[@]}" "${smalls[@]}"; do expected[$(field "$g" 1 "$hybrid")]=1; done
    ids_hybrid=$(fontinfo "$out/control/hybrid/$control.ttf" all | grep '^id ')
    ids_commit=$(fontinfo "$out/control/commit/$control.ttf" all | grep '^id ')
    [ "$(wc -l <<<"$ids_hybrid")" = "$(wc -l <<<"$ids_commit")" ] || fail "$name: the glyph count changed with the borrowed glyphs"
    changed=0
    while read -r id; do
      changed=$((changed + 1))
      [ -n "${expected[$id]:-}" ] || fail "$name: glyph $id changed, but is not borrowed"
    done < <(diff <(echo "$ids_hybrid") <(echo "$ids_commit") | sed -n 's/^< id \([0-9]*\) .*/\1/p')
    [ "$changed" = "${#expected[@]}" ] || fail "$name: $changed glyphs changed, not the ${#expected[@]} borrowed and made small"
    unset expected

    for g in "${targets[@]}"; do
      [ "$(hash "$g" "$report")" = "$(hash "$g" "$hybrid")" ] || fail "$name: $g lost its borrowed outline in the patch"
      [ "$(field "$g" 8 "$report")" -gt 0 ] || fail "$name: $g has no hinting"
      if [ "${depth_of[$g]}" = glyph ]; then
        [ "$(field "$g" 5 "$report")" = "$(field "$g" 5 "$commit")" ] || fail "$name: $g reaches $(field "$g" 5 "$report"), not $(field "$g" 5 "$commit")"
      fi
      for v in ${copies_of[$g]}; do
        [ "$(hash "$v" "$report")" = "$(hash "$v" "$hybrid")" ] || fail "$name: $v lost its borrowed outline in the patch"
        [ "$(field "$v" 8 "$report")" -gt 0 ] || fail "$name: $v has no hinting"
        [ "$(field "$v" 3 "$report")" = "$(field "$g" 3 "$report")" ] || fail "$name: $v is not $g moved"
        [ "$(field "$v" 3 "$commit")" = "$(field "$g" 3 "$commit")" ] || fail "$name: $v is not $g moved in Commit Mono"
      done
      echo "  $name $g: box $(field "$g" 4 "$report") $(field "$g" 5 "$report") $(field "$g" 6 "$report") $(field "$g" 7 "$report"), in Commit Mono $(field "$g" 4 "$commit") $(field "$g" 5 "$commit") $(field "$g" 6 "$commit") $(field "$g" 7 "$commit")"
      # smart kerning brings no glyph after it closer to its ink below the
      # baseline than APART, or than with calt off (collisions.sh)
      if [ "${apart_of[$g]}" != - ]; then
        [[ $g == U+* ]] || fail "$name: ${name_of[$g]} has APART but no code point"
        if [ -z "${scan[$name $g]:-}" ]; then
          :
        elif wait "${scan[$name $g]}"; then
          hits=$(cat "$out/check/$name-$g.hits")
          if [ -n "$hits" ]; then
            fail "$name: smart kerning brings glyphs within ${apart_of[$g]} of ${name_of[$g]}:"$'\n'"$hits"
          else
            echo "  $name ${name_of[$g]}: no glyph after it closer than ${apart_of[$g]} below the baseline, or than with calt off"
          fi
        else
          fail "$name: collisions.sh failed:"$'\n'"$(cat "$out/check/$name-$g.err")"
        fi
        rm -rf "$out/check/$name-$g" "$out/check/$name-$g.hits" "$out/check/$name-$g.err"
      fi
    done
    # each small figure differs from that of Commit and fills its box to 2 units
    # (across only where upright: slanted again, its box follows its shape); each
    # fraction differs and stays within the box of Commit, which its bar sets
    for g in "${smalls[@]}"; do
      [ "$(hash "$g" "$report")" = "$(hash "$g" "$hybrid")" ] || fail "$name: $g lost its outline in the patch"
      [ "$(hash "$g" "$hybrid")" != "$(hash "$g" "$commit")" ] || fail "$name: $g is the same as in Commit Mono"
      [ "$(field "$g" 8 "$report")" -gt 0 ] || fail "$name: $g has no hinting"
      box=() was=()
      for n in 4 5 6 7; do box+=("$(field "$g" "$n" "$report")"); was+=("$(field "$g" "$n" "$commit")"); done
      for n in 0 1 2 3; do
        d=$((box[n] - was[n]))
        if [ -n "${fraction_of[$g]}" ]; then
          if [ "$n" -lt 2 ]; then [ "$d" -ge 0 ]; else [ "$d" -le 0 ]; fi || fail "$name: $g reaches out of its box in Commit Mono: ${box[*]}, not ${was[*]}"
        elif [ "$n" = 1 ] || [ "$n" = 3 ] || [ "$mac" -lt 2 ]; then
          [ "$d" -ge -2 ] && [ "$d" -le 2 ] || fail "$name: $g is not in its box in Commit Mono: ${box[*]}, not ${was[*]}"
        fi
      done
      echo "  $name $g: box ${box[*]}, in Commit Mono ${was[*]}"
    done
    echo "$name: $(value glyphs "$report") glyphs, $(value pua "$report") private use code points, weight $weight, fsSelection $(value fs_selection "$report"), macStyle $(value mac_style "$report"), $changed glyphs borrowed or made small"
  done
done

if [ "$errors" -gt 0 ]; then
  echo "$errors problem(s)" >&2
  exit 1
fi
echo "the four fonts of RHyperCommitNerdMono and of RHyperCommitMono in $(cat "$here/release.txt") checked"
