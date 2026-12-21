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

## Linux desktop (Debian/Ubuntu)

Install the native build dependencies:

```bash
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev \
  libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev \
  gstreamer1.0-plugins-good libgphoto2-dev
```

Linux QR scanning uses the connected UVC webcam through GStreamer. Photo capture
and camera rotation use a compatible DSLR/PTP camera through libgphoto2 (or the
configured Camera API service).

Linux photo capture uses a connected UVC webcam, or a compatible DSLR/PTP
camera through libgphoto2 when one is detected.
The app starts a loopback-only camera HTTP service at `http://127.0.0.1:8080`
for camera status, preview, and capture. Its endpoints are
`GET /api/camera/status`, `GET /api/camera/preview`, `GET /stream`, and
`POST /api/camera/capture` (returns image bytes with an `x-camera-filename`
header). Set the camera to JPEG image quality and configure the Camera API URL
separately: captured images are uploaded through that service, which is also
used if no local camera is detected. Port 8080 must be available when the app
starts.

Then run the app with:

```bash
fvm flutter clean
fvm flutter pub get
fvm flutter run -d linux
```

If VS Code was installed from Snap and the launch log reports that the
`org.gnome.settings-daemon.plugins.xsettings` schema has no `antialiasing`
key, its GTK environment is overriding the system GSettings schemas. Launch
with the system schema directory:

```bash
GSETTINGS_SCHEMA_DIR=/usr/share/glib-2.0/schemas fvm flutter run -d linux
```

## Windows desktop

Install the Flutter Windows desktop prerequisites: Visual Studio 2022 with the
**Desktop development with C++** workload, the Windows 10/11 SDK, CMake, and
Node.js. Then run these commands from this folder in PowerShell:

```powershell
npm run windows:run
```

The launcher uses FVM when available; otherwise it runs Flutter directly from
`PATH`. Install packages once with `fvm flutter pub get` or `flutter pub get`,
depending on your setup. `npm run windows:run` launches the Windows desktop
app. The app bundle includes
the Canon EDSDK service and starts it automatically; it does not start Flutter
web or the web photo API on port 8080. You can also double-click
`run-windows.bat` to start the app from Explorer. Closing the app stops its
EDSDK service.

Build the release app with `fvm flutter build windows --release` or
`flutter build windows --release`, then launch
`build/windows/x64/runner/Release/papyrusphotobox.exe`. The bundled service
starts automatically with the app.

The desktop app uses the service's `/api/camera/status`, `/api/camera/preview`,
and `/api/camera/capture` endpoints.

## Web DSLR capture with Canon EDSDK

The web app uses a local Canon EDSDK service instead of browser USB access. The
camera must be connected to the same computer that runs the browser and the
service. The service listens on `127.0.0.1:8083`; the web app and photo API are
served through `127.0.0.1:8080`.

On Windows, install Visual Studio 2022 with the **Desktop development with C++**
workload, CMake, Node.js, and FVM. On Linux, install CMake, a C++17 compiler,
Node.js, FVM, and the EDSDK runtime dependencies (`libusb-1.0-0` and `libudev1`).
The supplied EDSDK binaries support Windows x64 and Linux x64/ARM64.

From the project folder, start everything with one command:

```bash
npm run web:edsdk
```

The launcher fetches Flutter packages, builds the native bridge, and starts the
EDSDK service, photo API, and Flutter web server. Open
`http://127.0.0.1:8080`. Keep the camera set to JPEG image quality for capture.
Use Ctrl+C to stop the services. The browser still uses its folder picker only
for the optional extra local copy; photo uploads and the main capture workflow
use the local photo API.

To build and serve the optimized release web app with the same local EDSDK
service, use:

```bash
npm run web:edsdk -- --release
```

This local EDSDK mode requires the browser and camera service on the same
computer; it does not provide remote camera access to a hosted web app.

Port 8080 must be available. `PHOTOBOX_WEB_PHOTOS_DIR` can select a different
directory for saved photos.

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

- [Install audioplayers_linux dependencies](https://github.com/bluefireteam/audioplayers/blob/main/packages/audioplayers_linux/README.md#setup-for-linux)

- How to identify and fix any broken dependencies after the failed `dpkg` installation

```bash
sudo apt-get install --fix-broken
```

## Links

- [Flutter](https://flutter.dev)
- [Flutter Version Manager](https://fvm.app)
- [UI Design](https://www.figma.com/design/6ChDi726qF3K0dKFDTNrTn/Papyrus-Photo-Mobile-Application?node-id=1-3&p=f&t=gmG1YXpDApmLOkXY-0)

