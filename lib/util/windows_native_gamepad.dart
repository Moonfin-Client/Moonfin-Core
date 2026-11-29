import 'dart:math' as math;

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

  // Match Android's minimal analog dead zone; the core may apply its own.
  const deadzone = 0.02;
  final magnitude = math.sqrt(x * x + y * y);
  if (magnitude <= deadzone) return (x: 0, y: 0, dpad: 0);
  final scale = ((magnitude - deadzone) / (1 - deadzone)) / magnitude;
  int axis(double value) =>
      (value * scale * 32767).round().clamp(-32767, 32767);
  return (x: axis(x), y: axis(y), dpad: 0);
}
