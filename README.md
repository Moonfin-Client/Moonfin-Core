<h1 align="center">DuoFin</h1>
<h3 align="center">Jellyfin client for Android handhelds, Android TV and Windows</h3>

<p align="center">
  <img width="140" height="140" alt="DuoFin" src="assets/icons/app_icon.png" />
</p>

[![License](https://img.shields.io/github/license/1738cordless/duofin.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/1738cordless/duofin)](https://github.com/1738cordless/duofin/releases)

**DuoFin** is an independent, GPLv3 fork of [Moonfin](https://github.com/Moonfin-Client/Moonfin-Core),
retargeted at Android mobile/handheld devices, Android TV and Windows. It keeps Moonfin's Jellyfin,
Emby, Plex and Silo backend and playback stack while adding controller-first navigation, handheld
fixes, responsive 4:3 layouts, a redesigned player and a DuoFin release updater.

DuoFin is distributed under its own Android application ID (`io.github.cordless.duofin`) and its own
Windows installer identity, so it installs alongside Moonfin and never updates another package by
mistake.

## Platforms

- **Android handheld / mobile** (API 24+)
- **Android TV / Google TV**
- **Windows 10/11 (x64 and ARM64)**

iOS, macOS, Linux and web are outside this fork's focus. The shared code still compiles where
unchanged, but DuoFin releases target Android and Windows.

## Features

All of Moonfin's media client features carry over, including libraries, Home rows, search,
favorites, watched state, collections, playback with subtitles/audio/quality controls, skip intro and
credits, trickplay, downloads, Live TV, Watch Parties, Seerr requests, server admin pages and Silo's
native API. See the upstream [User Guide](https://github.com/Moonfin-Client/Moonfin-Core/wiki/User-Guide)
for feature documentation; DuoFin keeps the same screens and settings.

### DuoFin changes

- **Controller navigation works out of the box** on Android (handheld and TV) and Windows. Gamepad
  navigation is enabled by default there, supports hot-plugging, analog sticks with a quiet deadzone
  and steady repeat timing, and can still be turned off in **Settings → Appearance → Gamepad
  navigation**.
- **Setup wizard is controller-first**: D-pad/stick moves between steps and options, A selects, B
  moves to Skip then skips, and a live **Controller: Connected/None** chip shows pad status. The
  layout becomes a scrollable single column on handhelds and 4:3 displays so nothing clips or
  overlaps.
- **Focus styling follows the active DuoFin theme** (no inherited green outline). Focus rings use the
  theme's accent/focus border, scroll into view on small screens, and Material widgets receive a
  theme-accent focus wash. The old Moonfin server-synced focus colour is no longer applied.
- **Home/library cards** reserve room for the focused card's scale and focus ring, so the left edge
  no longer clips when an item is focused or hovered.
- **Responsive 4:3 layouts** across Home, library, setup, dialogs and player controls.
- **Redesigned player**: a rounded glass dock for the seekbar and controls, an accented primary play
  button, themed focus rings on every OSD button, controller navigation through every player option
  (seekbar, transport, subtitles, audio, quality, speed, queue, chapters, episodes and Next Up), and
  Back that closes overlays/dialogs, then controls, then exits. Controls stay up while a controller
  has focus on an OSD button instead of hiding from under it.
- **DuoFin branding**: original geometric D + play-fin mark, matching wordmark, Android adaptive and
  themed launcher icons, Android TV banners, Windows icon and metadata, and in-app assets.
- **Built-in updater** for Android APK and Windows, pointed only at
  `https://github.com/1738cordless/duofin/releases`. It prefers DuoFin-named assets and never selects
  a Moonfin-named release asset. On Android it downloads the APK and hands it to the system installer
  through a FileProvider; on Windows it downloads and starts the DuoFin installer before exiting.
  Android's "install unknown apps" permission is requested through a controller-friendly dialog.

## Where to get it

Releases are published at **https://github.com/1738cordless/duofin/releases**.
Android builds are written to the project's `apks/` folder; the current Android APK is
`apks/DuoFin.0.1.apk` (version `0.1.0`).

| Platform | Asset |
| --- | --- |
| Android mobile / handheld / TV | `apks/DuoFin.0.1.apk` |
| Windows x64 | `DuoFin_Windows_v<version>.exe` |
| Windows ARM64 | `DuoFin_WindowsARM64_v<version>.exe` |

The in-app updater picks the matching asset from the latest DuoFin release.

## Supported servers

| Server | Minimum version | Status |
| --- | --- | --- |
| Jellyfin | 10.8.0+ | Full support |
| Emby | 4.8.0.0+ | Full support (admin panel needs 4.9+) |
| Plex | Plex Media Server 1.43+ | Supported; Moonbase features need the [Moonbase for Plex](https://github.com/Moonfin-Client/Plugin/blob/master/Go/README.md) companion |
| [Silo](https://github.com/Silo-Server/silo-server) | API v2 (`api_major` 2) | Supported through Silo's native API |

DuoFin keeps the Moonfin/Moonbase plugin integration (settings sync, server messages, custom themes,
Seerr, ratings, notifications). Because DuoFin has its own Android application ID, upstream Moonfin's
Firebase project does not match it; push notifications require your own Firebase project and
`google-services.json` with `DUOFIN_FIREBASE=true` at build time (see below). Without it, local
notifications and everything else work normally.

## Build from source

Toolchain requirements match upstream: Flutter 3.50.x (Dart 3.11+), Android SDK with NDK 28.2 and
JDK 17+, or Visual Studio 2022 with the C++ desktop workload plus Inno Setup 6 for the Windows
installer.

```bash
flutter pub get

# Android APK (phones, tablets, Android TV)
bash build-android.sh
# or on Windows PowerShell:
./build-android.ps1

# Windows installer (requires Visual Studio C++ and Inno Setup 6)
./build-windows.ps1
```

`build-android.sh` / `build-android.ps1` pass `--flavor mobile` and
`--dart-define=DISTRIBUTION_CHANNEL=apk` so the built APK has the in-app updater enabled.
Both copy the APK and App Bundle into `apks/`; version `0.1.0` publishes as
`apks/DuoFin.0.1.apk`.
`build-windows.ps1` passes `DISTRIBUTION_CHANNEL=windows` and produces
`DuoFin_Windows_v<version>.exe` from `windows/runner/resources/app_icon.ico`.

### Android signing and updates

Android rejects an update signed with a different key. Keep one release keystore for every DuoFin
release and never commit it or its passwords.

- Create a keystore once outside Git, then add repository secrets for CI:
  `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_TYPE`, `ANDROID_STORE_PASSWORD`, `ANDROID_KEY_ALIAS`
  and `ANDROID_KEY_PASSWORD`.
- Locally, the keystore lives at `android/app/release.keystore` with `android/keystore.properties`
  (both gitignored and never committed). Keep this file and its passwords safe: every future DuoFin
  release must be signed with the same key or Android will refuse to install it as an update.
  `build-android.sh` / `build-android.ps1` pick it up automatically. Without it Gradle falls back to
  debug signing, which is only suitable for throwaway local test installs.
- Every DuoFin release must use the same `applicationId` (`io.github.cordless.duofin`, beta:
  `io.github.cordless.duofin.beta`) and the same signing key. This is what prevents the Android
  installer from reporting “App not installed as package conflicts with existing package.” Installing
  DuoFin over a Moonfin install is not attempted because the package ids differ, so both can coexist.
- Bump `version` in `pubspec.yaml` (for example `1.0.1+2`) and push a matching tag (`v1.0.1`) to
  publish a new release; the updater compares semantic versions.

`MOONFIN_TEST_ID_SUFFIX` (for example `.hwtest`) and `DUOFIN_TEST_ID_SUFFIX` still append a suffix to
the application id for local test installs alongside a release build.

### Firebase push (optional)

The upstream `android/app/google-services.json` only contains Moonfin's application IDs. The Google
Services Gradle plugin is skipped unless `DUOFIN_FIREBASE=true` is set, so ordinary builds succeed.
To enable FCM push for DuoFin, create your own Firebase Android app with package
`io.github.cordless.duofin`, replace `android/app/google-services.json`, and build with
`DUOFIN_FIREBASE=true`.

### Windows installer and updates

`build-windows.ps1` produces an Inno Setup installer with its own AppId
(`{7C4F1D2A-9B83-4E6A-A1D5-3F2E8B6C9D41}`), install directory `DuoFin`, executable `duofin.exe`,
and `duofin://` URL scheme registration. The in-app updater downloads the latest
`DuoFin_Windows_v<version>.exe`, starts it detached, and exits so the installer can replace files.

### Deep links and package identity

- Android application ID: `io.github.cordless.duofin` (`io.github.cordless.duofin.beta` for beta).
- Deep links: `duofin://` (the parser still accepts legacy `moonfin://` links for compatibility).
- Android provider authorities derive from `${applicationId}`; the updater FileProvider is
  `${applicationId}.updater`.
- Windows URL scheme: `duofin://`.

## License and credits

DuoFin is free software: you can redistribute it and/or modify it under the terms of the GNU General
Public License as published by the Free Software Foundation, either version 3 of the License, or (at
your option) any later version. See [LICENSE](LICENSE) for the GPLv3 text.

DuoFin is a fork of **Moonfin** by the Moonfin contributors
(https://github.com/Moonfin-Client/Moonfin-Core). DuoFin is not affiliated with or endorsed by the
Moonfin, Jellyfin or Emby projects.

Built on the work of:

- **[Jellyfin Project](https://jellyfin.org/)** and the Jellyfin client contributors
- **[Moonfin contributors](https://github.com/Moonfin-Client/Moonfin-Core)** — the upstream client this fork is based on
- **[MakD](https://github.com/MakD)** — original Jellyfin-Media-Bar concept
- **[MediaLyze](https://github.com/frederikemmer/MediaLyze)** — admin analytics UI inspiration
- Moonbase / Moonfin Plugin (server-side plugin integration)
