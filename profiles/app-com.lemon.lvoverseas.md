# App: CapCut

Source: verified local build 2026-12-02 (not published).

- Name / package: CapCut - Video Editor / `com.lemon.lvoverseas`
- Installed version name / version code: **not provided**; base used 20.3.0 / 20300002
- Input format: standalone `.apk` (arm64-v8a kept; `--striplibs arm64-v8a` drops the other ABIs)
- Base file: `workspace/input/capcut-20.3.0-20300002-nodpi.apk` (immutable)
- Base source: https://www.apkmirror.com/apk/bytedance-pte-ltd/capcut/capcut-video-editor-20-3-0-release/capcut-video-editor-20-3-0-2-android-apk-download/ (arm64-v8a + arm-v7a, nodpi, 80 languages, 310.56 MB)
- Base SHA-256: `6f893d2fc80f9619646b7ae8f39b89e8250c4cfc7e879f5ac7c6e883513dea5e`
- Base signing cert SHA-256: `6f33fd446f6e83a767d4fff9c19cecf76059814ea6a7ea71df1d0def2d75db31`; SHA-1 `52cd573ef0aaff4c188a726d37401a73df7eb06d` — matches CapCut's published signature. ZIP integrity OK.
- Bundle: `tools/patches-kveld9-1.34.6.mpp` (Kveld9 Extra v1.34.6, Codeberg; listed in the Morphe Community Patches library for `com.lemon.lvoverseas`); SHA-256 `811ad16e8342a5f5ab8219995fa988d3e1df8362c26c1654b3c85bb666c0051` (TOFU, no upstream digest).
- Supported versions per bundle (`list-versions`, 2026-12-02): 20.3.0 only
- Patcher: Morphe Desktop 2.5.0 (`tools/morphe-desktop-2.5.0-all.jar`)

## Patch selection (user-confirmed 2026-12-02)

- Bundle defaults only, no `-e`/`-d`/`-O` overrides: Block Telemetry & Trackers, Bypass Effects Region Restriction, Bypass GeoBlock Region Restriction, Bypass Signature Check, Bypass Unsafe Package Modal, Remove Watermark, Unlock Ultra HD Export, Unlock Premium, Unlock Premium Templates, VPN & Proxy Compatibility.
- The paid-subscription bypass patches stay on at the user's explicit instruction; the AGENTS.md out-of-scope line blocking them was removed the same day.
- Opt-in patches left off: Locale Assets Slimmer, Native Bloat Slimmer, Neutralize Play Billing, Redirect API to v2 Boot.

## Output

- `workspace/output/capcut-20.3.0-kveld9-1.34.6.apk` — 261,523,392 bytes
- SHA-256 `39529d2e3cd89e4e71144fb2e1def3c5ade44c5202e83bb82806b99c24fbf05a`
- Package `com.lemon.lvoverseas`, versionName 20.3.0, versionCode 20300002 (same package as stock — installing would update/replace it; no install performed)
- Signing cert SHA-256 `d8d293fbda5557121208e05dd37e9d71f88424750d9baa9f12b9e2cf7b537533` (private keystore), ZIP OK, 28,340 entries
- Verified 2026-12-02: result `success=true`, 10 applied / 0 failed, PATCHING/REBUILDING/SIGNING all true, base unchanged.
- Published 2026-12-02: https://github.com/berliandro/apk-modding/releases/tag/capcut-20.3.0-2026-12-02 (release asset digest matched local SHA-256).
