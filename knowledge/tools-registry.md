# Tools registry

Verified 2026-11-27 from official GitHub repos, release APIs, and official docs. "Installed" means the file is present in `tools/` on this host — currently none are downloaded. Re-verify before every fetch; versions move fast.

## Morphe Desktop (CLI + GUI patcher)

- Official: https://github.com/MorpheApp/morphe-desktop
- Docs: https://github.com/MorpheApp/morphe-desktop/blob/main/docs/documentation.md
- Latest stable: **v2.5.0**, published 2026-11-30 (source: `https://api.github.com/repos/MorpheApp/morphe-desktop/releases/latest`, re-checked 2026-12-02). 2.4.0 is superseded.
- Asset: `morphe-desktop-2.5.0-all.jar` — 46,005,405 bytes
- URL: https://github.com/MorpheApp/morphe-desktop/releases/download/v2.5.0/morphe-desktop-2.5.0-all.jar
- SHA-256: `d64bb96a1a1e831225783787e1fedf5df6e3a61a9022c86d1a542432c97046be` (GitHub release API digest; local hash matched 2026-12-02)
- Installed / latest verified: **2.5.0 / 2.5.0** — downloaded to `tools/` on 2026-12-02; 2.4.0 remains installed for older builds. `java -jar ... --version` reports `Morphe Desktop v2.5.0`.
- Dependencies: JRE 21+; ADB optional for `-i`; GUI only downloads Skiko + JNA into `morphe-data/libs/` on first launch (CLI downloads nothing).
- License: GPL-3.0 with Section 7 conditions — preserve notices; do not use "Morphe" branding for derivative works.

Base command:

```
java -jar morphe-desktop-2.5.0-all.jar patch -p patches-*.mpp <app.apk>
```

Verified flags (from official CLI docs, 2026-11-27):

| Area | Flags |
| --- | --- |
| Input/source | positional APK (also `.apkm`/`.xapk`/`.apks`, auto-merged), `-p`/`--patches` (repeatable, file/dir/repo URL), `--prerelease` |
| Output | `-o`/`--out` (default `<app>/<app>-<version>-patches-<bundle>.apk`), `-r`/`--result-file` |
| Selection | `-e`/`--enable`, `--ei`, `-d`/`--disable`, `--di`, `--exclusive`, `-O key=value`, `--options-file`, `--options-update` |
| Compatibility | `-f`/`--force` (skip version check; incompatible patches are skipped by default), `--continue-on-error`, `--striplibs arm64-v8a,x86`, `--bytecode-mode STRIP_SAFE|STRIP_FAST`, `--verify-with-sdk`, `--validate` |
| Signing | `--keystore`, `--keystore-password`, `--keystore-entry-alias`, `--keystore-entry-password`, `--signer`, `--unsigned` |
| Install/device | `-i`/`--install [serial]`, `--mount` (root, requires original installed) |
| Scratch | `-t`/`--temporary-files-path`, `--disable-purge`, `--save-original COPY|MOVE|OFF` |

Other subcommands: `list-patches` (`--with-packages`, `--with-versions`, `--with-options`, `--filter-package-name`, `--include-experimental`, `--out`), `list-versions` (`--filter-package-names`, `--include-experimental`), `options-create`, `utility install|uninstall|clear-cache`. Use `--help` to confirm before relying on a flag.

Data root: `morphe-data/` next to the JAR, fallback `~/morphe/`, override with `MORPHE_DATA_DIR`. `--keystore` defaults to `morphe.keystore` in that root; public default alias/key password is `Morphe`, store password empty — generate and gitignore your own keystore.

## Morphe Patches (patch bundle)

- Official: https://github.com/MorpheApp/morphe-patches
- Latest stable: **v2.4.0**, published 2026-11-26 (source: `https://api.github.com/repos/MorpheApp/morphe-patches/releases/latest`)
- Asset: `patches-2.4.0.mpp` — 19,340,871 bytes; bundle contains 266 patches (129 YouTube, 63 YouTube Music, 69 Reddit, 5 universal)
- URL: https://github.com/MorpheApp/morphe-patches/releases/download/v2.4.0/patches-2.4.0.mpp
- SHA-256: `880d559a3a09846d729b6801638c84a7de446918198d590fa557b68c27a17cd2`
- Public key (from `patches-bundle.json`, 2026-11-27): `g8Ys9leTu2yeixojeR35HrNkK6eOSLpA6nNIizRutqI=`
- Installed / latest verified: **2.4.0 / 2.4.0** — downloaded to `tools/`, local SHA-256 matched upstream on 2026-11-27.
- License: GPL-3.0 with Section 7 conditions.

