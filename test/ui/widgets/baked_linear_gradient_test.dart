import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/baked_linear_gradient.dart';

void main() {
  Future<List<Color>> paintAt(
    WidgetTester tester,
    LinearGradient gradient,
    List<Offset> points,
  ) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: key,
          child: SizedBox(
            width: 300,
            height: 200,
            child: BakedLinearGradient(gradient: gradient),
          ),
        ),
      ),
    );
    return (await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final bytes = (await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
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
    expect((actual.r - expected.r).abs(), lessThan(0.02));
    expect((actual.g - expected.g).abs(), lessThan(0.02));
    expect((actual.b - expected.b).abs(), lessThan(0.02));
  }

  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);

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
}
