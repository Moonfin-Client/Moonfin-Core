import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

/// A Seerr server whose answer for the title can be changed between refreshes.
class _FakeSeerr extends Fake implements SeerrRepository {
  SeerrMediaInfo mediaInfo = const SeerrMediaInfo(status: 3);

  SeerrMovieDetails get _details => SeerrMovieDetails(
    id: 299534,
    title: 'Avengers: Endgame',
    mediaInfo: mediaInfo,
  );

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  Future<Map<String, dynamic>> getPublicSettings() async => const {};

  @override
  Future<SeerrUser> getCurrentUser() async => SeerrUser(id: 1);

  @override
  Future<(SeerrMovieDetails, bool)> getMovieDetailsWithWatchlist(
    int tmdbId,
  ) async => (_details, false);

  @override
  Future<SeerrMovieDetails> getMovieDetails(int tmdbId) async => _details;
}

class _Client extends Mock implements MediaServerClient {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _PlaybackManager extends Mock implements PlaybackManager {}

/// No Moonfin plugin, so every feature it gates is off.
class _PluginSync extends ChangeNotifier implements PluginSyncService {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      invocation.isGetter ? false : null;
}

/// Holds each item lookup until the test answers it.
class _ItemsApi extends Fake implements ItemsApi {
  final pending = <String, Completer<Map<String, dynamic>>>{};

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) => (pending[itemId] = Completer<Map<String, dynamic>>()).future;
}

class _ImageApi extends Fake implements ImageApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => 'http://test-server/image';
}

class _BackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  List<String> backdropUrlsFor(AggregatedItem item) => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  @override
  Future<void> playForItem(AggregatedItem item) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  late _FakeSeerr seerr;
  late _ItemsApi items;

  setUp(() async {
    final prefs = (await setUpBottomNav()).prefs;
    final client = _Client();
    items = _ItemsApi();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);
    when(() => client.itemsApi).thenReturn(items);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final offline = _OfflineRepository();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    final playback = _PlaybackManager();
    when(() => playback.state).thenReturn(PlayerState());
    when(() => playback.queueService).thenReturn(QueueService());
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _PluginSync();
    seerr = _FakeSeerr();
    final tmdb = TmdbRepository(client);
    GetIt.instance
      ..unregister<PlaybackManager>()
      ..registerSingleton<PlaybackManager>(playback)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      // Registered the way the app does, since the page reaches it with
      // getAsync.
      ..registerLazySingletonAsync<SeerrRepository>(() async => seerr)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<TmdbRepository>(tmdb)
      ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<OfflineRepository>(offline)
      ..registerSingleton<BackgroundService>(_BackgroundService())
      ..registerSingleton<ThemeMusicService>(_ThemeMusic())
      ..registerSingleton<BlockedContentGate>(
        BlockedContentGate(client, prefs),
      );
  });

  tearDown(tearDownBottomNav);

  Future<void> openPage(WidgetTester tester) async {
    usePhoneView(tester);
    final router = GoRouter(
      initialLocation: '/item/tmdb:movie:299534',
      routes: [
        GoRoute(
          path: '/item/:id',
          builder: (_, state) {
            final id = state.pathParameters['id']!;
            return id.startsWith('tmdb:')
                ? ItemDetailScreen(itemId: id)
                : Text('Library page for $id');
          },
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
  }

  testWidgets('a title that lands while its idle page is open swaps the '
      'page for the library one', (tester) async {
    await openPage(tester);
    await tester.pumpAndSettle();
    expect(find.textContaining('Avengers'), findsWidgets);

    // Seerr now names the title's library id. The page asks the server about
    // it on the next refresh and waits for the answer.
    seerr.mediaInfo = const SeerrMediaInfo(
      status: 5,
      jellyfinMediaId: 'library-item',
    );
    await tester.pump(const Duration(seconds: 30));
    await tester.pumpAndSettle();
    expect(items.pending, contains('library-item'));
    expect(tester.binding.hasScheduledFrame, isFalse);

    // The answer lands with nothing on screen moving. The page notifying its
    // listeners has to ask for the frame that runs the swap.
    items.pending['library-item']!.complete(const {});
    await tester.idle();
    expect(tester.binding.hasScheduledFrame, isTrue);

    await tester.pumpAndSettle();
    expect(find.text('Library page for library-item'), findsOneWidget);
  });

  testWidgets('a title already in the library swaps the page as it loads', (
    tester,
  ) async {
    seerr.mediaInfo = const SeerrMediaInfo(
      status: 5,
      jellyfinMediaId: 'library-item',
    );
    await openPage(tester);
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(items.pending, contains('library-item'));
    expect(find.textContaining('Library page'), findsNothing);

    // The loading page keeps drawing frames, so the swap runs on the next one.
    items.pending['library-item']!.complete(const {});
    await tester.pump();
    await tester.pump();
    expect(find.text('Library page for library-item'), findsOneWidget);
  });
}
