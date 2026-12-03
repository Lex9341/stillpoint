#!/usr/bin/env bash
# Release builds for Stillpoint.
#  - app-release.aab: upload to Google Play (Play sends each phone only its
#    own CPU's code: ~25 MB instead of the 66 MB universal APK).
#  - split APKs: for sideloading testers; send app-arm64-v8a-release.apk to
#    almost any modern phone.
# Dart code is obfuscated; keep build/symbols/ to read crash stack traces
# (flutter symbolize -i <trace> -d build/symbols/app.android-arm64.symbols).
set -euo pipefail
cd "$(dirname "$0")/.."
flutter analyze
flutter test
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols
ls -lh build/app/outputs/bundle/release/*.aab build/app/outputs/flutter-apk/*-release.apk
