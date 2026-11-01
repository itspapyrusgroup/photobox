# APK reconstruction notes

## What this project contains

This rebuildable Flutter project uses the matching `papyrusphotobox-windows-lite` source tree already present in the workspace, plus the Flutter assets bundled in `photobox-1.1.0-android (1).apk`. The original source tree was copied into this folder, then the APK assets and Android package/version settings were aligned to the release.

## REA observations

- APK package: `id.papyrus.photobox.papyrusphotobox`
- Release: `1.1.0` (`versionCode` 44), min SDK 24, target SDK 36
- REA confirmed the Android package metadata and 2,628 DEX classes.
- REA located the ARM64 Dart AOT snapshot in `libapp.so`; string-pool recovery was partial.

The APK stores Dart as an ahead-of-time compiled `libapp.so`. REA identified the Dart snapshot and sampled its string pool, but that does not reconstruct the original Dart classes, widgets, or control flow. The Dart source in this project comes from the matching workspace Flutter source tree, not from decompilation. Android plugin classes and resources are likewise not a replacement for the original Flutter source.

The shipped APK assets were extracted to `output/decompiled/assets/flutter_assets`. They are overlaid here for the Flutter asset files; the release `.env` was deliberately not copied because it contains production configuration. Create a local `.env` from `.env.example` and supply authorized settings for your environment.

## Build

Use the same commands documented in `README.md` (`fvm flutter pub get`, then `fvm flutter build apk`). The APK metadata is represented by `version: 1.1.0+44` and the Android application ID above.