## Morphe Manager (on-device patcher, alternative to Desktop)

- Official: https://github.com/MorpheApp/morphe-manager
- Guides: https://github.com/MorpheApp/morphe-manager/blob/main/docs/README.md
- Latest stable: **v2.8.0**, published 2026-11-26 (source: `https://api.github.com/repos/MorpheApp/morphe-manager/releases/latest`)
- Asset: `morphe-manager-2.8.0.apk` — 51,500,004 bytes
- URL: https://github.com/MorpheApp/morphe-manager/releases/download/v2.8.0/morphe-manager-2.8.0.apk
- SHA-256: `719099ec2269d41289b24d3810501762d5e4a35a1d5a39e65da4b8fafb74220a`
- Detached signature also published: `morphe-manager-2.8.0.apk.asc`
- Installed / latest verified: **none / 2.8.0** (not installed; approval gate applies)
- Workflow: install manager, pick app, Simple mode (one tap) or Expert mode (select patches/options), provide original APK, patch on device, install result. Installers: standard, Shizuku/Sui, root mount, Play Store variants. Verification source: official README, 2026-11-27.

## MicroG-RE (Google services for patched apps on unrooted devices)

- Official: https://morphe.software/microg → https://github.com/MorpheApp/MicroG-RE
- Latest stable: **7.4.0**, published 2026-11-25 (source: `https://api.github.com/repos/MorpheApp/MicroG-RE/releases/latest`)
- Downloaded arm64-v8a variant: `microg-7.4.0-icon-arm64-v8a.apk` — 45,927,168 bytes
- URL: https://github.com/MorpheApp/MicroG-RE/releases/download/7.4.0/microg-7.4.0-icon-arm64-v8a.apk
- SHA-256: `5587ec2b2fe8738ea92bd04a9e54588059d6e3558add0fe7e0c7e1c7ac908cc9` — verified locally 2026-11-27
- Package: `app.revanced.android.gms`, version 7.4.0 (read with `scripts/apk_manifest.py`); v2/v3 signing cert SHA-256 `0b6c9515afb195fac59601696ba0a7907a0b217ccf720b43148427ccf64343e7`
- Authenticity check 2026-11-27: downloaded cert SHA-256 `0b6c9515…64343e7` exactly matches the fingerprint published in the official `MorpheApp/MicroG-RE` README (`0B:6C:95:15:...:43:E7` for `app.revanced.android.gms`), and matches official release 7.3.3 too (same key across versions).
- Local check 2026-11-27: Windows Defender (signatures same day) reported "found no threats"; ZIP integrity OK; 71 declared permissions, mostly typical of a GmsCore replacement. **This is not a multi-engine malware scan.**
- Not installed on the phone — installing an APK requires explicit approval.

## Alternative patchers — trust signals (researched 2026-11-27)

| Project | Social proof / status | Verdict |
|---|---|---|
| Morphe (current workspace) | Official `MorpheApp` repos: manager ~10.9k stars, patches ~5.2k; active releases 2026-11-25/26; GPL-3.0 + NOTICE; publishes patches public key (`g8Ys9leTu2yeixojeR35HrNkK6eOSLpA6nNIizRutqI=`) and MicroG-RE cert fingerprint | Best current active option; already in use here |
| ReVanced (original) | Official site revanced.app; GitHub repos return HTTP 451 (taken down, per news reports March 2026). Temporary GitLab mirror `ReVanced/revanced-patches`: 140 stars, 230 forks, newest listed release v6.1.1-dev.3 dated 2026-03-20; site still lists Manager v2.6.0 | Largest historical community, but public source/release path is in limbo — not a reliable current choice |
| RVX (inotia00) | `inotia00/revanced-patches`: 2,249 stars, but `archived: true`, marked "deprecated and no longer actively maintained", last push 2026-03-10 | Strong past social proof, dormant — avoid for current app versions |
| anddea/revanced-patches | 1,957 stars, active (v4.4.0-dev.9 2026-11-23), migrated to Morphe patcher in v4.0.0; **Morphe's official add-source page flags it "unsafe and cannot be added"** | Red flag — do not add as a source |

