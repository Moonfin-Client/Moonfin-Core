import 'dart:math' as math;

import 'native_controller_mapping.dart';

/// Converts gamepads' Windows coordinates (positive Y is up) to libretro
/// coordinates (positive Y is down). Keep both components together when
/// applying the radial dead zone and direction snapping.
({int x, int y, int dpad}) windowsNativeStick(
  double rawX,
  double rawY,
  StickSnapMode snap, {
  required bool analog,
}) {
  var x = rawX.isFinite ? rawX.clamp(-1.0, 1.0) : 0.0;
  var y = rawY.isFinite ? -rawY.clamp(-1.0, 1.0) : 0.0;
  final magnitude = math.sqrt(x * x + y * y);
  const deadzone = 0.15;
  if (magnitude <= deadzone) return (x: 0, y: 0, dpad: 0);

  if (snap == StickSnapMode.fourWay) {
    if (x.abs() >= y.abs()) {
      y = 0;
    } else {
      x = 0;
    }
  } else if (snap == StickSnapMode.eightWay) {
    // tan(pi / 8): the boundary between a cardinal and a diagonal sector.
    const boundary = 0.4142135623730951;
    if (y.abs() <= x.abs() * boundary) {
      y = 0;
    } else if (x.abs() <= y.abs() * boundary) {
      x = 0;
    } else {
      x = x.sign * magnitude / math.sqrt2;
      y = y.sign * magnitude / math.sqrt2;
    }
  }

  if (!analog) {
    // Retain the desktop D-pad threshold for digital-only cores.
    var mask = 0;
    if (x <= -0.5) mask |= 1 << 6;
    if (x >= 0.5) mask |= 1 << 7;
    if (y <= -0.5) mask |= 1 << 4;
    if (y >= 0.5) mask |= 1 << 5;
    return (x: 0, y: 0, dpad: mask);
  }

  final scale = ((magnitude - deadzone) / (1 - deadzone)) / magnitude;
  int axis(double value) =>
      (value * scale * 32767).round().clamp(-32767, 32767);
  return (x: axis(x), y: axis(y), dpad: 0);
}
