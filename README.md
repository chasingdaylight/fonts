# fonts

Fonts shared by the projects of Chasing Daylight and RandyOS, kept once here instead of copied into each project. Each font is as its upstream publishes it, unchanged, with its license and a `PROVENANCE.md` that says where it came from and gives the SHA-256 of every file.

Each font is under its own license, in its folder. The [LICENSE](LICENSE) of the repository (MIT) covers only its own scripts and text. Some icon sets hold brand logos, which are the trademarks of their owners; using a logo is the responsibility of each project.

## Using it

From Zig, add the repository to `build.zig.zon` at a tag or commit (`zig fetch` writes the hash), and take a file by its path:

```sh
zig fetch --save=fonts git+https://github.com/chasingdaylight/fonts#<tag or commit>
```

```zig
const fonts = b.dependency("fonts", .{});
const codicon = fonts.path("icon-fonts/codicons/dist/codicon.ttf");
```

For one family, take its archive from a release instead. Each release, `vVERSION` with the version of `build.zig.zon`, has every font folder as an archive of its own, `NAME.tar.gz` with the folder name: it holds the folder at the same path, its license and `PROVENANCE.md` included, and a `build.zig.zon` that names the package as the folder, with underscores for hyphens (`ibm_plex_mono`). Moving from the repository to an archive changes only the URL and the hash. `SHA256SUMS` in the release gives the SHA-256 of each archive, and `zig-hashes.txt` the hash of each package. A release publishes the archives that the run of its `dev` to `main` pull request packed and checked, when that run packed the tree released, and packs them again otherwise.

```sh
zig fetch --save https://github.com/chasingdaylight/fonts/releases/download/v<version>/arimo.tar.gz
```

```zig
const arimo = b.dependency("arimo", .{});
const regular = arimo.path("text-fonts/arimo/fonts/ttf/Arimo-Regular.ttf");
```

From Python, add it as a git submodule. Ship the license files of a font (named in its `PROVENANCE.md`) with whatever carries it. For Nerd Fonts icons beside a text font, use Symbols Nerd Font as a fallback font.

## Icon fonts

In `icon-fonts/`. The name map is the file of upstream that gives each glyph name its code point.

