import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/windows_native_gamepad.dart';

void main() {
  test('Windows up is libretro negative Y, right is positive X', () {
    expect(windowsNativeStick(0, 1, analog: true), (x: 0, y: -32767, dpad: 0));
    expect(windowsNativeStick(1, 0, analog: true), (x: 32767, y: 0, dpad: 0));
    expect(windowsNativeStick(-1, -1, analog: true), (
      x: -32767,
      y: 32767,
      dpad: 0,
    ));
  });

  test('2% radial dead zone rejects drift and retains small analog input', () {
    expect(windowsNativeStick(.01, .01, analog: true), (x: 0, y: 0, dpad: 0));
    expect(windowsNativeStick(.02, 0, analog: true), (x: 0, y: 0, dpad: 0));
    expect(windowsNativeStick(0, 0, analog: true), (x: 0, y: 0, dpad: 0));
    expect(windowsNativeStick(.1, 0, analog: true).x, 2675);
    expect(windowsNativeStick(.5, 0, analog: true).x, 16049);
    // Both components contribute to the radial dead zone.
    expect(windowsNativeStick(.015, .015, analog: true).x, greaterThan(0));
  });

  test('analog movement preserves direction without snapping', () {
    expect(windowsNativeStick(.8, .6, analog: true), (
      x: 26214,
      y: -19660,
      dpad: 0,
    ));
    final nearCardinal = windowsNativeStick(.9, .1, analog: true);
    expect(nearCardinal.x, greaterThan(nearCardinal.y.abs()));
    expect(nearCardinal.y, lessThan(0));
  });

  test('digital cores retain the 50% D-pad fallback', () {
    expect(windowsNativeStick(0, 1, analog: false), (x: 0, y: 0, dpad: 1 << 4));
    expect(
      windowsNativeStick(.5, -.5, analog: false).dpad,
      (1 << 5) | (1 << 7),
    );
    expect(
      windowsNativeStick(-.5, .5, analog: false).dpad,
      (1 << 4) | (1 << 6),
    );
    expect(windowsNativeStick(.49, -.49, analog: false), (x: 0, y: 0, dpad: 0));
  });

  test('invalid values cannot escape the libretro axis range', () {
    expect(windowsNativeStick(double.nan, double.infinity, analog: true), (
      x: 0,
      y: 0,
      dpad: 0,
    ));
    expect(windowsNativeStick(2, -2, analog: true), (
      x: 32767,
      y: 32767,
      dpad: 0,
    ));
  });
}
