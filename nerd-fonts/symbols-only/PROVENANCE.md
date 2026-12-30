# Symbols Nerd Font

<!-- cspell:ignore fontconfig -->

- Upstream: https://github.com/ryanoasis/nerd-fonts (Nerd Fonts)
- Release: 3.5.1 (tag and release `v3.5.1`, commit b894ea7803af6aade63d60a4381e006098ec9c4d, 2026-08-21).
- Downloaded from: https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/NerdFontsSymbolsOnly.tar.xz (SHA-256 01172f37db8543edb102e5cb5c64101c9f4686630804d49b419aa07b23a69996, as GitHub gives it), the files at their paths in the archive.
- Fetched: 2026-12-29
- License: MIT for the fonts as Nerd Fonts makes them (`LICENSE`); the icon glyphs in them come from the sets the archive's `README.md` lists, under MIT, CC BY 4.0, Apache 2.0, SIL OFL 1.1, and the Unlicense, whose license files are in `src/glyphs/` of the upstream repository at the same tag.
- License files: `LICENSE`
- Track: `release ryanoasis/nerd-fonts NerdFontsSymbolsOnly.tar.xz v3.5.1`
- Files: the whole archive. `SymbolsNerdFont-Regular.ttf` (Symbols Nerd Font) and `SymbolsNerdFontMono-Regular.ttf` (Symbols Nerd Font Mono) hold every icon glyph Nerd Fonts patches in and no letters, at the code points of [`glyphnames`](../glyphnames/); `10-nerd-font-symbols.conf` is the fontconfig file that makes Symbols Nerd Font the fallback of the families Nerd Fonts patches; `README.md` lists the icon sets.
- Notes: Nerd Fonts publishes this archive to be used as a fallback font beside any text font, in place of a patched copy of each family (emanspeaks, 2026-12-29). The patched fonts once kept here (Arimo, Atkinson Hyperlegible Mono, Commit Mono, JetBrains Mono, and Ubuntu) are dropped; their plain fonts are in `text-fonts/`.
- Trademarks: some glyphs are logos of companies and projects, their owners' trademarks; using one is each project's own responsibility (emanspeaks, 2026-12-22).
- pyrandyos had: none.

## SHA-256

```text
c686f822818bd1c4c26ccb1314d16b277e77252f97a74483ca20b2165dbf7ec6  10-nerd-font-symbols.conf
84a7a98c82140fb12c37fe42b93805baa16024cb3e5acc599b7ffe612c55d847  LICENSE
a4463554f951c8153d0bdfcb6e03b382baf99dcdd3f99790014427687abdc55b  README.md
2839f0a572d4559f3f17a6fb74b8772e183f0c0a47150998ab194932cad55829  SymbolsNerdFont-Regular.ttf
fe471e538392f51910faab985fa8e192a39dd3426125edd15b71b3680df0e749  SymbolsNerdFontMono-Regular.ttf
```
