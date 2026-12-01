# App: Instagram

- Package: `com.instagram.android`
- Base version: 452.1.0.53.64, versionCode 385811006 (arm64-v8a, Android 9+)
- Base file: `workspace/input/instagram-452.1.0.53.64-arm64.xapk` (XAPK: base + config.mdpi split)
- Source: https://m.apkpure.com/instagram-app/com.instagram.android/download/452.1.0.53.64
- Base certificate SHA-256: `5f3e50f435583c9ae626302a71f7340044087a7e2c60adacfc254205a993e305`, SHA-1 `c56fb7d591ba6704df047fd98f535372fea00211` (matches APKPure's published signature)
- Patch bundle: `tools/piko-noreels-3.11.1.mpp` (Piko 3.11.1, Reels excluded from default bottom nav)
- Output: `workspace/output/instagram-452.1.0.53.64-piko-noreels.apk` — 161,420,052 bytes, SHA-256 `6ca1607e1248d1f90da8aa5c769f0ac68cb5a7526e718b548e5b611d715ecad4`
- 65 patches applied / 0 failed; `Customize navigation bar` applied; package unchanged; versionCode set to 2147483647 (Play Store updates disabled); signed with private keystore; ZIP OK
- Verified 2026-11-28

## Side-by-side clone (2026-12-01)

- Patch option: Piko `Clone` enabled with `packageName=com.instagram.android.piko`, `appName=Piko Instagram`
- Output: `workspace/output/instagram-452.1.0.53.64-piko-noreels-clone.apk` — 161,964,827 bytes, SHA-256 `d32907a5e69131509b581e7ae091b3a7ce2bd27c5ede4710ed12a472d2b8c01a`
- 66 patches applied / 0 failed; package `com.instagram.android.piko`, version 452.1.0.53.64; signed with private keystore; ZIP OK
- Installs alongside the original Instagram; original package `com.instagram.android` remains untouched
- Release: https://github.com/berliandro/apk-modding/releases/tag/instagram-noreels-clone-2026-12-01
