import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/utils/merged_copies.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/merged_copy_picker.dart';

AggregatedItem _item(String id, String serverId, {String type = 'Movie'}) =>
    AggregatedItem(
      id: id,
      serverId: serverId,
      rawData: {
        'Id': id,
        'Name': 'Glass Orchard',
        'Type': type,
        'ProviderIds': {'Tmdb': '4242'},
      },
    );

void main() {
  Future<void> pump(
    WidgetTester tester,
    AggregatedItem item, {
    String? serverName = 'Attic',
    bool hasProgressBar = false,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Center(
        child: SizedBox(
          width: 100,
          height: 150,
          child: Builder(
            builder: (context) => Stack(
              key: const ValueKey('card'),
              children: serverOverlays(
                context,
                item,
                serverName,
                hasProgressBar: hasProgressBar,
              ),
            ),
          ),
        ),
      ),
    ),
  );

  testWidgets('names the server the card comes from', (tester) async {
    await pump(tester, _item('m1', 'a'));
    expect(find.text('Attic'), findsOneWidget);
  });

  testWidgets('shows nothing without a name, as with a single server', (
    tester,
  ) async {
    await pump(tester, _item('m1', 'a'), serverName: null);
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('a title several servers hold keeps its count', (tester) async {
    final merged = foldCopies([_item('m1', 'a'), _item('m2', 'b')]).single;
    await pump(tester, merged);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Attic'), findsNothing);
  });

  testWidgets("a person's round portrait goes without", (tester) async {
    await pump(tester, _item('p1', 'a', type: 'Person'));
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('sits above the progress bar', (tester) async {
    double gap() =>
        tester.getBottomLeft(find.byKey(const ValueKey('card'))).dy -
        tester.getBottomLeft(find.byType(DecoratedBox).last).dy;
    await pump(tester, _item('m1', 'a'));
    final without = gap();
    await pump(tester, _item('m1', 'a'), hasProgressBar: true);
    // The bar is 6 high and 6 from the edge.
    expect(gap(), greaterThan(12));
    expect(gap(), greaterThan(without));
  });

  testWidgets('the count sits above the progress bar too', (tester) async {
    final merged = foldCopies([_item('m1', 'a'), _item('m2', 'b')]).single;
    await pump(tester, merged, hasProgressBar: true);
    final card = tester.getRect(find.byKey(const ValueKey('card')));
    final badge = tester.getRect(find.byType(Container));
    expect(card.bottom - badge.bottom, greaterThan(12));
  });

  testWidgets('a long name stays inside the card', (tester) async {
    await pump(
      tester,
      _item('m1', 'a'),
      serverName: 'The very long name of the attic server',
    );
    final card = tester.getRect(find.byKey(const ValueKey('card')));
    final badge = tester.getRect(find.byType(DecoratedBox).last);
    expect(badge.right, lessThanOrEqualTo(card.right - 6));
    expect(tester.takeException(), isNull);
  });
}
