# Web Symbols

<!-- cspell:ignore websymbols justbenicestudio justbenice Sympols Kiselev Игорь Киселев Лицензия Можно безвозмездно виде запрещена использовать любом продажа только шрифта -->

- Upstream: http://www.justbenicestudio.com/studio/websymbols/ (Just Be Nice studio, Moscow; designed by Igor Kiselev), as the page was in 2011 and 2012; it is gone. The studio's later font Web Symbols Liga (2013) is another font and is not this.
- Release: 1.000 (the font calls itself "Version 1.000"; `WebSymbols-Regular.otf` dated 2011-11-16), the one release.
- Downloaded from: the two downloads of the page, now gone, as the Wayback Machine kept them on 2012-02-05: `WebSymbols-Regular.otf` from https://web.archive.org/web/20120205155443id_/http://www.justbenicestudio.com/fonts/WebSymbols-Regular.otf.zip (13,617 bytes, SHA-256 183fabd7412f099cabd566efad140e71488ff18fcbafbaf5a334791696dd94da), and `WebSymbols-Font-Pack/` from https://web.archive.org/web/20120205120057id_/http://www.justbenicestudio.com/fonts/WebSymbols-Font-Pack.zip (43,348 bytes, SHA-256 7e842be1708318623efb6caf47626953f70c57616606ecb1fcaf2b8470150401), each with its SHA-1 the one the archive records for that capture.
- Fetched: 2026-12-23
- License: SIL OFL 1.1 with the reserved font name "Web Sympols" (so spelled), as each source states it:
  - the names table of `WebSymbols-Regular.otf`: "Copyright (c) 2011, Just Be Nice studio. (http://www.justbenicestudio.com | yes@justbenice.ru), with Reserved Font Name Web Sympols. This Font Software is licensed under the SIL Open Font License, Version 1.1.", "Web Symbols is a trademark of Just Be Nice studio.", "Web Symbols Regular is a font by Just Be Nice studio, designed by Igor Kiselev in 2011.";
  - the page of upstream (captures of 2011-11-18 to 2012-05-04): "License — OFL", linked to the OFL at SIL;
  - `fontello/websymbols-uni.font`, the Fontello project's rebuild: "Font is distributed under SIL licence"; of the later Web Symbols Liga, a user of Fontello quoted the designer's reply to him (`fontello/fontello#144`, 2013-04-18): "Лицензия — Open Font License. Можно безвозмездно использовать в любом виде, запрещена только продажа шрифта. Игорь Киселев" ("License: Open Font License. It may be used free of charge in any form; only selling the font is forbidden.").
- License files: `OFL.txt`
- Added files: `OFL.txt`
- Track: `none http://www.justbenicestudio.com/studio/websymbols/ - 20120205155443`
- Files: `WebSymbols-Regular.otf` is the font for designers; `WebSymbols-Font-Pack/websymbols-regular-webfont.ttf` and `.woff` are the web fonts upstream made of it with the Font Squirrel generator. Each symbol is on an ASCII character, and upstream publishes no name file: its page is the map ("S Settings", "C Cloud", "F Folder (Group)" and so on). `fontello/websymbols-uni.font` names them in its `config.yml`, `from` being the code point here. Not kept: the pack's EOT and SVG fonts, its demo page and stylesheet. `OFL.txt` does not come from upstream: it is the text of the SIL OFL 1.1 from its steward (https://openfontlicense.org/documents/OFL.txt), added because upstream names the license without its text.
- Notes: Not tracked: upstream is gone. Fontello's build is made from this font (its `src/original/websymbols-regular-webfont.ttf` has the same git blob hash, e7da1ba15cecd51a1f4165dfcbb6856ff3a6c810), remapped to other code points.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-22; #3).

## SHA-256

```text
1d361a8f8e8ce6e68457dcd93fb56e162e6baa3bbb7e7573a290d44399f6b57e  OFL.txt
068d8fb3eaecf657733408567246d7373ae901b9c338768a24399ba7a9ac8dbe  WebSymbols-Font-Pack/websymbols-regular-webfont.ttf
32205a3365099096dd263d6a2b34cd7df858daab749228baa219558ccc0a02e5  WebSymbols-Font-Pack/websymbols-regular-webfont.woff
83f2a077ef074496e6bce409c25ed437ffab77355af75556f0166021b017bbca  WebSymbols-Regular.otf
```
