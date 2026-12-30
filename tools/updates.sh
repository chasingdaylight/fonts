#!/usr/bin/env bash
# Checks each font folder's upstream for a newer release within the folder's
# line (the "- Track:" line of its PROVENANCE.md), or brings one in.
#   bash tools/updates.sh              report every folder
#   bash tools/updates.sh --porcelain  one line per folder: STATE NAME [TAG]
#   bash tools/updates.sh --apply NAME bring NAME to its newer release
#   bash tools/updates.sh --refresh NAME check NAME against its release again
# STATE is current, newer, license (newer, but a license file changed beyond
# its years), unreachable (reported and skipped) or untracked (a Track of kind
# none: upstream publishes nothing that can be followed). --apply changes nothing
# and exits 3 when the license changed, 1 when upstream cannot be read.
# Needs gh (with GH_TOKEN), curl, git, tar, sha1sum and sha256sum (or shasum).
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=sha256.sh
source tools/sha256.sh
# shellcheck source=provenance.sh
source tools/provenance.sh

tmp=$(mktemp -d)
# on Windows, a path native programs read even with brackets in it
tmp=$(cd "$tmp" && { pwd -W 2>/dev/null || pwd; })
trap 'rm -rf "$tmp"' EXIT

# enc REF: a tag or branch as part of an API path (a tag like @ibm/plex-sans@2.0.0)
enc() {
  local s=${1//@/%40}
  echo "${s//\//%2F}"
}

# blob_hash SOURCE BRANCH PATH: the git blob hash of PATH, from a googlesource.com server
blob_hash() {
  curl -gsfL --retry 3 "$1/+/refs/heads/$2/$(dirname "$3")?format=JSON" | tr -d ' \n' |
    grep -oE '"id":"[0-9a-f]{40}","name":"[^"]*"' | grep -F "\"name\":\"$(basename "$3")\"" | cut -d'"' -f4
}

# latest KIND SOURCE SELECTOR: the newest tag (or commit) of the folder's line
latest() {
  case $1 in
    tags) gh api --paginate "repos/$2/git/matching-refs/tags" --jq '.[].ref' |
      sed 's#^refs/tags/##' | { grep -E "$3" || true; } | sort -V | tail -1 ;;
    npm) curl -gsfL --retry 3 "https://registry.npmjs.org/$2" | grep -o '"dist-tags":{[^}]*}' |
      grep -o "\"$3\":\"[^\"]*\"" | cut -d'"' -f4 ;;
    release) gh api "repos/$2/releases/latest" --jq .tag_name ;;
    # BRANCH, or BRANCH:PATH for the last commit that changed PATH
    commit) case $3 in
        *:*) gh api "repos/$2/commits?sha=$(enc "${3%%:*}")&path=${3#*:}&per_page=1" --jq '.[0].sha' ;;
        *) gh api "repos/$2/commits/$(enc "$3")" --jq .sha ;;
      esac ;;
    # BRANCH:PATH; the blob hash of PATH stands for its release
    blob) blob_hash "$2" "${3%%:*}" "${3#*:}" ;;
  esac
}

# npm_pkg SOURCE VERSION: unpacks the package into $tmp/npm-VERSION, checked
npm_pkg() {
  local d="$tmp/npm-$2" manifest url sum
  [ -d "$d" ] && return 0
  manifest=$(curl -gsfL --retry 3 "https://registry.npmjs.org/$1/$2") || return 1
  url=$(grep -o '"tarball":"[^"]*"' <<<"$manifest" | head -1 | cut -d'"' -f4)
  sum=$(grep -o '"shasum":"[^"]*"' <<<"$manifest" | head -1 | cut -d'"' -f4)
  curl -gsfL --retry 3 "$url" -o "$tmp/pkg.tgz" || return 1
  [ "$(sha1sum "$tmp/pkg.tgz" | cut -c1-40)" = "$sum" ] || { echo "  $url: SHA-1 differs" >&2; return 1; }
  mkdir -p "$d" && tar -xzf "$tmp/pkg.tgz" -C "$d" && rm "$tmp/pkg.tgz"
  printf '%s\n%s\n' "$url" "$sum" >"$d.info"
}

