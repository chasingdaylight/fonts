#!/usr/bin/env bash
# cspell:ignore ttfautohint rncm
# Builds RNerdCommitMono from the fonts in commit-mono/ with settings.json:
# the settings emanspeaks chose on commitmono.com (settings.ff), the Nerd
# Fonts patch (Mono, every glyph set), and TrueType hinting by ttfautohint
# with the options upstream hints its release with.
# Usage: bash derived/rncm/build.sh OUT
# OUT/fonts gets the release: the four fonts, the licenses, the settings and
# SHA256SUMS. OUT/control gets the four fonts converted without settings, for
# check.sh. Needs fontforge (with native scripting), ttfautohint, jq and docker.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
[ $# -eq 1 ] || { echo "usage: bash derived/rncm/build.sh OUT" >&2; exit 2; }
mkdir -p "$1"
out=$(cd "$1" && pwd)

# Nerd Fonts 3.5.1: the image of its font-patcher 4.27.2, by digest
patcher=nerdfonts/patcher:4.27.2@sha256:cb44537cfa8dafcc99f8f832660c5639ae3e084575d81180d9353f0c6e306924
# its tag v3.5.1, for the license files the image leaves out
nerd_commit=b894ea7803af6aade63d60a4381e006098ec9c4d
family=RNerdCommitMono
settings=$here/settings.json
src=$root/commit-mono/src/fonts/fontlab
release=$(cat "$here/release.txt")

fail() {
  echo "error: $*" >&2
  exit 1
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

fontforge -version 2>&1 | grep -i version | head -2
ttfautohint --version | head -1
docker pull -q "$patcher"
nerd=$(docker run --rm --entrypoint fontforge "$patcher" -quiet -script /nerd/font-patcher --version)
echo "$nerd"
case $nerd in *"(3.5.1)"*) ;; *) fail "the patcher image is not Nerd Fonts 3.5.1" ;; esac

rm -rf "$out/work" "$out/fonts" "$out/control"
mkdir -p "$out/work/settings" "$out/work/patched" "$out/fonts" "$out/control"
styles=("400Regular Regular" "400Italic Italic" "700Regular Bold" "700Italic Bold Italic")
for entry in "${styles[@]}"; do
  file=${entry%% *}
  style=${entry#* }
  name=$family-${style// /}
  fontforge -quiet -lang=ff -script "$here/settings.ff" "$src/CommitMonoV143-$file.otf" \
    "$out/work/settings/$name.ttf" "$family" "$style" "${alternates:--}" "${features:--}"
  fontforge -quiet -lang=ff -script "$here/settings.ff" "$src/CommitMonoV143-$file.otf" \
    "$out/control/$name.ttf" "$family" "$style" - -
  # renaming off (--makegroups -1): settings.ff named the font
  docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$out/work:/work" -w /work \
    --entrypoint fontforge "$patcher" -quiet -script /nerd/font-patcher \
    --mono --complete --makegroups -1 --quiet --no-progressbars \
    --outputdir /work/patched "/work/settings/$name.ttf"
  [ -f "$out/work/patched/$name.ttf" ] || fail "the patcher wrote no $name.ttf"
done

# as upstream: the Regular is the reference of every style (src/txt/ttfautohint.txt)
for entry in "${styles[@]}"; do
  style=${entry#* }
  name=$family-${style// /}
  ttfautohint -R "$out/work/patched/$family-Regular.ttf" -a sss \
    "$out/work/patched/$name.ttf" "$out/fonts/$name.ttf"
done

cp "$root/commit-mono/src/txt/license.txt" "$out/fonts/OFL.txt"
cp "$settings" "$out/fonts/settings.json"
# the licenses of Nerd Fonts, from its tag, and of its glyph sets, from the image
mkdir -p "$out/fonts/nerd-fonts"
while read -r sum name; do
  curl -fsSL --retry 3 -o "$out/fonts/nerd-fonts/$name" \
    "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/$nerd_commit/$name"
  echo "$sum  $out/fonts/nerd-fonts/$name" | sha256sum -c --quiet || fail "$name of Nerd Fonts changed"
done <<END
1f6ad4edae6479aaace3112ede5279a23284ae54b2a34db66357aef5f64df160 LICENSE
c2a3f634fa1e5001912f4f19a42fa86fdef5654691b70000f936089325aa404f license-audit.md
END
docker run --rm --user "$(id -u):$(id -g)" -v "$out/fonts:/fonts" --entrypoint sh "$patcher" -c '
  set -e
  cd /nerd/src/glyphs
  for f in */LICENSE*; do mkdir -p "/fonts/nerd-fonts/glyphs/${f%/*}"; cp "$f" "/fonts/nerd-fonts/glyphs/$f"; done'
sums=$(cd "$out/fonts" && find . -type f | sed 's#^\./##' | LC_ALL=C sort | xargs sha256sum)
echo "$sums" >"$out/fonts/SHA256SUMS"
rm -rf "$out/work"
echo "built $release in $out/fonts"
