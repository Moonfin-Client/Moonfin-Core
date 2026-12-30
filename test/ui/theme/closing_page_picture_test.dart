import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';

class _Page extends CustomPainter {
  _Page(this.repaint) : super(repaint: repaint);

  final ValueNotifier<int> repaint;
  int paints = 0;

  @override
  void paint(Canvas canvas, Size size) => paints++;

  @override
  bool shouldRepaint(_Page old) => true;
}

void main() {
  for (final layout in [InterfaceLayout.tv, InterfaceLayout.desktop]) {
    testWidgets('a closing page ${layout.name == 'tv' ? 'is not' : 'is'} '
        'painted again on ${layout.name}', (tester) async {
      PlatformDetection.setInterfaceLayout(layout);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      final page = _Page(ValueNotifier(0));
      final navigator = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigator,
          theme: AppTheme.buildTheme(ThemeRegistry.active),
          home: const Text('home'),
        ),
      );
      navigator.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => CustomPaint(painter: page, size: Size.infinite),
        ),
      );
      await tester.pumpAndSettle();

      navigator.currentState!.pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final before = page.paints;
      page.repaint.value++;
      await tester.pump(const Duration(milliseconds: 50));
      expect(page.paints - before, layout == InterfaceLayout.tv ? 0 : 1);

      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });
  }
}
