#!/usr/bin/env bash
# Builds a release-signed APK and copies it to build/release/BetterDrink-<version>.apk,
# the naming every published release asset uses. <version> is the name part of
# pubspec.yaml's `version:` (e.g. 1.3.5 for `version: 1.3.5+10`).
#
# Requires android/key.properties (see docs/CONTRIBUTING.md) — the Gradle build refuses
# to produce a release APK without it.
set -euo pipefail

cd "$(dirname "$0")/.."

version="$(sed -n 's/^version:[[:space:]]*\([^+[:space:]]*\).*/\1/p' pubspec.yaml)"
if [[ -z "$version" ]]; then
  echo "Could not read version from pubspec.yaml" >&2
  exit 1
fi

flutter build apk --release

mkdir -p build/release
out="build/release/BetterDrink-${version}.apk"
cp build/app/outputs/flutter-apk/app-release.apk "$out"
echo "Built $out"
