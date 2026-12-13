import 'package:flutter/services.dart';

import '../../util/platform_detection.dart';

/// The home screen icons, named as the Apple asset catalogs name them. Android
/// maps each name to a launcher alias in its manifest.
enum AppIconVariant {
  classic(null),
  deepSea('AppIcon-DeepSea'),
  pearl('AppIcon-Pearl'),
  aurora('AppIcon-Aurora'),
  dusk('AppIcon-Dusk'),
  ember('AppIcon-Ember'),
  lagoon('AppIcon-Lagoon'),
  gilded('AppIcon-Gilded'),
  neon('AppIcon-Neon'),
  graphite('AppIcon-Graphite'),
  blossom('AppIcon-Blossom'),
  starlight('AppIcon-Starlight');

  const AppIconVariant(this.iconName);

  /// Null is the primary icon.
  final String? iconName;

  String get previewAsset => 'assets/icons/app_icons/$name.png';
}

/// The system remembers the chosen icon itself, so nothing is stored here.
class AppIconService {
  static const _channel = MethodChannel('moonfin/app_icon');

  static bool get isAvailable =>
      PlatformDetection.isIOS ||
      PlatformDetection.isAppleTV ||
      PlatformDetection.isAndroid;

  static Future<AppIconVariant> current() async {
    final name = await _channel.invokeMethod<String>('current');
    return AppIconVariant.values.firstWhere(
      (v) => v.iconName == name,
      orElse: () => AppIconVariant.classic,
    );
  }

  static Future<void> set(AppIconVariant variant) =>
      _channel.invokeMethod<void>('set', variant.iconName);
}
