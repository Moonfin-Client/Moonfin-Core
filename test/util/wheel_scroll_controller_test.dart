import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/wheel_scroll_controller.dart';

void main() {
  const frame = Duration(milliseconds: 16);
  final linuxAndWindows = TargetPlatformVariant({
    TargetPlatform.linux,
    TargetPlatform.windows,
  });

  late WheelScrollController controller;

  Future<void> pumpList(WidgetTester tester) async {
    controller = WheelScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: ListView.builder(
          controller: controller,
          itemExtent: 100,
          itemCount: 30,
          itemBuilder: (_, i) => const SizedBox.expand(),
        ),
      ),
    );
  }

  Future<void> wheel(WidgetTester tester, double dy) => tester.sendEventToBinding(
    PointerScrollEvent(
      position: tester.getCenter(find.byType(ListView)),
      scrollDelta: Offset(0, dy),
    ),
  );

  testWidgets('a notch glides the full distance', (tester) async {
    await pumpList(tester);
    await wheel(tester, 53);
    expect(controller.offset, 0);
    expect(controller.glideTarget, 53);

    final steps = <double>[];
    var last = 0.0;
    for (var i = 0; i < 20; i++) {
      await tester.pump(frame);
      steps.add(controller.offset - last);
      last = controller.offset;
    }
    expect(steps.every((s) => s >= 0 && s < 25), isTrue, reason: '$steps');
    expect(controller.offset, 53);
    expect(controller.glideTarget, isNull);
  }, variant: linuxAndWindows);

  testWidgets('a fast spin moves on every frame and keeps the total', (
    tester,
  ) async {
    await pumpList(tester);
    await wheel(tester, 53);
    await tester.pump(frame);
    for (var i = 1; i < 10; i++) {
      final before = controller.offset;
      await wheel(tester, 53);
      await tester.pump(frame);
      expect(controller.offset, greaterThan(before));
    }
    await tester.pumpAndSettle();
    expect(controller.offset, 530);
  }, variant: linuxAndWindows);

  testWidgets('a steady spin keeps an even speed', (tester) async {
    await pumpList(tester);
    final steps = <double>[0];
    var last = 0.0;
    for (var i = 0; i < 40; i++) {
      if (i % 4 == 0) await wheel(tester, 53);
      await tester.pump(frame);
      steps.add(controller.offset - last);
      last = controller.offset;
    }
    for (var i = 1; i < steps.length; i++) {
      expect((steps[i] - steps[i - 1]).abs(), lessThan(8), reason: '$steps');
    }
    await tester.pumpAndSettle();
    expect(controller.offset, 530);
  }, variant: linuxAndWindows);

  testWidgets('a reversal turns back within two frames', (tester) async {
    await pumpList(tester);
    for (var i = 0; i < 5; i++) {
      await wheel(tester, 53);
      await tester.pump(frame);
      await tester.pump(frame);
    }
    final turned = controller.offset;
    await wheel(tester, -53);
    await tester.pump(frame);
    final peak = controller.offset;
    await tester.pump(frame);
    expect(controller.offset, lessThan(peak));
    await tester.pumpAndSettle();
    expect(controller.offset, closeTo(turned - 53, 0.01));
  }, variant: linuxAndWindows);

  testWidgets('it stops at both ends', (tester) async {
    await pumpList(tester);
    await wheel(tester, 99999);
    await tester.pumpAndSettle();
    expect(controller.offset, controller.position.maxScrollExtent);
    await wheel(tester, -99999);
    await tester.pumpAndSettle();
    expect(controller.offset, 0);
  }, variant: linuxAndWindows);

  testWidgets('a small step moves at once, but adds to a running glide', (
    tester,
  ) async {
    await pumpList(tester);
    await wheel(tester, 6);
    expect(controller.offset, 6);
    await wheel(tester, 53);
    await tester.pump(frame);
    await tester.pump(frame);
    await wheel(tester, 6);
    await wheel(tester, -2);
    await tester.pumpAndSettle();
    expect(controller.offset, 63);
  }, variant: linuxAndWindows);

  testWidgets('a layout correction stays during a glide', (tester) async {
    await pumpList(tester);
    controller.jumpTo(500);
    await wheel(tester, -53);
    await tester.pump(frame);
    await tester.pump(frame);
    controller.position.correctBy(100);
    await tester.pumpAndSettle();
    expect(controller.offset, 547);
  }, variant: linuxAndWindows);

  testWidgets('reduced motion keeps the jump', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );
    await pumpList(tester);
    await wheel(tester, 53);
    expect(controller.offset, 53);
  }, variant: linuxAndWindows);

  testWidgets("other platforms keep Flutter's own position", (tester) async {
    await pumpList(tester);
    expect(controller.position.runtimeType, ScrollPositionWithSingleContext);
    await wheel(tester, 53);
    expect(controller.offset, 53);
  }, variant: TargetPlatformVariant.all(excluding: linuxAndWindows.values));
}
