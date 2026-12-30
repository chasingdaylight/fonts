#!/usr/bin/env bash
# Builds RHyperCommitNerdMono and RHyperCommitMono from the fonts in
# text-fonts/commit-mono/ and text-fonts/atkinson-hyperlegible-mono/: the
# glyphs of borrowed.txt taken from Atkinson and fitted to Commit, and the
# small figures and fractions of small.txt made again from them (borrow.ff),
# the settings emanspeaks chose on commitmono.com (settings.json, applied by
# settings.ff), for RHyperCommitNerdMono the Nerd Fonts patch (Mono, every
# glyph set), and TrueType hinting by ttfautohint with the options upstream
# hints its release with. RHyperCommitMono is the same font without the patch.
# Usage: bash RHyperCommitNerdMono/build.sh OUT
# OUT/rhcnm and OUT/rhcm get the release of each font: its four fonts, its
# licenses, the settings and SHA256SUMS. OUT/control gets, for check.sh, each
# style before the Nerd Fonts patch: as built (hybrid), without the borrowed
# glyphs (commit), and without settings or borrowed glyphs (plain). Needs
# fontforge (with native scripting), ttfautohint, jq, docker, and Zig (ZIG
# names it; zig by default) for tools/fontinfo.zig.
# cspell:ignore rhcm
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
[ $# -eq 1 ] || { echo "usage: bash RHyperCommitNerdMono/build.sh OUT" >&2; exit 2; }
mkdir -p "$1"
out=$(cd "$1" && pwd)

# Nerd Fonts 3.5.1: the image of its font-patcher 4.27.2, by digest
patcher=nerdfonts/patcher:4.27.2@sha256:cb44537cfa8dafcc99f8f832660c5639ae3e084575d81180d9353f0c6e306924
# its tag v3.5.1, for the license files the image leaves out
nerd_commit=b894ea7803af6aade63d60a4381e006098ec9c4d
family=RHyperCommitNerdMono
# the same font without the Nerd Fonts patch
family_rhcm=RHyperCommitMono
settings=$here/settings.json
src=$root/text-fonts/commit-mono/src/fonts/fontlab
atk=$root/text-fonts/atkinson-hyperlegible-mono/fonts/otf
release=$(cat "$here/release.txt")
zig=${ZIG:-zig}

fail() {
  echo "error: $*" >&2
  exit 1
}

# notice FONT: name ID 0 of FONT, its copyright notice
notice() {
  "$zig" run "$root/tools/fontinfo.zig" -- "$1" | sed -n 's/^name0 //p'
}

# The settings this recipe supports: the Regular of weight 400, as the
# website gives it, and the Bold of 700; no spacing or height change.
[ "$(jq -r .weight "$settings")" = 400 ] || fail "settings.json: only weight 400 is supported"
[ "$(jq -r .italic "$settings")" = false ] || fail "settings.json: only italic false is supported"
[ "$(jq -r .letterSpacing "$settings")" = 0 ] || fail "settings.json: only letterSpacing 0 is supported"
[ "$(jq -r .lineHeight "$settings")" = 1 ] || fail "settings.json: only lineHeight 1 is supported"
# the website takes the alternates last first (download_wizard.js)
alternates=$(jq -r '[.alternates | to_entries[] | select(.value) | .key] | reverse | join(",")' "$settings")
features=$(jq -r '[.features | to_entries[] | select(.value) | .key] | join(",")' "$settings")
# the lines of borrowed.txt as borrow.ff takes them
entries=$(awk '!/^#/ && NF {
  if (NF != 8) { print "borrowed.txt: line " NR " has " NF " fields, not 8" > "/dev/stderr"; exit 1 }
  printf "%s%s:%s:%s:%s:%s:%s", sep, $1, $3, $4, $5, $6, $8; sep = ";"
}' "$here/borrowed.txt")
[ -n "$entries" ] || fail "borrowed.txt: no glyphs"
# and the glyph with an APART gap, for settings.ff (one at most)
apart=$(awk '!/^#/ && NF && $7 != "-" { printf "%s%s:%s", sep, $1, $7; sep = ";" }' "$here/borrowed.txt")
case $apart in *";"*) fail "borrowed.txt: APART for one glyph at most" ;; "") apart=- ;; esac
# and of small.txt
small=$(awk '!/^#/ && NF {
  if (NF != 6) { print "small.txt: line " NR " has " NF " fields, not 6" > "/dev/stderr"; exit 1 }
  printf "%s%s:%s:%s:%s:%s", sep, $1, $3, $4, $5, $6; sep = ";"
}' "$here/small.txt")
[ -n "$small" ] || small=-

