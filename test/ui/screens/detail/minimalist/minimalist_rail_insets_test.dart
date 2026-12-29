import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_rail_insets.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  tearDown(() => PlatformDetection.setTvMode(false));

  Future<(Rect, EdgeInsets)> pump(WidgetTester tester) async {
    late EdgeInsets given;
    await tester.pumpWidget(
      MaterialApp(
        home: MinimalistRailInsets(
          insets: const EdgeInsets.symmetric(horizontal: 56),
          child: Builder(
            builder: (context) {
              given = MinimalistRailInsets.of(context);
              return const SizedBox.expand(key: ValueKey('rail'));
            },
          ),
        ),
      ),
    );
    return (tester.getRect(find.byKey(const ValueKey('rail'))), given);
  }

  testWidgets('the rail spans the page and keeps the margin inside itself', (
    tester,
  ) async {
    final (rail, given) = await pump(tester);
    expect((rail.left, rail.right), (0, 800));
    expect(given, const EdgeInsets.symmetric(horizontal: 56));
  });

  testWidgets('a TV rail sits inside the margin', (tester) async {
    PlatformDetection.setTvMode(true);
    final (rail, given) = await pump(tester);
    expect((rail.left, rail.right), (56, 744));
    expect(given, EdgeInsets.zero);
  });
}
