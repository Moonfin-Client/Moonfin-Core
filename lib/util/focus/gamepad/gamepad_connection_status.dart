import 'package:flutter/foundation.dart';

/// Whether a game controller is currently available to drive the UI.
///
/// Fed by three paths so every platform agrees:
/// * the `gamepads` plugin's connection stream (Windows, Linux, macOS, web),
/// * Android's native InputManager listener over [AndroidGamepadChannel],
/// * any real key event tagged as gamepad/joystick/directionalPad.
///
/// The setup wizard and other controller-aware screens listen to this to show
/// a clear connection status and to refresh when a pad is hot-plugged.
class GamepadConnectionStatus {
  GamepadConnectionStatus._();

  /// True while at least one usable controller is attached.
  static final ValueNotifier<bool> connected = ValueNotifier<bool>(false);

  /// Changes every time controller input arrives, so a screen can show the
  /// "use the controller now" hint only after it has actually been used.
  static final ValueNotifier<int> inputTick = ValueNotifier<int>(0);

  static void setConnected(bool value) {
    if (connected.value == value) return;
    connected.value = value;
  }

  static void markInput() {
    if (!connected.value) connected.value = true;
    inputTick.value++;
  }
}