# release_asset SOURCE TAG ASSET: unpacks the asset into $tmp/rel-TAG-ASSET, checked
release_asset() {
  local d="$tmp/rel-$2-$3" line url digest
  [ -d "$d" ] && return 0
  line=$(gh api "repos/$1/releases/tags/$(enc "$2")" --jq ".assets[]|select(.name==\"$3\")|.browser_download_url+\" \"+(.digest//\"\")") || return 1
  read -r url digest <<<"$line"
  [ -n "$url" ] || { echo "  $3: no such asset in $2" >&2; return 1; }
  curl -gsfL --retry 3 "$url" -o "$tmp/asset" || return 1
  [ "sha256:$(sha256 "$tmp/asset")" = "$digest" ] || { echo "  $url: SHA-256 differs" >&2; return 1; }
  mkdir -p "$d" && tar -xf "$tmp/asset" -C "$d" && rm "$tmp/asset"
  printf '%s\n%s\n' "$url" "${digest#sha256:}" >"$d.info"
}

# fetch NAME TAG PATH DEST: one upstream file of NAME at TAG, checked
fetch() {
  local kind src sel cur want
  read -r kind src sel cur <<<"$(track "$1")"
  mkdir -p "$(dirname "$4")"
  case $kind in
    tags | commit)
      local u=${3// /%20}
      curl -gsfL --retry 3 "https://raw.githubusercontent.com/$src/$2/$u" >"$4" || return 1
      want=$(gh api "repos/$src/contents/$u?ref=$(enc "$2")" --jq .sha) || return 1
      [ "$want" = "$(git hash-object --no-filters "$4")" ] || { echo "  $3: git blob hash differs" >&2; return 1; } ;;
    blob)
      curl -gsfL --retry 3 "$src/+/refs/heads/${sel%%:*}/$3?format=TEXT" | base64 -d >"$4" || return 1
      if [ "$3" = "${sel#*:}" ]; then want=$2; else want=$(blob_hash "$src" "${sel%%:*}" "$3") || return 1; fi
      [ "$want" = "$(git hash-object --no-filters "$4")" ] || { echo "  $3: git blob hash differs" >&2; return 1; } ;;
    npm) npm_pkg "$src" "$2" && cp "$tmp/npm-$2/package/$3" "$4" ;;
    release) release_asset "$src" "$2" "$sel" && cp "$tmp/rel-$2-$sel/$3" "$4" ;;
  esac
}

# license_changed NAME TAG: 0 when a license file of upstream changed beyond years
license_changed() {
  local lic
  while IFS= read -r lic; do
    grep -qxF "$lic" < <(upstream_files "$1") || continue
    fetch "$1" "$2" "$lic" "$tmp/lic/$1/$lic" || return 2
    cmp -s <(sed -E 's/[0-9]{4}/YYYY/g' "$1/$lic") <(sed -E 's/[0-9]{4}/YYYY/g' "$tmp/lic/$1/$lic") || return 0
  done < <(list_field "$1" "License files")
  return 1
}

# state NAME: prints STATE NAME [TAG]
state() {
  local kind src sel cur new rc=0
  read -r kind src sel cur <<<"$(track "$1")"
  if [ "$kind" = none ]; then
    echo "untracked $1 $cur"
    return
  fi
  if ! new=$(latest "$kind" "$src" "$sel") || [ -z "$new" ]; then
    echo "unreachable $1"
    return
  fi
  if [ "$new" = "$cur" ]; then
    echo "current $1 $cur"
    return
  fi
  license_changed "$1" "$new" || rc=$?
  case $rc in
    0) echo "license $1 $new" ;;
    1) echo "newer $1 $new" ;;
    *) echo "unreachable $1 $new" ;;
  esac
}