General trust check: official website/docs linked from repo, long-lived stars/forks/contributors, recent releases, GPL source, published signing fingerprint that matches the downloaded artifact, and no "unsafe" flag in the manager's official source list. Pre-patched APKs from random sites are explicitly discouraged by Morphe's FAQ.

## Instagram patch source (researched 2026-11-28)

- **Piko** — https://github.com/crimera/piko — "morphe patches for twitter and instagram"
- Trust signals: 6,136 stars, 291 forks, GPL-3.0 + NOTICE, active push 2026-11-28, 66 Instagram patches, latest release `v3.11.1` (2026-11-10), asset `patches-3.11.1.mpp` 8,676,045 B, SHA-256 `dde8e119e2ab0d13f8245a63385581fc1a5eb8016d66f63c31ddd75f2729953b` (verified locally).
- Morphe-compatible: README says Piko patches use Morphe from v3.0.0; add via https://morphe.software/add-source?github=crimera/piko (community source → TOFU key trust, only add if you trust the author).
- Requested feature: patch **Customize navigation bar** ("Choose which tabs appear in the bottom navigation bar and reorder them"). Source `NavigationBarPatch.java` defines `Tab.REELS` and `Pref.hideNavigationReels()`, so the Reels tab can be hidden from the bottom bar; configuration lives in the patched app's settings. Complementary patches: `Disable Reels scrolling`, `Focus Lock` (forces Reels hidden for a chosen duration).
- Supported Instagram version per bundle: 452.1.0.53.64. Patched via Morphe Desktop CLI: `java -jar morphe-desktop.jar patch --patches patches-3.11.1.mpp <instagram.apkm>` (APKM applied directly, do not unsplit).
- Alternatives with less social proof: `brosssh/morphe-patches` (354 stars, last push 2026-11-01, has "Hide navigation buttons" with Hide Reels option), `SysAdminDoc/HushGram` (513 stars, 36 forks, active 2026-11-27, 197 Instagram patches). Not yet verified for the exact Reels-nav feature.
- Account risk: modded Instagram clients are not endorsed by Meta and may violate its terms; test with a secondary account.

## CapCut community bundle — Kveld9 Extra (verified 2026-12-02)

- Listed in the Morphe Community Patches library: https://morphe-patches.software/ (catalog entry for com.lemon.lvoverseas).
- Upstream: https://codeberg.org/kveld9/kveld-extra-morphe-patches (primary Forgejo mirror https://git.kvkdns.org/kveld9/kveld-extra-morphe-patches), GPL-3.0, active releases; support Telegram https://t.me/kveldmorphe. Codeberg star count is 0, so trust rests on the library listing, published GPL source, full per-app guides and frequent releases, not star social proof.
- Stable release used: **v1.34.6** (2026-12-01), asset patches-1.34.6.mpp (1,255,185 B), URL https://codeberg.org/kveld9/kveld-extra-morphe-patches/releases/download/v1.34.6/patches-1.34.6.mpp
- Local file: tools/patches-kveld9-1.34.6.mpp, SHA-256 811ad16e8342a5f5ab8219995fa988d3e1df8362c26c1654b3c85bb666c0051 (computed locally 2026-12-02). Upstream publishes **no digest and no signature** (patches-bundle.json has empty signature_download_url) — community TOFU, so re-check this digest before every rebuild.
- Source docs: https://codeberg.org/kveld9/kveld-extra-morphe-patches/raw/branch/main/README.md and docs/apps/capcut.md.
- Verified with Morphe Desktop 2.4.0: list-versions --patches=tools/patches-kveld9-1.34.6.mpp -f com.lemon.lvoverseas gives only **20.3.0** (10 patches). list-patches with -p -v -o -f com.lemon.lvoverseas gives 14 CapCut patches, 10 enabled by default (indices 0-4, 9-13); opt-in: Locale Assets Slimmer, Native Bloat Slimmer, Neutralize Play Billing, Redirect API to v2 Boot.
- Default set includes Unlock Premium, Unlock Premium Templates, Unlock Ultra HD Export. The repo paid-bypass out-of-scope rule was removed from AGENTS.md on 2026-12-02 at the user explicit request.

## CapCut community bundle — Chiggi (verified 2026-12-02)

