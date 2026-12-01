# App: Google Photos

Source: verified build 2026-12-01.

- Name / package: Google Photos / `com.google.android.apps.photos`
- Installed version name / version code: **not provided**; base used 8.1.0.1016919706 / 52680888
- Input format: plain `.apk` (arm64-v8a, 480dpi)
- Base file: `workspace/input/photos-8.1.0.1016919706-arm64.apk` (immutable)
- Base source URL: https://www.apkmirror.com/apk/google-inc/photos/google-photos-8-1-0-1016919706-release/google-photos-8-1-0-1016919706-3-android-apk-download/
- Base SHA-256: `00eacaea8335194c82e8003b898cc776076975d05fbdeaa797f17659dbd8957e`
- Base v2 cert SHA-256: `3d7a1223019aa39d9ea0e3436ab7c0896bfb4fb679f4de5fe7c23f326c8f994a`
- Recommended version per bundle: 8.1.0.1016919706 (bearinmindcat v2.10.4, 2026-12-01)

## Patch selection (user-confirmed 2026-12-01)

- `Add microG-RE support` (enabled; package `org.ungoogled.android.apps.photos.microg`, default badge/name)
- `Hide promos`
- `Remove telemetry`
- `Hide AI` — **off** per user request

## Side-by-side install

The microG patch rewrites the package to `org.ungoogled.android.apps.photos.microg`, so it installs next to stock Photos without uninstalling or updating it. Requires MicroG-RE (`app.revanced.android.gms`) on the device for sign-in.

## Output

- `workspace/output/photos-8.1.0.1016919706-bear-2.10.4.apk` — 131,568,937 bytes
- SHA-256 `64e26bb5f38f051893025b9cc9faf0ed632dac934f1efcf13c9100d68f1e39a0`
- Package `org.ungoogled.android.apps.photos.microg`, version 8.1.0.1016919706, versionCode 52680888
- Signing cert SHA-256 `d8d293fbda5557121208e05dd37e9d71f88424750d9baa9f12b9e2cf7b537533` (private keystore)
- Verified 2026-12-01: result `success=true`, 3 applied / 0 failed, all three steps true, ZIP OK
- Published: https://github.com/berliandro/apk-modding/releases/tag/photos-maps-gboard-strava-2026-12-01