| Family | Folder | Version | License | Name map |
| --- | --- | --- | --- | --- |
| [Brandico](https://github.com/fontello/brandico.font) | [brandico](icon-fonts/brandico/) | untagged, 97e82db | SIL OFL font, icons CC BY or CC BY-SA 3.0; brand logos | `config.yml` |
| [Codicons](https://github.com/microsoft/vscode-codicons) | [codicons](icon-fonts/codicons/) | 0.0.46-24 | CC BY 4.0 (code MIT) | `dist/codicon.css`, `dist/codicon.csv` |
| [Elusive Icons](https://github.com/dovy/elusive-icons) | [elusive-icons](icon-fonts/elusive-icons/) | 2.0.0 (untagged, 5ddd916) | SIL OFL 1.1 (code MIT) | `css/elusive-icons.css` |
| [Entypo 2](http://www.entypo.com) | [entypo-2](icon-fonts/entypo-2/) | 2.0 (2012, from the Internet Archive) | icons CC BY-SA 3.0, font SIL OFL; brand logos | `Entypo/Glyph guide.rtf` |
| [Entypo+](https://entypo.webflow.io) (SVG) | [entypo-plus](icon-fonts/entypo-plus/) | the archive of 2016 (from the Internet Archive) | CC BY-SA 4.0; brand logos | the SVG file names |
| [Fluent System Icons](https://github.com/microsoft/fluentui-system-icons) | [fluent-system-icons](icon-fonts/fluent-system-icons/) | 1.1.348 | MIT | the `.json` beside each font in `fonts/` |
| [Font Awesome 4](https://github.com/FortAwesome/Font-Awesome) | [font-awesome-4](icon-fonts/font-awesome-4/) | 4.7.0 | SIL OFL 1.1 (code MIT); brand logos | `css/` |
| [Font Awesome 5](https://github.com/FortAwesome/Font-Awesome) | [font-awesome-5](icon-fonts/font-awesome-5/) | 5.15.4 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand logos | `css/` |
| [Font Awesome 6](https://github.com/FortAwesome/Font-Awesome) | [font-awesome-6](icon-fonts/font-awesome-6/) | 6.7.2 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand logos | `css/` |
| [Font Awesome 7](https://github.com/FortAwesome/Font-Awesome) | [font-awesome-7](icon-fonts/font-awesome-7/) | 7.3.1 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand logos | `css/` |
| [Fontelico](https://github.com/fontello/fontelico.font) | [fontelico](icon-fonts/fontelico/) | untagged, 8d06593 | SIL OFL font, icons CC BY or CC BY-SA 3.0 | `config.yml` |
| [Iconic](https://github.com/somerandomdude/Iconic) | [iconic](icon-fonts/iconic/) | untagged, 3a11360 | CC BY-SA 3.0 US | the `.json` beside each font in `font/` |
| [Maki](https://github.com/mapbox/maki) (SVG) | [maki](icon-fonts/maki/) | 8.0.1 | CC0 1.0 | the SVG file names |
| [Material Design Icons 5](https://github.com/Templarian/MaterialDesign-Webfont) | [material-design-icons-5](icon-fonts/material-design-icons-5/) | 5.9.55 | Apache 2.0 (code MIT) | `css/materialdesignicons.css` |
| [Material Design Icons 6](https://github.com/Templarian/MaterialDesign-Webfont) | [material-design-icons-6](icon-fonts/material-design-icons-6/) | 6.9.96 | Apache 2.0 (code MIT) | `css/materialdesignicons.css` |
| [Material Design Icons 7](https://github.com/Templarian/MaterialDesign-Webfont) | [material-design-icons-7](icon-fonts/material-design-icons-7/) | 7.4.47 | Apache 2.0 (code MIT) | `css/materialdesignicons.css` |
| [MFG Labs iconset](https://github.com/MfgLabs/mfglabs-iconset) | [mfglabs-iconset](icon-fonts/mfglabs-iconset/) | untagged, 0463005 | icons CC BY 3.0, font SIL OFL | `css/mfglabs_iconset.css` |
| [Modern Pictograms 1](http://thedesignoffice.org/project/modern-pictograms/) | [modern-pictograms-1](icon-fonts/modern-pictograms-1/) | 1.000 (2012, from the Internet Archive) | SIL OFL 1.1, reserved font name | none (each on an ASCII character; [`fontello/modernpics.font`](https://github.com/fontello/modernpics.font) names them in `config.yml`) |
| [Phosphor](https://github.com/phosphor-icons/web) | [phosphor](icon-fonts/phosphor/) | 2.1.2 | MIT | `style.css` beside each font in `src/` |
| [Remix Icon](https://github.com/Remix-Design/RemixIcon) | [remix-icon](icon-fonts/remix-icon/) | 4.8.0 (the last under Apache 2.0) | Apache 2.0 | `fonts/remixicon.css` |
| [Typicons](https://github.com/stephenhutchings/typicons.font) | [typicons](icon-fonts/typicons/) | 2.1.2 | SIL OFL 1.1 (artwork CC BY-SA 4.0) | `src/font/typicons.json` |
| [Typicons 1](http://typicons.com/) | [typicons-1](icon-fonts/typicons-1/) | 1.0 (2012, from the Internet Archive) | CC BY-SA 3.0 | `typicons_kit/css/typicons.css` |
| [Web Symbols](http://www.justbenicestudio.com/studio/websymbols/) | [web-symbols](icon-fonts/web-symbols/) | 1.000 (2011, from the Internet Archive) | SIL OFL 1.1, reserved font name | none (each on an ASCII character; [`fontello/websymbols-uni.font`](https://github.com/fontello/websymbols-uni.font) names them in `config.yml`) |
| [Zocial](https://github.com/smcllns/css-social-buttons) | [zocial](icon-fonts/zocial/) | 1.4.0 | MIT; brand logos | `css/zocial.css` |

Entypo+ and Maki publish SVG images and no font; a project that wants a font of them builds its own.

## Text fonts

In `text-fonts/`.

| Family | Folder | Version | License |
| --- | --- | --- | --- |
| [Archivo](https://github.com/Omnibus-Type/Archivo) (variable fonts, upright and italic) | [archivo](text-fonts/archivo/) | 2.001 (untagged, 555fa4a) | SIL OFL 1.1 |
| [Arimo](https://github.com/googlefonts/Arimo) | [arimo](text-fonts/arimo/) | 1.33 (untagged, 4a6255f) | SIL OFL 1.1 |
| [Atkinson Hyperlegible Mono](https://github.com/googlefonts/atkinson-hyperlegible-next-mono) | [atkinson-hyperlegible-mono](text-fonts/atkinson-hyperlegible-mono/) | 2.001 (untagged, 154d503) | SIL OFL 1.1 |
| [Commit Mono](https://github.com/eigilnikolajsen/commit-mono) | [commit-mono](text-fonts/commit-mono/) | 1.143 (FontLab exports, ecd81cd) | SIL OFL 1.1 |
| [Droid Sans Fallback](https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/data/fonts/) | [droid-sans-fallback](text-fonts/droid-sans-fallback/) | 2.55b (untagged, 1099b17) | Apache 2.0 |
| [Hershey Fonts](https://github.com/kamalmostafa/hershey-fonts) (stroke fonts, `.jhf`) | [hershey](text-fonts/hershey/) | untagged, 3cb4789 | Hershey Font License (acknowledgments distributed with the data) |
| [IBM Plex Mono](https://github.com/IBM/plex) | [ibm-plex-mono](text-fonts/ibm-plex-mono/) | 2.5.0 | SIL OFL 1.1, reserved font name |
| [IBM Plex Sans](https://github.com/IBM/plex) | [ibm-plex-sans](text-fonts/ibm-plex-sans/) | 2.0.0 | SIL OFL 1.1, reserved font name |
| [IBM Plex Serif](https://github.com/IBM/plex) | [ibm-plex-serif](text-fonts/ibm-plex-serif/) | 2.0.0 | SIL OFL 1.1, reserved font name |
| [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono) | [jetbrains-mono](text-fonts/jetbrains-mono/) | 2.304 | SIL OFL 1.1 |
| [Noto Color Emoji](https://github.com/googlefonts/noto-emoji) (`COLR` version 1) | [noto-color-emoji](text-fonts/noto-color-emoji/) | 2.057, Emoji 18.0 (1ffdd21) | SIL OFL 1.1 |
| [Ubuntu](https://design.ubuntu.com/font) | [ubuntu](text-fonts/ubuntu/) | 0.83 | Ubuntu Font Licence 1.0 |

The Hershey Fonts are stroke fonts: each glyph is a list of points, in the `.jhf` format, that a project draws itself. Ship `hershey-fonts/hershey.txt` with them; it holds the acknowledgments their license requires.

## Nerd Fonts

In `nerd-fonts/`, from [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts). Symbols Nerd Font holds the icons of Nerd Fonts and no letters, to be used as a fallback font beside any text font.

| Family | Folder | Version | License |
| --- | --- | --- | --- |
| Symbols Nerd Font, Symbols Nerd Font Mono | [symbols-only](nerd-fonts/symbols-only/) | 3.5.1 | MIT; the icons under the licenses of their sets; brand logos |
| Glyph names (no font; the name map of Symbols Nerd Font) | [glyphnames](nerd-fonts/glyphnames/) | 3.5.1 | MIT |

## Derived fonts

Built by this repository from the fonts above, by a workflow, and published as the assets of a GitHub release; never committed. A release publishes the files that the run of its `dev` to `main` pull request built and checked.

| Font | Recipe | Built from | License | Releases |
| --- | --- | --- | --- | --- |
| RHyperCommitNerdMono (Regular, Italic, Bold, Bold Italic; TrueType, hinted) | [RHyperCommitNerdMono](RHyperCommitNerdMono/) | Commit Mono 1.143 with the settings emanspeaks chose on its website, `q`, `2`, `8`, and `9` from Atkinson Hyperlegible Mono 2.001, the Nerd Fonts 3.5.1 patch, ttfautohint | SIL OFL 1.1; the Nerd Fonts glyphs under the licenses of their sets | `rhcnm-1.143-r1` and later |
| RHyperCommitMono (Regular, Italic, Bold, Bold Italic; TrueType, hinted) | [RHyperCommitNerdMono](RHyperCommitNerdMono/) | The same as RHyperCommitNerdMono, without the Nerd Fonts patch | SIL OFL 1.1 | `rhcnm-1.143-r2` and later |

Fonts left out, and why, are on the wiki page [Excluded fonts](https://github.com/chasingdaylight/fonts/wiki/Excluded-fonts).
