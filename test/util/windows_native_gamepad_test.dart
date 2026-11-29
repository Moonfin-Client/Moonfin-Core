import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/native_controller_mapping.dart';
import 'package:moonfin/util/windows_native_gamepad.dart';

void main() {
  test('Windows up is libretro negative Y, right is positive X', () {
    expect(windowsNativeStick(0, 1, StickSnapMode.off, analog: true), (
      x: 0,
      y: -32767,
      dpad: 0,
    ));
    expect(windowsNativeStick(1, 0, StickSnapMode.off, analog: true), (
      x: 32767,
      y: 0,
      dpad: 0,
    ));
    expect(windowsNativeStick(-1, -1, StickSnapMode.off, analog: true), (
      x: -32767,
      y: 32767,
      dpad: 0,
    ));
  });

  test('radial deadzone rejects drift and retains partial analog movement', () {
    expect(windowsNativeStick(.1, .1, StickSnapMode.off, analog: true), (
      x: 0,
      y: 0,
      dpad: 0,
    ));
    final slow = windowsNativeStick(.3, 0, StickSnapMode.off, analog: true);
    final fast = windowsNativeStick(.7, 0, StickSnapMode.off, analog: true);
    expect(slow.x, greaterThan(0));
    expect(fast.x, greaterThan(slow.x));
    expect(fast.x, lessThan(32767));
    expect(windowsNativeStick(0, 0, StickSnapMode.off, analog: true), (
      x: 0,
      y: 0,
      dpad: 0,
    ));
  });

  test('snap off preserves direction; four/eight-way constrain it', () {
    final free = windowsNativeStick(.8, .6, StickSnapMode.off, analog: true);
    final four = windowsNativeStick(
      .8,
      .6,
      StickSnapMode.fourWay,
      analog: true,
    );
    final eight = windowsNativeStick(
      .8,
      .6,
      StickSnapMode.eightWay,
      analog: true,
    );
    expect(free.x, greaterThan(free.y.abs()));
    expect(free.y, lessThan(0));
    expect(four.x, greaterThan(0));
    expect(four.y, 0);
    expect(eight.x, -eight.y);
    expect(
      windowsNativeStick(.9, .1, StickSnapMode.eightWay, analog: true).y,
      0,
    );
  });

  test(
    'digital cores retain D-pad fallback without analog or diagonal leakage',
    () {
      expect(windowsNativeStick(0, 1, StickSnapMode.off, analog: false), (
        x: 0,
        y: 0,
        dpad: 1 << 4,
      ));
      expect(
        windowsNativeStick(.9, .7, StickSnapMode.off, analog: false).dpad,
        (1 << 4) | (1 << 7),
      );
      expect(
        windowsNativeStick(.9, .7, StickSnapMode.fourWay, analog: false).dpad,
        1 << 7,
      );
      expect(
        windowsNativeStick(.3, 0, StickSnapMode.off, analog: false).dpad,
        0,
      );
    },
  );

  test('invalid values cannot escape the libretro axis range', () {
    expect(
      windowsNativeStick(
        double.nan,
        double.infinity,
        StickSnapMode.off,
        analog: true,
      ),
      (x: 0, y: 0, dpad: 0),
    );
    expect(windowsNativeStick(2, -2, StickSnapMode.off, analog: true), (
      x: 32767,
      y: 32767,
      dpad: 0,
    ));
  });
}
