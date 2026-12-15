import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/focus/input_mode_tracker.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  Future<void> pumpTracker(
    WidgetTester tester, {
    required void Function() onEnter,
    required void Function() onExit,
  }) {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    return tester.pumpWidget(
      MaterialApp(
        home: InputModeTracker(
          child: MouseRegion(
            onEnter: (_) => onEnter(),
            onExit: (_) => onExit(),
            child: const SizedBox(width: 200, height: 200),
          ),
        ),
      ),
    );
  }

  testWidgets(
    'a parked mouse stops hovering after a TV key press and hovers again on the next move',
    (tester) async {
      var entered = 0;
      var exited = 0;
      await pumpTracker(
        tester,
        onEnter: () => entered++,
        onExit: () => exited++,
      );

      final mouse = TestPointer(1, PointerDeviceKind.mouse);
      GestureBinding.instance.handlePointerEvent(
        mouse.hover(const Offset(100, 100)),
      );
      await tester.pump();
      expect(entered, 1);
      expect(exited, 0);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(exited, 1);

      GestureBinding.instance.handlePointerEvent(
        mouse.hover(const Offset(100, 100)),
      );
      await tester.pump();
      expect(entered, 2);
    },
  );

  testWidgets('a wheel turn on a parked cursor brings the mouse back', (
    tester,
  ) async {
    var entered = 0;
    var exited = 0;
    await pumpTracker(tester, onEnter: () => entered++, onExit: () => exited++);

    final mouse = TestPointer(1, PointerDeviceKind.mouse);
    GestureBinding.instance.handlePointerEvent(
      mouse.hover(const Offset(100, 100)),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(exited, 1);

    // The scroll never reaches the mouse tracker, so it gets a synthetic
    // add for the device.
    GestureBinding.instance.handlePointerEvent(
      mouse.scroll(const Offset(0, 100)),
    );
    await tester.pump();
    expect(entered, 2);
  });

  testWidgets(
    'a mouse the system already reported removed is not removed twice',
    (tester) async {
      var entered = 0;
      var exited = 0;
      await pumpTracker(
        tester,
        onEnter: () => entered++,
        onExit: () => exited++,
      );

      final mouse = TestPointer(1, PointerDeviceKind.mouse);
      GestureBinding.instance.handlePointerEvent(
        mouse.hover(const Offset(100, 100)),
      );
      await tester.pump();

      // The system unplugs the mouse before any key press.
      GestureBinding.instance.handlePointerEvent(
        PointerRemovedEvent(
          viewId: tester.view.viewId,
          kind: PointerDeviceKind.mouse,
          device: 1,
          position: const Offset(100, 100),
        ),
      );
      await tester.pump();
      expect(exited, 1);

      // The key press must not send a second removal for that device.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(exited, 1);
    },
  );
}
