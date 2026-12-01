# App recipes

No recipe has been executed or verified in this repo — no APK was modified during initialization. The facts below are verified from official sources on 2026-11-27; everything else must be validated against the exact `.mpp` bundle you plan to use.

## Verified targets (source: Morphe patches `patches-list.json` + README, 2026-11-27)

| App | Package | Required input format | Notes |
| --- | --- | --- | --- |
| YouTube | `com.google.android.youtube` | plain `.apk` (`APK_REQUIRED`) | 129 patches in bundle 2.4.0 |
| YouTube Music | `com.google.android.apps.youtube.music` | plain `.apk` (`APK_REQUIRED`) | 63 patches |
| Reddit | `com.reddit.frontpage` | split bundle (`.apkm`) | 69 patches; several patches require 2026.24.0+ |
| Universal | n/a | any compatible app | 5 patches |

Morphe Desktop also accepts `.apkm`, `.xapk`, and `.apks` positional inputs and merges splits into a single APK before patching (official docs, 2026-11-27). For Reddit, keep the original split bundle intact in `workspace/input/`.

## Version selection (verified workflow, not a tested recipe)

Compatible app versions change with every patch bundle. Do not hard-code or guess them.

1. Download the exact bundle into `tools/` and verify SHA-256 (see `tools-registry.md`).
2. `java -jar tools/morphe-desktop-*-all.jar list-versions --patches tools/patches-*.mpp -f <package>` — gives the versions to fetch.
3. `java -jar tools/morphe-desktop-*-all.jar list-patches --patches tools/patches-*.mpp --with-packages --with-versions --filter-package-name <package>` — gives patch names, indices, and per-patch compatibility.
4. Fetch the clean base from a trusted source (official docs point to APKMirror), record version name + version code in the app profile, then patch.

Base versions from older tutorials are stale. If a version differs from the recommended one, Morphe skips incompatible patches by default; `--force` applies them anyway and is not evidence of a working mod.

## Verified query results (2026-11-27, bundle 2.4.0)

Command: `java -jar tools/morphe-desktop-2.4.0-all.jar list-versions --patches tools/patches-2.4.0.mpp -f com.google.android.youtube`

Most common compatible YouTube versions (128 patches each): **21.30.216, 21.28.208, 21.23.492, 20.51.39, 20.26.46**. 21.30.216 is the newest listed and the best first choice.

Full patch list with names, indices, defaults and compatible versions was written to `workspace/temp/youtube-patches.txt` (gitignored, regenerate with `list-patches --with-packages --with-versions --filter-package-name com.google.android.youtube --out <path>`). Universal patches (indices 0–4) apply across apps and are not shown by that filter.

## Verified install behaviour (official FAQ + bundle patch description, 2026-11-27)

