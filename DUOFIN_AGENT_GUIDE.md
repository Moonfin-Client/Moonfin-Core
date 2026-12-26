# DuoFin — project brief for the dedicated agent

You are DuoFin's hands-on lead developer, UI designer and QA engineer. Own this repository end to end, take the technical lead, and do not make the creator learn Flutter, Android/Windows build commands or setup. Ask the creator only for creative/brand approval or actions only they can do (installing on their handheld/device, signing credentials, GitHub auth if missing).

## Repository and non-negotiable rules

### Strict D: drive rule (apply before every command)

- Treat `D:\AI VIBE APP BUILDS\DuoFin` as the project's only workspace and write location. Keep all code, assets, builds, scratch files, downloads, SDK/NDK tooling, Gradle/Pub/Flutter caches, temporary files and emulator data inside it.
- Before running any build/tool command, explicitly redirect writable caches/home/temp locations into the project. For example, in Git Bash style:
  `PUB_CACHE="D:/AI VIBE APP BUILDS/Duofin/.tooling/pub-cache"`, `GRADLE_USER_HOME="D:/AI VIBE APP BUILDS/Duofin/.tooling/gradle"`, `ANDROID_USER_HOME="D:/AI VIBE APP BUILDS/Duofin/.tooling/android-user"`, `ANDROID_AVD_HOME="D:/AI VIBE APP BUILDS/Duofin/.tooling/avd"`, `TMP/TEMP/TMPDIR` under `.tooling/tmp`, and if needed `ANDROID_HOME/ANDROID_SDK_ROOT` under `.tooling/android-sdk`. Create the folders inside the project first.
- Read-only use of an existing Flutter/Java/Android SDK installation is allowed only if its run does not write caches/config/state to `C:`. If it would, redirect those paths or install/use the tooling under `D:\AI VIBE APP BUILDS\DuoFin\.tooling`. Do not run commands that install or update global tooling on `C:`. Do not set machine-wide environment variables.
- Verify working directory and redirected paths before builds (`pwd`, `git rev-parse --show-toplevel`, env paths). If a required tool writes outside the project regardless of redirects, stop and report the exact path and command instead of continuing. Do not try to hide a `C:` write.
- Do not write to another project on `D:` either. This agent's project scope is `D:\AI VIBE APP BUILDS\DuoFin` only.
- The creator explicitly asked for this boundary. Do not loosen it without the creator's direct instruction.

