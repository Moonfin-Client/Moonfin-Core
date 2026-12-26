import 'dart:io';

import 'package:flutter/services.dart';

/// Native bridge for installing a downloaded DuoFin APK.
///
/// The Android side exposes `duofin/updater`: it reports whether this app may
/// request package installs, opens that system settings page, and starts the
/// system installer with a FileProvider content URI. Keeping it behind this
/// small wrapper makes the failure modes testable and never crashes a build
/// that lacks the channel (widget tests, non-Android platforms).
class AndroidApkInstaller {
  const AndroidApkInstaller._();

  static const MethodChannel _channel = MethodChannel('duofin/updater');

  static bool get isSupported => Platform.isAndroid;

  static Future<bool> canRequestPackageInstalls() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('canInstallPackages') ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> openInstallSettings() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('openInstallSettings') ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> installApk(String path) async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('installApk', {'path': path}) ??
          false;
    } catch (_) {
      return false;
    }
  }
}
