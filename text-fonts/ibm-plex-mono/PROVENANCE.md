# IBM Plex Mono

- Upstream: https://github.com/IBM/plex (IBM Corp.; https://www.ibm.com/plex/)
- Release: 2.5.0 (tag and release `@ibm/plex-mono@2.5.0`, commit 2f9ba1b25957d958db71a849e85d72e3ecfb845a, 2026-05-26).
- Downloaded from: https://raw.githubusercontent.com/IBM/plex/@ibm/plex-mono@2.5.0/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-23
- License: SIL OFL 1.1, with the reserved font name "Plex" (`packages/plex-mono/LICENSE.txt`; the copies beside the fonts, `license.txt`, hold the same text with other line breaks)
- License files: `packages/plex-mono/LICENSE.txt`, `packages/plex-mono/fonts/complete/ttf/license.txt`, `packages/plex-mono/fonts/complete/woff2/license.txt`
- Track: `tags IBM/plex ^@ibm/plex-mono@[0-9]+\.[0-9]+\.[0-9]+$ @ibm/plex-mono@2.5.0`
- Files: `packages/plex-mono/fonts/complete/ttf/` holds the 16 TrueType desktop fonts (8 weights, each upright and italic; the fonts call themselves version 2.005), `packages/plex-mono/fonts/complete/woff2/` the same as WOFF2 web fonts. The package's OpenType (`otf`), WOFF and split web fonts, CSS and Sass are not kept.
- Notes: Upstream releases each family on its own, as the npm package `@ibm/plex-mono`; its built fonts are in the repository at the tag, and the GitHub release of the tag has them as `ibm-plex-mono.zip` (the same files, byte for byte).
- pyrandyos had: none. Added on emanspeaks's word (2026-12-22; #3), for RandyOS's site among others.

## SHA-256

```text
7e6b2818edbd8f6a01ae80641cc8f16a51080d08fb4e532be3a0b6f74adb07da  packages/plex-mono/LICENSE.txt
74e5eedcfa4596497d34e19023cabdabd3a8c852b903007a5654a59591a72ffb  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Bold.ttf
c8b00068fd2fd69bbcf62059148623f09d19e9ada8bf9e8caf1aedd01347046a  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-BoldItalic.ttf
4b6acddc27bf7b98c5d28764d0617fc76b7f34c403583145237356e738327c54  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-ExtraLight.ttf
cd88e7df6e06b14bce0ce8a4b4530cc6791e3d27e8b6955bf553158200559f02  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-ExtraLightItalic.ttf
a55368deb953f594ac18336a1029009ed820e2d9abbb57ad601f61e22bec072b  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Italic.ttf
feca3787130b6e71a0edb1cfc17c2ae7780443888554207a8981de43ef755d36  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Light.ttf
eaf46dcb971a93849643c9f1249bbaf9abf92d712227ff6ce68ef48dc3df69e6  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-LightItalic.ttf
98fbd727aae340b236955879dabed4d991aac9e8e90b3b2a67ce4a59221cc97c  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Medium.ttf
100852349a441076bb03aca3a3c7786eaf5d59a91dca3e4677ee8337805817fb  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-MediumItalic.ttf
7c6fbddca4b700be918f5f6183d9bd4464fa427fe435f0b480d77fe2bb8c5a43  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Regular.ttf
f04d7c488ddf7d1fa99f2574efc3406ea4cbe17bb1af3a1ab960f84d0c96a172  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-SemiBold.ttf
d2039ddfa9236d642fafae5aa46446c54eb7961b3771a1ca3e9bba960172b9bb  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-SemiBoldItalic.ttf
bb43e352f1d4aeedfd9e2e33449660a2b9473010d57a6013ceff976242ea5456  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Text.ttf
bdfc5b6ea2ffba1880313c73773630c85fa3a6e56d7f7a777da52702e7d65532  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-TextItalic.ttf
171c32cbb133646b6d5e16d0ffbbd39f1ade134932d8a21cefc61e1669fd072e  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-Thin.ttf
9bb7624f34ec3f7443ce1189b94f0c4321360c6beb846f4bc618daa194ce5ed3  packages/plex-mono/fonts/complete/ttf/IBMPlexMono-ThinItalic.ttf
91c25c350d3cac39da2736d74f7ba37ef648f5237a4e330a240615bc8d8c4360  packages/plex-mono/fonts/complete/ttf/license.txt
ea576f38d05cc44cca48c45314984beb8cc1d2b886f58e1dce99f15dc344eb1d  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Bold.woff2
03e97fe28d44cc2bdf18d77284046bc9019ee626bdab1f06e7ea64837680824b  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-BoldItalic.woff2
7fad24eb6de63594cb5553c2358fa6a065c8bcdcc747d3738bd6242f5512a44b  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-ExtraLight.woff2
c7d1b11829064f774b7d40fb332094faf5f6eff3f37a6ff2355299d65578cb23  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-ExtraLightItalic.woff2
2024bf2b08027dcd6d09091385756e327744bbe26b782c411381dffc40ffc622  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Italic.woff2
d02d3197935e15bcf305b67aacc034da872523e118dc12ffae3382a3a1fa0d0c  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Light.woff2
0562a7e637fb320083ec942f6cd1578d29036beca17c9c06e1bd9002f1cd0760  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-LightItalic.woff2
33faf307fa6031fb4062276d7320a6d632de890cbb347576fd80cfa01077bc25  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Medium.woff2
782325462f9a9708e02cb0415445cef7c9b5ee74f8910f33bfd1ab405a3402d2  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-MediumItalic.woff2
ba204497f16b6d334cee9d1e963a831b73e3a56e1d6300a8489d18df7214b350  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Regular.woff2
6a825b4824c01cbb401e829e5a066a1818411bcb3538b5a5792c5ca9b82343c3  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-SemiBold.woff2
67ad8975ad3cea95517f9dfe6d67fb3e4d87ca7bc4b51fa80e797e375c0cbe71  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-SemiBoldItalic.woff2
1c8bbf160e9ffae6981a8a472a5f1b187116a8dff21018dc24c02a48ef7f73f8  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Text.woff2
d978a5077e5b5fd2a5a4c317bcece7590ae3198d01f1450cefc8f44e8e0ba341  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-TextItalic.woff2
6a3a0e8868e909acd348b4ba0b730cd6a468d0bc63ceb306618eece774f3431c  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-Thin.woff2
df702e525421a89c2ec7e51d873caa7e743c89a1e6b483ec149159efd2c5b107  packages/plex-mono/fonts/complete/woff2/IBMPlexMono-ThinItalic.woff2
91c25c350d3cac39da2736d74f7ba37ef648f5237a4e330a240615bc8d8c4360  packages/plex-mono/fonts/complete/woff2/license.txt
```