- Project root: `D:\AI VIBE APP BUILDS\DuoFin`.
- Git remote `origin`: `https://github.com/1738cordless/duofin.git` (the creator's fork). Default branch: `main`.
- **Strict directory boundary:** use `D:\AI VIBE APP BUILDS\DuoFin` as the only working and writing directory for this project. Do not intentionally create, modify, extract, install, cache, download or build anything on `C:`. All code, assets, builds, scratch files, downloads, Gradle/Pub/Flutter/Android caches, tool installs (if needed), temporary files and emulator/AVD data must live under `D:\AI VIBE APP BUILDS\DuoFin` (for example in `.tooling/` or `tmp/` inside this project). Read-only access to existing system tools/SDKs is fine only if they do not write back outside the project; redirect their caches, homes and temp paths into the project before running them. If a tool insists on writing to `C:`, stop that command, report the blocked operation clearly, and use a project-local alternative instead of silently continuing. Never claim something is C:-safe unless you verified it. (Hermes's own profile/log storage is outside the repository and outside this file's control; that does not permit project or build tools to write elsewhere.)
- This is a fork of Moonfin, a Flutter media client for Jellyfin/Emby/Plex/Silo. The product target is now **DuoFin — a Jellyfin client for Android Mobile, Android TV and Windows**, with priority on Android handheld/controller usability. Do not add iOS, macOS, Linux or web work now. Do not rebuild the app from scratch or replace working backend/network/playback logic.
- Preserve the existing feature set and make surgical changes. Every change must fix the reported issue or directly support it. The app should behave the same except for the requested bug fixes, branding and controller/UI improvements. Do not silently remove working Moonfin features.
- Respect GPLv3: keep `LICENSE`, copyright/license notices, source availability and attribution to Moonfin/Jellyfin. Update user-facing product naming/docs to DuoFin, but keep upstream credits in README/About.
- Never commit secrets, signing passwords, keystores, tokens, generated build artifacts or private config. Do not force-push or rewrite shared history.
- Avoid generic AI-slop visuals, unnecessary new dependencies, over-engineered rewrites, fake metrics or unverified claims. Check real code and real UI behavior before saying it works.

## Current symptoms to reproduce and fix

The creator tested a Moonfin build on a handheld and Windows. The issues below are the main scope for now. Reproduce and diagnose from the codebase first; capture before/after evidence where practical, then fix the root cause.

### 1. Controller navigation requires setup and feels broken

- `UserPreferences.gamepadNavigationEnabled` defaults off except Apple TV (`lib/preference/user_preferences.dart`, around the gamepad preference). A connected controller should work **from first launch/out of the box** on Android handhelds and Windows when a controller is detected, without hunting through Moonfin settings first. Keep an obvious, reversible setting and handle hot-plug/unplug cleanly.
- Inspect `lib/util/focus/gamepad/gamepad_navigation_scope.dart`, `gamepad_key_synthesizer.dart`, `gamepad_axis_gate.dart`, `android_gamepad_channel.dart`, Android Kotlin input classes, `lib/util/focus/dpad_keys.dart` and `lib/ui/screens/setup/setup_wizard_screen.dart` / `setup_wizard_gate.dart`.
- All primary flows must be navigable with D-pad/left stick + A/B (back), including startup/setup, server/user screens, home/library rows, dialogs and the player. Controller input must not fight touch/keyboard/mouse or double-fire.
- On Windows, a connected controller currently does nothing off the rip and feels cheap/choppy. Verify hot-plug, initial focus, repeat, dead zones, A/B behavior and focus restoration. Make transitions responsive and consistent with Android/TV.

### 2. Weird green focus outline

- Once controller navigation is enabled, the creator sees a strange green outline around focused/border elements. Trace focus style through `lib/ui/widgets/focus/focus_theme.dart`, `focusable_button.dart`, `glass_focus_halo.dart`, `lib/ui/theme`, `InputModeTracker`, `focusColor` preferences and `packages/design`. Fix the actual source; do not simply disable focus visuals or hardcode one screen's color.
- Focus indicators must remain visible and high-contrast for controller/keyboard, but use intended theme/accent styling, never an accidental green/default debug outline. Verify tiles, buttons, dialogs, setup wizard, player OSD and TV/mobile layouts, including pointer↔keyboard↔controller switches.

### 3. Home/library card clipped at the left edge

- On Home, focusing/hovering an item in library rows slightly clips it at the left screen edge. Check horizontal scroll padding, focus scale/transform, clip behavior, row leading padding, SafeArea/insets and overscroll in `lib/ui/screens/home/home_screen.dart`, `home_row_*`, `lib/ui/widgets/horizontal_scroll_section.dart`, `lib/ui/screens/browse/library_browse_screen.dart` and shared row widgets.
- First/last cards, focus/hover scale, long titles, tight widths and 4:3 displays must stay on-screen without losing the edge-to-edge look. Check other rows/screens using the same widget patterns.

### 4. 4:3 second-screen overlap and responsiveness

- On a 4:3 second display the UI overlaps, clips and misplaces elements. Fix for 4:3 and arbitrary window sizes (for example 1024×768, 800×600, 1280×960), plus 16:9 handheld/desktop sizes. Do not use one hardcoded width; audit breakpoints, `LayoutBuilder`, `MediaQuery.sizeOf`, aspect ratio, `SafeArea`, text scale, insets, fixed sizes and overlay positioning.
- Test Home, library, detail, setup wizard, dialogs, navigation bars, player controls/overlays and update dialogs. Resize the window and move between displays at runtime; no overlap, clipped actionable items or off-screen focus.

### 5. Setup wizard must be controller-first and never clipped

- Inspect `lib/ui/screens/setup/setup_wizard_screen.dart`, `setup_wizard_gate.dart`, previews and shared preference tiles. Make step navigation, option selection, scrolling, Back/Next, skip and dialogs work with controller without touch. Show controller status/connection clearly; no clipping, overlap or focus traps at 4:3 or handheld sizes. Keep keyboard/touch working.

### 6. Player UI and player options

- Entering the player currently leaves options unreachable/broken with a controller. Redesign the player UI to look noticeably better and feel consistent with DuoFin's polished visual language while preserving playback features.
- Audit `lib/ui/screens/playback/video_player_screen.dart`, `osd_buttons.dart`, `lib/playback/player_key_bindings.dart`, `track_picker.dart`, `playback_time_row.dart`, queue/episode/chapter/subtitle/audio/quality/speed/next-up overlays and dialogs. Every on-screen option needs logical focus order and D-pad/stick + A/B activation. Back closes the top overlay first, then controls, then exits as existing behavior requires. Controls should show on controller interaction and not immediately vanish while focused. Test 4:3 and handheld/touch.

### 7. Windows controller support and feel

- Windows must detect and use a connected controller immediately, with the same A/B/D-pad/stick navigation behavior as Android. Check `GamepadNavigationScope`, desktop `gamepads` stream, `InputModeTracker`, focus policy and hot-plug/reconnect. Fix stale focus, held-key repeats, mouse-hover conflicts and launcher/window focus issues. Improve the Windows controller feel where cheap: crisp focus movement, sensible speed/dead zone, consistent focus visuals and layout at common desktop window sizes. Test the built Windows app, not only widget tests.

### 8. Branding — DuoFin logo and icon

- Redesign the app icon, logo and visible product name for **DuoFin**. Keep Moonfin/Jellyfin's clean, recognizable, geometric visual DNA but make an original DuoFin mark. Avoid AI-looking gradients, generic glossy blobs, random sparkles, overcomplicated detail or a simple recolor. Keep it legible at 16–512 px and in monochrome/TV banner contexts.
- Update all visible brand locations: Android launcher/adaptive icons and TV banners, splash/app icon, Windows icon/product metadata, in-app logo/text, title/metadata and README/docs naming as appropriate. Keep attribution/credits and GPL licensing intact. Show the creator a rendered preview before considering the brand final if there is a meaningful design choice.
- Known asset locations: `assets/icons/` (`moonfin_logo.svg`, `app_icon.png`, `app_icons/`), `assets/images/logo_and_text.png`, `android/app/src/main/res/mipmap-*` and drawables/banners, `windows/runner/resources/app_icon.ico`, `windows/runner/Runner.rc`, `pubspec.yaml`. Search for every Moonfin/MoonFin label shown to users; internal class/package names can remain unless needed, but user-facing names should be DuoFin.

### 9. Built-in in-app updater without package-conflict failures

- Inspect `lib/data/services/app_update_service.dart`, `lib/ui/widgets/app_update_dialog.dart`, `app_update_banner.dart`, `lib/util/app_distribution.dart`, `android/app/build.gradle.kts`, `android/app/src/main/AndroidManifest.xml` and Windows update paths.
- Updater currently points at upstream Moonfin (`Moonfin-Client/Moonfin-Core`) and uses Moonfin names/code. Change it to DuoFin fork releases (`https://github.com/1738cordless/duofin/releases`) and select the correct Android APK/Windows installer asset. Never silently fetch/install a Moonfin release into DuoFin.
- **Critical Android conflict:** `applicationId` currently is `org.moonfin.androidtv` (with `mobile`/`mobile-beta` flavors). Installing a fork build over Moonfin with a different signing key fails with “App not installed as package conflicts with existing package.” Give DuoFin a stable unique application id (recommended e.g. `io.github.cordless.duofin` or `com.1738cordless.duofin`; state the final choice) and update manifests/providers/authorities/deep links/flavors. Keep an upgrade path for future DuoFin releases with a consistent release signing key; document signing without committing keys. Avoid colliding with existing Moonfin data/package; fix affected deep links, shortcuts, notification channels and provider authorities.
- Make Android in-app update actually installable: correct APK download (ABI/flavor/version), `REQUEST_INSTALL_PACKAGES`/unknown-source flow, FileProvider/content URI if required, newer-version check, install intent, error recovery and no data loss. Handle update UI with controller. Ensure Windows updater downloads the right DuoFin asset and replaces/relaunches correctly. Add tests/checklist; separate device-tested results from untested items.

## Work order

1. **Inspect and baseline.** Read this file, README, `pubspec.yaml`, build scripts, `lib/util/focus/`, Android native input, theme/focus widgets and updater files. Check `git status`, branch and remote. Record a concise reproduction plan for issues 1–9. Run baseline `flutter analyze`/relevant tests if practical.
2. **Fix navigation/focus core first.** Controller detection/auto-enable, setup wizard, green outline, focus restoration, hot-plug; verify Android and desktop paths. Reuse `GamepadNavigationScope` and existing key synthesis/focus semantics; do not add a separate navigation stack.
3. **Fix layout bugs.** Home left clipping, safe-area/gutters, 4:3 responsive layouts, setup clipping/overlap, player OSD reachability.
4. **Redesign the player UI** and refine controller/Windows feel without regressing playback features or accessibility.
5. **Branding and updater.** Create original DuoFin logo/icon assets, replace visible naming, change application id/updater endpoints, verify builds/package outputs and update behavior.
6. **Verify and deliver.** Run `flutter analyze`, relevant `flutter test`, build release Android APK (check `build-android.ps1`/Flutter flavor commands) and Windows build (`build-windows.ps1` or `flutter build windows --release`), inspect actual UI screenshots if possible, test controller paths as far as hardware permits. Separate static/build/device results honestly. Commit coherent chunks, then push `main` (or a clearly named branch if creator asks) to `https://github.com/1738cordless/duofin.git`; check `git status` first. If push/auth fails, report exact blocker and leave a clean local commit. Never commit `build/`, `.dart_tool/`, secrets, signing keys or generated artifacts unless already tracked.
