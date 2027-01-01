import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/settings/settings_sheet.dart';

void main() {
  const window = Size(400, 800);
  const bottomInset = 34.0;
  final lowest = SettingsSheet.minHeight(bottomInset);
  late AnimationController height;
  late List<double> rests;

  Future<void> pumpSheet(WidgetTester tester) async {
    tester.view.physicalSize = window;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    height = AnimationController.unbounded(vsync: tester, value: 400);
    addTearDown(height.dispose);
    rests = [];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            child: SettingsSheet(
              height: height,
              maxHeight: 700,
              bottomInset: bottomInset,
              header: const SizedBox(height: 50, child: Text('header')),
              body: ListView(children: const [Text('list')]),
              lowered: const SizedBox(height: 20, child: Text('lowered')),
              onRest: rests.add,
            ),
          ),
        ),
      ),
    );
  }

  double top(WidgetTester tester) =>
      tester.getTopLeft(find.byType(SettingsSheet)).dy;

  /// Rests before letting go, so nothing is flung.
  Future<void> slide(WidgetTester tester, double by) async {
    final finger = await tester.startGesture(Offset(200, top(tester) + 10));
    for (var i = 0; i < 20; i++) {
      await finger.moveBy(
        Offset(0, by / 20),
        timeStamp: Duration(milliseconds: 16 * i),
      );
    }
    await finger.moveBy(Offset.zero, timeStamp: const Duration(seconds: 1));
    await finger.up(timeStamp: const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  testWidgets('stays where the finger lets it go', (tester) async {
    await pumpSheet(tester);
    await slide(tester, -150);
    expect(height.value, closeTo(550, 30));
    expect(rests.single, height.value);

    await slide(tester, 230);
    expect(height.value, closeTo(320, 60));
    expect(find.text('list'), findsOneWidget);
  });

  testWidgets('stops at the top and at its bar, where it shows less', (
    tester,
  ) async {
    await pumpSheet(tester);
    await slide(tester, -600);
    expect(height.value, 700);

    await slide(tester, 780);
    expect(height.value, closeTo(lowest, 0.01));
    expect(find.text('lowered'), findsOneWidget);
    expect(find.text('list'), findsNothing);
  });

  testWidgets('a flick carries it on', (tester) async {
    await pumpSheet(tester);
    await tester.flingFrom(
      Offset(200, top(tester) + 10),
      const Offset(0, 60),
      1500,
    );
    await tester.pumpAndSettle();
    expect(height.value, lessThan(300));
  });

  testWidgets('a tap on the bar lowers it and brings it back', (tester) async {
    await pumpSheet(tester);
    Future<void> tapBar() async {
      await tester.tapAt(Offset(200, top(tester) + 10));
      await tester.pumpAndSettle();
    }

    await tapBar();
    expect(height.value, closeTo(lowest, 0.01));
    await tapBar();
    expect(height.value, 400);
  });
}
