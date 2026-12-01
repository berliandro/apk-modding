# App: Strava

Source: verified build 2026-12-01.

- Name / package: Strava: Run, Bike, Walk / `com.strava`
- Installed version name / version code: **not provided**; base used 490.15 / 12400619
- Input format: `.xapk` (base + 15 config splits, arm64/armeabi-v7a)
- Base file: `workspace/input/strava-490.15-arm64.xapk` (immutable)
- Base source URL: https://apkcombo.com/strava/com.strava/download/apk (XAPK 490.15, 151,778,093 bytes)
- Base SHA-256: `d832ff6bd588fac28efffe5ca28b838eb4d5e4f794990e12d5c85cf316c57a25`
- Base cert SHA-256: `fad6269b06c93a481d23b166a53648af5c204f1648af3c8b69f77bfb52a15ab9` (versionCode 12400619 matches the bundle's supported list)
- Recommended versions per bundle: 486.9, 486.11, 490.15 (madushas v0.7.4, 2026-12-01)

## Patch selection (user-confirmed 2026-12-01)

- `AMOLED dark theme`
- `Extra settings screen`
- `Extra settings resources`
- `Remove telemetry`
- `Remove upsells & promos`
- `Clone app` (official Morphe bundle, `packageName=com.strava.morphe`)

Explicitly **off**: `Unlock Premium` (paid-subscription bypass, out of scope). `Custom app name` not applied, so the clone label stays "Strava".

## Side-by-side install

Only the universal `Clone app` patch changes the package. Without it, the build would replace stock Strava. The package becomes `com.strava.morphe`, so stock Strava stays installed and untouched.

## Output

- `workspace/output/strava-490.15-madushas-0.7.4.apk` — 82,008,005 bytes
- SHA-256 `a0d51dc4e5905b458fbef765e6d59ced579bdb1ea3fc96ea50e747591a914049`
- Package `com.strava.morphe`, version 490.15, versionCode 12400619
- Signing cert SHA-256 `d8d293fbda5557121208e05dd37e9d71f88424750d9baa9f12b9e2cf7b537533`
- Verified 2026-12-01: result `success=true`, 6 applied / 0 failed, `Unlock Premium` absent, all three steps true, ZIP OK
- Published: none — the Strava APK was removed from the side-by-side release on 2026-12-02 at the user's request. No Strava asset is published; the local build record is kept.
## Premium rebuild (user-confirmed 2026-12-02)

- Requested with `Unlock Premium` enabled; patcher upgraded to Morphe Desktop 2.5.0.
- Bundle selection: `tools/patches-madushas-0.7.4.mpp` defaults (includes `Unlock Premium`) + official `tools/patches-2.4.0.mpp` `Clone app` with `packageName=com.strava.morphe`.
- Spec: `workspace/temp/strava-premium-bundle-spec.json` (no `-d`; Clone app scoped to the official bundle).
- Output: `workspace/output/strava-490.15-madushas-0.7.4-premium.apk` — 82,018,497 bytes, SHA-256 `3e36868fa78c6dab9ce0529dd54b8ebf5bb683a64bf5e04af90ab6258a053639`
- Package `com.strava.morphe`, version 490.15, versionCode 12400619; signing cert `d8d293fb...7533`; ZIP OK.
- Verified 2026-12-02: result `success=true`, 7 applied / 0 failed (AMOLED dark theme, Extra settings resources, Extra settings screen, Remove telemetry, Remove upsells & promos, **Unlock Premium**, Clone app); all steps true; base hash unchanged.
- Published 2026-12-02: https://github.com/berliandro/apk-modding/releases/tag/strava-premium-2026-12-02 (release asset API digest `sha256:3e36868f...053639` matched local SHA-256).
