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

The source is configured for ARM64 Android packaging. Chromium builds require
a dedicated self-hosted runner with the Cromite build environment and
substantial disk/RAM; GitHub-hosted runners do not provide that build
environment.

## Build

The build is based on the instructions in
[`docs/HOW_TO_BUILD.md`](docs/HOW_TO_BUILD.md). Build Chromium's
`chrome_public_apk` target for Android `arm64` using the Cromite patch set and
GN arguments. To publish a release, run **Actions → Release Chocolate Browser
ARM64 APK → Run workflow** and select a source ref. The workflow builds and
verifies the APK, then creates a GitHub Release named for the Chromium version
and source commit.

The workflow requires a self-hosted Linux x64 runner labelled
`chocolate-browser-builder`, preconfigured with Cromite's Chromium 153 Android
ARM64 build environment. Set the repository Actions secrets
`CHOCOLATE_KEYSTORE_BASE64` and `CHOCOLATE_KEYSTORE_PASSWORD` to a base64
Android keystore whose key alias is `cromite`. The build workspace must be at
`/home/lg/working_dir`, with Chromium sources at
`/home/lg/working_dir/chromium/src`, Cromite `depot_tools` at
`/home/lg/working_dir/depot_tools`, and the Chocolate Browser branding patches
already applied to the Chromium source. The workflow checks these prerequisites,
the APK application ID, and its signature before publishing.

After a manual build, run `bash tools/package-arm64-apk.sh` to copy the APK to
`dist/arm64_ChocolateBrowser.apk`.

## Upstream and licensing

This repository contains and modifies Cromite/Bromite-derived code. Preserve
the upstream notices and licenses when redistributing it. See [`LICENSE`](LICENSE)
and the upstream [Cromite project](https://github.com/uazo/cromite); Chromium
components may have additional licenses and notices.

Chocolate Browser is an independent project and is not affiliated with Google,
Chromium, Cromite, or Bromite.
