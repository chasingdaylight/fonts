# RNerdCommitMono

<!-- cspell:ignore fontlab rncm ttfautohint fpgm calt -->

RNerdCommitMono (rncm) is Commit Mono with the settings emanspeaks chose on [commitmono.com](https://commitmono.com) baked in, patched with the Nerd Fonts glyphs, as TrueType with TrueType hinting (emanspeaks, 2026-12-29). It is a derived font: the fonts are built by the [RNerdCommitMono workflow](../../.github/workflows/rncm.yml) from the files of [`commit-mono/`](../../commit-mono/), never committed, and published as the assets of a GitHub release of this repository.

Its four fonts make one style group, as the website builds them: `RNerdCommitMono-Regular.ttf` (weight 400), `RNerdCommitMono-Italic.ttf` (400 italic), `RNerdCommitMono-Bold.ttf` (700), and `RNerdCommitMono-BoldItalic.ttf` (700 italic). The family is `RNerdCommitMono` in every name an application reads (name IDs 1 and 16), with Regular, Italic, Bold, and Bold Italic as the style (IDs 2 and 17), and the weight class, `fsSelection`, and `macStyle` to match.

## The settings

[`settings.json`](settings.json) holds the settings verbatim, as the website gives them (the `custom-settings.json` of its download). They mean:

| Setting | On | What it changes |
| --- | --- | --- |
| `weight` 400, `italic` false | | The Regular is weight 400; the Bold is 700, as on the website. |
| `cv02` Alt. g | yes | The single-storey `g` in place of the double-storey one (and `ğ`, `ĝ`, `ġ`, `ģ`). |
| `cv04` Alt. i | yes | The sans serif `i` in place of the one with a serif (and `í`, `ï`, `ì`, `î`, `ĩ`, `ī`, `ĭ`, `į`). |
| `cv09` Lifted asterisk | yes | The small, raised asterisk in place of the code asterisk, which sits at the middle of the line for `2*2`. |
| `cv11` Alt. 1 | yes | The `1` with a rounded top, the default before 1.143, in place of the straight top. |
| `ss03` Smart case | yes | Symbols next to uppercase letters move up to their height (`H:o`). |
| `ss04` Symbol spacing | yes | Two or three of the symbols `!?.:;/\|<>` in a row are squeezed closer together; four or more are left alone. |
| `ss05` Smart kerning | yes | Letters move within their cells into better spacing positions (`immi`), the advance staying monospaced. |
| `cv01`, `cv03`, `cv05` to `cv08`, `cv10` | no | Single-storey `a`, square dots, traditional `@`, open `6` and `9`, dotted zero, italic `aefgy`, and `l` with a serif bottom stay off. |
| `ss01`, `ss02` | no | No ligatures (`<=`, `!=`, `===`) and no connected arrows. |
| `letterSpacing` 0, `lineHeight` 1 | | No change to the advance width (600) or the line height. |

The settings are applied as the website applies them in the browser (`src/js/download_wizard.js` of upstream), here with FontForge in [`settings.ff`](settings.ff):

- An alternate (`cv`) is baked in by swapping the outlines of each glyph and its substitute in the lookups of that alternate, so that a character keeps its glyph, its contextual features, and its smart kerning forms, with the other shape.
- A feature (`ss`) is turned on by giving its lookups to `calt` as well, which applications turn on by default; the `ss` features stay too.

[`build.sh`](build.sh) refuses settings it does not support (another weight, italic as the base, a letter spacing, or a line height).

## How it is built

[`build.sh`](build.sh) does, for each of the four styles:

1. [`settings.ff`](settings.ff) opens the FontLab export of upstream (CFF), applies the settings, names the font as its style of the group, and writes TrueType, as the hinting notes of upstream convert their fonts (`src/txt/ttfautohint.txt`).
2. The Nerd Fonts patcher adds every glyph set as single-width glyphs (Nerd Font Mono: `--mono --complete`), with its renaming off (`--makegroups -1`), since the font is named already.
3. ttfautohint hints it with the options of upstream: `-R` with the Regular as the reference font of every style, and `-a sss` (strong stem darkening for grayscale, GDI ClearType, and DirectWrite ClearType). The fonts get `fpgm`, `prep`, `cvt`, and `gasp` tables and instructions in every glyph.

Converted the same way with the default settings, the fonts give the same outlines, glyph names, and character map as the hinted TrueType fonts in the release of upstream, which shows that the settings step does what the website does. [`check.sh`](check.sh) checks the built fonts: the hinting tables, the names and style bits of each style, one advance width, the private use code points of the icons, `calt`, and, for each alternate, that the character has the outline of the alternate glyph of upstream, against the same font converted without settings (with [`tools/fontinfo.zig`](../../tools/fontinfo.zig)).

The tools: FontForge and ttfautohint (1.8.4) from Ubuntu 24.04, and Nerd Fonts 3.5.1 through its Docker image `nerdfonts/patcher` 4.27.2 (the version of its patcher script), pinned by digest in [`build.sh`](build.sh). Their versions are printed in the log of each build.

## Releases

A release is named `rncm-UPSTREAM-rREVISION`, as [`release.txt`](release.txt) gives it: `rncm-1.143-r1` is the first build from Commit Mono 1.143. Any change to the settings, the recipe, or its tools raises the revision; a new version of Commit Mono starts again at `r1`. The workflow builds and checks the fonts for every push that changes them and keeps them as the artifact `rncm`; on `main`, it publishes a release whose tag does not exist yet: the tag, the four fonts, `SHA256SUMS`, and a zip of everything, licenses included.

## Licenses

- The fonts are under the SIL Open Font License 1.1 of Commit Mono, which reserves no font name (`OFL.txt` in the release, from [`commit-mono/src/txt/license.txt`](../../commit-mono/src/txt/license.txt)).
- The glyphs Nerd Fonts adds keep the licenses of their sets (MIT, CC BY 4.0, Apache 2.0, SIL OFL 1.1, and the Unlicense; Nerd Fonts lists them in its `license-audit.md`). The release carries, in `nerd-fonts/`, the license of Nerd Fonts and that list, from its tag `v3.5.1`, and the license file of each glyph set, as the patcher image holds them.
