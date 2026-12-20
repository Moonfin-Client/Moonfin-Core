import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/settings/multi_select_dialog.dart';
import 'package:moonfin/util/platform_detection.dart';

// On a phone the settings list sits in its own navigator under the live
// preview, which leaves it only a few hundred pixels. A checklist opened there
// had no room left for its rows once its buttons were laid out.
void main() {
  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  });

  const items = {
    'a': 'Arabic',
    'b': 'Danish',
    'c': 'German',
    'd': 'English',
    'e': 'Finnish',
    'f': 'French',
    'g': 'Japanese',
    'h': 'Korean',
  };
  const settingsNavigator = Key('settings');

  Future<void> pumpSettings(
    WidgetTester tester, {
    Size screen = const Size(412, 915),
    double preview = 560,
  }) async {
    tester.view.physicalSize = screen;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('fr')],
        locale: const Locale('fr'),
        home: Scaffold(
          body: Column(
            children: [
              SizedBox(height: preview, child: const Placeholder()),
              Expanded(
                child: Navigator(
                  key: settingsNavigator,
                  onGenerateRoute: (_) => MaterialPageRoute<void>(
                    builder: (context) => Center(
                      child: TextButton(
                        onPressed: () => showMultiSelectDialog(
                          context: context,
                          title: 'Subtitle download languages',
                          items: items,
                          selected: const {'a'},
                          sortByLabel: false,
                        ),
                        child: const Text('open'),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('a phone checklist gets the whole screen for its rows', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpSettings(tester);

    final rows = find.byType(CheckboxListTile);
    expect(rows, findsNWidgets(items.length));
    // The list's viewport has room for several rows, not a sliver.
    final list = find
        .ancestor(of: rows.first, matching: find.byType(Scrollable))
        .first;
    expect(
      tester.getSize(list).height,
      greaterThan(4 * tester.getSize(rows.first).height),
    );

    expect(
      find.ancestor(of: rows.first, matching: find.byKey(settingsNavigator)),
      findsNothing,
    );

    await tester.tap(find.text('Danish'));
    await tester.pump();
    final tile = tester.widget<CheckboxListTile>(
      find.ancestor(
        of: find.text('Danish'),
        matching: find.byType(CheckboxListTile),
      ),
    );
    expect(tile.value, isTrue);
  });

  testWidgets('a tablet checklist stays in the settings list', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    // Beside the preview, the list has the screen's height.
    await pumpSettings(tester, screen: const Size(1280, 800), preview: 0);

    final rows = find.byType(CheckboxListTile);
    expect(rows, findsWidgets);
    expect(
      find.ancestor(of: rows.first, matching: find.byKey(settingsNavigator)),
      findsOneWidget,
    );
  });
}
