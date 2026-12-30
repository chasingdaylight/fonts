# fonts

<!-- cspell:ignore rhcnm ttfautohint googlefonts -->

Fonts shared by Chasing Daylight's and RandyOS's projects, kept here once instead of copied into each project: each font as its upstream publishes it, unchanged, with its license and where it came from. Zig projects take it through `build.zig.zon`, pinned by hash; Python projects as a git submodule.

Each font stays under its own license, which is in its folder. The repository's [LICENSE](LICENSE) (MIT) covers only its own scripts, build files and text, not the fonts.

Some fonts hold brand logos, which are their owners' trademarks: Font Awesome's brand fonts, Font Awesome 4's font, Brandico, Zocial, Entypo Social and the Social Extension of Entypo+, and glyphs the Nerd Fonts patch in. They are kept as upstream ships them, with the trademark notices upstream gives; using a logo is each project's own responsibility (emanspeaks, 2026-12-22).

## Fonts

Each folder has a `PROVENANCE.md`: the upstream, the release, where the files were downloaded from and when, the license, and the SHA-256 of every file. "pyrandyos had" is what `pyrandyos/gui/icons/assets` of `emanspeaks/pyrandyos` carried, where it differs.

| Family | Folder | Version | License | Upstream | pyrandyos had |
| --- | --- | --- | --- | --- | --- |
| Brandico | [brandico](brandico/) | untagged, 97e82db | SIL OFL font, icons CC BY or CC BY-SA 3.0 (as stated); brand logos are trademarks | [`fontello/brandico.font`](https://github.com/fontello/brandico.font) | none |
| Codicons | [codicons](codicons/) | 0.0.46-24 | CC BY 4.0 (code MIT) | [`microsoft/vscode-codicons`](https://github.com/microsoft/vscode-codicons) | Codicons, the font of an older VS Code |
| Elusive Icons | [elusive-icons](elusive-icons/) | 2.0.0 (untagged, 5ddd916) | SIL OFL 1.1 (code MIT) | [`dovy/elusive-icons`](https://github.com/dovy/elusive-icons) | `ElusiveIcons`, the same font |
| Entypo 2 | [entypo-2](entypo-2/) | 2.0 (2012; from the Internet Archive, untracked) | icons CC BY-SA 3.0 (the site once said CC BY 3.0), font SIL OFL; social logos are trademarks | [entypo.com](http://www.entypo.com) (Daniel Bruce) | none (the RAD Debugger's icons come from it) |
| Entypo+ (SVG) | [entypo-plus](entypo-plus/) | the archive of 2016 (from the Internet Archive, untracked) | CC BY-SA 4.0; social logos are trademarks | [entypo.webflow.io](https://entypo.webflow.io) (Daniel Bruce) | none |
| Fluent System Icons | [fluent-system-icons](fluent-system-icons/) | 1.1.348 | MIT | [`microsoft/fluentui-system-icons`](https://github.com/microsoft/fluentui-system-icons) | `FluentUI`, `FluentUI_Filled`, `FluentUI_Light`, `FluentUI_Resize` at 1.1.305 |
| Font Awesome 4 | [font-awesome-4](font-awesome-4/) | 4.7.0 | SIL OFL 1.1 (code MIT); brand icons are trademarks | [`FortAwesome/Font-Awesome`](https://github.com/FortAwesome/Font-Awesome) | none (the RAD Debugger's icons come from it) |
| Font Awesome 5 | [font-awesome-5](font-awesome-5/) | 5.15.4 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand icons are trademarks | [`FortAwesome/Font-Awesome`](https://github.com/FortAwesome/Font-Awesome) | `Fa5`, `Fa5_Solid`, `Fa5_Brands`: 5.15.4 through QtAwesome, changed |
| Font Awesome 6 | [font-awesome-6](font-awesome-6/) | 6.7.2 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand icons are trademarks | [`FortAwesome/Font-Awesome`](https://github.com/FortAwesome/Font-Awesome) | `Fa6`, `Fa6_Solid`, `Fa6_Brands`: 6.7.2 through QtAwesome, changed |
| Font Awesome 7 | [font-awesome-7](font-awesome-7/) | 7.3.1 | SIL OFL 1.1 (icons CC BY 4.0, code MIT); brand icons are trademarks | [`FortAwesome/Font-Awesome`](https://github.com/FortAwesome/Font-Awesome) | none |
| Fontelico | [fontelico](fontelico/) | untagged, 8d06593 | SIL OFL font, icons CC BY or CC BY-SA 3.0 (as stated) | [`fontello/fontelico.font`](https://github.com/fontello/fontelico.font) | none |
| Iconic | [iconic](iconic/) | untagged, 3a11360 | CC BY-SA 3.0 US | [`somerandomdude/Iconic`](https://github.com/somerandomdude/Iconic) | none |
| Maki (SVG) | [maki](maki/) | 8.0.1 | CC0 1.0 | [`mapbox/maki`](https://github.com/mapbox/maki) | none |
| Material Design Icons 5 | [material-design-icons-5](material-design-icons-5/) | 5.9.55 | Apache 2.0 (Pictogrammers Free License; code MIT) | [`Templarian/MaterialDesign-Webfont`](https://github.com/Templarian/MaterialDesign-Webfont) | `Material5`: 5.9.55 through QtAwesome, changed |
| Material Design Icons 6 | [material-design-icons-6](material-design-icons-6/) | 6.9.96 | Apache 2.0 (Pictogrammers Free License; code MIT) | [`Templarian/MaterialDesign-Webfont`](https://github.com/Templarian/MaterialDesign-Webfont) | `Material6`: 6.9.96 through QtAwesome, changed |
| Material Design Icons 7 | [material-design-icons-7](material-design-icons-7/) | 7.4.47 | Apache 2.0 (Pictogrammers Free License; code MIT) | [`Templarian/MaterialDesign-Webfont`](https://github.com/Templarian/MaterialDesign-Webfont) | none |
| MFG Labs iconset | [mfglabs-iconset](mfglabs-iconset/) | untagged, 0463005 | icons CC BY 3.0 (named CC BY-SA), font SIL OFL | [`MfgLabs/mfglabs-iconset`](https://github.com/MfgLabs/mfglabs-iconset) | none |
| Modern Pictograms 1 | [modern-pictograms-1](modern-pictograms-1/) | 1.000 (2012; Font Squirrel's package, from the Internet Archive, untracked) | SIL OFL 1.1, reserved font name | [thedesignoffice.org](http://thedesignoffice.org/project/modern-pictograms/) (John Caserta) | none (the RAD Debugger's Find and Grid icons come from it) |
| Phosphor | [phosphor](phosphor/) | 2.1.2 | MIT | [`phosphor-icons/web`](https://github.com/phosphor-icons/web) | Phosphor: 1.3.0, one font for every weight, through QtAwesome |
| Remix Icon | [remix-icon](remix-icon/) | 4.8.0 (the last under Apache 2.0) | Apache 2.0 | [`Remix-Design/RemixIcon`](https://github.com/Remix-Design/RemixIcon) | `RemixIcon`: 2.5.0 through QtAwesome |
| Typicons | [typicons](typicons/) | 2.1.2 | SIL OFL 1.1 (artwork CC BY-SA 4.0) | [`stephenhutchings/typicons.font`](https://github.com/stephenhutchings/typicons.font) | none |
| Typicons 1 | [typicons-1](typicons-1/) | 1.0 (2012; from the Internet Archive, untracked) | CC BY-SA 3.0 | [typicons.com](http://typicons.com/) (Stephen Hutchings) | none |
| Web Symbols | [web-symbols](web-symbols/) | 1.000 (2011; from the Internet Archive, untracked) | SIL OFL 1.1, reserved font name | [justbenicestudio.com](http://www.justbenicestudio.com/studio/websymbols/) (Just Be Nice studio) | none |
| Zocial | [zocial](zocial/) | 1.4.0 | MIT; brand logos are trademarks | [`smcllns/css-social-buttons`](https://github.com/smcllns/css-social-buttons) | none |
| Arimo | [arimo](arimo/) | 1.33 (untagged, 4a6255f) | SIL OFL 1.1 | [`googlefonts/Arimo`](https://github.com/googlefonts/Arimo) | none (RandyOS's site uses its WOFF2) |
| Atkinson Hyperlegible Mono | [atkinson-hyperlegible-mono](atkinson-hyperlegible-mono/) | 2.001 (untagged, 154d503; Regular, Italic, SemiBold, SemiBold Italic) | SIL OFL 1.1 | [`googlefonts/atkinson-hyperlegible-next-mono`](https://github.com/googlefonts/atkinson-hyperlegible-next-mono) | none (RHyperCommitNerdMono takes glyphs from it) |
| Commit Mono | [commit-mono](commit-mono/) | 1.143 (the FontLab exports of the release, ecd81cd) | SIL OFL 1.1 | [`eigilnikolajsen/commit-mono`](https://github.com/eigilnikolajsen/commit-mono) | none (RHyperCommitNerdMono is built from it) |
| Droid Sans Fallback | [droid-sans-fallback](droid-sans-fallback/) | 2.55b (untagged, 1099b17) | Apache 2.0 | [`platform/frameworks/base`](https://android.googlesource.com/platform/frameworks/base/+/refs/heads/main/data/fonts/) of Android | none (RIPTIDE's fallback for Chinese, Japanese and Korean) |
| IBM Plex Mono | [ibm-plex-mono](ibm-plex-mono/) | 2.5.0 | SIL OFL 1.1, reserved font name | [`IBM/plex`](https://github.com/IBM/plex) | none |
| IBM Plex Sans | [ibm-plex-sans](ibm-plex-sans/) | 2.0.0 | SIL OFL 1.1, reserved font name | [`IBM/plex`](https://github.com/IBM/plex) | none |
| IBM Plex Serif | [ibm-plex-serif](ibm-plex-serif/) | 2.0.0 | SIL OFL 1.1, reserved font name | [`IBM/plex`](https://github.com/IBM/plex) | none (RandyOS's site uses its WOFF2) |
| Noto Color Emoji (vector, `COLR` version 1) | [noto-color-emoji](noto-color-emoji/) | 2.057, Emoji 18.0 (1ffdd21) | SIL OFL 1.1 | [`googlefonts/noto-emoji`](https://github.com/googlefonts/noto-emoji) | none (RIPTIDE's emoji) |
| JetBrains Mono Nerd Font (Mono, Regular) | [`nerd-fonts/JetBrainsMono`](nerd-fonts/JetBrainsMono/) | Nerd Fonts 3.5.1 (JetBrains Mono 2.304) | SIL OFL 1.1 | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none (rgui and rstd name it) |
| Arimo Nerd Font (Regular) | [`nerd-fonts/Arimo`](nerd-fonts/Arimo/) | Nerd Fonts 3.5.1 (Arimo 1.33) | SIL OFL 1.1 | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none (rgui and rstd name it) |
| Atkinson Hyperlegible Mono Nerd Font, named Atkynson Mono (Mono, Regular) | [`nerd-fonts/AtkinsonHyperlegibleMono`](nerd-fonts/AtkinsonHyperlegibleMono/) | Nerd Fonts 3.5.1 (Atkinson Hyperlegible Mono 2.001) | SIL OFL 1.1, reserved font names | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none (rgui and rstd name it) |
| Commit Mono Nerd Font (Mono, Regular) | [`nerd-fonts/CommitMono`](nerd-fonts/CommitMono/) | Nerd Fonts 3.5.1 (Commit Mono 1.143) | SIL OFL 1.1 | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none (rgui and rstd name it) |
| Ubuntu Nerd Font (Regular) | [`nerd-fonts/Ubuntu`](nerd-fonts/Ubuntu/) | Nerd Fonts 3.5.1 (Ubuntu 0.83) | Ubuntu Font Licence 1.0 | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none (rgui and rstd name it) |
| Nerd Fonts glyph names (no font) | [`nerd-fonts/glyphnames`](nerd-fonts/glyphnames/) | 3.5.1 | MIT | [`ryanoasis/nerd-fonts`](https://github.com/ryanoasis/nerd-fonts) | none |

Two folders hold SVG images, not fonts, as their upstreams publish no font: [entypo-plus](entypo-plus/) and [maki](maki/). A project that wants a font of them builds its own from the SVG files.

### Finding a glyph by name

Each icon set has the map of upstream from names to code points (or, for the SVG sets, one file per name), so that a build step can take glyphs by name:

| Folder | Map |
| --- | --- |
| [brandico](brandico/), [fontelico](fontelico/) | `config.yml` (`css` is the name, `code` the code point) |
| [codicons](codicons/) | `dist/codicon.css`, `dist/codicon.csv` |
| [elusive-icons](elusive-icons/) | `css/elusive-icons.css` |
| [entypo-2](entypo-2/) | `Entypo/Glyph guide.rtf` |
| [entypo-plus](entypo-plus/), [maki](maki/) | the SVG files' names |
| [fluent-system-icons](fluent-system-icons/) | the `.json` beside each font in `fonts/` |
| [font-awesome-4](font-awesome-4/), [font-awesome-5](font-awesome-5/), [font-awesome-6](font-awesome-6/), [font-awesome-7](font-awesome-7/) | the stylesheets in `css/` |
| [iconic](iconic/) | `iconic_fill.json` and `iconic_stroke.json` (and their CSS) beside each font in `font/` |
| [material-design-icons-5](material-design-icons-5/), [material-design-icons-6](material-design-icons-6/), [material-design-icons-7](material-design-icons-7/) | `css/materialdesignicons.css` |
| [mfglabs-iconset](mfglabs-iconset/) | `css/mfglabs_iconset.css` |
| [modern-pictograms-1](modern-pictograms-1/) | none of upstream (each pictogram is on an ASCII character); `fontello/modernpics.font`'s `config.yml` names them, `from` being the code point here |
| [phosphor](phosphor/) | `style.css` beside each weight's font in `src/` |
| [remix-icon](remix-icon/) | `fonts/remixicon.css` |
| [typicons](typicons/) | `src/font/typicons.json`, `src/font/typicons.css` |
| [typicons-1](typicons-1/) | `typicons_kit/css/typicons.css` (each name on an ASCII character) |
| [web-symbols](web-symbols/) | none of upstream (each symbol is on an ASCII character, named on its page); `fontello/websymbols-uni.font`'s `config.yml` names them, `from` being the code point here |
| [zocial](zocial/) | `css/zocial.css` |
| the folders under `nerd-fonts/` | [`nerd-fonts/glyphnames/glyphnames.json`](nerd-fonts/glyphnames/glyphnames.json) |

## Derived fonts

Fonts this repository builds from a font folder: each has a recipe in a folder at the top named with the full name of the font, and its fonts are built by a workflow and published as the assets of a GitHub release, never committed (emanspeaks, 2026-12-29).

| Font | Recipe | Built from | License | Releases |
| --- | --- | --- | --- | --- |
| RHyperCommitNerdMono (Regular, Italic, Bold, Bold Italic; TrueType, hinted) | [`RHyperCommitNerdMono`](RHyperCommitNerdMono/) | [commit-mono](commit-mono/) 1.143 with the settings emanspeaks chose on its website, `q`, `2`, `8`, and `9` from [atkinson-hyperlegible-mono](atkinson-hyperlegible-mono/) 2.001, Nerd Fonts 3.5.1 (Mono, every glyph set), ttfautohint | SIL OFL 1.1; the Nerd Fonts glyphs under the licenses of their sets | `rhcnm-1.143-r1` and later, from `main` |

## Not included

The conclusions on these, with those on the questions that are settled, are on the wiki page [Excluded fonts](https://github.com/chasingdaylight/fonts/wiki/Excluded-fonts).

| Font | Why |
| --- | --- |
| Remix Icon 4.9.0 and later | Since 4.9.0 (2026-01) under the Remix Icon License v1.0, which is none of those; [remix-icon](remix-icon/) is 4.8.0, the last release under Apache 2.0. |
| Entypo+ from others (the npm package `entypo` of `hypermodules/entypo`, `@icon/entypo`, Fontello's `fontello/entypo`) | Repackaged copies, not the author's files: [entypo-plus](entypo-plus/) and [entypo-2](entypo-2/) hold the archives the author's own site served, taken from the Internet Archive as the site's download links are dead. `danielbruce/entypo`, untagged since 2012, says not to use it yet and holds a font changed from the original 2.0. |
| The RAD Debugger's `icons.ttf` | A Fontello build with no notice of its sources' licenses; emanspeaks decided it is not kept or redistributed. Its icons come from Font Awesome 4 and Entypo. |
| Meteocons (Alessio Atzeni) | One release (2012-05), whose download is unchanged since (the archive's copies of 2013 and today's are the same bytes). Its `License.txt` and the font's names table say "You must not resell any icons or distribute them in any other way", and the site and its launch post (captures from 2012-10 on) "Do not redistribute o sell". Fontello's "SIL" has no source found: its request for the set (`fontello/fontello#90`) quotes no word of the author. |
| Modern Pictograms 2 and later (John Caserta) | Modern Pictograms Pro (2013, modernpictograms.com) is sold, and its license forbids redistributing the font; version 1, under the SIL OFL, is [modern-pictograms-1](modern-pictograms-1/). |
| Linecons (Designmodo) | One release (2013-02), made for Smashing Magazine. The `readme.txt` in its download says "You may not redistribute or sell these icon set on any other website or source"; the pages of Designmodo and Smashing Magazine (2013 to 2023) allow use in any project and name no license. Fontello's "CC BY" has no source found. |
| Phosphor 1 | An older major version than the one taken, 2.1.2 (pyrandyos had 1.3.0). Added when a project asks. |
| The other files of the Nerd Fonts archives | Only the files that rgui and rstd name are kept (one style of each family, 2 to 3 MB each); the rest of each archive is added from the same release when a project asks. |
| The other IBM Plex families | Sans Condensed, Sans Arabic, Sans Devanagari, Sans Hebrew, Sans Thai, Sans Thai Looped, Sans JP, Sans KR, Sans SC, Sans TC, Math, and the variable fonts: added from the same repository when a project asks. The CJK families are large (the release archive of Sans SC alone is 499 MB). |

## Using it from Zig

Add the repository to `build.zig.zon` at a tag or commit; `zig fetch` writes the hash:

```sh
zig fetch --save=fonts git+https://github.com/chasingdaylight/fonts#<tag or commit>
```

Then in `build.zig`, take a file by its path in this repository:

```zig
const fonts = b.dependency("fonts", .{});
const codicon = fonts.path("codicons/dist/codicon.ttf");
// install it, or embed it: mod.addAnonymousImport("codicon.ttf", .{ .root_source_file = codicon });
b.getInstallStep().dependOn(&b.addInstallFileWithDir(codicon, .{ .custom = "fonts" }, "codicon.ttf").step);
```

Ship the font's license files (named in its `PROVENANCE.md`) with whatever carries the font.

## Using it from Python

Add it as a submodule and read the files from there:

```sh
git submodule add https://github.com/chasingdaylight/fonts.git fonts
```

## Adding a font

A font not yet in the repository is added by a pull request into `dev`:

1. Find the font's real upstream (the project's own repository or release page, not a mirror; where its download is gone, the Internet Archive's copy of that very file) and check its license: SIL OFL 1.1, CC BY, CC BY-SA, CC0, MIT, Apache 2.0, ISC and the Ubuntu Font Licence 1.0 are taken as they are; anything else, or a license upstream does not state clearly, goes to "Not included" for emanspeaks to decide.
2. Download the latest tagged release's files from the upstream into a scratch folder, and put them in the font's folder unchanged, at the paths upstream gives them: the `.ttf` or `.otf`, the code point map or CSS of upstream where it has one, and its license. Where upstream names a license without its text, add the license's text from its steward beside it.
3. Write the folder's `PROVENANCE.md` as the others are, with its `Track` line (below); `bash tools/sums.sh FOLDER` prints its SHA-256 block.
4. Add the folder's row in the table above, run `bash tools/check.sh`, and commit that family alone.

## Updates

Each folder's `PROVENANCE.md` has a line `` - Track: `KIND SOURCE SELECTOR CURRENT` `` that says which releases of upstream it follows and which it holds: `tags` (the newest git tag of the GitHub repository SOURCE matching the regular expression SELECTOR, which keeps a folder to its major version), `npm` (the npm package's dist-tag), `release` (the latest GitHub release, from which the archive SELECTOR is taken), `commit` (the tip of a branch, or the last commit of a branch changing one path, `BRANCH:PATH`, where upstream tags nothing), `blob` (one file of a branch on a googlesource.com server, `BRANCH:PATH`, by its git blob hash, as for Droid Sans Fallback in the source tree of Android) or `none` (untracked, where upstream publishes nothing that can be followed, as for the two Entypo folders).

- `bash tools/updates.sh` reports, for every folder, whether upstream has a newer release on that line, and whether that release changes a license file beyond its years (as Remix Icon's 4.9 does), or cannot be read.
- `bash tools/updates.sh --apply NAME` brings the folder NAME to the newer release: the same files, at their paths, each checked against the hash upstream gives it, and its `PROVENANCE.md` and its row in the table above rewritten. Where a license file changed, it changes nothing and says so.
- The Updates workflow (`.github/workflows/updates.yml`) runs every Monday and by hand (with `dry_run` to only report). For each folder with a newer release it opens one pull request into `main` from the branch `<font>-updates-<version>`, carrying the next patch version of the package, so that merging it is a release; where a license changed, it opens an issue for emanspeaks instead (`tools/update-prs.sh`). A pull request or issue opened once for a font and version is never opened again.

## Checks

`bash tools/check.sh` checks every font folder: its `PROVENANCE.md`, its license files, and every file's SHA-256. CI (`.github/workflows/check.yml`) runs it for every pull request and every push to `main`, with `zig build` (Zig 0.17.1), markdownlint and cspell, which fails on a word that is neither in its dictionaries nor in `.vscode/ltex.dictionary.en-US.txt`. A made-up string or a name that appears once gets an inline `cspell:ignore`; a new word goes to emanspeaks. Pull requests opened by the Updates workflow start no workflow, as GitHub has it for its token; that workflow starts the Check workflow on their branch itself.
