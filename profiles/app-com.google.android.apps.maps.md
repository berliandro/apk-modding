# App: Google Maps

Source: verified build 2026-12-01.

- Name / package: Google Maps / `com.google.android.apps.maps`
- Installed version name / version code: **not provided**; base used 26.44.06.1006895251 / 1068856906
- Input format: plain `.apk` (arm64-v8a, 640dpi)
- Base file: `workspace/input/maps-26.44.06.1006895251-arm64.apk` (immutable)
- Base source URL: https://www.apkmirror.com/apk/google-inc/maps/google-maps-26-44-06-1006895251-release/google-maps-26-44-06-1006895251-3-android-apk-download/
- Base SHA-256: `8f3b829bbe8b0dae603f9936861e34ef0d3ff7b443d6446f1b1375bbf08acf7f`
- Base v2 cert SHA-256: `522c8f7560c5fb585e4be6b7dfad4eab57e3173a254cf5bd9031d7d1dc756014`
- Recommended version per bundle: 26.44.06.1006895251 (bearinmindcat v2.10.4, 2026-12-01)

## Patch selection (user-confirmed 2026-12-01)

All 32 bundle defaults, including `Change package name` (`org.ungoogled.android.apps.maps`) and `Change app name` ("Ungoogled Maps"). `Add microG-RE support` and `Add original microG support` remain off by default.

## Side-by-side install

`Change package name` is a default patch and rewrites the package, so the build installs alongside stock Maps.

## Output

- `workspace/output/maps-26.44.06.1006895251-bear-2.10.4.apk` — 140,894,564 bytes
- SHA-256 `a2fb29faea46daeae2e1424fd33261fe05888307718a6294f5cf9d1078eed57b`
- Package `org.ungoogled.android.apps.maps`, version 26.44.06.1006895251, versionCode 1068856906
- Signing cert SHA-256 `d8d293fbda5557121208e05dd37e9d71f88424750d9baa9f12b9e2cf7b537533`
- Verified 2026-12-01: result `success=true`, 32 applied / 0 failed, all three steps true, ZIP OK
- Published: https://github.com/berliandro/apk-modding/releases/tag/photos-maps-gboard-strava-2026-12-01
