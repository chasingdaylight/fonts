# IBM Plex Sans

- Upstream: https://github.com/IBM/plex (IBM Corp.; https://www.ibm.com/plex/)
- Release: 2.0.0 (tag `@ibm/plex-sans@2.0.0`, commit 2e90fe366fdc27c12682db13e5aa20ded3d90908, 2026-11-18).
- Downloaded from: https://raw.githubusercontent.com/IBM/plex/@ibm/plex-sans@2.0.0/ followed by the path of each file (each checked against the git blob hash upstream gives it).
- Fetched: 2026-12-23
- License: SIL OFL 1.1, with the reserved font name "Plex" (`packages/plex-sans/LICENSE.txt`; the copies beside the fonts, `license.txt`, hold the same text with other line breaks)
- License files: `packages/plex-sans/LICENSE.txt`, `packages/plex-sans/fonts/complete/ttf/license.txt`, `packages/plex-sans/fonts/complete/woff2/license.txt`
- Track: `tags IBM/plex ^@ibm/plex-sans@[0-9]+\.[0-9]+\.[0-9]+$ @ibm/plex-sans@2.0.0`
- Files: `packages/plex-sans/fonts/complete/ttf/` holds the 16 TrueType desktop fonts (8 weights, each upright and italic; the fonts call themselves version 3.006), `packages/plex-sans/fonts/complete/woff2/` the same as WOFF2 web fonts. The package's OpenType (`otf`), WOFF, EOT and split web fonts, CSS and Sass are not kept.
- Notes: Upstream releases each family on its own, as the npm package `@ibm/plex-sans`; its built fonts are in the repository at the tag. The GitHub release for 2.0.0 is tagged `@ibm/plex-sans@1.3.6` (the same commit as `@ibm/plex-sans@2.0.0`); its `ibm-plex-sans.zip` holds these files byte for byte.
- pyrandyos had: none. Added on emanspeaks's word (2026-12-22; #3), for RandyOS's site among others.

## SHA-256

```text
7e6b2818edbd8f6a01ae80641cc8f16a51080d08fb4e532be3a0b6f74adb07da  packages/plex-sans/LICENSE.txt
22f59d358e8b9b9fb38ac6ee26a7ea7263ffa1c89a9056c101acff5add91f5d6  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Bold.ttf
701f8c2227fac11c2b010196b205307c30d7bd582b91a806461e7e963656cbe0  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-BoldItalic.ttf
1343fbaf9a86b3230c14ef3ab0a067bda6156d6911666ec53f52cd33e37f793b  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-ExtraLight.ttf
fa726022d9fcfa58a6720ec6350bd84519020346d685d94d8954133ca070b51c  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-ExtraLightItalic.ttf
fbcfd6c96fb6188d3d65498e6f8e9719c2a3c0c2932e09255b01bd6d7c78ca12  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Italic.ttf
5cb0d4c69615c6f790e45bfcbc7b964e4d320b1c40ad5fd004878847a8dbf4bf  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Light.ttf
c45b34d8ba3f976da9ad05e033701ed0118f026ef9afbfab19bd82320867df6a  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-LightItalic.ttf
a494d5a69fa094f7071a9ffbc98e86c85337d1a29f3fc1ff7c2e1c46161ddf27  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Medium.ttf
034c50065b04c80c8e38fcd33748bd4663eb04fde806cb8b59a02bdf2ca34ed8  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-MediumItalic.ttf
b47ebd72b5ce53b60f909033ff84d6fc12358cc147e2981f8c321ad3f36246b6  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Regular.ttf
c51119b25f4a296da2b66edf3201b9aa1735091ed7efc1fca0313346f3851a4d  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-SemiBold.ttf
db63c46fb25a428eabc11c3b0dcb7fc208898128fb8fb32a6bc888e2f22a8b5f  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-SemiBoldItalic.ttf
28111516f938778fb7153ceed0903b7c0b3ab651af42d46ffec38caaed1e1606  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Text.ttf
bf6b123faef6ee719db230c03f2d66031fbfdaa4ca6053d265d7bf302b321a45  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-TextItalic.ttf
01fa85d991296154dc6fd1cd7cc9ac9a115a10fc2aac6aaa619541b72fe780e4  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-Thin.ttf
13c4a4c3505ffd94e26639522b70bdf211d17a702230c66e8815cb8528c89d76  packages/plex-sans/fonts/complete/ttf/IBMPlexSans-ThinItalic.ttf
91c25c350d3cac39da2736d74f7ba37ef648f5237a4e330a240615bc8d8c4360  packages/plex-sans/fonts/complete/ttf/license.txt
0ee7512b5d3b040fe7c0b874df0965b357777d3929f627dfea202ff63834d05d  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Bold.woff2
f11be43336b2d6839531d0aba53e384a6a0fc9f447b5cd8d77a9d4c5bb89e88f  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-BoldItalic.woff2
a5734c1fb4d5a35fcf7d861a99c23acddadab649563d8510877f7fb6156bce8b  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-ExtraLight.woff2
c0f86c9795eb6e11e22dd443e086aae32950c43cca610525f85835fcac116c63  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-ExtraLightItalic.woff2
5eeffbe5e6de923ce1ae2d1fa4d3986cfeb2433770b3cb44ad31fdbaf6443c62  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Italic.woff2
8229894b1dccb86baaa832e3c0bb106c49d68265a9d6ee0fdfc7ba7d41c9631b  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Light.woff2
d90d37e121a19bf04eaf2a78a437abe8db64fbb7bbcbb17e5200aa96865d50da  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-LightItalic.woff2
0497fab52b9c10f9efbec00be509b16d449a1e277098f03af929ef1e7cbddb54  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Medium.woff2
4092a67809b112e68a616f33b6f3cbc0943d5a09b8e1328fb08e7552187a3ee1  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-MediumItalic.woff2
78efbe80177406a1b80d5925e706e3366290bf0d5309d7b0bd2d7f0d607f3c4c  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Regular.woff2
0fe2655c3c88b0b4c578b0046333fde7fb60d18419b9d07b4a1e115ac893e7f6  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-SemiBold.woff2
9967b1df279cf40d1b3adbeb92c0c82b056930f5eebeb50e9cf8b10d93268385  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-SemiBoldItalic.woff2
420d69bd11db72304bcdbc2f58cc4e037270b08713bef0e794b804ebf7611512  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Text.woff2
9eacf66455c92fc83b714a694f2cd3f8553c4ef577b508af353180408a24580e  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-TextItalic.woff2
9e1d336b892f6741ee6e50b8031d742f2debebcd56373749f84f24108aa40c9e  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-Thin.woff2
6fd4ad8551ce0fc46b5df8923f4e34db9535416ccfeaafd3f5b9ccc4a7c500af  packages/plex-sans/fonts/complete/woff2/IBMPlexSans-ThinItalic.woff2
91c25c350d3cac39da2736d74f7ba37ef648f5237a4e330a240615bc8d8c4360  packages/plex-sans/fonts/complete/woff2/license.txt
```
