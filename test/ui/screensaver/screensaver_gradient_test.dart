import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/screensaver/screensaver_gradient_backdrops.dart';

void main() {
  testWidgets('an animated backdrop fills the screen and keeps moving', (
    tester,
  ) async {
    await tester.pumpWidget(
      const AnimatedGradientBackdrop(backdrop: ScreensaverBackdrop.aurora),
    );

    Future<List<int>> corners() async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byType(RepaintBoundary),
      );
      return (await tester.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = await image.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        final last = image.width * image.height - 1;
        final pixels = [
          for (final i in [0, image.width - 1, last - image.width + 1, last])
            bytes!.getUint32(i * 4),
        ];
        image.dispose();
        return pixels;
      }))!;
    }

    final before = await corners();
    expect(before.map((rgba) => rgba & 0xFF), everyElement(0xFF));

    await tester.pump(const Duration(seconds: 4));
    expect(await corners(), isNot(before));
  });
}
