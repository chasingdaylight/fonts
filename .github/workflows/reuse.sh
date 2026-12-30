#!/usr/bin/env bash
# Finds the passed pull request run whose artifacts a release publishes in
# place of building them again, as zfls does (its ci.yml, the job reuse): a run
# of WORKFLOW, of a pull request of this repository that the commit SHA merged,
# that has not expired and recorded in its artifact tested-tree the tree WANT,
# and has every artifact of ARTIFACTS (comma separated), none expired.
# Prints its id, or nothing. NAMED, when not empty, is taken as it is. With DRY
# set to true, the pull requests still open count too, for a dry run (see
# tree).
# Usage: bash .github/workflows/reuse.sh find WORKFLOW ARTIFACTS WANT SHA NAMED DRY
#        bash .github/workflows/reuse.sh tree DRY
# tree prints the tree a release of HEAD looks for: that of HEAD, or with DRY
# true the tree a merge of HEAD into main would have, which is the tree GitHub
# tests in a pull request into main (its merge ref) and the tree of the merge
# commit that merging it makes. Needs gh and GH_TOKEN, and GITHUB_REPOSITORY.
set -euo pipefail

case ${1:-} in
  tree)
    [ $# -eq 2 ] || { echo "usage: bash .github/workflows/reuse.sh tree DRY" >&2; exit 2; }
    if [ "$2" = true ]; then
      git merge-tree --write-tree origin/main HEAD | head -1
    else
      git rev-parse 'HEAD^{tree}'
    fi
    ;;
  find)
    [ $# -eq 7 ] || { echo "usage: bash .github/workflows/reuse.sh find WORKFLOW ARTIFACTS WANT SHA NAMED DRY" >&2; exit 2; }
    workflow=$2 artifacts=$3 want=$4 sha=$5 named=$6 dry=$7
    repo=$GITHUB_REPOSITORY
    if [ -n "$named" ]; then
      echo "the artifact of run $named, as named" >&2
      echo "$named"
      exit 0
    fi
    # only runs of the branches of this repository (the pull request of a fork
    # runs its own copy of the workflow, which can upload anything), of a pull
    # request this commit merged, by the head commit it ended on; the records
    # of GitHub say so, not the artifacts of the run
    merged='select(.merged_at != null)'
    [ "$dry" = true ] && merged='select(.merged_at != null or .state == "open")'
    heads=" $(gh api "repos/$repo/commits/$sha/pulls" --jq "[.[] | $merged | .head.sha] | join(\" \")") "
    runs=$(gh api "repos/$repo/actions/workflows/$workflow/runs?event=pull_request&status=success&per_page=50" \
      --jq ".workflow_runs[] | select(.head_repository.full_name == \"$repo\") | \"\(.id) \(.head_sha)\"")
    work=$(mktemp -d)
    while read -r id head; do
      [ -n "$id" ] || continue
      if [ "${heads#* "$head" }" = "$heads" ]; then
        echo "run $id: not of a pull request this commit merged" >&2
        continue
      fi
      names=" $(gh api "repos/$repo/actions/runs/$id/artifacts" --jq '[.artifacts[] | select(.expired | not) | .name] | join(" ")') "
      case $names in *" tested-tree "*) ;; *) echo "run $id: no tested-tree" >&2; continue ;; esac
      missing=
      IFS=, read -r -a wanted <<<"$artifacts"
      for artifact in "${wanted[@]}"; do
        case $names in *" $artifact "*) ;; *) missing="$missing $artifact" ;; esac
      done
      if [ -n "$missing" ]; then
        echo "run $id: no$missing, or expired" >&2
        continue
      fi
      rm -rf "$work/marker"
      gh run download "$id" -R "$repo" -n tested-tree -D "$work/marker" >&2 || continue
      got=$(cat "$work/marker/tested-tree.txt")
      if [ "$got" = "$want" ]; then
        echo "run $id built and checked the tree $want" >&2
        echo "$id"
        rm -rf "$work"
        exit 0
      fi
      echo "run $id: the tree $got, not $want" >&2
    done <<<"$runs"
    rm -rf "$work"
    echo "no passed pull request run built the tree $want" >&2
    ;;
  *)
    echo "usage: bash .github/workflows/reuse.sh tree|find ..." >&2
    exit 2
    ;;
esac
