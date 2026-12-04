import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/reader_settings.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/reader/reader_search_bar.dart';
import 'package:moonfin/util/platform_detection.dart';

const _colors = ReaderThemeColors(
  background: Colors.black,
  foreground: Colors.white,
  link: Colors.blue,
  isDark: true,
);

Widget _app(Widget home) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  tearDown(
    () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
  );

  testWidgets('the search field takes focus from the button that opened it', (
    tester,
  ) async {
    final field = TextEditingController();
    addTearDown(field.dispose);
    var open = false;
    await tester.pumpWidget(
      _app(
        StatefulBuilder(
          builder: (context, setState) => Scaffold(
            body: Column(
              children: [
                IconButton(
                  autofocus: true,
                  icon: const Icon(Icons.search),
                  onPressed: () => setState(() => open = true),
                ),
                if (open)
                  ReaderSearchBar(
                    controller: field,
                    colors: _colors,
                    accent: Colors.blue,
                    onSubmitted: (_) {},
                    onClose: () {},
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus?.context?.widget,
      isNot(isA<EditableText>()),
    );

    await tester.tap(find.byIcon(Icons.search).first);
    await tester.pump();
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<TextField>(),
      isNotNull,
    );
  });

  testWidgets('on TV sending a search puts the remote on the next match', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    final field = TextEditingController();
    addTearDown(field.dispose);
    var busy = false;
    var found = 0;
    var current = 0;
    await tester.pumpWidget(
      _app(
        StatefulBuilder(
          builder: (context, setState) => Scaffold(
            body: ReaderSearchBar(
              controller: field,
              colors: _colors,
              accent: Colors.blue,
              busy: busy,
              countLabel: busy ? null : '${current + 1}/$found',
              onSubmitted: (_) {
                setState(() => busy = true);
                Future<void>.delayed(const Duration(milliseconds: 50), () {
                  setState(() {
                    busy = false;
                    found = 6;
                  });
                });
              },
              onNext: found == 0 ? null : () => setState(() => current++),
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'lighthouse');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    await tester.pump();

    // OK on the remote steps to the next match.
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(current, 1);
    expect(find.text('2/6'), findsOneWidget);
  });
}
