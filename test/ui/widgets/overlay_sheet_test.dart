import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';

Future<void> _open(WidgetTester tester, {required bool canPop}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => showFocusRestoringDialog<void>(
            context: context,
            builder: (_) => PopScope(
              canPop: canPop,
              child: AlertDialog(
                actions: [
                  TextButton(
                    autofocus: true,
                    onPressed: () {},
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
          ),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Back closes a dialog', (tester) async {
    await _open(tester, canPop: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsNothing);
  });

  testWidgets('Back leaves a dialog open while its PopScope holds it', (
    tester,
  ) async {
    await _open(tester, canPop: false);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
  });

  testWidgets('a dialog keeps Record from the player', (tester) async {
    await _open(tester, canPop: true);
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.mediaRecord), isTrue);
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
  });
}
