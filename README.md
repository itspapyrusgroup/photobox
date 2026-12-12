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
**Desktop development with C++** workload, and the Windows 10/11 SDK. Then run
these commands from this folder in PowerShell:

```powershell
fvm install
fvm flutter pub get
fvm flutter run -d windows
```

## Web DSLR capture

The web build uses [`web-gphoto2`](https://github.com/GoogleChromeLabs/web-gphoto2)
to capture JPEG or PNG photos from supported DSLR cameras over USB in browsers
that support WebUSB and cross-origin isolation (such as Chrome and Edge). Other
browsers use the standard browser camera permission (`getUserMedia`) to capture
from an available webcam. DSLR controls such as ISO and shutter speed require
the WebUSB path. Camera access requires HTTPS or localhost. The Flutter
development server adds the cross-origin isolation headers required by
WebAssembly through `web_dev_config.yaml`; deployed web servers must provide the same headers. Port
8080 runs the local camera API for storing captured photos and can proxy the
Flutter development server, but it is not required just to connect a DSLR.

Start the camera API:

```bash
npm ci
npm run sync:web-gphoto2
npm run serve:camera-api
```

In another terminal, run Flutter's web server on port 8081:

```bash
fvm flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8081
```

Open `http://127.0.0.1:8081` to use the Flutter app directly and connect the
DSLR from the **Camera** settings page. Opening `http://127.0.0.1:8080` instead
uses the proxy and makes the camera API available on the app's origin for photo
uploads. Compatibility depends on the camera's PTP support and USB driver.
**Photos Path** must be a relative folder name, such as
`photobox`; files are stored under `web-photos/` by default. Set
`PHOTOBOX_WEB_PHOTOS_DIR` before starting `npm run serve:camera-api` to choose
another storage directory. Port 8080 must be available.

To run a release web build with the camera API, run
these commands from the project folder:

```bash
npm ci
npm run sync:web-gphoto2
fvm flutter build web --release
```

Start `node server-web.mjs` in one terminal; it serves `build/web` on port
8082. In another terminal, set `FLUTTER_WEB_PORT` to `8082` and run
`npm run serve:camera-api` (in PowerShell, first run
`$env:FLUTTER_WEB_PORT = "8082"`). Open `http://127.0.0.1:8080`; this proxy
provides the photo upload and preview APIs on the same origin as the web app.
The Photos Path **Browse** button optionally selects a browser-accessible local
folder. Captures are stored through the web photo API for the app workflow;
when browser folder access is available, the app also saves a local copy there.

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

