import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/playback_network_stats.dart';
import 'package:moonfin/ui/widgets/playback/playback_stats_overlay.dart';

void main() {
  Future<void> show(WidgetTester tester, PlaybackNetworkStats stats) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: PlaybackStatsOverlay(read: () => stats)),
      ),
    );
    await tester.pump();
  }

  // Ends the overlay's sampling timer before the test does.
  Future<void> close(WidgetTester tester) =>
      tester.pumpWidget(const SizedBox.shrink());

  testWidgets('shows the disk buffer while a ring is running', (tester) async {
    await show(
      tester,
      const PlaybackNetworkStats(
        bufferAhead: Duration(seconds: 5),
        diskBufferedBytes: 1288490189,
        diskBufferCapacity: 3221225472,
        diskBufferAhead: Duration(minutes: 1, seconds: 45),
      ),
    );

    expect(find.text('Disk Buffer'), findsOneWidget);
    expect(find.text('1.2 / 3.0 GB'), findsOneWidget);
    expect(find.text('~1:45'), findsOneWidget);
    // Buffer Health stays the player's memory buffer.
    expect(find.text('5.0 s'), findsOneWidget);
    await close(tester);
  });

  testWidgets('leaves the row out without a ring', (tester) async {
    await show(
      tester,
      const PlaybackNetworkStats(bufferAhead: Duration(seconds: 5)),
    );

    expect(find.text('Disk Buffer'), findsNothing);
    await close(tester);
  });

  test('a small ring reads in MB', () {
    expect(diskBufferAmount(250 * 1048576, 512 * 1048576), '250 / 512 MB');
  });
}
