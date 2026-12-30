#!/usr/bin/env bash
# For each font folder whose upstream has a newer release (tools/updates.sh),
# opens one pull request into main from the branch <font>-updates-<version>
# (<font> the folder name without its group), carrying the next patch version,
# and starts the Check workflow on it; for a release whose license changed,
# opens an issue for emanspeaks instead. Skips
# a font and version that already has its pull request or issue, open or
# closed. Run on a clean checkout of main, by the Updates workflow.
# Usage: bash tools/update-prs.sh [--dry-run]   (--dry-run opens nothing)
# Needs gh (with GH_TOKEN), git and what tools/updates.sh needs.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=provenance.sh
source tools/provenance.sh
dry=${1:-}
base=$(git rev-parse HEAD)
version=$(sed -n 's/^ *\.version = "\(.*\)",$/\1/p' build.zig.zon)
next=${version%.*}.$((${version##*.} + 1))

# pr_exists BRANCH: 0 when a pull request from BRANCH was ever opened
pr_exists() {
  [ "$(gh pr list --state all --head "$1" --json number --jq length)" != 0 ]
}

# issue_exists TITLE: 0 when an issue of that title was ever opened
issue_exists() {
  [ -n "$(T="$1" gh issue list --state all --search "$1 in:title" --json title \
    --jq '.[] | select(.title == env.T) | .title')" ]
}

# branch_update NAME VERSION BRANCH: the branch, made from main and pushed
branch_update() {
  git checkout -q -B "$3" "$base" &&
    bash tools/updates.sh --apply "$1" &&
    sed -i "s/^\( *\.version = \"\)$version\",$/\1$next\",/" build.zig.zon &&
    bash tools/check.sh &&
    git add -A &&
    git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
      commit -q -m "$1: $2" &&
    git push -q origin "$3"
}

# open_pr NAME TAG VERSION BRANCH
open_pr() {
  local name=$1 tag=$2 ver=$3 branch=$4 rc=0
  if ! git ls-remote --exit-code --heads origin "$branch" >/dev/null; then
    branch_update "$name" "$ver" "$branch" || rc=1
    git checkout -q -f --detach "$base" && git clean -fdq
    [ "$rc" = 0 ] || return 1
  fi
  gh pr create --base main --head "$branch" --label feature --title "$name: $ver" --body "$(
    printf '%s\n\n%s\n' \
      "Brings \`$name\` to the release \`$tag\` of $(field "$name" Upstream | cut -d' ' -f1), the same files at the same paths, and this package to $next. Opened by the Updates workflow (\`tools/update-prs.sh\`); merging it releases $next." \
      "The Updates workflow started the Check workflow on this branch, since a pull request its token opens starts no workflow; the run shows among this pull request's checks."
  )" || return 1
  gh workflow run check.yml --ref "$branch"
}

# open_issue NAME TAG TITLE
open_issue() {
  gh issue create --label question --assignee emanspeaks --title "$3" --body "$(
    printf '%s\n\n%s\n' \
      "The release \`$2\` of \`$1\` changes a license file beyond its years (\`bash tools/updates.sh --apply $1\` changes nothing and says so), so the Updates workflow opened no pull request for it." \
      "@emanspeaks: should the repository take \`$2\` under the new terms, or keep its present release (as remix-icon does, #3)? Opened by the Updates workflow (\`tools/update-prs.sh\`)."
  )"
}

failed=0
while read -r st name tag; do
  ver=$(version_of "$(track "$name" | cut -d' ' -f1)" "${tag:-}")
  # by the folder name without its group, so a moved folder keeps its history
  font=${name##*/}
  branch="$font-updates-$ver"
  title="$font $ver: the license changed"
  case $st in
    current) echo "$name: current ($tag)" ;;
    unreachable) echo "$name: upstream cannot be read; skipped" >&2 ;;
    untracked) echo "$name: not tracked" ;;
    newer)
      if pr_exists "$branch"; then
        echo "$name: $branch already has its pull request"
      elif [ "$dry" = --dry-run ]; then
        echo "$name: would open a pull request from $branch ($tag, package $next)"
      else
        open_pr "$name" "$tag" "$ver" "$branch" || { echo "$name: no pull request opened" >&2; failed=1; }
      fi ;;
    license)
      if issue_exists "$title"; then
        echo "$name: \"$title\" already has its issue"
      elif [ "$dry" = --dry-run ]; then
        echo "$name: would open the issue \"$title\""
      else
        open_issue "$name" "$tag" "$title" || { echo "$name: no issue opened" >&2; failed=1; }
      fi ;;
  esac
done < <(bash tools/updates.sh --porcelain)
exit "$failed"
