# Notes for coding agents

What a coding agent working on this repository needs besides the [readme](README.md). Its setup follows RIPTIDE (`riptide-editor/riptide`): when something here is missing, do it as the `CLAUDE.md` of RIPTIDE says.

## What this is

The fonts that the projects of Chasing Daylight and RandyOS use, kept once here (emanspeaks, 2026-12-22). Zig projects take it through `build.zig.zon`, pinned by hash, whole or one family from its release archive (#31); pyrandyos as a submodule. A project names files by their paths, so moving a folder breaks it until the project moves its pin and paths.

## Layout

- `icon-fonts/NAME/` for icon sets, `text-fonts/NAME/` for text fonts, `nerd-fonts/NAME/` for releases of Nerd Fonts (`symbols-only`, `glyphnames`); one folder per family, and per major version where both stay in use (`font-awesome-5`, `font-awesome-6`). Folder names are lower case (emanspeaks, 2026-12-29).
- No patched Nerd Fonts: programs take the icons of Nerd Fonts from Symbols Nerd Font as a fallback font, and the plain text font from `text-fonts/` (emanspeaks, 2026-12-29).
- A derived font has its recipe at the top, in a folder named with the full name of the font, which begins with a capital letter (`RHyperCommitNerdMono/`); a font made by the same recipe shares the folder (RHyperCommitMono, the same font without the Nerd Fonts glyphs).

## Rules for the fonts

- A folder holds the files of upstream unchanged, at the paths upstream gives them, from a tagged release (or a commit, where upstream tags none). Never rename, subset, convert, or regenerate a font: several have a reserved font name. Where upstream publishes SVG images and no font (`entypo-plus`, `maki`), the folder holds the SVG files; where it publishes stroke data (`hershey`, `.jhf` files), the data files.
- Each folder has the license as upstream gives it and a `PROVENANCE.md` like the others: upstream, release, download, date, license, license files, `Track` line, files kept, and the SHA-256 of every file (`bash tools/sums.sh FOLDER` prints that block). Where upstream names a license without its text, the text from its steward is added and `PROVENANCE.md` says so.
- Licenses taken as they are: SIL OFL 1.1, CC BY, CC BY-SA, CC0, MIT, Apache 2.0, ISC, and the Ubuntu Font Licence 1.0 (emanspeaks, 2026-12-22); for the Hershey Fonts, the Hershey Font License, with the data and its license files only and none of the GPL code of upstream (emanspeaks, 2026-12-29; #26). Where upstream states its license loosely, `PROVENANCE.md` quotes each source word for word. Anything else, anything unclear, or a font without an identifiable upstream is not added: it goes to emanspeaks, and his decision goes on the wiki page [Excluded fonts](https://github.com/chasingdaylight/fonts/wiki/Excluded-fonts). Never a proprietary font.
- Brand logos are kept only where the license of upstream lets the font be redistributed as is, with the trademark notice of upstream; using a logo is the responsibility of each project (emanspeaks, 2026-12-22).
- Downloads come from the upstreams themselves, into a scratch folder; nothing downloaded is run. Where the download of upstream is gone, the copy of the Internet Archive of that very file is taken, with its capture date and hash; a copy repackaged by anyone else waits for emanspeaks.
- Each icon set keeps the name map of upstream (CSS, JSON, a code point list); the readme names it.
- The readme has one row per folder, in the table of its group; adding or updating a font changes the row in the same commit. Remix Icon stays at 4.8.0 (emanspeaks, 2026-12-22; #3).

## Adding and updating

- A new font comes through a pull request into `dev`, one family per commit: find the real upstream, check its license, take the files of its latest release, write `PROVENANCE.md` with its `Track` line, add the readme row, and run `bash tools/check.sh`.
- The `Track` line, `` - Track: `KIND SOURCE SELECTOR CURRENT` ``, says what `tools/updates.sh` follows: `tags` (the newest tag of SOURCE matching the regular expression SELECTOR), `npm` (a dist-tag), `release` (the latest GitHub release, archive SELECTOR), `commit` (the tip of a branch, or `BRANCH:PATH` for the last commit changing PATH), `blob` (one file on a googlesource.com server, by its git blob hash), or `none` (upstream publishes nothing that can be followed). CURRENT is the release the folder holds. Where emanspeaks has decided against later releases, SELECTOR stops before them, so that the Updates workflow does not ask again (Remix Icon: `^v4\.[0-8]\.[0-9]+$`; #25).
- `bash tools/updates.sh` reports newer releases and changed licenses; `--apply FOLDER` brings one in, with its `PROVENANCE.md` and readme row. The Updates workflow does this weekly, in pull requests into `main` from `<font>-updates-<version>` (the folder name without its group), the one kind of pull request into `main` not from `dev`; where a license changed, it opens an issue for emanspeaks instead.

## Derived fonts

- A derived font is one this repository builds from its folders, on the request of emanspeaks (RHyperCommitNerdMono, from `text-fonts/commit-mono/` with four glyphs of `text-fonts/atkinson-hyperlegible-mono/`, and the Nerd Fonts patch from its Docker image; emanspeaks, 2026-12-29; and RHyperCommitMono, the same without the patch; emanspeaks, 2026-12-30). Its recipe folder holds our own files (settings, build and check scripts, a readme with its licenses) and no `PROVENANCE.md`; it is named in the lists of our own folders in `tools/check.sh`, `.editorconfig`, `.gitattributes`, `.markdownlint-cli2.jsonc`, and `.github/workflows/spelling.sh`. cspell checks its readme because its name begins with a capital letter.
- Its fonts are built by a workflow, never by hand and never committed: built and checked for every push and every pull request into `main` that changes the recipe, kept as an artifact, and on `main` published as a GitHub release whose tag the workflow makes (`rhcnm-1.143-r1`: the version of upstream and the revision of the recipe, from `release.txt`; workflow, artifact, and tag take the short form of the name; one release holds the fonts of one recipe, RHyperCommitNerdMono and RHyperCommitMono under the tag `rhcnm-`, each in an archive and an artifact of its own, named by its short name). A change to a derived font raises its revision.
- Its name is its own, never a reserved font name of upstream. Its tools are called by its bash scripts: FontForge in its native scripting language (`fontforge -lang=ff`), ttfautohint, Docker images pinned by digest, and `tools/fontinfo.zig` for the checks.

## Git

- `main` and `dev`, as RIPTIDE: work goes on a branch from `dev` and reaches `dev` through a pull request; `main` takes releases through a `dev` to `main` pull request, opened when there is something to release, which emanspeaks merges or which is merged on his word. Tags are his, but for those the workflows make on `main`: the release of a derived font, and `vVERSION`, the release of the family archives (`archives.yml`, `tools/archives.sh`; #31). A version is released once and never changed: a change to a font folder reaches the archives with the next version in `build.zig.zon`, which the Updates pull requests raise, and which is raised on `dev` before a `dev` to `main` pull request that changes a font folder. A release publishes what the run of the `dev` to `main` pull request built and checked, when that run built the very tree merged (`tested-tree`, as zfls does; `.github/workflows/reuse.sh`), and builds it again only when none did; `gh workflow run WORKFLOW --ref BRANCH -f dry_run=true` goes through a release of a branch as if merged into `main` and publishes nothing.
- Agents act as the GitHub App Chasing Daylight Agent (`app-token.sh chasingdaylight`, `app-git.sh chasingdaylight`). Commits: one short line, the AI attribution trailer of the harness.
- The owner is written `emanspeaks`; `@emanspeaks` only to ask for his input.

## Style and checks

- `.editorconfig` is authoritative for our own files and leaves the font folders alone; `.gitattributes` keeps the bytes of every font file as committed.
- No Python, Node, or Java in the repository; scripts are bash. Comments sparse, no em dashes, American English, Oxford commas, Markdown one line per paragraph.
- Markdown as the editor of emanspeaks checks it (markdownlint and LTeX): paths and file names in code spans; no possessive of "upstream", so "the license of upstream". cspell and LTeX share `.vscode/ltex.dictionary.en-US.txt`: give a made-up string or a name used once an inline `cspell:ignore`, list other new words in your report, and never add words yourself.
- Before a pull request: `bash tools/check.sh`, `zig build` and `zig fmt --check build.zig build.zig.zon tools` with Zig 0.17.1, `shellcheck` on the scripts changed (`.shellcheckrc`), `npx markdownlint-cli2@VERSION "**/*.md"` (the version is in `.github/workflows/linters.sh`), and `bash .github/workflows/spelling.sh`. Say in the pull request which checks were run. CI (`check.yml`) runs them for every pull request and every push to `main`.