fontforge -version 2>&1 | grep -i version | head -2
ttfautohint --version | head -1

# start LOG CMD...: runs CMD in the background, its output into LOG
pids=() logs=()
start() {
  local log=$1
  shift
  "$@" >"$log" 2>&1 &
  pids+=("$!") logs+=("$log")
}

# finish: waits for the jobs of start, prints their logs in the order they
# started, and fails if one failed
finish() {
  local i status=0
  for i in "${!pids[@]}"; do
    wait "${pids[$i]}" || status=1
    cat "${logs[$i]}"
  done
  pids=() logs=()
  [ "$status" = 0 ] || fail "a step failed (above)"
}

# prepare FILE FROM STYLE NOTICE: one style with the borrowed glyphs and the
# settings, named for both families, and its controls
prepare() {
  local name=$family-${3// /} commit=$src/CommitMonoV143-$1.otf atkinson=$atk/AtkinsonHyperlegibleMono-$2.otf
  local rhcm=$family_rhcm-${3// /}
  echo "== $name: Commit Mono $1, Atkinson Hyperlegible Mono $2"
  cp "$commit" "$out/work/scratch/$name.otf"
  fontforge -quiet -lang=ff -script "$here/borrow.ff" "$commit" "$atkinson" \
    "$out/work/borrowed/$name.sfd" "$entries" "$4" "$small" "$out/work/scratch/$name.otf"
  fontforge -quiet -lang=ff -script "$here/borrow.ff" "$commit" "$atkinson" \
    "$out/work/commit/$name.sfd" - - - -
  fontforge -quiet -lang=ff -script "$here/settings.ff" "$out/work/borrowed/$name.sfd" \
    "$out/work/settings/$name.ttf,$out/work/settings/$rhcm.ttf" "$family,$family_rhcm" "$3" \
    "${alternates:--}" "${features:--}" "$apart"
  fontforge -quiet -lang=ff -script "$here/settings.ff" "$out/work/commit/$name.sfd" \
    "$out/control/commit/$name.ttf" "$family" "$3" "${alternates:--}" "${features:--}" -
  fontforge -quiet -lang=ff -script "$here/settings.ff" "$commit" \
    "$out/control/plain/$name.ttf" "$family" "$3" - - -
  cp "$out/work/settings/$name.ttf" "$out/control/hybrid/$name.ttf"
}

# nerd_patch NAME: the Nerd Fonts patch of one style
nerd_patch() {
  echo "== $1: the Nerd Fonts patch"
  # renaming off (--makegroups -1): settings.ff named the font
  docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$out/work:/work" -w /work \
    --entrypoint fontforge "$patcher" -quiet -script /nerd/font-patcher \
    --mono --complete --makegroups -1 --quiet --no-progressbars \
    --outputdir /work/patched "/work/settings/$1.ttf"
  [ -f "$out/work/patched/$1.ttf" ] || fail "the patcher wrote no $1.ttf"
}

# pull_patcher: the patcher image, checked to be Nerd Fonts 3.5.1
pull_patcher() {
  docker pull -q "$patcher"
  nerd=$(docker run --rm --entrypoint fontforge "$patcher" -quiet -script /nerd/font-patcher --version)
  echo "$nerd"
  case $nerd in *"(3.5.1)"*) ;; *) fail "the patcher image is not Nerd Fonts 3.5.1" ;; esac
}

