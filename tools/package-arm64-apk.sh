#!/usr/bin/env bash
set -euo pipefail

source_apk="chromium/src/out/arm64/apks/ChromePublic.apk"
destination="dist/arm64_ChocolateBrowser.apk"

if (( $# > 0 )); then
  source_apk=$1
fi

if (( $# > 1 )); then
  destination=$2
fi

if [[ ! -s "$source_apk" ]]; then
  printf 'ARM64 APK not found or empty: %s\n' "$source_apk" >&2
  exit 1
fi

mkdir -p "$(dirname "$destination")"
cp -- "$source_apk" "$destination"
printf 'Packaged %s\n' "$destination"
