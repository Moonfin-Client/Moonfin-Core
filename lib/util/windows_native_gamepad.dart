import 'dart:math' as math;

/// Matches Android's minimal analog dead zone. The core may apply its own.
const nativeStickDeadZone = 0.02;

/// Converts gamepads' Windows coordinates (positive Y is up) to libretro
/// coordinates (positive Y is down). Keep both components together when
/// applying the radial dead zone.
({int x, int y, int dpad}) windowsNativeStick(
  double rawX,
  double rawY, {
  required bool analog,
}) {
  final x = rawX.isFinite ? rawX.clamp(-1.0, 1.0) : 0.0;
  final y = rawY.isFinite ? -rawY.clamp(-1.0, 1.0) : 0.0;

  if (!analog) {
    // Retain the desktop D-pad threshold for digital-only cores.
    var mask = 0;
    if (x <= -0.5) mask |= 1 << 6;
    if (x >= 0.5) mask |= 1 << 7;
    if (y <= -0.5) mask |= 1 << 4;
    if (y >= 0.5) mask |= 1 << 5;
    return (x: 0, y: 0, dpad: mask);
  }

  final magnitude = math.sqrt(x * x + y * y);
  if (magnitude <= nativeStickDeadZone) return (x: 0, y: 0, dpad: 0);
  final scale =
      ((magnitude - nativeStickDeadZone) / (1 - nativeStickDeadZone)) /
      magnitude;
  int axis(double value) =>
      (value * scale * 32767).round().clamp(-32767, 32767);
  return (x: axis(x), y: axis(y), dpad: 0);
}
