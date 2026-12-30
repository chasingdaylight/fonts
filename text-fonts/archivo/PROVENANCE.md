# Archivo

<!-- cspell:ignore Archivo wdth wght -->

- Upstream: https://github.com/Omnibus-Type/Archivo (Omnibus-Type; Google Fonts serves the same family from `google/fonts`)
- Release: 2.001, none tagged; commit 555fa4a86de865637a2e5c35123ddb8972333467 of `master` (2021-01-28), the one Google Fonts took for 2.001, not the last to change `fonts/variable` (see Notes).
- Downloaded from: https://raw.githubusercontent.com/Omnibus-Type/Archivo/555fa4a86de865637a2e5c35123ddb8972333467/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-30
- License: SIL OFL 1.1 (`OFL.txt`), with no reserved font name
- License files: `OFL.txt`
- Track: `commit Omnibus-Type/Archivo master:fonts/variable 555fa4a86de865637a2e5c35123ddb8972333467`
- Files: `fonts/variable/` holds the two variable TrueType fonts, upright and italic, each with the axes `wdth` (62 to 125) and `wght` (100 to 900); version 2.001. The static fonts, Archivo AccWay (`AAA/`), and the sources are not kept.
- Same as Google Fonts: `ofl/archivo/` of `google/fonts` at commit 6c70c829f09ea345d3590406693220ea35c6553f ("Archivo: Version 2.001 added", 2021-02-04), which took these files from this very commit, holds the same three files byte for byte (same git blob hashes and SHA-256).
- Notes: The commit taken is the one Google Fonts took, so that projects drawing from the outlines (Phosphor) get the bytes they had. The later commit b5d63988ce19d044d3e10362de730af00526b672 ("Corrected linkstyle in fonts", 2021-02-01) is the last to change `fonts/variable/`; in the two variable fonts it changes only the modified time of the `head` table and the checksums that follow from it (outlines, names, and every other table are the same), so the Updates workflow will offer it once.
- pyrandyos had: none. Added on emanspeaks's word (#42), for the mark Phosphor draws on its projector model.

## SHA-256

```text
108b4e57c9c796d3d38d0428ca7ee39de47ad93187302718d9b2d8864b9b716b  OFL.txt
305d13b4eb80e62f7d517f78d7c045250d977552a420f2dbed906f314e761305  fonts/variable/Archivo-Italic[wdth,wght].ttf
0e094a7d3c7c4c25cf1310c4b30014f1dae9332220b1c2c88f4fa996f0b05053  fonts/variable/Archivo[wdth,wght].ttf
```
