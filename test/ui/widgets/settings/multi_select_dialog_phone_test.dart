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
    'a': 'Latin',
    'b': 'Cyrillic',
    'c': 'Greek',
    'd': 'Arabic',
    'e': 'Hebrew',
    'f': 'Chinese',
    'g': 'Japanese',
    'h': 'Korean',
  };

  Future<void> pumpPhoneSettings(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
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
              const SizedBox(height: 560, child: Placeholder()),
              Expanded(
                child: Navigator(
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
    await pumpPhoneSettings(tester);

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

    await tester.tap(find.text('Cyrillic'));
    await tester.pump();
    final tile = tester.widget<CheckboxListTile>(
      find.ancestor(
        of: find.text('Cyrillic'),
        matching: find.byType(CheckboxListTile),
      ),
    );
    expect(tile.value, isTrue);
  });
}
