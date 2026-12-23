# shellcheck shell=bash
# Reading and writing the font folders' PROVENANCE.md, for check.sh and updates.sh.
# Run from the repository's root.

# folders: every font folder, by the PROVENANCE.md files git tracks or would add
folders() {
  git ls-files --cached --others --exclude-standard | grep -E '(^|/)PROVENANCE\.md$' | sed -E 's#/?PROVENANCE\.md$##'
}

# field FOLDER NAME: the value of its "- NAME: " line, code spans unwrapped
field() {
  sed -n "s/^- $2: //p" "$1/PROVENANCE.md" | head -1 | tr -d '`'
}

# list_field FOLDER NAME: a comma-separated field, one item a line
list_field() {
  field "$1" "$2" | tr ',' '\n' | sed 's/^ *//; s/ *$//' | { grep -v '^$' || true; }
}

# track FOLDER: KIND SOURCE SELECTOR CURRENT, from its "- Track:" line
track() {
  field "$1" Track
}

# sums FOLDER: the lines "<hash>  <path>" of its SHA-256 block
sums() {
  local fence='```'
  sed -n '/^## SHA-256/,$p' "$1/PROVENANCE.md" | sed -n "/^${fence}text\$/,/^${fence}\$/p" | { grep -vF "$fence" || true; }
}

# upstream_files FOLDER: its files that come from upstream (not "- Added files:")
upstream_files() {
  sums "$1" | cut -c67- | { grep -vxF -f <(list_field "$1" "Added files") || true; }
}

# version_of KIND TAG: the version a tag names (v4.7.0 and @ibm/plex-mono@2.5.0
# name 4.7.0 and 2.5.0); the first seven digits of a commit, or of a
# file followed by its blob hash, stand for its version
version_of() {
  local t=${2##*@}
  if [ "$1" = commit ] || [ "$1" = blob ]; then echo "${2:0:7}"; else echo "${t#v}"; fi
}

# rewrite FOLDER NEW LINES [FETCHED]: after an update to NEW, its Release,
# Downloaded from, Fetched (today, or FETCHED) and Track lines (LINES holds
# the first two), its SHA-256 block, and its row in the readme
rewrite() {
  local folder=$1 new=$2 release downloaded kind src sel cur prov="$1/PROVENANCE.md"
  local fetched=${4:-$(date -u +%F)} out
  out=$(mktemp)
  release=$(sed -n 1p <<<"$3")
  downloaded=$(sed -n 2p <<<"$3")
  read -r kind src sel cur <<<"$(track "$folder")"
  # through the environment: awk -v would read the backslashes of a selector
  R="$release" D="$downloaded" F="- Fetched: $fetched" T="- Track: \`$kind $src $sel $new\`" awk '
    /^## SHA-256/ { exit }
    index($0, "- Release: ") == 1 { print ENVIRON["R"]; next }
    index($0, "- Downloaded from: ") == 1 { print ENVIRON["D"]; next }
    index($0, "- Fetched: ") == 1 { print ENVIRON["F"]; next }
    index($0, "- Track: ") == 1 { print ENVIRON["T"]; next }
    { print }' "$prov" >"$out"
  { printf '## SHA-256\n\n'; bash tools/sums.sh "$folder"; } >>"$out"
  mv "$out" "$prov"
  local row_from row_to
  row_from=$(version_of "$kind" "$cur")
  row_to=$(version_of "$kind" "$new")
  LINK="]($folder/)" FROM="$row_from" TO="$row_to" awk '
    BEGIN { link = ENVIRON["LINK"]; from = ENVIRON["FROM"]; to = ENVIRON["TO"] }
    # only in the third cell of the row, its version
    index($0, link) > 0 && (n = split($0, cell, "|")) > 4 {
      out = ""; s = cell[4]
      while ((i = index(s, from)) > 0) { out = out substr(s, 1, i - 1) to; s = substr(s, i + length(from)) }
      cell[4] = out s
      $0 = cell[1]
      for (k = 2; k <= n; k++) $0 = $0 "|" cell[k]
    }
    { print }' README.md >README.md.new
  mv README.md.new README.md
}
