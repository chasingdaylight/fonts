# Noto Color Emoji

<!-- cspell:ignore CBDT -->

- Upstream: https://github.com/googlefonts/noto-emoji (Google)
- Release: none tagged; commit 1ffdd21391dd1f25c081fa93a9dea0c7c029442b of `main`, the last to change `2D/fonts` (2026-09-17).
- Downloaded from: https://raw.githubusercontent.com/googlefonts/noto-emoji/1ffdd21391dd1f25c081fa93a9dea0c7c029442b/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-23
- License: SIL OFL 1.1 (`2D/fonts/LICENSE`; the font's names table gives the same license)
- License files: `2D/fonts/LICENSE`
- Track: `commit googlefonts/noto-emoji main:2D/fonts 1ffdd21391dd1f25c081fa93a9dea0c7c029442b`
- Files: `2D/fonts/Noto-COLRv1.ttf`, version 2.057, the vector build: TrueType outlines painted by version 1 of the `COLR` table, with every emoji of Emoji 18.0, flags included, and the ligatures (`GSUB`) for the sequences.
- Notes: The bitmap build beside it at upstream, `NotoColorEmoji.ttf` (`CBDT`, 10.7 MB), has the same emoji as PNG images of 136 by 128 pixels and is not kept: this one is half its size and sharp at every size. The builds without flags, with flags only, and for Android's and Windows' own needs are not kept either. Upstream names its tags in two ways (`v2.051` and `v2026-09-24-unicode18_0`), so the last commit that changed the fonts is followed.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-23; `chasingdaylight/riptide#565`), as RIPTIDE's emoji font.

## SHA-256

```text
6a73f9541c2de74158c0e7cf6b0a58ef774f5a780bf191f2d7ec9cc53efe2bf2  2D/fonts/LICENSE
b8e25ea68db82f9e4d0aee921f4420be2be39887bd5c893a2ad98710531f9d0c  2D/fonts/Noto-COLRv1.ttf
```