# hint FROM FAMILY TO STYLE: ttfautohint of one style; as upstream, the Regular
# is the reference of every style (src/txt/ttfautohint.txt)
hint() {
  local name=$2-${4// /}
  echo "== $name: ttfautohint"
  ttfautohint -R "$1/$2-Regular.ttf" -a sss "$1/$name.ttf" "$3/$name.ttf"
}

rm -rf "$out/work" "$out/fonts" "$out/rhcnm" "$out/rhcm" "$out/control"
mkdir -p "$out/work/scratch" "$out/work/borrowed" "$out/work/commit" "$out/work/settings" "$out/work/patched" \
  "$out/work/logs" "$out/rhcnm" "$out/rhcm" "$out/control/hybrid" "$out/control/commit" "$out/control/plain"
# the font of Commit, the font of Atkinson whose stems are closest once
# fitted, and the style
styles=("400Regular|Regular|Regular" "400Italic|Italic|Italic"
  "700Regular|SemiBold|Bold" "700Italic|SemiBoldItalic|Bold Italic")
# The styles are independent until the hinting, so each step runs for the
# four at once, and the image is pulled meanwhile. RHyperCommitMono, which has
# no patch, is hinted while RHyperCommitNerdMono is patched.
start "$out/work/logs/pull.log" pull_patcher
for entry in "${styles[@]}"; do
  IFS='|' read -r file from style <<<"$entry"
  name=$family-${style// /}
  notices="$(notice "$src/CommitMonoV143-$file.otf"); $(notice "$atk/AtkinsonHyperlegibleMono-$from.otf")"
  start "$out/work/logs/$name-prepare.log" prepare "$file" "$from" "$style" "$notices"
done
finish
for entry in "${styles[@]}"; do
  IFS='|' read -r _ _ style <<<"$entry"
  start "$out/work/logs/$family-${style// /}-patch.log" nerd_patch "$family-${style// /}"
done
for entry in "${styles[@]}"; do
  IFS='|' read -r _ _ style <<<"$entry"
  start "$out/work/logs/$family_rhcm-${style// /}-hint.log" hint "$out/work/settings" "$family_rhcm" "$out/rhcm" "$style"
done
finish
for entry in "${styles[@]}"; do
  IFS='|' read -r _ _ style <<<"$entry"
  start "$out/work/logs/$family-${style// /}-hint.log" hint "$out/work/patched" "$family" "$out/rhcnm" "$style"
done
finish

# the licenses of Commit and Atkinson, and the recipe, in both
for dir in "$out/rhcnm" "$out/rhcm"; do
  cp "$root/text-fonts/commit-mono/src/txt/license.txt" "$dir/OFL.txt"
  cp "$root/text-fonts/atkinson-hyperlegible-mono/OFL.txt" "$dir/OFL-AtkinsonHyperlegibleMono.txt"
  cp "$settings" "$dir/settings.json"
  cp "$here/borrowed.txt" "$here/small.txt" "$dir/"
done
# the licenses of Nerd Fonts, from its tag, and of its glyph sets, from the
# image, in RHyperCommitNerdMono only
mkdir -p "$out/rhcnm/nerd-fonts"
while read -r sum name; do
  curl -fsSL --retry 3 -o "$out/rhcnm/nerd-fonts/$name" \
    "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/$nerd_commit/$name"
  echo "$sum  $out/rhcnm/nerd-fonts/$name" | sha256sum -c --quiet || fail "$name of Nerd Fonts changed"
done <<END
1f6ad4edae6479aaace3112ede5279a23284ae54b2a34db66357aef5f64df160 LICENSE
c2a3f634fa1e5001912f4f19a42fa86fdef5654691b70000f936089325aa404f license-audit.md
END
docker run --rm --user "$(id -u):$(id -g)" -v "$out/rhcnm:/fonts" --entrypoint sh "$patcher" -c '
  set -e
  cd /nerd/src/glyphs
  for f in */LICENSE*; do mkdir -p "/fonts/nerd-fonts/glyphs/${f%/*}"; cp "$f" "/fonts/nerd-fonts/glyphs/$f"; done'
for dir in "$out/rhcnm" "$out/rhcm"; do
  sums=$(cd "$dir" && find . -type f | sed 's#^\./##' | LC_ALL=C sort | xargs sha256sum)
  echo "$sums" >"$dir/SHA256SUMS"
done
rm -rf "$out/work"
echo "built $release in $out/rhcnm and $out/rhcm"
