// Every details style and the Seerr screens draw their statuses with this one
// pill. If its size stops following the line's font, a pill towers over the
// text on one style and shrinks under it on another. If its text colour stops
// following the fill, a light status colour gets white text nobody can read.
// If the series mapping slips, "Unreleased" reads as "Continuing" again, as it
// did in every style. None of it fails anything else.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/widgets/status_pill.dart';
import 'package:moonfin_design/moonfin_design.dart';

Widget _app(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Center(child: child)),
);

void main() {
  setUp(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
  tearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

  group('series status', () {
    final l10n = AppLocalizationsEn();

    test('reads the server value whatever its case', () {
      for (final (raw, status) in [
        ('Continuing', SeriesStatus.continuing),
        ('ended', SeriesStatus.ended),
        ('ENDED', SeriesStatus.ended),
        (' Unreleased ', SeriesStatus.unreleased),
        // A value the app doesn't know is still airing.
        ('Returning Series', SeriesStatus.continuing),
        ('', null),
        (null, null),
      ]) {
        expect(SeriesStatus.of(raw), status, reason: '$raw');
      }
    });

    test('says Unreleased for a show not out yet, and no status is red', () {
      expect(SeriesStatus.unreleased.label(l10n), 'Unreleased');
      expect(SeriesStatus.continuing.label(l10n), 'Continuing');
      expect(SeriesStatus.ended.label(l10n), 'Ended');
      expect(SeriesStatus.continuing.color, const Color(0xFF008080));
      expect(SeriesStatus.ended.color, const Color(0xFF708090));
      expect(SeriesStatus.unreleased.color, AppColorScheme.statusPending);
    });

    testWidgets('draws nothing without a status', (tester) async {
      await tester.pumpWidget(
        _app(const SeriesStatusPill(status: null, fontSize: 12)),
      );
      expect(find.byType(StatusPill), findsNothing);

      await tester.pumpWidget(
        _app(const SeriesStatusPill(status: 'Unreleased', fontSize: 12)),
      );
      expect(find.text('Unreleased'), findsOneWidget);
    });
  });

  group('pill', () {
    testWidgets('grows with the font of the line it sits in', (tester) async {
      await tester.pumpWidget(
        _app(const StatusPill(label: 'Ended', color: Colors.teal, fontSize: 10)),
      );
      final small = tester.getSize(find.byType(StatusPill)).height;
      await tester.pumpWidget(
        _app(const StatusPill(label: 'Ended', color: Colors.teal, fontSize: 20)),
      );
      final large = tester.getSize(find.byType(StatusPill)).height;
      expect(large, moreOrLessEquals(small * 2, epsilon: 1));
      // About a line of text: the font, its line height and a little padding.
      expect(large, inInclusiveRange(20 * 1.2, 20 * 1.8));
    });

    testWidgets('text takes black or white, whichever contrasts more with '
        'the fill', (tester) async {
      // The colour the label is drawn in, span styles included.
      Color drawn(String label) {
        final rich = tester.widget<RichText>(
          find
              .descendant(
                of: find.byType(StatusPill),
                matching: find.byType(RichText),
              )
              .first,
        );
        Color? found;
        void walk(InlineSpan span, Color? inherited) {
          final colour = span.style?.color ?? inherited;
          if (span is! TextSpan) return;
          if (span.text == label) found = colour;
          for (final child in span.children ?? const <InlineSpan>[]) {
            walk(child, colour);
          }
        }

        walk(rich.text, null);
        return found!;
      }

      for (final (fill, text) in [
        (const Color(0xFFEAB308), Colors.black), // amber
        (const Color(0xFF708090), Colors.black), // slate: 5.2:1, white 4.0
        (const Color(0xFF808080), Colors.black), // grey: 5.3:1, white 4.0
        (const Color(0xFFEF4444), Colors.black), // red: 5.6:1, white 3.8
        (const Color(0xFF00A4DC), Colors.black), // accent: 7.3:1, white 2.9
        (const Color(0xFF008080), Colors.white), // teal: 4.8:1, black 4.4
        (const Color(0xFF9333EA), Colors.white), // purple: 5.4:1, black 3.9
      ]) {
        await tester.pumpWidget(
          _app(StatusPill(label: 'Next', color: fill, fontSize: 12)),
        );
        expect(drawn('Next'), text, reason: '$fill');
      }
    });

    testWidgets('a long label stays on one line', (tester) async {
      await tester.pumpWidget(
        _app(
          const SizedBox(
            width: 60,
            child: StatusPill(
              label: '4K · Partially available',
              color: Colors.green,
              fontSize: 12,
            ),
          ),
        ),
      );
      final text = tester.widget<Text>(find.byType(Text));
      expect(text.maxLines, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('an icon sits in the pill, in the text colour, same height', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const StatusPill(label: 'Ended', color: Colors.teal, fontSize: 12)),
      );
      final plain = tester.getSize(find.byType(StatusPill)).height;

      // A Row gives the pill no width limit, as on some info lines.
      await tester.pumpWidget(
        _app(
          const Row(
            children: [
              StatusPill(
                label: 'Not found yet',
                color: Color(0xFF9333EA),
                fontSize: 12,
                icon: Icons.search_off,
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      final icon = tester.widget<Icon>(find.byIcon(Icons.search_off));
      expect(icon.color, Colors.white);
      expect(
        find.descendant(
          of: find.byType(StatusPill),
          matching: find.byIcon(Icons.search_off),
        ),
        findsOneWidget,
      );
      expect(tester.getSize(find.byType(StatusPill)).height, plain);
    });

    testWidgets('is square under the pixel theme', (tester) async {
      BorderRadiusGeometry? radius() =>
          (tester.widget<Container>(find.byType(Container)).decoration!
                  as BoxDecoration)
              .borderRadius;

      await tester.pumpWidget(
        _app(const StatusPill(label: 'Ended', color: Colors.teal, fontSize: 10)),
      );
      expect(radius(), BorderRadius.circular(4));

      ThemeRegistry.setActiveById(ThemeRegistry.eightbitHeroId);
      // A fresh pill: the same const one would keep its first build.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _app(const StatusPill(label: 'Ended', color: Colors.teal, fontSize: 10)),
      );
      expect(radius(), BorderRadius.zero);
    });
  });
}
