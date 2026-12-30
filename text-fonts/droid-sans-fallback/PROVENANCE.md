# Droid Sans Fallback

- Upstream: https://android.googlesource.com/platform/frameworks/base (the Android Open Source Project, `data/fonts`; the font by Ascender, for Google)
- Release: none tagged for the font; `data/fonts/DroidSansFallback.ttf` as git blob 1099b177c881c96bf298989dcdca5fda7841133d, in `main` at commit 1cdfff555f4a21f71ccc978290e2e212e2f8b168.
- Downloaded from: https://android.googlesource.com/platform/frameworks/base/+/1cdfff555f4a21f71ccc978290e2e212e2f8b168/ followed by the path of each file and `?format=TEXT` (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-23
- License: Apache 2.0 (`data/fonts/NOTICE`, with the text; the font's names table and `data/fonts/README.txt` name the same license)
- License files: `data/fonts/NOTICE`, `data/fonts/README.txt`
- Track: `blob https://android.googlesource.com/platform/frameworks/base main:data/fonts/DroidSansFallback.ttf 1099b177c881c96bf298989dcdca5fda7841133d`
- Files: the one TrueType font, version 2.55b by its names table: a fallback for Chinese, Japanese and Korean in one weight, with 33,275 characters: the 20,902 ideographs of U+4E00 to U+9FA5, 302 compatibility ideographs, all 11,172 Hangul syllables, the kana, the full-width forms. It has no Latin letters, no ideographs of the extensions but two, and one shape for each ideograph that Chinese, Japanese and Korean share.
- Notes: The tag `android-17.0.0_r2` has the same file (the same git blob hash). `DroidSansFallbackFull.ttf` beside it at upstream (version 1.00c) has 6,582 ideographs of Extension A in place of the Hangul syllables and is not kept.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-23; `chasingdaylight/riptide#565`), as RIPTIDE's bundled fallback font.

## SHA-256

```text
21b96a0377f067833a93af3082eb28d4ffab7a8cd46bfd513286f1d64b7b0949  data/fonts/DroidSansFallback.ttf
38751245389e1e23f73e6f5384b5cbe7fa972cc4410c5adc9c04b082a0b9561a  data/fonts/NOTICE
c8b88077052fed912b3f724c0ed230c501cf4e18833af7ca44338d3cd0b093e2  data/fonts/README.txt
```
