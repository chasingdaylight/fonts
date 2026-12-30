# Notes for coding agents

<!-- cspell:ignore rhcnm ttfautohint -->

What a coding agent working on this repository needs to know besides the [readme](README.md). Its setup follows RIPTIDE (`chasingdaylight/riptide`): when something here is missing, do it as RIPTIDE's `CLAUDE.md` says.

## What this is

The fonts that Chasing Daylight's and RandyOS's projects use, kept once here instead of copied into each project (emanspeaks, 2026-12-22; `chasingdaylight/riptide#395`). Zig projects take it through `build.zig.zon`, pinned by hash; Python projects (pyrandyos) as a submodule.

## Rules for the fonts

- One folder per font family, and per major version where both stay in use (`font-awesome-5`, `font-awesome-6`); Nerd Fonts under `nerd-fonts/`, one folder per family archive.
- A folder holds the files of upstream unchanged, at the paths upstream gives them, from a tagged release (or a commit, where upstream tags none). Never rename, subset, convert or regenerate a font: several are under the SIL OFL with a reserved font name. Where upstream publishes SVG images and no font (`entypo-plus`, `maki`), the folder holds the SVG files, as they are; projects build their own fonts from them.
- Each folder has the license as upstream gives it and a `PROVENANCE.md`: upstream, release, where the files were downloaded from, the date, the license, the license files, what pyrandyos had where it differs, and the SHA-256 of every file (`bash tools/sums.sh FOLDER` prints that block). Where upstream names a license without its text, the license's text from its steward is added beside it and `PROVENANCE.md` says so.
- Licenses accepted as they are: SIL OFL 1.1, CC BY, CC BY-SA, CC0, MIT, Apache 2.0, ISC, and the Ubuntu Font Licence 1.0 (emanspeaks, 2026-12-22). Where upstream states its license loosely (a readme naming "SIL" or "CC BY" with a link to another license), `PROVENANCE.md` quotes what each source says, word for word, and the steward text of each named license is added. Anything else, anything unclear, or a font whose upstream cannot be identified, is not added: it goes in the readme's "Not included" with the reason, and emanspeaks decides. Never a proprietary font (Segoe, anything from Windows or macOS).
- A font with trademarked logos (Font Awesome's brands) is added only where the license of upstream lets the font file be redistributed as is, with the trademark notice of upstream beside it; using a logo is each project's own responsibility (emanspeaks, 2026-12-22), as the readme says.
- Downloads come from the upstreams themselves, into a scratch folder first; nothing downloaded is run. Delete archives once their files are in place. Where the download of upstream is gone, the Internet Archive's copy of that very file is taken, with its capture date and hash in `PROVENANCE.md` (the two Entypo folders); a copy repackaged by anyone else waits for emanspeaks (emanspeaks, 2026-12-22).
- The readme's table lists every folder; adding or updating a font changes it in the same commit.
- A newer release of a font already here comes through `bash tools/updates.sh --apply NAME` (the Updates workflow does it weekly, in pull requests into `main` from `<font>-updates-<version>`, the one kind of pull request into `main` not from `dev`); a new font comes through a pull request into `dev`. A newer release whose license changed is not taken: the workflow opens an issue for emanspeaks. Remix Icon stays at 4.8.0 (emanspeaks, 2026-12-22; #3).
- The `Track` line of each `PROVENANCE.md` is what `tools/updates.sh` follows; a new folder gets one, and its `CURRENT` is the release the folder holds. Kind `none` marks a folder whose upstream publishes nothing that can be followed (the Entypo folders), which `tools/updates.sh` reports as untracked.
- Each icon set keeps the map of upstream from names to code points (CSS, JSON, a code point list), so that build steps can take glyphs by name; the readme lists which file it is for each folder, and a new set adds its line there.

## Derived fonts

- A derived font is one this repository builds from a font folder, on emanspeaks's request (RHyperCommitNerdMono, from `commit-mono/` with four glyphs of `atkinson-hyperlegible-mono/`; emanspeaks, 2026-12-29). The font folder it starts from holds the files of upstream unchanged, under the rules above; the recipe lives in a folder at the top of the repository named with the full name of the font (`RHyperCommitNerdMono/`; emanspeaks, 2026-12-29): the settings, the build and check scripts, a readme saying what the font is, and its licenses. A recipe folder has no `PROVENANCE.md`, since it holds our own files; it is named in the lists of our own folders in `tools/check.sh`, `.editorconfig`, `.gitattributes`, `.markdownlint-cli2.jsonc`, and `.github/workflows/spelling.sh`. Font folders are named in lower case and recipe folders begin with a capital letter, which is how `.cspell.jsonc` checks the readme of a recipe and leaves those of upstream alone.
- Its fonts are built by a workflow, never by hand and never committed: the workflow builds and checks them for every push that changes the recipe and keeps them as an artifact, and on `main` publishes them as the assets of a GitHub release, whose tag the workflow makes (`rhcnm-1.143-r1`: the version of upstream and the revision of the recipe, from `release.txt` in its recipe folder; workflow, artifact, and tag take the short form of the name). A change to a derived font raises its revision.
- Its name is its own, never a reserved font name of upstream (`PROVENANCE.md` says whether upstream reserves one). Its tools are called by its bash scripts: FontForge in its native scripting language (`fontforge -lang=ff`), ttfautohint, Docker images pinned by digest, and `tools/fontinfo.zig` for the checks.

## Git

- `main` and `dev`, as RIPTIDE: work goes on a branch from `dev` and reaches `dev` through a pull request; `main` only takes releases, through a `dev` to `main` pull request opened when there is something to release (none is kept standing; emanspeaks, 2026-12-22), which emanspeaks merges or which is merged on his word. Tags are his, but for those the workflow of a derived font makes on `main`.
- On GitHub, agents act as the GitHub App Chasing Daylight Agent, as RIPTIDE's `CLAUDE.md` says (`app-token.sh chasingdaylight`, `app-git.sh chasingdaylight`). Commits are the agent's own: one short line, the harness's AI attribution trailer, one font family per commit.
- The owner is written `emanspeaks`; `@emanspeaks` only to ask for his input.

## Style and checks

- `.editorconfig` is authoritative for the repository's own files; it leaves the font folders' files alone, and `.gitattributes` keeps every file's bytes as committed.
- No Python, Node or Java in the repository; scripts are bash. Comments sparse, no em dashes, American English, Markdown one line per paragraph.
- Markdown as emanspeaks's editor checks it (markdownlint and LTeX): repository paths and file names in code spans; no possessive of "upstream" (LTeX reads the word as a verb), so "the license of upstream". LTeX has its own dictionary, the same file as cspell's: list new names in your report, never add them.
- Before a pull request: `bash tools/check.sh`, `zig build` and `zig fmt --check build.zig build.zig.zon tools` with Zig 0.17.1, `shellcheck` on the scripts changed (`.shellcheckrc`), `npx markdownlint-cli2@VERSION "**/*.md"` (the version is in `.github/workflows/linters.sh`) and `bash .github/workflows/spelling.sh`. Spelling fails on an unknown word: give a made-up string or a name that appears once an inline `cspell:ignore`, and list any other new word in your report; never add dictionary words yourself. Say in the pull request which checks were run.