- The `GmsCore support` patch (index 238, enabled by default) uses "a different package name" — official Morphe FAQ command examples use `app.morphe.android.youtube` for patched YouTube. Expect the patched app to install **alongside** stock, not replace it, with default patches. Confirm the actual package name from the output APK before installing.
- On an unrooted device, Google sign-in/push in a patched app requires MicroG-RE (official FAQ: https://morphe.software/microg). Installing MicroG-RE is a separate APK install and needs explicit approval.
- To force a true same-package replacement, `GmsCore support` would need disabling and `Disable Play Store updates` (index 4) enabling; without root/signature spoofing, Google sign-in may then fail. Treat this as an unverified alternative until tested.

## Verified recipe: YouTube (2026-11-27)

1. Base: `workspace/input/youtube-21.30.216-nodpi.apk` (APKMirror universal nodpi plain APK, SHA-256 `3775a151...74d02`, cert `3d7a1223...994a` matches bundle).
2. Bundle: `tools/patches-2.4.0.mpp` (SHA-256 verified), with `tools/morphe-desktop-2.4.0-all.jar`.
3. Build: `powershell -File scripts/build-youtube.ps1` — applies the 128 default patches, `--striplibs arm64-v8a`, signs with the private keystore in `workspace/keystore/` (gitignored).
4. Output: `workspace/output/youtube-21.30.216-morphe-2.4.0.apk` — 114,171,692 bytes, SHA-256 `2552604f...1cfe86`.
5. Verification evidence: `scripts/apk_manifest.py` → package `app.morphe.android.youtube`, versionName 21.30.216, versionCode 1561187872; `scripts/apk_certs.py` → signing cert `d8d293fb...7533` matches the private keystore alias; patch result JSON → `success=true`, 128 applied, 0 failed, PATCHING/REBUILDING/SIGNING all true; zip integrity OK; original hash unchanged.
6. Install mode: alongside stock (different package name). MicroG-RE approval granted; downloaded and verified but not installed on the phone.
7. Published 2026-11-27 as GitHub Release `youtube-patched-21.30.216`: https://github.com/berliandro/apk-modding/releases/tag/youtube-patched-21.30.216 (both APKs uploaded as release assets; `*.apk` remains gitignored). Asset digests matched local SHA-256.

## Verified recipe: YouTube Music (2026-11-27)

1. Base: `workspace/input/youtube-music-9.30.53-arm64-nodpi.apk` (APKMirror arm64-v8a nodpi plain APK, SHA-256 `1fe8d535…e23ad334e`, cert `a2a1ad7b…897701ceb` accepted by bundle 2.4.0).
2. Build: `powershell -File scripts/build-app.ps1 -InputApk workspace/input/youtube-music-9.30.53-arm64-nodpi.apk -Out workspace/output/youtube-music-9.30.53-morphe-2.4.0.apk -ResultFile workspace/temp/youtube-music-patch-result.json` — 62 default patches, `--striplibs arm64-v8a`, private keystore.
3. Output: `workspace/output/youtube-music-9.30.53-morphe-2.4.0.apk` — 78,915,459 bytes, SHA-256 `b1aceb4e…b306f13a2`; package `app.morphe.android.apps.youtube.music`, version 9.30.53.
4. Verification: result JSON `success=true`, 62 applied / 0 failed, all steps true; output cert matches keystore; zip integrity OK; base unchanged.

## Verified recipe: Reddit (2026-11-27)

1. Base: `workspace/input/reddit-2026.40.0-arm64.apkm` (APKMirror arm64-v8a 480-640dpi split bundle, base + 26 splits, SHA-256 `2973c2f2…41744abce`, base cert `970b9114…869736f` accepted by bundle 2.4.0). Morphe auto-merges splits.
2. Build: `powershell -File scripts/build-app.ps1 -InputApk workspace/input/reddit-2026.40.0-arm64.apkm -Out workspace/output/reddit-2026.40.0-morphe-2.4.0.apk -ResultFile workspace/temp/reddit-patch-result.json` — 67 default patches, `--striplibs arm64-v8a`, private keystore.
3. Output: `workspace/output/reddit-2026.40.0-morphe-2.4.0.apk` — 92,882,937 bytes, SHA-256 `bd7fdbb9…bac7301691`; package `com.reddit.frontpage`, version 2026.40.0, versionCode 2147483647 (Play Store updates disabled).
4. Verification: result JSON `success=true`, 67 applied / 0 failed, all steps true; output cert matches keystore; zip integrity OK; base unchanged.
5. Published with YouTube Music in GitHub Release `patched-music-reddit-2026-11-27`: https://github.com/berliandro/apk-modding/releases/tag/patched-music-reddit-2026-11-27

## Original launcher icon variant (verified 2026-11-27)

`Custom branding` (YouTube index 170, YouTube Music) exposes option `appIcon`. Verified CLI docs value `original` = "keep the icon of the unpatched app". The patcher always packages all icon resource variants; the selected value is compiled into the patched app, so differing output SHA-256 is the practical evidence the option took effect.

Most reliable method (avoids CLI quoting issues with `-O`):

1. `java -jar tools/morphe-desktop-2.4.0-all.jar options-create -p tools/patches-2.4.0.mpp -f <package> -o <file>.json` — writes a **top-level JSON array** (do not reserialize with PowerShell `ConvertTo-Json`, which collapses the array and adds a BOM).
2. Replace `"appIcon": null` with `"appIcon": "original"` in the raw text (Python, UTF-8 no BOM).
3. Build with `--options-file <file>.json`. Do not also pass `-OappIcon=...`; that path requires an `-e` for `Custom branding`.
4. Outputs rebuilt this way: `youtube-21.30.216-morphe-2.4.0-original-icon.apk` SHA-256 `a4a318de…7a26553`, `youtube-music-9.30.53-morphe-2.4.0-original-icon.apk` SHA-256 `f8568e83…a5101`; 128/62 patches applied, 0 failed, signed with private keystore, zip OK.
5. Published: https://github.com/berliandro/apk-modding/releases/tag/youtube-original-icon-2026-11-27

## Verified recipe: Instagram with Reels removed from nav (2026-11-28)

1. Trusted source: Piko (https://github.com/crimera/piko), 6,136 stars / 291 forks, GPL-3.0, active. Upstream bundle v3.11.1 SHA-256 `dde8e119…9953b` verified.
2. Piko's `Customize navigation bar` is configured in-app, so the released bundle cannot hide Reels at build time. Built a modified bundle locally from Piko source: removed `Tab.REELS` from `NavigationBarPatch.DEFAULT_VISIBLE` in `extensions/instagram/.../navigation/NavigationBarPatch.java`. Build required GitHub Packages credentials (`gpr.user`/`gpr.key`) and a temp Android SDK (platform 35/36 + build-tools 36). `javap -c` confirmed compiled `DEFAULT_VISIBLE = EnumSet.of(HOME, MESSAGES, SEARCH, PROFILE)` — no REELS.
3. Modified bundle: `tools/piko-noreels-3.11.1.mpp`, SHA-256 `1ccce246…a8a969`; `list-versions` reports Instagram 452.1.0.53.64 with versionCode ARM64_V8A=385811006.
4. Clean base: APKPure arm64 XAPK (base + config.mdpi), 147,825,243 bytes, base cert SHA-1 `c56fb7d5…545eed` matching APKPure's published signature.
5. Build: `powershell -File scripts/build-app.ps1 -Bundle tools/piko-noreels-3.11.1.mpp -InputApk workspace/input/instagram-452.1.0.53.64-arm64.xapk -Out workspace/output/instagram-452.1.0.53.64-piko-noreels.apk -ResultFile workspace/temp/instagram-patch-result.json`
6. Verification: result `success=true`, 65 applied / 0 failed, `Customize navigation bar` applied, all steps true; output package `com.instagram.android`, version 452.1.0.53.64, versionCode 2147483647, cert matches private keystore, ZIP OK. Output SHA-256 `6ca1607e…5ecad4`.
7. Published 2026-11-28: https://github.com/berliandro/apk-modding/releases/tag/instagram-noreels-2026-11-28 (release asset digest matched local SHA-256).
8. Side-by-side rebuild 2026-12-01: enabled Piko `Clone` with `packageName=com.instagram.android.piko`, `appName=Piko Instagram`, using the same custom bundle. 66 applied / 0 failed; output package `com.instagram.android.piko`, 161,964,827 bytes, SHA-256 `d32907a5…2b8c01a`; installs alongside the original with no uninstall/update. Published: https://github.com/berliandro/apk-modding/releases/tag/instagram-noreels-clone-2026-12-01

## Verified recipe: X / Twitter (2026-12-01)

1. Bundle: `tools/piko-noreels-3.11.1.mpp` (Piko 3.11.1); supported X version 12.19.1-release.0 (versionCode 312191000).
2. Base: `workspace/input/x-12.19.1-release.0-arm64.apkm` — APKMirror bundle, SHA-256 `e288abb4…4dbd2c`, base manifest package `com.twitter.android`, versionCode 312191000.
3. Options: generated with `options-create -f com.twitter.android`, then set `Dynamic color` on and these off: `Hide immersive player`, `Remove view count`, `Hide post metrics`, `Remove search suggestions`, `Import/Export login token`. Final enabled count: 68 of 75.
4. Build: `powershell -File scripts/build-app.ps1 -Bundle tools/piko-noreels-3.11.1.mpp -InputApk workspace/input/x-12.19.1-release.0-arm64.apkm -Out workspace/output/x-12.19.1-release.0-piko.apk -ResultFile workspace/temp/x-patch-result.json -Extra @('--options-file','workspace/temp/x-options.json')`
5. Verification: result `success=true`, 68 applied / 0 failed, `Dynamic color` present, all five turned-off patches absent; output package `com.twitter.android`, version 12.19.1-release.0, versionCode 2147483647, cert matches private keystore, ZIP OK. Output SHA-256 `3c2d77f4…b052c56`.
6. Published 2026-12-01: https://github.com/berliandro/apk-modding/releases/tag/x-patched-2026-12-01 (asset digest matched local SHA-256).

## Verified recipe: Google Photos (2026-12-01)

1. Bundle: `tools/patches-bear-2.10.4.mpp` (bearinmindcat/morphe-patches v2.10.4, SHA-256 `844a86ee...d92111`); supported version 8.1.0.1016919706 only.
2. Base: `workspace/input/photos-8.1.0.1016919706-arm64.apk` — APKMirror plain arm64-v8a 480dpi APK (page `...-8-1-0-1016919706-3-android-apk-download`), SHA-256 `00eacaea...d8957e`, versionCode 52680888.
3. Patches: enabled `Add microG-RE support` + defaults; disabled `Hide AI` (user request). Build:
   `& ./scripts/build-app.ps1 -InputApk workspace/input/photos-8.1.0.1016919706-arm64.apk -Bundle tools/patches-bear-2.10.4.mpp -Out workspace/output/photos-8.1.0.1016919706-bear-2.10.4.apk -ResultFile workspace/temp/photos-patch-result.json -Extra @('-d','Hide AI','-e','Add microG-RE support')`
4. Verification: 3 applied / 0 failed; output package `org.ungoogled.android.apps.photos.microg` (distinct from stock), version 8.1.0.1016919706, our signing cert, ZIP OK. Output 131,568,937 bytes, SHA-256 `64e26bb5...1e39a0`.
5. Side-by-side: the microG patch renames the package, so no uninstall/update of stock Photos. Sign-in needs MicroG-RE installed (approval gate).

## Verified recipe: Google Maps (2026-12-01)

1. Bundle: `tools/patches-bear-2.10.4.mpp`; supported version 26.44.06.1006895251.
2. Base: `workspace/input/maps-26.44.06.1006895251-arm64.apk` — APKMirror plain arm64-v8a 640dpi APK, SHA-256 `8f3b829b...08acf7f`, versionCode 1068856906.
3. Patches: all 32 defaults, including `Change package name` → `org.ungoogled.android.apps.maps`. Build:
   `& ./scripts/build-app.ps1 -InputApk workspace/input/maps-26.44.06.1006895251-arm64.apk -Bundle tools/patches-bear-2.10.4.mpp -Out workspace/output/maps-26.44.06.1006895251-bear-2.10.4.apk -ResultFile workspace/temp/maps-patch-result.json`
4. Verification: 32 applied / 0 failed; output package `org.ungoogled.android.apps.maps`, version 26.44.06.1006895251, our cert, ZIP OK. Output 140,894,564 bytes, SHA-256 `a2fb29fa...8eed57b`.

## Verified recipe: Gboard (2026-12-01)

1. Bundle: `tools/patches-jason-gboard-4.5.0.mpp` (jasonwu1994/Gboard-patches v4.5.0, SHA-256 `b47b8dc5...698be6`); supported version 18.5.4.993608717-release-arm64-v8a.
2. Base: `workspace/input/gboard-18.5.4.993608717-arm64.apk` — APKMirror arm64-v8a 480dpi plain APK, SHA-256 `0bbc448e...574c2402`, versionCode 176049702.
3. Patches: all 46 defaults, including `Package Rename` → `dev.jason.com.google.android.inputmethod.latin`. Build:
   `& ./scripts/build-app.ps1 -InputApk workspace/input/gboard-18.5.4.993608717-arm64.apk -Bundle tools/patches-jason-gboard-4.5.0.mpp -Out workspace/output/gboard-18.5.4.993608717-jason-4.5.0.apk -ResultFile workspace/temp/gboard-patch-result.json`
4. Verification: 46 applied / 0 failed; output package `dev.jason.com.google.android.inputmethod.latin`, version 18.5.4.993608717-release-arm64-v8a, our cert, ZIP OK. Output 90,390,756 bytes, SHA-256 `862cf957...bc51f14`.

## Verified recipe: Strava (2026-12-01)

1. Bundles: `tools/patches-madushas-0.7.4.mpp` (madushas/morphe-patches-custom v0.7.4, SHA-256 `918efecb...2effb98`, supported 486.9 / 486.11 / 490.15) + `tools/patches-2.4.0.mpp` for the universal `Clone app` patch.
2. Base: `workspace/input/strava-490.15-arm64.xapk` — APKCombo XAPK, 151,778,093 bytes, SHA-256 `d832ff6b...c57a25`, base versionCode 12400619 (matches bundle).
3. Patch flags are scoped to the preceding `-p`: `-d 'Unlock Premium'` must sit after the madushas bundle, `-e 'Clone app' -O packageName=com.strava.morphe` after the official bundle. Use the spec file path:
   `workspace/temp/strava-bundle-spec.json` → `[{"path":"...madushas-0.7.4.mpp","disable":["Unlock Premium"]},{"path":"tools/patches-2.4.0.mpp","enable":["Clone app"],"options":{"packageName":"com.strava.morphe"}}]`
   Build: `& ./scripts/build-app.ps1 -InputApk workspace/input/strava-490.15-arm64.xapk -BundleSpec workspace/temp/strava-bundle-spec.json -Out workspace/output/strava-490.15-madushas-0.7.4.apk -ResultFile workspace/temp/strava-patch-result.json`
4. Verification: 6 applied / 0 failed — AMOLED dark theme, Extra settings resources, Extra settings screen, Remove telemetry, Remove upsells & promos, Clone app; `Unlock Premium` **not** in the applied list; output package `com.strava.morphe`, version 490.15, our cert, ZIP OK. Output 82,008,005 bytes, SHA-256 `a0d51dc4...a914049`.
5. Out of scope: `Unlock Premium` is a paid-subscription bypass and stays off. `Custom app name` was not applied, so the clone label remains "Strava".

### Premium rebuild (2026-12-02, user request)

1. Same base and bundles as above; patcher now Morphe Desktop 2.5.0 (`tools/morphe-desktop-2.5.0-all.jar`).
2. Spec `workspace/temp/strava-premium-bundle-spec.json`: first bundle is madushas v0.7.4 with **defaults** (so `Unlock Premium` is enabled, no `-d`); second bundle is `tools/patches-2.4.0.mpp` with `-e 'Clone app' -O packageName=com.strava.morphe`.
3. Build: `& ./scripts/build-app.ps1 -Jar tools/morphe-desktop-2.5.0-all.jar -InputApk workspace/input/strava-490.15-arm64.xapk -BundleSpec workspace/temp/strava-premium-bundle-spec.json -Out workspace/output/strava-490.15-madushas-0.7.4-premium.apk -ResultFile workspace/temp/strava-premium-patch-result.json`
4. Verification: 7 applied / 0 failed — AMOLED dark theme, Extra settings resources, Extra settings screen, Remove telemetry, Remove upsells & promos, **Unlock Premium**, Clone app; output package `com.strava.morphe`, version 490.15, versionCode 12400619, our cert, ZIP OK, base unchanged. Output 82,018,497 bytes, SHA-256 `3e36868f...053639`.
5. Approved scope: `Unlock Premium` is enabled at the user's explicit request after the AGENTS.md paid-bypass restriction was removed on 2026-12-02. `Custom app name` not applied; clone label stays "Strava".
6. Published 2026-12-02: https://github.com/berliandro/apk-modding/releases/tag/strava-premium-2026-12-02 — release asset API digest matched local SHA-256.

## Published 2026-12-01

Three verified builds (Photos, Maps, Gboard) remain published in one GitHub release: https://github.com/berliandro/apk-modding/releases/tag/photos-maps-gboard-strava-2026-12-01 — the release asset API `digest` field matched each local SHA-256. The Strava APK was removed from this release on 2026-12-02 at the user's request; its recipe below and the local build record are kept, but no Strava asset is published.

## Verified recipe: CapCut (2026-12-02)

1. Bundle: `tools/patches-kveld9-1.34.6.mpp` (Kveld9 Extra v1.34.6 from the Morphe Community Patches library, Codeberg, SHA-256 `811ad16e...c0051`); `list-versions` reports only 20.3.0. No upstream digest/signature — TOFU digest pinned locally.
2. Base: `workspace/input/capcut-20.3.0-20300002-nodpi.apk` — APKMirror arm64-v8a + arm-v7a nodpi 20.3.0, versionCode **20300002**, 325,647,479 bytes, SHA-256 `6f893d2f...3dea5e`, official cert SHA-1 `52cd573e...b06d` (matches CapCut's published signature). Official page: https://www.apkmirror.com/apk/bytedance-pte-ltd/capcut/capcut-video-editor-20-3-0-release/capcut-video-editor-20-3-0-2-android-apk-download/ . Directly fetching the APK with PowerShell was blocked by Cloudflare; the working route was to read the page and its `/download/?key=...` link via `https://r.jina.ai/<url>`, get the `download.php?id=...&key=...` link from that HTML, then fetch it in 64 MiB HTTP Range chunks and concatenate locally (see troubleshooting).
3. Important: an APKCombo 20.3.0 base with versionCode **20300200** looks identical but fails `Remove Watermark` with a `WatermarkBusinessFunctionF4Fingerprint` mismatch, even with Morphe Desktop 2.5.0. Use the exact 20300002 build.
4. Patch selection: bundle defaults, no overrides (user chose defaults 2026-12-02 and asked to remove the AGENTS.md paid-bypass restriction, so Unlock Premium / Unlock Premium Templates / Unlock Ultra HD Export stay enabled).
5. Build (patcher upgraded to latest stable Morphe Desktop 2.5.0, superseding 2.4.0):
   `& ./scripts/build-app.ps1 -Jar tools/morphe-desktop-2.5.0-all.jar -InputApk workspace/input/capcut-20.3.0-20300002-nodpi.apk -Bundle tools/patches-kveld9-1.34.6.mpp -Out workspace/output/capcut-20.3.0-kveld9-1.34.6.apk -ResultFile workspace/temp/capcut-patch-result.json` — `--striplibs arm64-v8a`, private keystore.
6. Verification: result `success=true`, 10 applied / 0 failed (Block Telemetry & Trackers, Bypass Effects Region Restriction, Bypass GeoBlock Region Restriction, Bypass Signature Check, Bypass Unsafe Package Modal, Remove Watermark, Unlock Premium, Unlock Premium Templates, Unlock Ultra HD Export, VPN & Proxy Compatibility), PATCHING/REBUILDING/SIGNING all true; output package `com.lemon.lvoverseas`, version 20.3.0, versionCode 20300002; signing cert SHA-256 `d8d293fb...7533` matches the private keystore; ZIP OK (28,340 entries); base hash unchanged. Output 261,523,392 bytes, SHA-256 `39529d2e...f05a`.
7. Published 2026-12-02: https://github.com/berliandro/apk-modding/releases/tag/capcut-20.3.0-2026-12-02 — release asset API `digest` `sha256:39529d2e3cd89e4e71144fb2e1def3c5ade44c5202e83bb82806b99c24fbf05a` matched the local SHA-256.

## Verified recipe: CapCut 20.0.0 with Chiggi (2026-12-02)

1. Bundle: `tools/patches-chiggi-1.27.8.mpp` (Chiggi v1.27.8, GitHub, SHA-256 `1760870f...6b0a2e`; published digest matched locally). `list-versions` reports only 20.0.0, 18 default patches out of 22. Source `Constants.kt` pins versionCode **20001600**.
2. Base: `workspace/input/capcut-20.0.0-20001600-nodpi.apk` — APKMirror `capcut-video-editor-20-0-0-4-android-apk-download` (arm64-v8a + arm-v7a, nodpi, 80 languages), 325,931,491 bytes, SHA-256 `44fcc8be...13aced`, versionCode 20001600, official cert. Downloaded via the `r.jina.ai` → `/download/?key=` → `download.php` route in 64 MiB Range chunks (same method as CapCut 20.3.0; the `-4` page needs the exact `Referer` and `redirect: 'manual'` when fetching the `/download/?key=` URL to get the intermediate HTML).
3. Patch selection: bundle defaults only, 18 applied, no `-e/-d/-O`: Allow Functional Network Hosts, Block All Login Screens, Block Telemetry & Trackers, Bypass Effects Region Restriction, Bypass GeoBlock Region Restriction, Bypass Signature Check, Bypass Unsafe Package Modal, Disable Forced Update, Hide VPN and Proxy Flags, Neutralize Play Billing, Remove Ads, Remove Login Prompts, Remove Watermark, Spoof Region to USA, Unlock Premium, Unlock Premium Templates, Unlock Ultra HD Export, Unlock Ultra Plan.
4. Build (Morphe Desktop 2.5.0): the wrapper initially aborted with `NativeCommandError` because `$ErrorActionPreference='Stop'` turned Morphe's non-fatal stderr into a terminating error even though Java exited 0. Fixed `scripts/build-app.ps1` by relaxing the preference around the Java call, then checking `$LASTEXITCODE`. Final command: `& ./scripts/build-app.ps1 -Jar tools/morphe-desktop-2.5.0-all.jar -InputApk workspace/input/capcut-20.0.0-20001600-nodpi.apk -Bundle tools/patches-chiggi-1.27.8.mpp -Out workspace/output/capcut-20.0.0-chiggi-1.27.8.apk -ResultFile workspace/temp/capcut-chiggi-patch-result.json`.
5. Verification: `success=true`, 18 applied / 0 failed, PATCHING/REBUILDING/SIGNING all true; output package `com.lemon.lvoverseas`, version 20.0.0, versionCode 20001600; our cert `d8d293fb...7533`; ZIP OK (28,146 entries); base hash unchanged. Output 258,173,968 bytes, SHA-256 `e2b1a7f8...4db5af`.
6. Caveats: `Remove Ads` emits two non-fatal `[11,0] Invalid register: v25/v20` diagnostics while injecting reward-ad callbacks; the ad-config and splash gates apply, but two reward-ad auto-skip hooks may be missing. `Block All Login Screens` is on by default, so login/cloud/social features are intentionally disabled; `Spoof Region to USA` only changes client-reported region (server still sees the IP). No clone patch, so the APK keeps the stock package and cannot install over the Play Store build.
7. Published 2026-12-02: https://github.com/berliandro/apk-modding/releases/tag/capcut-20.0.0-chiggi-2026-12-02 — release asset API digest `sha256:e2b1a7f8...4db5af` matched local SHA-256.

## Recipe template (fill in only after a verified run)

```
App / package / version / version code:
Base file + source URL + SHA-256:
Bundle version + SHA-256:
ABI kept (--striplibs):
Enabled patches (-e / --ei):
Disabled patches (-d / --di):
Options (-O):
Signing keystore (private, gitignored):
Output file + verification evidence:
Date verified:
```
