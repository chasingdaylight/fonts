# Commit Mono

<!-- cspell:ignore Nikolajsen fontlab rhcnm -->

- Upstream: https://github.com/eigilnikolajsen/commit-mono (Eigil Nikolajsen; the website commitmono.com is built from the same repository)
- Release: 1.143 (release `v1.143`, 2023-12-28); the files of commit ecd81cdbd7f7eb2acaaa2f2f7e1a585676f9beff of `main` ("new font version", 2023-12-28), the last to change `src/fonts/fontlab`. Its `src/fonts/CommitMono-1.143.zip` is byte for byte the release asset `CommitMono-1.143.zip` (SHA-256 f7d1f26a7c7554800a996f76f5d706bf0648b936ca2a66b5bc4d46e3a2c49ed0). The tag `v1.143` itself points at an older commit (4149531, 2023-11-18), which holds the fonts of version 1.142.
- Downloaded from: https://raw.githubusercontent.com/eigilnikolajsen/commit-mono/ecd81cdbd7f7eb2acaaa2f2f7e1a585676f9beff/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-29
- License: SIL OFL 1.1, with no Reserved Font Name (`src/txt/license.txt`, the license the website puts in every download; the fonts give the same license in their names table, and their copyright notice reserves no name)
- License files: `src/txt/license.txt`
- Track: `commit eigilnikolajsen/commit-mono main:src/fonts/fontlab ecd81cdbd7f7eb2acaaa2f2f7e1a585676f9beff`
- Files: `src/fonts/fontlab/` holds the four fonts of the style group the website builds (weights 400 and 700, upright and italic), as the designer exported them from FontLab (CFF). The website applies its settings to these very files in the browser (`src/js/download_wizard.js`), and Nerd Fonts patches them too (`ryanoasis/nerd-fonts#1696`). The other 38 weights, the variable fonts, the release zip and the website are not kept.
- Notes: The fonts of the release zip are the same fonts after the website changed them with its default settings in opentype.js, which drops their PostScript private dictionary and PANOSE (upstream issue 69) and names the style group wrongly (issue 100); so the FontLab exports are kept instead. Converted by FontForge as the website's settings leave them, they give the same outlines, glyph names and character map as the hinted TrueType fonts of the release zip. [`RHyperCommitNerdMono`](../RHyperCommitNerdMono/) builds RHyperCommitNerdMono from them. Later commits of `main` change the license file (a copyright line, 2025-09-24) and add `LICENSE-FONT`, but not the fonts.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-29), for RHyperCommitNerdMono; [`nerd-fonts/CommitMono`](../nerd-fonts/CommitMono/) is the Nerd Fonts form of the release.

## SHA-256

```text
b5dcd09d8bcb695b9a7510a702bc5f04d591c008e248e3fcd354b28da3e0ab8d  src/fonts/fontlab/CommitMonoV143-400Italic.otf
04fdcd6c5db353f8f420bcbaf0bc1e2058f639f6c65a933b7c51e53987ae902e  src/fonts/fontlab/CommitMonoV143-400Regular.otf
ef70d42a9e72d6205432852e1342971213fa206ce823e04b39158fcff03b2f64  src/fonts/fontlab/CommitMonoV143-700Italic.otf
de7fbec201bf83a075cb4255a3e3771545f5a935d98094de3b172475b2169608  src/fonts/fontlab/CommitMonoV143-700Regular.otf
2e2dc937707819086e7631d02e6183fbe52316a89da0a611d9b09d3be7d4bd72  src/txt/license.txt
```
