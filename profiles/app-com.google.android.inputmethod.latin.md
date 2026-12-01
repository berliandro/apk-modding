# App: Gboard

Source: verified build 2026-12-01.

- Name / package: Gboard / `com.google.android.inputmethod.latin`
- Installed version name / version code: **not provided**; base used 18.5.4.993608717-release-arm64-v8a / 176049702
- Input format: plain `.apk` (arm64-v8a, 480dpi)
- Base file: `workspace/input/gboard-18.5.4.993608717-arm64.apk` (immutable)
- Base source URL: https://www.apkmirror.com/apk/google-inc/gboard/gboard-the-google-keyboard-18-5-4-993608717-release/gboard-the-google-keyboard-18-5-4-993608717-release-arm64-v8a-3-android-apk-download/
- Base SHA-256: `0bbc448e570f4042692c850f8b5a19458e009d245c5f099bff3c0415574c2402`
- Base v2 cert SHA-256: `f0fd6c5b410f25cb25c3b53346c8972fae30f8ee7411df910480ad6b2d60db83`
- Recommended version per bundle: 18.5.4.993608717-release-arm64-v8a (jasonwu1994 v4.5.0, 2026-12-01)

## Patch selection (user-confirmed 2026-12-01)

All 46 bundle defaults, including `Package Rename` → `dev.jason.com.google.android.inputmethod.latin`.

## Side-by-side install

`Package Rename` changes the package, so the patched keyboard installs alongside stock Gboard. Android may still treat it as a separate input method; enable it in system keyboard settings before switching.

## Output

- `workspace/output/gboard-18.5.4.993608717-jason-4.5.0.apk` — 90,390,756 bytes
- SHA-256 `862cf9573952620e83e692283a8163e1fca65faacd9ce02751ce7d5d2bc51f14`
- Package `dev.jason.com.google.android.inputmethod.latin`, version 18.5.4.993608717-release-arm64-v8a, versionCode 176049702
- Signing cert SHA-256 `d8d293fbda5557121208e05dd37e9d71f88424750d9baa9f12b9e2cf7b537533`
- Verified 2026-12-01: result `success=true`, 46 applied / 0 failed, all three steps true, ZIP OK
- Published: https://github.com/berliandro/apk-modding/releases/tag/photos-maps-gboard-strava-2026-12-01
