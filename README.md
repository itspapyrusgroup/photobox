# Papyrus Photobox

A photobox app.


## APK reconstruction

This folder is a rebuildable Flutter project assembled from the matching workspace Flutter source and the shipped Flutter assets in the Android 1.1.0 APK. REA confirmed the package ID and Android metadata. The APK contains Dart AOT code, so the original Dart source cannot be fully recovered from the binary; see [DECOMPILATION.md](DECOMPILATION.md) for scope and evidence. Production `.env` values were omitted. Use `.env.example` for local setup.

## Android build notes

The project now targets the Flutter 3.47.6 Android template: Gradle 9.3.1, Android Gradle Plugin 9.1.0, and Kotlin Gradle Plugin 2.4.0. Keep the legacy Kotlin/DSL compatibility flags in `android/gradle.properties` until all Android plugins are migrated to built-in Kotlin.

The Windows SDK currently used for this project is installed at `C:\flutter sdk\flutter`. Its space-containing path causes Dart's native-asset hook compiler to be split by the Windows shell (`'C:\flutter' is not recognized`). A junction or 8.3 alias still resolves to that long executable path. Install or copy Flutter 3.47.6 to a real path without spaces, such as `C:\tools\flutter`, then set `flutter.sdk` in the ignored `android/local.properties` to that location and run the build with that SDK.
## Prerequisites

- Optionally add a `.env` file in the root directory to override the default environment:

  ```env
  APP_ENV=development
  ```

  If `.env` is omitted, `APP_ENV` defaults to `production`.

- [Install Flutter Version Manager (FVM)](https://fvm.app) on your machine.
- When using terminal to run `flutter` or `dart` commands:
  - Use `fvm flutter [command]` instead of `flutter [command]`.
  - Use `fvm dart [command]` instead of `dart [command]`.

## How to Run

```bash
fvm install
```

Restart your terminal and VS Code.

```bash
fvm flutter clean
fvm flutter pub get
fvm flutter run # Or run via VS Code
```

## Windows desktop

Install the Flutter Windows desktop prerequisites: Visual Studio 2022 with the
**Desktop development with C++** workload, and the Windows 10/11 SDK. Then run
these commands from this folder in PowerShell:

```powershell
fvm install
fvm flutter pub get
fvm flutter run -d windows
```

## Web DSLR capture

The web build uses [`web-gphoto2`](https://github.com/GoogleChromeLabs/web-gphoto2)
to capture JPEG or PNG photos from supported DSLR cameras over USB. Install the
JavaScript dependency and copy its WebAssembly runtime into Flutter's web assets
before building:

```powershell
npm ci
npm run sync:web-gphoto2
fvm flutter build web
```

Host the site over HTTPS (or localhost) in Chrome or Edge and configure these
response headers on the web server so the WebAssembly runtime can use shared
memory:

```http
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Embedder-Policy: require-corp
```

The visitor must connect the DSLR from the camera screen's USB picker. Camera
compatibility depends on the camera's PTP support and its USB driver. Uploaded
capture files must be JPEG or PNG.

To create an optimized release build:

```powershell
fvm flutter build windows --release
```

The distributable is in `build\windows\x64\runner\Release`. Copy the entire
Release folder when deploying; the executable needs the adjacent Flutter
runtime, plugins, and `data` folder.

## Development

This project uses build_runner to generate code.
Run `fvm dart run build_runner watch --delete-conflicting-outputs` when you need to generate or modify generated code.

## Release

### Android

```bash
fvm flutter build apk
```

### Linux (Debian-based)

```bash
fvm flutter clean
flutter pub get
dart pub global activate fastforge
fastforge package --platform linux --targets deb
```

## Linux-related

- [Install switch_camera dependencies](https://pub.dev/packages/switch_camera#dependencies)
- [Install audioplayers_linux dependencies](https://github.com/bluefireteam/audioplayers/blob/main/packages/audioplayers_linux/README.md#setup-for-linux)
- Install opencv 4.6.0 for webcam with this command

```bash
cd ~
git clone --branch 4.6.0 --depth 1 https://github.com/opencv/opencv.git
git clone --branch 4.6.0 --depth 1 https://github.com/opencv/opencv_contrib.git

cd opencv
mkdir build && cd build

cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr/local \
  -DOPENCV_EXTRA_MODULES_PATH=../../opencv_contrib/modules \
  ..

make -j$(nproc)
sudo make install
sudo ldconfig

# Check if installation is success
opencv_version --version # Should show "4.6.0"
```

- How to identify and fix any broken dependencies after the failed `dpkg` installation

```bash
sudo apt-get install --fix-broken
```

## Links

- [Flutter](https://flutter.dev)
- [Flutter Version Manager](https://fvm.app)
- [UI Design](https://www.figma.com/design/6ChDi726qF3K0dKFDTNrTn/Papyrus-Photo-Mobile-Application?node-id=1-3&p=f&t=gmG1YXpDApmLOkXY-0)

