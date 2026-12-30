#!/usr/bin/env bash
# Spell-checks the repository's own Markdown, scripts and build files, as CI
# and the checks before a pull request do. Run from the repository's root.
set -euo pipefail
source .github/workflows/linters.sh
npx --yes -p "cspell@$CSPELL_VERSION" -p "@cspell/dict-win32@$CSPELL_DICT_WIN32_VERSION" \
  -p "@cspell/dict-scientific-terms-us@$CSPELL_DICT_SCIENTIFIC_TERMS_US_VERSION" \
  cspell -c .github/workflows/spelling.jsonc --no-progress \
  "**/*.md" "tools/**" "RHyperCommitNerdMono/**" build.zig build.zig.zon ".github/**"
