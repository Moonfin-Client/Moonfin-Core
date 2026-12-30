import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/settings/preview_run_out.dart';

void main() {
  const size = Size(100, 50);
  const insets = EdgeInsets.fromLTRB(100, 25, 0, 25);

  test('a gradient keeps its place on the screen it was made for', () {
    final across = runOutGradient(
      const LinearGradient(colors: [Colors.black, Colors.white]),
      size,
      insets,
    ) as LinearGradient;
    expect(across.begin, Alignment.centerLeft);
    expect(across.stops, [0.5, 1]);

    final up = runOutGradient(
      const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [Colors.black, Colors.white],
        stops: [0, 0.5],
      ),
      size,
      insets,
    ) as LinearGradient;
    expect(up.stops, [0.25, 0.5]);

    final round = runOutGradient(
      const RadialGradient(
        center: Alignment.topLeft,
        radius: 1,
        colors: [Colors.black, Colors.white],
      ),
      size,
      insets,
    ) as RadialGradient;
    expect(round.center, const Alignment(0, -0.5));
    // 50 on the screen's short side, 100 on the display's.
    expect(round.radius, 0.5);
  });

  testWidgets('scenery reaches the display only inside a preview', (
    tester,
  ) async {
    Widget scenery({EdgeInsets? insets}) {
      const box = Center(
        child: SizedBox(
          width: 100,
          height: 50,
          child: PreviewRunOut(
            right: false,
            child: ColoredBox(color: Colors.red),
          ),
        ),
      );
      return insets == null
          ? box
          : PreviewBleed(insets: insets, screen: size, child: box);
    }

    await tester.pumpWidget(scenery());
    expect(tester.getSize(find.byType(ColoredBox)), size);

    await tester.pumpWidget(scenery(insets: const EdgeInsets.all(20)));
    expect(tester.getSize(find.byType(ColoredBox)), const Size(120, 90));
  });
}
