# Atkinson Hyperlegible Mono

<!-- cspell:ignore googlefonts Eiswerth rhcnm -->

- Upstream: https://github.com/googlefonts/atkinson-hyperlegible-next-mono (the Braille Institute, with Applied Design Works and Letters from Sweden; the source that Google Fonts publishes the family from, `ofl/atkinsonhyperlegiblemono` of `google/fonts`)
- Release: 2.001; the files of commit 154d50362016cc3e873eb21d242cd0772384c8f9 of `main` ("last fixes", 2024-11-20), the last commit of the repository and the one Google Fonts took its fonts from. Upstream has no tags or releases.
- Downloaded from: https://raw.githubusercontent.com/googlefonts/atkinson-hyperlegible-next-mono/154d50362016cc3e873eb21d242cd0772384c8f9/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-29
- License: SIL OFL 1.1 (`OFL.txt`, whose copyright line, like name ID 0 of the fonts, reserves no font name; the first Atkinson Hyperlegible of the Braille Institute, of 2020, reserved "Atkinson" and "Hyperlegible", and Nerd Fonts names its copy Atkynson Mono for that)
- License files: `OFL.txt`
- Track: `commit googlefonts/atkinson-hyperlegible-next-mono main:fonts/otf 154d50362016cc3e873eb21d242cd0772384c8f9`
- Files: `fonts/otf/` holds the static fonts (CFF) of weights 400 (Regular and Italic) and 600 (SemiBold and SemiBold Italic), the ones RHyperCommitNerdMono takes glyphs from: their stems, fitted to the cell of Commit Mono, are closest to those of its 400 and 700. The other weights, the TrueType and variable fonts, the web fonts, and the sources are not kept.
- Notes: The family is 632 units wide in a 1000 unit em, with weights 200 to 800 and an italic of 12 degrees. [`RHyperCommitNerdMono`](../RHyperCommitNerdMono/) takes four glyphs from it (see its `borrowed.txt`). Google Fonts lists the designers as the Braille Institute, Applied Design Works, Elliott Scott, Megan Eiswerth, and Letters From Sweden.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-29), for RHyperCommitNerdMono; [`nerd-fonts/AtkinsonHyperlegibleMono`](../nerd-fonts/AtkinsonHyperlegibleMono/) is the Nerd Fonts form of its Regular.

## SHA-256

```text
1ebb31cf7393164f20d10c1d48406cddb5314feff8465531cf1e4ba37e9dd740  OFL.txt
eded5f500d41322cb3151075bbd2bbbb07e93df973bf2474bbc5ad1e5e17a977  fonts/otf/AtkinsonHyperlegibleMono-Italic.otf
ccc9c3d7cd20a327f982cc26136681e5065d10bcfdaf80deff97d9c41dee998d  fonts/otf/AtkinsonHyperlegibleMono-Regular.otf
ef4714120e270d54208205c2bcf166378d4e784bd284a8fbe59db0867b0482fa  fonts/otf/AtkinsonHyperlegibleMono-SemiBold.otf
87f01ba2e08e20fc7c1e2c68738a6d70c5d77795a07ab3008d4fd834a6428521  fonts/otf/AtkinsonHyperlegibleMono-SemiBoldItalic.otf
```