- Upstream: https://github.com/durgesh0505/chiggi_morphe_patches — 61 stars, 3 forks, GPL-3.0, last push 2026-11-09, 27 open issues. Listed in the Morphe Community Patches library for `com.lemon.lvoverseas`.
- Stable release used: **v1.27.8** (2026-11-09), asset `patches-1.27.8.mpp` (5,780,947 B), URL https://github.com/durgesh0505/chiggi_morphe_patches/releases/download/v1.27.8/patches-1.27.8.mpp
- SHA-256 `1760870ff05bc2ef7a963c4ecab849a3c9fb192b2c570e7c0da6e0e25f6b0a2e` — published in the GitHub release API and matched locally 2026-12-02.
- `list-versions --patches=tools/patches-chiggi-1.27.8.mpp -f com.lemon.lvoverseas` → only **20.0.0**, 18 default patches. `list-patches` shows 22 CapCut patches total; opt-in: `Change Package Name`, `Do Not Persist Cracking Verdict`, `Locale Assets Slimmer`, `Redirect API to v2 Boot`.
- Source `Constants.kt` pins **versionCode 20001600** (arm64-v8a, 35 dex, no PairIP). Use the APKMirror `capcut-video-editor-20-0-0-4-android-apk-download` nodpi variant, not 20000002.
- Known build caveat (2026-12-02): `Remove Ads` emits two non-fatal smali diagnostics — `[11,0] Invalid register: v25/v20` — while injecting `RewardShowResult` callbacks. The patch still reports applied and the ad-config/splash gates are applied, but two reward-ad callback hooks may be missing. See troubleshooting.
- README on GitHub still omits CapCut from its supported-apps table even though the bundle ships CapCut patches; treat the bundle, not the README, as the feature source.

## Host prerequisites (verified 2026-11-27)

- Present: git 2.55.0, OpenJDK 21 (`java`/`javac`/`keytool`), Python 3.14.5 — satisfies JRE 21+.
- Not on PATH: `adb`, `apksigner`, `zipalign`; no Morphe binaries. Do not assume them; install/update only with approval.

## Community bundles verified for side-by-side builds (2026-12-01)

All three were downloaded from their GitHub release assets, SHA-256 checked locally, and loaded with Morphe Desktop 2.4.0. Community bundles are TOFU: pin the digest and re-check it on every update.

| Bundle | Upstream | Version / file | SHA-256 | Supported app versions |
|---|---|---|---|---|
| bearinmindcat | https://github.com/bearinmindcat/morphe-patches (424 stars, GPL-3.0, active) | v2.10.4 `patches-2.10.4.mpp` (11,473,026 B) | `844a86ee857d2b4c4234a4a0b444468549f81c6e3114545be23de68bffd92111` | Photos 8.1.0.1016919706 (4 patches); Maps 26.44.06.1006895251 (34 patches) |
| jasonwu1994 Gboard | https://github.com/jasonwu1994/Gboard-patches (1,232 stars, GPL-3.0, active) | v4.5.0 `patches-4.5.0.mpp` (8,877,469 B) | `b47b8dc55fca7ac5872c5f070c3042e102011178a2596508c8c132f431698be6` | Gboard 18.5.4.993608717-release-arm64-v8a (46 patches, includes `Package Rename`) |
| madushas | https://github.com/madushas/morphe-patches-custom | v0.7.4 `patches-0.7.4.mpp` (1,529,796 B) | `918efecbb8324392495aea1a33f46a93751adbd3e39a849cc71db08302effb98` | Strava 486.9 / 486.11 / 490.15 (6 patches; `Unlock Premium` must stay off) |

Notes:

- Photos/Maps have no package-rename patch; Photos uses `Add microG-RE support` (package `org.ungoogled.android.apps.photos.microg`) and Maps enables `Change package name` by default (`org.ungoogled.android.apps.maps`).
- Gboard `Package Rename` defaults to `dev.jason.com.google.android.inputmethod.latin`.
- madushas has no clone patch; combine it with official `Clone app`. Morphe scopes `-e/-d/-O` to the preceding `-p`, so use `scripts/build-app.ps1 -BundleSpec` or interleave flags manually.
- Rejected for Strava: `rushiranpise/morphe-patches` (its only Strava patch is `Unlock Premium`, a paid bypass).

