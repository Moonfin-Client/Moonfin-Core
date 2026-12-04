import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    PlatformDetection.setTvMode(false);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  });

  test('game pad navigation is on by default on an Android TV', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setTvMode(true);
    expect(UserPreferences.defaultGamepadNavigation(), isTrue);
  });

  test('it stays off on an Android phone or tablet', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setTvMode(false);
    expect(UserPreferences.defaultGamepadNavigation(), isFalse);
  });

  test('it stays off on desktop, even with the TV layout', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    expect(UserPreferences.defaultGamepadNavigation(), isFalse);
  });
}
