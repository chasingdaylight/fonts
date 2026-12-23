# Font Awesome 6

- Upstream: https://github.com/FortAwesome/Font-Awesome (Fonticons, Inc.)
- Release: 6.7.2 (tag and release `6.7.2`, commit af620534bfc3c2d4cbefcfeec29603bbe7809e64, 2024-12-16).
- Downloaded from: https://raw.githubusercontent.com/FortAwesome/Font-Awesome/6.7.2/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-22
- License: Font Awesome Free License: SIL OFL 1.1 for the fonts (reserved font name "Font Awesome"), CC BY 4.0 for the icons as SVG and JS, MIT for the other files (`LICENSE.txt`, with the full texts)
- License files: `LICENSE.txt`
- Track: `tags FortAwesome/Font-Awesome ^6\.[0-9]+\.[0-9]+$ 6.7.2`
- Files: `webfonts/fa-regular-400.ttf` and `webfonts/fa-solid-900.ttf` are Font Awesome 6 Free, `webfonts/fa-brands-400.ttf` Font Awesome 6 Brands; `css/fontawesome.css` gives the Free icons' names and code points, `css/brands.css` the brands'.
- Notes: The last of version 6. Version 7 is in [font-awesome-7](../font-awesome-7/).
- Trademarks: the brand icons are their owners' trademarks; the `LICENSE.txt` of upstream ends with its notice ("Brand Icons"), which asks that a brand's logo be used only to represent that brand.
- pyrandyos had: the same release through QtAwesome (`spyder-ide/qtawesome` at b79946412c7ba58c739082634c8d67f99773cc4b), which changes the font files (`fontawesome6-regular-webfont-6.7.2.ttf` is 68,004 bytes, the upstream file 68,064; the solid one 426,052 bytes, the upstream file 426,112; the brands one is the same size) and generates its own maps. These are the files as upstream publishes them.

## SHA-256

```text
9b914eae88817d63b576eab5aafde7068c7a1abae125d7cdfb034f1da43a9afc  LICENSE.txt
d162cfc9686556c32bd32ea9db74a24b5b2aa317c49f2cef60d89da555b24e0e  css/brands.css
c73c29944dcbd6322e4f52cf4fc72a393c7a4a4ae6cd2c0aca8a9902fe273903  css/fontawesome.css
0821aa9ca9cc259fad64b1dc7f1cc5be71faaee46bb945ede763fca0c4166bed  webfonts/fa-brands-400.ttf
557e6966ad8dba7352ac6d350c1546b685b13d68db26f09cba45cadd660d45db  webfonts/fa-regular-400.ttf
af19d135d3a935b3ebfbd80320716ffe1202052c5f68dc2c5f1abc57005ac605  webfonts/fa-solid-900.ttf
```
