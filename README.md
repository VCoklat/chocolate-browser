# Chocolate Browser

Chocolate Browser is an Android-focused Chromium browser based on
[Cromite](https://github.com/uazo/cromite), a Bromite-derived Chromium fork.
This project keeps the upstream privacy and ad-blocking patches while changing
the Android product name and application ID.

## Android ARM64

- Product name: **Chocolate Browser**
- Android application ID: `com.vcoklat.chocolatebrowser`
- Target ABI: `arm64-v8a`
- Release APK filename: `arm64_ChocolateBrowser.apk`

The source is configured for ARM64 Android packaging. **No Chocolate Browser
APK has been built or signed yet.** Chromium builds require a dedicated
self-hosted runner with the Cromite build environment, substantial disk/RAM,
and signing credentials if a signed APK is required. GitHub-hosted runners do
not provide that build environment.

## Build

The build is based on the instructions in
[`docs/HOW_TO_BUILD.md`](docs/HOW_TO_BUILD.md). Build Chromium's
`chrome_public_apk` target for Android `arm64` using the Cromite patch set and
GN arguments. Chromium requires Cromite's prebuilt Docker/toolchain setup and
a configured self-hosted runner; this repository does not yet include a
Chocolate Browser CI or release workflow. The intended release asset filename
is `arm64_ChocolateBrowser.apk`. After building from the repository root, run
`bash tools/package-arm64-apk.sh` to copy the ARM64 output to
`dist/arm64_ChocolateBrowser.apk`. The script accepts optional source and
destination paths.

## Upstream and licensing

This repository contains and modifies Cromite/Bromite-derived code. Preserve
the upstream notices and licenses when redistributing it. See [`LICENSE`](LICENSE)
and the upstream [Cromite project](https://github.com/uazo/cromite); Chromium
components may have additional licenses and notices.

Chocolate Browser is an independent project and is not affiliated with Google,
Chromium, Cromite, or Bromite.