# release_lines NAME TAG: the new Release and Downloaded from lines
release_lines() {
  local kind src sel cur info sha date how
  read -r kind src sel cur <<<"$(track "$1")"
  case $kind in
    tags | release)
      info=$(gh api "repos/$src/commits/$(enc "$2")" --jq '.sha+" "+.commit.committer.date[0:10]')
      read -r sha date <<<"$info"
      how="tag"
      gh api "repos/$src/releases/tags/$(enc "$2")" --silent 2>/dev/null && how="tag and release"
      echo "- Release: $(version_of "$kind" "$2") ($how \`$2\`, commit $sha, $date)."
      if [ "$kind" = tags ]; then
        echo "- Downloaded from: https://raw.githubusercontent.com/$src/$2/ followed by the path of each file (each checked against the git blob hash upstream gives it)."
      else
        { read -r url; read -r digest; } <"$tmp/rel-$2-$sel.info"
        echo "- Downloaded from: $url (SHA-256 $digest, as GitHub gives it), the files at their paths in the archive."
      fi ;;
    npm)
      date=$(curl -gsfL --retry 3 "https://registry.npmjs.org/$src" | grep -o "\"$2\":\"[0-9][0-9T:.Z-]*\"" | head -1 | cut -d'"' -f4)
      { read -r url; read -r sum; } <"$tmp/npm-$2.info"
      echo "- Release: $2 (npm package \`$src\`, dist-tag \`$sel\`, published ${date:0:10})."
      echo "- Downloaded from: $url (SHA-1 $sum, as the registry gives it), the files at their paths in the package." ;;
    commit)
      date=$(gh api "repos/$src/commits/$(enc "$2")" --jq '.commit.committer.date[0:10]')
      if [ "${sel#*:}" = "$sel" ]; then
        echo "- Release: none tagged; commit $2 of \`$sel\` ($date)."
      else
        echo "- Release: none tagged; commit $2 of \`${sel%%:*}\`, the last to change \`${sel#*:}\` ($date)."
      fi
      echo "- Downloaded from: https://raw.githubusercontent.com/$src/$2/ followed by the path of each file (each checked against the git blob hash upstream gives it)." ;;
    blob)
      sha=$(curl -gsfL --retry 3 "$src/+/refs/heads/${sel%%:*}?format=JSON" | grep -m1 '"commit"' | cut -d'"' -f4)
      echo "- Release: none tagged for the font; \`${sel#*:}\` as git blob $2, in \`${sel%%:*}\` at commit $sha."
      echo "- Downloaded from: $src/+/$sha/ followed by the path of each file and \`?format=TEXT\` (each checked against the git blob hash upstream gives it)." ;;
  esac
}

# apply NAME: brings NAME to its newer release
apply() {
  local name=$1 kind src sel cur st new p lines
  [ -f "$name/PROVENANCE.md" ] || { echo "no font folder $name" >&2; exit 2; }
  read -r kind src sel cur <<<"$(track "$name")"
  read -r st _ new <<<"$(state "$name")"
  case $st in
    current) echo "$name is current ($cur)"; return 0 ;;
    untracked) echo "$name is not tracked: $(field "$name" Track)"; return 0 ;;
    unreachable) echo "$name: upstream cannot be read; nothing changed" >&2; exit 1 ;;
    license) echo "$name $new: a license file changed beyond its years; nothing changed" >&2; exit 3 ;;
  esac
  while IFS= read -r p; do
    fetch "$name" "$new" "$p" "$tmp/new/$p" || { echo "$name $new: $p cannot be fetched; nothing changed" >&2; exit 1; }
  done < <(upstream_files "$name")
  lines=$(release_lines "$name" "$new")
  while IFS= read -r p; do
    cp "$tmp/new/$p" "$name/$p"
  done < <(upstream_files "$name")
  rewrite "$name" "$new" "$lines"
  echo "$name: $cur -> $new"
}

# refresh NAME: fetches NAME's present release again, checks that every file
# is the same, and rewrites its Release and Downloaded from lines
refresh() {
  local name=$1 kind src sel cur p
  read -r kind src sel cur <<<"$(track "$name")"
  [ "$kind" != none ] || { echo "$name is not tracked; nothing to fetch again" >&2; exit 1; }
  while IFS= read -r p; do
    fetch "$name" "$cur" "$p" "$tmp/new/$p" || { echo "$name $cur: $p cannot be fetched" >&2; exit 1; }
    [ "$(sha256 "$tmp/new/$p")" = "$(sha256 "$name/$p")" ] || { echo "$name $cur: $p differs from upstream" >&2; exit 1; }
  done < <(upstream_files "$name")
  rewrite "$name" "$cur" "$(release_lines "$name" "$cur")" "$(field "$name" Fetched)"
  echo "$name: $cur is as upstream publishes it"
}

case ${1:-} in
  "" | --porcelain)
    while IFS= read -r name; do
      line=$(state "$name")
      if [ -n "${1:-}" ]; then
        echo "$line"
      else
        read -r st _ tag <<<"$line"
        printf '%-40s %-12s %s\n' "$name" "$st" "${tag:-}"
      fi
    done < <(folders) ;;
  --apply) apply "${2:?usage: bash tools/updates.sh --apply NAME}" ;;
  --refresh) refresh "${2:?usage: bash tools/updates.sh --refresh NAME}" ;;
  *) echo "usage: bash tools/updates.sh [--porcelain | --apply NAME | --refresh NAME]" >&2; exit 2 ;;
esac
