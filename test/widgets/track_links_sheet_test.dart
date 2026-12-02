import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/music/music_navigation.dart';

AggregatedItem trackWith(Map<String, dynamic> raw) => AggregatedItem(
  id: 't1',
  serverId: 'srv',
  rawData: {'Type': 'Audio', 'Name': 'Get Lucky', ...raw},
);

void main() {
  Future<void> pumpWith(
    WidgetTester tester,
    void Function(BuildContext context) onPressed,
  ) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => onPressed(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/item/:itemId',
          builder: (context, state) => Text(
            'detail ${state.pathParameters['itemId']} '
            '${state.uri.queryParameters['serverId']}',
          ),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
  }

  final twoArtists = trackWith({
    'Album': 'Random Access Memories',
    'AlbumId': 'al1',
    'ArtistItems': [
      {'Name': 'Daft Punk', 'Id': 'ar1'},
      {'Name': 'Pharrell Williams', 'Id': 'ar2'},
    ],
  });

  testWidgets('the album opens on its details screen', (tester) async {
    await pumpWith(tester, (context) => openTrackAlbum(context, twoArtists));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('detail al1 srv'), findsOneWidget);
  });

  testWidgets('a single artist opens without asking', (tester) async {
    final track = trackWith({
      'AlbumArtists': [
        {'Name': 'Radiohead', 'Id': 'ar9'},
      ],
    });
    await pumpWith(tester, (context) => openTrackArtist(context, track));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('detail ar9 srv'), findsOneWidget);
  });

  testWidgets('several artists are offered to pick from', (tester) async {
    await pumpWith(tester, (context) => openTrackArtist(context, twoArtists));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Daft Punk'), findsOneWidget);
    expect(find.text('Pharrell Williams'), findsOneWidget);
    // The artist picker leaves the album out.
    expect(find.text('Random Access Memories'), findsNothing);

    await tester.tap(find.text('Pharrell Williams'));
    await tester.pumpAndSettle();

    expect(find.text('detail ar2 srv'), findsOneWidget);
  });

  testWidgets('the links sheet lists the album and every artist', (
    tester,
  ) async {
    await pumpWith(
      tester,
      (context) => showTrackLinksSheet(context, twoArtists),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Random Access Memories'), findsOneWidget);
    expect(find.text('Go to Album'), findsOneWidget);
    expect(find.text('Go to Artist'), findsNWidgets(2));

    await tester.tap(find.text('Random Access Memories'));
    await tester.pumpAndSettle();

    expect(find.text('detail al1 srv'), findsOneWidget);
  });
}
