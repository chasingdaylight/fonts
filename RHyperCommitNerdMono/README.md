# RHyperCommitNerdMono

<!-- cspell:ignore immi aefgy -->

RHyperCommitNerdMono (rhcnm) is Commit Mono with the settings emanspeaks chose on [commitmono.com](https://commitmono.com) baked in, the glyphs `q`, `2`, `8`, and `9` of Atkinson Hyperlegible Mono fitted in (with the superscripts, subscripts, and fractions that draw a 2, 8, or 9 made again from them), and the Nerd Fonts glyphs patched in, as TrueType with TrueType hinting (emanspeaks, 2026-12-29). It is a derived font: the fonts are built by the [RHyperCommitNerdMono workflow](../.github/workflows/rhcnm.yml) from the files of [`text-fonts/commit-mono/`](../text-fonts/commit-mono/) and [`text-fonts/atkinson-hyperlegible-mono/`](../text-fonts/atkinson-hyperlegible-mono/), never committed, and published as the assets of a GitHub release of this repository. It is a hybrid, and its name says so: "Hyper" is a word of its own here, not the name Atkinson Hyperlegible, and neither "Atkinson" nor "Hyperlegible" is in it.

Its four fonts make one style group, as the website of Commit Mono builds them: `RHyperCommitNerdMono-Regular.ttf` (weight 400), `RHyperCommitNerdMono-Italic.ttf` (400 italic), `RHyperCommitNerdMono-Bold.ttf` (700), and `RHyperCommitNerdMono-BoldItalic.ttf` (700 italic). The family is `RHyperCommitNerdMono` in every name an application reads (name IDs 1 and 16), with Regular, Italic, Bold, and Bold Italic as the style (IDs 2 and 17), and the weight class, `fsSelection`, and `macStyle` to match.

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

## The borrowed glyphs

[`borrowed.txt`](borrowed.txt) lists the glyphs taken from Atkinson Hyperlegible Mono, so that the list can change: `q`, `two`, `eight`, and `nine`, the shapes that set `q` apart from `9` and `g`, `8` from `B`, and `2` from `Z`. Each comes from the font of Atkinson for the same style: the Regular and Italic (weight 400) for Regular and Italic, and the SemiBold and SemiBold Italic (600) for Bold and Bold Italic, whose stems, once fitted, are those of the 700 of Commit (125 units at 600 against 141 at 700, which would have to be thinned by about 14 units). [`borrow.ff`](borrow.ff) fits each into the font of Commit before the settings, the Nerd Fonts patch, and the hinting:

1. The glyph is set upright (Atkinson slants 12 degrees, Commit 9.5), scaled across by the ratio of the cells (600 over 632, 0.949), scaled up to the zones of Commit, and slanted again as Commit, all in one transform. For `q` the zone is the x-height (540 over 496, 1.089) and below the baseline the descender (200 over 174, 1.149), so that its bowl and its tail end where those of Commit do; for the figures it is the height of `7` (700 over 668, 1.048).
2. The vertical stems get the stem of `l` of Commit: the difference of the stems of `l` once scaled (2.4 units for the Regular, 2.9 for the Italic, 1.3 for the Bold, 2.1 for the Bold Italic), added with the weight change of FontForge in a glyph stretched 20 times in height, so that the horizontal strokes, which the vertical scale already brings to those of Commit, stay as they are.
3. The glyph is placed in the 600 unit cell: `q` keeps the left side bearing of Commit, so that its bowl sits where that of Commit does and its tail reaches the right edge of the cell (3 units past it in the Regular), as in Atkinson; the figures keep the middle of the glyph of Commit.
4. The small figures and fractions of `small.txt` are made again from the new figures (below).
5. The outlines become TrueType, as the conversion of `Generate` makes them, and smart kerning gets its moved copies of `q` (`q.leftL` to `q.rightS`) made again from the new `q`, each moved as in Commit (44, 30, and 18 units to either side).

What the features of Commit do with these glyphs, read from its GSUB (it has no GPOS feature):

- Smart kerning (`ss05`) is one chained context lookup that substitutes `q` with the six copies of it moved; the copies of the new `q` are made with the same moves, so it works on the new `q` as on the old one, but for the glyphs under its tail (below). The figures have no copies in it. The context classes name glyphs by name, and the names stay.
- Smart case (`ss03`) and symbol spacing (`ss04`) change only symbols; none of the four glyphs is in them.
- The open `9` of `cv06` (`nine.cv06`) is a drawing of Commit of its own, not a transform of `nine`, and stays as Commit draws it; `cv06` is off.
- The figures of Commit also have numerator, denominator, and old style forms (`two.numr`, `eight.dnom`, `nine.onum`, and so on), and `cv06` has open forms of the small `9` (`uni2079.cv06`, `uni2089.cv06`, `nine.numr.cv06`, `nine.dnom.cv06`, `nine.cv06.onum`), which no character and no feature that is on reaches (the fonts of upstream have no `frac`, `numr`, `dnom`, `sups`, `subs`, or `onum` feature); they stay as Commit draws them.

## The small figures

[`small.txt`](small.txt) lists the small figures that a character reaches and that draw a 2, 8, or 9: `²`, `⁸`, `⁹`, `₂`, `₈`, `₉`, `½`, `⅔`, `⅖`, `⅛`, `⅜`, `⅝`, and `⅞`. In Commit each superscript and subscript is the denominator form of its figure (`two.dnom`) moved, and each fraction is the bar (`fraction`) with its numerator form moved 160 units left and its denominator form 160 right (170 for `½`), the overlap removed; [`borrow.ff`](borrow.ff) checks each fraction against that before it changes any. It makes each again from the new figure:

1. The figure is set upright and made bolder by as much as makes its stems those of the small `0` of Commit (`zero.dnom`: 60 and 55 units in the Regular, 75 and 69 in the Bold) once scaled, taking them to be those of the `0` of Commit (84 and 76; 120 and 110). The vertical and horizontal stems need changes within 2 units of each other, so the weight change of FontForge is applied once, by their mean (about 41 units in the Regular, 36 in the Bold); changing each apart, in a glyph stretched 20 times, left lumps where the strokes of `8` and `9` meet.
2. It is scaled into the upright box of the glyph of Commit (about 0.47 to 0.48 in height), for a fraction the box of its numerator or denominator form, then moved as Commit moves that form, and slanted again. The small `9` of Commit is wider for its height than the borrowed `9`, so the small `9` is scaled 5 percent more across than in height in the Regular, 8 in the Italic and the Bold, and 11 in the Bold Italic; `2` and `8` within 2 percent.
3. A fraction gets the bar and its other part as Commit draws them, and its overlap removed.

## Smart kerning around `q`

The tail of the borrowed `q` reaches to the right edge of its cell, where the tail of the `q` of Commit stops at its stem (513 in the Regular). Smart kerning moves `q` right (`q.rightS` to `q.rightL`, 18 to 44 units) after a wide letter, and the glyph after it left, as Commit spaces its own `q`; with the borrowed tail, that can bring a glyph that reaches under the tail into it, as `y` in `MqyM` (3 units apart in the Regular, 63 with `calt` off) or `j` in `MqjB` (60 units apart, 122 with `calt` off).

[`collisions.sh`](collisions.sh) measures this: it shapes, with HarfBuzz, every text that puts `q` before a printable ASCII character, alone and with one more character on either side (about 875,000 texts), with `calt` on and off, and takes the least horizontal gap between the ink of the form of `q` and of the glyph after it below the baseline, in rows 2 units apart. A gap under 72 units counts as touching: that is one pixel at 14 px (1000 units to the em), so at 11 to 14 px every such gap is less than a pixel, and two antialiased edges that close read as one. Before the change, 38 pairs of glyphs in the Regular, 49 in the Bold, 40 in the Italic, and 48 in the Bold Italic came closer than 72 units and closer than with `calt` off, all of them `q` moved right, the glyph after it moved left, or both, before `g`, `j`, `p`, `y`, `/`, `_`, `)`, `]`, or `}`, and in the bold styles `,` and `;`.

So [`settings.ff`](settings.ff) adds a lookup to `calt` after those of Commit, from the `APART` gap of `q` in `borrowed.txt` (72): a glyph is under the tail of `q` where its ink below the baseline could come within that gap of `q` once both move toward each other as far as their copies go (at rest, `y` is 63 units from `q`, `/` 55, `_` 67, `p` 84, `}` 90, `g` 94, `]` 109, `)` 111, and `j` 122; other characters of the font, such as `ý`, `ĝ`, `µ`, `ρ`, and the block elements, are found the same way, and the log of the build lists them). Before such a glyph, in any of its forms, `q` moved right goes back to `q`; after `q`, such a glyph moved left goes back to its own glyph. Both then have the spacing they have with `calt` off, and smart kerning goes on as before everywhere else. Built so, no pair comes closer than 72 units or than with `calt` off in any of the four styles, and `check.sh` checks that. The search for the glyphs under the tail looks only at the glyphs worth outputting, the only ones that can have ink, and in each only at the rows below the baseline that its box reaches, so that it takes under a second for each style.

A `q` set back from a move to the right sits next to the glyph before it as that glyph was moved, so that pair is set closer than smart kerning meant (`O.rightM` and `q` 56 units apart in the Regular, where they were 86); Commit sets these same pairs that close itself, where its own `q` does not move, within 5 units, since the bowl of the borrowed `q` is where that of Commit is.

The underscore has no moved copies in Commit, so smart kerning never moves it: `q_` keeps the 67 units it has with `calt` off. Moving `_` away from `q` would need moved copies of `_`, glyphs Commit does not have, and is not done.

## How it is built

[`build.sh`](build.sh) does, for each of the four styles:

1. [`borrow.ff`](borrow.ff) opens the FontLab export of Commit (CFF) and the font of Atkinson, fits the borrowed glyphs in, sets name ID 0 to the copyright notices of both, and converts the outlines to TrueType.
2. [`settings.ff`](settings.ff) applies the settings, keeps the glyphs under the tail of `q` apart from it (above), names the font as its style of the group, and writes TrueType, as the hinting notes of upstream convert their fonts (`src/txt/ttfautohint.txt`).
3. The Nerd Fonts patcher adds every glyph set as single-width glyphs (Nerd Font Mono: `--mono --complete`), with its renaming off (`--makegroups -1`), since the font is named already.
4. ttfautohint hints it with the options of Commit: `-R` with the Regular as the reference font of every style, and `-a sss` (strong stem darkening for grayscale, GDI ClearType, and DirectWrite ClearType). The fonts get `fpgm`, `prep`, `cvt`, and `gasp` tables and instructions in every glyph, the borrowed ones included.

The styles are independent until the hinting, so each step runs for the four at once, and the image of the patcher is pulled during the first; the logs of each step are printed in the order of the styles.

Converted the same way with the default settings and nothing borrowed, the fonts give the same outlines, glyph names, and character map as the hinted TrueType fonts in the release of Commit, which shows that the settings step does what the website does. [`check.sh`](check.sh) checks the built fonts (with [`tools/fontinfo.zig`](../tools/fontinfo.zig)): the hinting tables, both copyright notices, the names and style bits of each style, one advance width, the private use code points of the icons, and `calt`; for each alternate, that the character has the outline of the alternate glyph of upstream; that the borrowed glyphs, their copies, and the small figures are the only glyphs that differ from the same font built without them, keep their outlines through the patch, and are hinted; that each copy is its glyph moved, as in Commit; that smart kerning brings no glyph after `q` closer to its tail than its `APART` gap, or than with `calt` off (with [`collisions.sh`](collisions.sh)); and that each small figure differs from that of Commit and fills its box to 2 units (in height only in the italics, whose boxes follow the slanted shape), and each fraction stays within its box. The scans of `collisions.sh`, the longest checks, run for the four styles at once. The log of the build gives the numbers of the fitting of each glyph.

The tools: FontForge and ttfautohint (1.8.4) from Ubuntu 24.04, Nerd Fonts 3.5.1 through its Docker image `nerdfonts/patcher` 4.27.2 (the version of its patcher script), pinned by digest in [`build.sh`](build.sh), HarfBuzz (`hb-shape`) from Ubuntu 24.04 for `collisions.sh`, and Zig 0.17.1 for `tools/fontinfo.zig`. Their versions are printed in the log of each build.

## Releases

A release is named `rhcnm-UPSTREAM-rREVISION`, as [`release.txt`](release.txt) gives it: `rhcnm-1.143-r1` is the first build from Commit Mono 1.143. Any change to the settings, the borrowed glyphs, the recipe, or its tools raises the revision once that revision is released; until then a change goes into the revision not yet released, as the small figures and the smart kerning around `q` went into `r1`. A new version of Commit Mono starts again at `r1`. The workflow builds and checks the fonts for every push that changes them and keeps them as the artifact `rhcnm`; on `main`, it publishes a release whose tag does not exist yet: the tag, the four fonts, `SHA256SUMS`, and a zip of everything, licenses included. The `dev` to `main` pull request builds and checks them too, and its run records the git tree it built; the release on `main` publishes the fonts of that run when its tree is the tree of the merge commit (the tree GitHub tests for a pull request), after checking them against `SHA256SUMS`, and builds them again only when there is no such run.

## Licenses

- The fonts are a Modified Version, in the words of the SIL Open Font License 1.1, of Commit Mono and of Atkinson Hyperlegible Mono, and are under that license. Name ID 0 carries the copyright notices of both. The release carries both license files: `OFL.txt`, of Commit Mono (from [`text-fonts/commit-mono/src/txt/license.txt`](../text-fonts/commit-mono/src/txt/license.txt)), which reserves no font name, and `OFL-AtkinsonHyperlegibleMono.txt`, of Atkinson Hyperlegible Mono (from [`text-fonts/atkinson-hyperlegible-mono/OFL.txt`](../text-fonts/atkinson-hyperlegible-mono/OFL.txt)), which reserves none either. The name RHyperCommitNerdMono uses neither "Atkinson" nor "Hyperlegible", the names the first Atkinson Hyperlegible reserved.
- Where the glyphs come from: `q`, `2`, `8`, `9`, the six moved copies of `q`, and the 2, 8, and 9 of the small figures of `small.txt` from Atkinson Hyperlegible Mono 2.001 (Copyright 2020-2024 The Atkinson Hyperlegible Mono Project Authors), fitted as above; the glyphs of Nerd Fonts from its glyph sets; every other glyph from Commit Mono 1.143 (Copyright 2023 Commit Mono authors).
- The glyphs Nerd Fonts adds keep the licenses of their sets (MIT, CC BY 4.0, Apache 2.0, SIL OFL 1.1, and the Unlicense; Nerd Fonts lists them in its `license-audit.md`). The release carries, in `nerd-fonts/`, the license of Nerd Fonts and that list, from its tag `v3.5.1`, and the license file of each glyph set, as the patcher image holds them.
