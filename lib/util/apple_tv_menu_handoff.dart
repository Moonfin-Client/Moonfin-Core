import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

/// Tells the Apple TV runner whether Menu should go straight to tvOS.
class AppleTvMenuHandoff {
  AppleTvMenuHandoff._();

  static const MethodChannel _channel = MethodChannel('moonfin/appletv_system');

  static bool? _sent;

  /// Whether the runner found the engine's Menu recognizer to hand off.
  static bool available = false;

  /// Sends [handOff] whenever it changes, checked after every frame.
  static void install(bool Function() handOff) {
    SchedulerBinding.instance.addPersistentFrameCallback((_) {
      final value = handOff();
      if (value == _sent) return;
      _sent = value;
      unawaited(
        _channel
            .invokeMethod<bool>('setMenuHandoff', value)
            .then((found) => available = found ?? false)
            .catchError((_) => available = false),
      );
    });
  }
}
