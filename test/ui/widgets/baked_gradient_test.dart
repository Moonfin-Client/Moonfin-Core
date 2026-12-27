import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/baked_gradient.dart';

void main() {
  Future<List<Color>> paintAt(
    WidgetTester tester,
    Gradient gradient,
    List<Offset> points,
  ) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: key,
            child: SizedBox(
              width: 300,
              height: 200,
              child: BakedGradient(gradient: gradient),
            ),
          ),
        ),
      ),
    );
    return (await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final bytes = (await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      ))!;
      Color at(Offset p) {
        final i = (p.dy.toInt() * image.width + p.dx.toInt()) * 4;
        return Color.fromARGB(
          bytes.getUint8(i + 3),
          bytes.getUint8(i),
          bytes.getUint8(i + 1),
          bytes.getUint8(i + 2),
        );
      }

      return points.map(at).toList();
    }))!;
  }

  void expectNear(Color actual, Color expected) {
    expect((actual.a - expected.a).abs(), lessThan(0.03));
    if (expected.a == 0) return;
    expect((actual.r - expected.r).abs(), lessThan(0.03));
    expect((actual.g - expected.g).abs(), lessThan(0.03));
    expect((actual.b - expected.b).abs(), lessThan(0.03));
  }

  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);
  const clear = Color(0x00FF0000);

  testWidgets('a vertical gradient runs from its begin edge to its end edge, '
      'with its stops where the gradient puts them', (tester) async {
    final colors = await paintAt(
      tester,
      const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [red, blue],
        stops: [0, 0.5],
      ),
      const [Offset(150, 199), Offset(150, 150), Offset(150, 40)],
    );
    expectNear(colors[0], red);
    expectNear(colors[1], const Color(0xFF800080));
    expectNear(colors[2], blue);
  });

  testWidgets('a horizontal gradient stretches across the width', (
    tester,
  ) async {
    final colors = await paintAt(
      tester,
      const LinearGradient(colors: [red, blue]),
      const [Offset(0, 100), Offset(150, 100), Offset(299, 100)],
    );
    expectNear(colors[0], red);
    expectNear(colors[1], const Color(0xFF800080));
    expectNear(colors[2], blue);
  });

  testWidgets('a fade that turns clear draws nothing past that point', (
    tester,
  ) async {
    final colors = await paintAt(
      tester,
      const LinearGradient(colors: [red, clear], stops: [0, 0.5]),
      const [Offset(0, 100), Offset(75, 100), Offset(200, 100)],
    );
    expectNear(colors[0], red);
    expect(colors[1].a, closeTo(0.5, 0.03));
    expectNear(colors[2], const Color(0x00000000));
  });

  testWidgets('a fade that starts clear only draws from where it shows', (
    tester,
  ) async {
    final colors = await paintAt(
      tester,
      const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [clear, red],
        stops: [0.4, 1],
      ),
      const [Offset(150, 190), Offset(150, 60), Offset(150, 0)],
    );
    expectNear(colors[0], const Color(0x00000000));
    expect(colors[1].a, closeTo(0.5, 0.03));
    expectNear(colors[2], red);
  });

  testWidgets('a radial gradient keeps its center and its rim', (
    tester,
  ) async {
    final colors = await paintAt(
      tester,
      const RadialGradient(colors: [red, blue]),
      const [Offset(150, 100), Offset(150, 0), Offset(0, 0)],
    );
    expectNear(colors[0], red);
    expectNear(colors[1], blue);
    expectNear(colors[2], blue);
  });
}
