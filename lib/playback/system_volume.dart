import 'dart:async';

import 'package:flutter/services.dart';
import 'package:volume_controller/volume_controller.dart';

import '../util/platform_detection.dart';

final _iosVolume = const EventChannel('moonfin/system_volume')
    .receiveBroadcastStream()
    .map((volume) => (volume as num).toDouble());

/// Follows the device volume for the player's volume controls. On iOS the app
/// reports it natively, because volume_controller's listener switches the
/// audio session to mix with others, which hands Now Playing and the headphone
/// and Control Center controls to another app.
StreamSubscription<double> listenToSystemVolume(
  void Function(double volume) onChanged,
) {
  if (PlatformDetection.isIOS) {
    unawaited(VolumeController.instance.getVolume().then(onChanged));
    return _iosVolume.listen(onChanged);
  }
  return VolumeController.instance.addListener(onChanged);
}

/// Sets the device volume. On iOS the app does it natively, because
/// volume_controller leaves a view behind that keeps iOS's own volume slider
/// from showing for the volume buttons.
Future<void> setSystemVolume(double volume) => PlatformDetection.isIOS
    ? const MethodChannel('moonfin/ios_volume').invokeMethod('set', volume)
    : VolumeController.instance.setVolume(volume);
