import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/media_card.dart';

void main() {
  Future<void> pumpCard(
    WidgetTester tester, {
    required bool isPlayed,
    required double playedPercentage,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: MediaCard(
          title: 'Show',
          width: 150,
          aspectRatio: 2 / 3,
          itemType: 'Series',
          isPlayed: isPlayed,
          playedPercentage: playedPercentage,
          onTap: () {},
        ),
      ),
    ),
  );

  testWidgets('a finished series shows no progress bar (#2795)', (
    tester,
  ) async {
    await pumpCard(tester, isPlayed: true, playedPercentage: 100);
    expect(find.byType(LinearProgressIndicator), findsNothing);
  });

  testWidgets('a series part way through keeps its bar', (tester) async {
    await pumpCard(tester, isPlayed: false, playedPercentage: 40);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
  });
}
