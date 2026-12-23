# Font Awesome 5

- Upstream: https://github.com/FortAwesome/Font-Awesome (Fonticons, Inc.)
- Release: 5.15.4 (tag and release `5.15.4`, commit 7d3d774145ac38663f6d1effc6def0334b68ab7e, 2021-08-04).
- Downloaded from: https://raw.githubusercontent.com/FortAwesome/Font-Awesome/5.15.4/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-22
- License: Font Awesome Free License: SIL OFL 1.1 for the fonts, CC BY 4.0 for the icons as SVG and JS, MIT for the other files (`LICENSE.txt`)
- License files: `LICENSE.txt`, `OFL.txt`
- Added files: `OFL.txt`
- Track: `tags FortAwesome/Font-Awesome ^5\.[0-9]+\.[0-9]+$ 5.15.4`
- Files: `webfonts/fa-regular-400.ttf` and `webfonts/fa-solid-900.ttf` are Font Awesome 5 Free, `webfonts/fa-brands-400.ttf` Font Awesome 5 Brands; `css/fontawesome.css` gives every icon's name and code point, the brands' included. `OFL.txt` does not come from upstream: it is the text of the SIL OFL 1.1 from its steward (https://openfontlicense.org/documents/OFL.txt), added because the `LICENSE.txt` of upstream names the license without its text.
- Notes: The last of version 5.
- Trademarks: the brand icons are their owners' trademarks; the `LICENSE.txt` of upstream ends with its notice ("Brand Icons"), which asks that a brand's logo be used only to represent that brand.
- pyrandyos had: the same release through QtAwesome (`spyder-ide/qtawesome` at b79946412c7ba58c739082634c8d67f99773cc4b), which changes the font files (`fontawesome5-regular-webfont-5.15.4.ttf` is 33,376 bytes, the upstream file 33,736; the solid one 202,408 bytes, the upstream file 202,744; the brands one is the same size) and generates its own maps. These are the files as upstream publishes them.

## SHA-256

```text
e779748dfe75e84f974df3c7bc07f842011a100159158b0f1f49b2f2a5a515cb  LICENSE.txt
1d361a8f8e8ce6e68457dcd93fb56e162e6baa3bbb7e7573a290d44399f6b57e  OFL.txt
21e93a14582bd7e8ab521f72d537c7ea9c607af47d9440a0de323034e924cba0  css/fontawesome.css
e4e76807a21a2ac963e707ddffb3623283618c04345724b26bdc23d0dafdfde6  webfonts/fa-brands-400.ttf
1a6a595a02f93e8deeaee9021f8bd0c5dc43a1777cc39eac403556a0e0700a69  webfonts/fa-regular-400.ttf
f9d6933d04c59a42aca30bd88eec38bb9cbeb69b1547fd550ef73eba0bce7a1a  webfonts/fa-solid-900.ttf
```
