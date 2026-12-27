import 'package:flutter/foundation.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../util/platform_detection.dart';
import 'preview_mode_io.dart'
    if (dart.library.js_interop) 'preview_mode_web.dart'
    as impl;

enum PreviewSource { sample, library }

/// The theme editor's preview: Moonfin Web inside the editor's frame, opened
/// with `?themePreview=1`. It is off everywhere else, including a web page
/// opened with the flag but not framed.
abstract final class PreviewMode {
  static bool _active = false;
  static bool get active => _active;

  static InterfaceLayout _layout = InterfaceLayout.tv;
  static InterfaceLayout get layout => _layout;

  /// The profile as the theme editor and SCHEMA.md name it.
  static String get profile => switch (_layout) {
    InterfaceLayout.phone => 'mobile',
    InterfaceLayout.desktop => 'desktop',
    _ => 'tv',
  };

  static PreviewSource _source = PreviewSource.library;
  static PreviewSource get source => _source;

  /// Turns preview mode on when the page asks for it inside a frame, and from
  /// then on keeps every preference write in memory.
  static Future<void> init() async {
    final query = impl.framedQuery();
    if (query == null || query['themePreview'] != '1') return;
    activate(query);
    await isolatePreferences();
  }

  @visibleForTesting
  static void activate(Map<String, String> query) {
    _active = true;
    _layout = switch (query['profile']) {
      'mobile' => InterfaceLayout.phone,
      'desktop' => InterfaceLayout.desktop,
      _ => InterfaceLayout.tv,
    };
    _source = query['source'] == 'sample'
        ? PreviewSource.sample
        : PreviewSource.library;
  }

  @visibleForTesting
  static void reset() {
    _active = false;
    _layout = InterfaceLayout.tv;
    _source = PreviewSource.library;
  }

  /// Swaps the preferences store for an in-memory copy, so a saved session
  /// still restores but no write reaches the browser. Has to run before
  /// anything calls `SharedPreferences.getInstance`.
  static Future<void> isolatePreferences() async {
    final stored = await SharedPreferencesStorePlatform.instance.getAll();
    SharedPreferencesStorePlatform.instance =
        InMemorySharedPreferencesStore.withData({
          ...stored,
          // Read before dependency injection, which is why it goes in here.
          'flutter.pref_interface_layout': _layout.name,
        });
  }
}
