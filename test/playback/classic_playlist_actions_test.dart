import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';

class _Offline extends Fake implements OfflineRepository {
  @override
  Stream<List<DownloadedItem>> watchItems({
    String? type,
    bool onlyCompleted = false,
  }) => const Stream.empty();
}

class _Manager extends PlaybackManager {
  QueueSource? capturedSource;
  List<dynamic>? capturedQueue;
  @override
  PlaybackBringupState get bringupState =>
      const PlaybackBringupState(phase: PlaybackBringupPhase.ready);
  @override
  Future<void> playItems(
    List<dynamic> items, {
    QueueSource? source,
    bool Function()? isRequestActive,
    int startIndex = 0,
    Duration startPosition = Duration.zero,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool autoPlay = true,
    bool carryTrackSelections = false,
    bool stopCurrentAsFinished = false,
  }) async {
    capturedSource = source;
    capturedQueue = items;
    queueService.setQueue(items, source: source);
  }
}

void main() {
  for (final kind in ['Playlist', 'MixedPlaylist', 'MusicAlbum']) {
    for (final button in ['Play', 'Shuffle']) {
      testWidgets('Classic $kind $button uses explicit parent classification', (
        tester,
      ) async {
        await GetIt.instance.reset();
        SharedPreferences.setMockInitialValues({});
        final store = PreferenceStore();
        await store.init();
        GetIt.instance.registerSingleton<UserPreferences>(
          UserPreferences(store),
        );
        GetIt.instance.registerSingleton<OfflineRepository>(_Offline());
        final manager = _Manager();
        GetIt.instance.registerSingleton<PlaybackManager>(manager);
        addTearDown(() async {
          manager.dispose();
          await GetIt.instance.reset();
        });
        final parent = AggregatedItem(
          id: 'parent',
          serverId: 'fixture',
          rawData: {'Type': kind == 'MixedPlaylist' ? 'Playlist' : kind},
        );
        final tracks = List.generate(
          3,
          (i) => AggregatedItem(
            id: '$i',
            serverId: 'fixture',
            rawData: {
              'Id': '$i',
              'Type': kind == 'Playlist' || kind == 'MixedPlaylist' && i == 0
                  ? 'Movie'
                  : 'Audio',
            },
          ),
        );
        final router = GoRouter(
          initialLocation: '/home',
          routes: [
            GoRoute(
              path: '/home',
              builder: (_, _) => Scaffold(
                body: classicAlbumActionsForTesting(
                  item: parent,
                  tracks: tracks,
                ),
              ),
            ),
            GoRoute(
              path: Destinations.videoPlayer,
              builder: (_, _) => const Scaffold(body: Text('video route')),
            ),
            GoRoute(
              path: Destinations.audioPlayer,
              builder: (_, _) => const Scaffold(body: Text('audio route')),
            ),
          ],
        );
        addTearDown(router.dispose);
        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: const [Locale('en')],
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(button));
        await tester.pumpAndSettle();
        expect(manager.capturedQueue, isNotNull);
        expect(
          manager.capturedQueue!.map((dynamic x) => (x as AggregatedItem).id),
          unorderedEquals(['0', '1', '2']),
        );
        if (button == 'Play') {
          expect(manager.capturedQueue, orderedEquals(tracks));
        }
        expect(
          manager.capturedSource?.kind,
          kind != 'MusicAlbum' ? QueueSourceKind.playlist : isNull,
        );
        if (router.canPop()) router.pop();
        await tester.pumpAndSettle();
      });
    }
  }
}
