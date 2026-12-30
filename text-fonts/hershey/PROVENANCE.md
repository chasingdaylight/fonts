# Hershey Fonts

<!-- cspell:ignore jhf timesr futural rowmans libhersheyfont NTIS Hurt Kamal Mostafa kamalmostafa cyrilc futuram gothgbt gothgrt gothicita gothitt greekc mathupp rowmand rowmant scriptc timesg timesi timesrb -->

- Upstream: https://github.com/kamalmostafa/hershey-fonts (Kamal Mostafa; the glyphs by Dr. A. V. Hershey, the `.jhf` format by James Hurt; http://www.whence.com/hershey-fonts/)
- Release: none tagged; commit 3cb4789ea085c9ef92f2fc20bc2740e1f371d1a2 of `master`, the last to change `hershey-fonts` (2018-01-01).
- Downloaded from: https://raw.githubusercontent.com/kamalmostafa/hershey-fonts/3cb4789ea085c9ef92f2fc20bc2740e1f371d1a2/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-29
- License: the Hershey Font License (the use restriction of the original Usenet distribution, in `hershey-fonts/hershey.txt` and `hershey-fonts.notes`; word for word the text at https://fedoraproject.org/wiki/Licensing:HersheyFontLicense). Use for any purpose, commercial included, if the acknowledgments of A. V. Hershey (U.S. National Bureau of Standards) and of James Hurt (Cognition, Inc., the format) are distributed with the font data, and no conversion into the format of the U.S. NTIS. Taken on the word of emanspeaks (2026-12-29; #26).
- License files: `hershey-fonts/hershey.txt`, `hershey-fonts.notes`
- Track: `commit kamalmostafa/hershey-fonts master:hershey-fonts 3cb4789ea085c9ef92f2fc20bc2740e1f371d1a2`
- Files: `hershey-fonts/` holds the 32 `.jhf` files of upstream (Roman, Greek, Cyrillic, Gothic, script, and Japanese faces, and symbol sets: astrology, markers, math, meteorology, music) and `hershey.txt`, the readme of the original distribution with its use restriction. `hershey-fonts.notes` gives the same restriction, the source of the data, and the `.jhf` format. Roman Complex is `timesr.jhf`; the simplex faces are `futural.jhf` and `rowmans.jhf`.
- Notes: Stroke fonts, not outline fonts: each glyph is a list of points that a project draws itself. Upstream tagged only `hershey-fonts-0.1` (2013); the commit taken adds a fix to glyph 3010 of `rowmant.jhf` (2018), and later commits leave `hershey-fonts` alone. Only the font data and its license are kept, none of the code (emanspeaks, 2026-12-29; #26): upstream also holds `libhersheyfont` and its tools under the GNU GPL 2 or later, which are left out with `COPYING`, `AUTHORS`, `README.md`, and the build files. `COPYING` gives the GPL text for the code and, for `hershey-fonts/*.jhf`, the same Hershey terms under "Copyright: 1967 Dr. A. V. Hershey, James Hurt"; the readme of upstream says "The Hershey font glyph data is covered by a permissive use and redistribution license." A project that ships a `.jhf` file ships `hershey-fonts/hershey.txt` (or the two acknowledgments) with it.
- pyrandyos had: none. Asked for by Phosphor, which draws Roman Complex (#26).

## SHA-256

```text
f7b4462f1b8ba5295eb3b19941073a1e9e9f80fb22bea0b05f4617a0695c8727  hershey-fonts.notes
15dd0008ad35fd253b9955fd4460eb3bec9b7354881bd39a0e12e87f2305692c  hershey-fonts/astrology.jhf
9667a2c6424bc89f992738ff97de204a8580d92ef353e32b8014d9d7b106cd0b  hershey-fonts/cursive.jhf
efc90ac562e2f6705fe7a84ecad273b22c3e3d3c279b0beeca9641ebbca02c24  hershey-fonts/cyrilc_1.jhf
0266865d94001fe26a642fbf20d2134de295dcfd2ca320d092b4d6476acda044  hershey-fonts/cyrillic.jhf
4958a1d06ea04709feb530deaab53d1efa1285d0d3e92a4a3edd74d279871ced  hershey-fonts/futural.jhf
621893f5e1aff698e387978ed5f3d372063683b0234b3ba3f38a92e5502a6975  hershey-fonts/futuram.jhf
47f326ff71ade619849c70b1fb599bdad776bd259aac19bf6754451a1c313931  hershey-fonts/gothgbt.jhf
c58848642bcb09df136ebcea95a77540ff00282f0dcde4c170735589cab594c2  hershey-fonts/gothgrt.jhf
2d7a62784906897ca3707ae73423c319295567efbf2c27825d3b72c28d00c061  hershey-fonts/gothiceng.jhf
b9041a76864a3c3e2433f18958047d3bdc0f7386f5f440058254d36f45391da9  hershey-fonts/gothicger.jhf
150a5d2f436cf1bc494bd68e77d7d60cd601c8557f54f959745e36b2a9b2781d  hershey-fonts/gothicita.jhf
51185256061e14261c1413c7053a14d8f001b8112d515cb1dc2e35bef5cabd62  hershey-fonts/gothitt.jhf
827d2e1dc4f5a5a235efd7c78d30b559822a7c7f3984206c41d382bd14e2ce29  hershey-fonts/greek.jhf
e1eae76922db931d47475b868ff1cf19bf083601925272a541f914cc71004fb4  hershey-fonts/greekc.jhf
309298debb0e472047f8329d31f849b14a98108a706d0f4f684e40d1eb023a76  hershey-fonts/greeks.jhf
6ffb639e2d2799e987cec4f913473d4119e4270b65c13ceafe1cd502f904d855  hershey-fonts/hershey.txt
9935d0c696fb16d02c8929ccfe98ba3045fbd9416855a09aafbb3b98a58f0039  hershey-fonts/japanese.jhf
b429139576a3fd11c695e8107346a773ab55f4af32b161dd87f096f93d5e0b7e  hershey-fonts/markers.jhf
746f23a6dfd61adee3a33819e8d57df3a9f42421e5d2337b9ed0efa2d70e87a1  hershey-fonts/mathlow.jhf
2b73f9c3ef94194597186a23a588e5a9d1ddbd9bf3961a5f2b49f95a721e617e  hershey-fonts/mathupp.jhf
8b3e3b218c7a791aff79c134c1626d4bf6b4bdf967f1cb6f66468f8d103f56c8  hershey-fonts/meteorology.jhf
7bb7cbd44aa5f1612e1099a550f500aebc82baecec8be5f8753f6dce7e1da833  hershey-fonts/music.jhf
c56497b162a3831f0da2e189ada4a7335ce81b1c3c1cf380b2ced04287313d2e  hershey-fonts/rowmand.jhf
8718fb129c0f6bce89c84fe41bc467e39534d215a6f7c3220cc5789a8a7d8618  hershey-fonts/rowmans.jhf
703d6a641334bce32ae8347900b6ec743d4672f898266796853f26f53918b52a  hershey-fonts/rowmant.jhf
747f9384b0adbec3f6826cc374727adb262c6a96e2a758a2472d11291b7104c7  hershey-fonts/scriptc.jhf
6b391b2ea3a0771cf18caff0ed111db3d05681fa586d423a740cc0b2b155a873  hershey-fonts/scripts.jhf
6bbac712b6dfa626afcfd9c5c2c2082e957c995cfa50d7174a3ca0c53d888851  hershey-fonts/symbolic.jhf
5127ff8a73d0f8bc8e5fd287a862705f306446c7163be9088293e733661bc160  hershey-fonts/timesg.jhf
66cd7ca5c402d5609de083b166f704d89025619f2dabe42f3d13be95b261414b  hershey-fonts/timesi.jhf
e2cf4755a2b2706b21812060f8ecc7462c1e79f0c5147526bea3c00ed4bb1867  hershey-fonts/timesib.jhf
c454a5ed471aa33c1aac8c5b21c2d343e828805af2b48eebba20c46f492d9457  hershey-fonts/timesr.jhf
a4a632281f28b107c13d7741694eeb009ebc734a302f5b88cf3fb5e87a528267  hershey-fonts/timesrb.jhf
```
