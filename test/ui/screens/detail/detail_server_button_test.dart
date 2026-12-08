import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/utils/merged_copies.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ViewModel extends Mock implements ItemDetailViewModel {}

class _Sync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _Users extends Mock implements UserRepository {}

class _Offline extends Mock implements OfflineRepository {}

class _Playback extends Mock implements PlaybackManager {}

class _Queue extends Mock implements QueueService {}

class _AuthStore extends Mock implements AuthenticationStore {}

class _Factory extends Mock implements MediaServerClientFactory {}

class _MultiServer extends Mock implements MultiServerRepository {}

Server _server(String id) => Server(
  id: id,
  name: 'Server $id',
  address: 'http://$id',
  version: '10.11.0',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
);

AggregatedItem _movie(String id, String serverId) => AggregatedItem(
  id: id,
  serverId: serverId,
  rawData: {
    'Id': id,
    'Name': 'Glass Orchard',
    'Type': 'Movie',
    'UserData': const {
      'Played': false,
      'IsFavorite': false,
      'PlaybackPositionTicks': 0,
    },
  },
);

AggregatedItem _withIds(AggregatedItem movie) => AggregatedItem(
  id: movie.id,
  serverId: movie.serverId,
  rawData: {
    ...movie.rawData,
    'ProviderIds': {'Tmdb': '42'},
  },
);

void main() {
  late UserPreferences prefs;
  late List<String> opened;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    final sync = _Sync();
    when(() => sync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);

    final seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    final users = _Users();
    when(() => users.currentUserStream).thenAnswer((_) => const Stream.empty());
    when(() => users.currentUser).thenReturn(
      PrivateUser(
        id: 'me-id',
        name: 'Me',
        serverId: 'a',
        accessToken: 't',
        lastUsed: DateTime(2026),
      ),
    );
    GetIt.instance.registerSingleton<UserRepository>(users);

    final offline = _Offline();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    GetIt.instance.registerSingleton<OfflineRepository>(offline);

    final playback = _Playback();
    when(() => playback.queueService).thenReturn(_Queue());
    GetIt.instance.registerSingleton<PlaybackManager>(playback);

    final auth = _AuthStore();
    when(auth.getServers).thenReturn([_server('a'), _server('b')]);
    when(() => auth.getUsers(any())).thenAnswer(
      (call) => [
        PrivateUser(
          id: 'me-id',
          name: 'Me',
          serverId: call.positionalArguments.first as String,
          accessToken: 't',
          lastUsed: DateTime(2026),
        ),
      ],
    );
    GetIt.instance.registerSingleton<AuthenticationStore>(auth);

    // No client, so the picker lists each copy without its details.
    final factory = _Factory();
    when(() => factory.getClientIfExists(any())).thenReturn(null);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);

    opened = [];
  });

  tearDown(() async {
    forgetOpenedCopies();
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> mergeLibraries() async {
    await prefs.set(UserPreferences.enableMultiServerLibraries, true);
    await prefs.set(UserPreferences.mergeLibrariesByType, true);
  }

  _MultiServer stubCopySearch(Future<List<AggregatedItem>> Function() found) {
    final multiServer = _MultiServer();
    registerFallbackValue(_movie('fallback', 'a'));
    registerFallbackValue(<String>{});
    when(
      () => multiServer.findCopiesOf(
        any(),
        exceptServerIds: any(named: 'exceptServerIds'),
      ),
    ).thenAnswer((_) => found());
    GetIt.instance.registerSingleton<MultiServerRepository>(multiServer);
    return multiServer;
  }

  Future<void> pumpButtons(WidgetTester tester, AggregatedItem item) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final vm = _ViewModel();
    when(() => vm.item).thenReturn(item);
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.actionsSettled).thenReturn(true);
    when(() => vm.supportsPersonalRating).thenReturn(false);
    when(() => vm.supportsPersonalRatingFor(any())).thenReturn(false);
    when(() => vm.supportsFavoriteFor(any())).thenReturn(true);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.features).thenReturn(const []);
    final router = GoRouter(
      initialLocation: '/item/${item.id}?serverId=${item.serverId}',
      routes: [
        GoRoute(
          path: '/item/:id',
          builder: (context, state) {
            opened.add(state.uri.toString());
            return Scaffold(
              body: SingleChildScrollView(
                child: DetailActionButtons(
                  viewModel: vm,
                  itemId: item.id,
                  onSelectedMediaSourceChanged: (_) {},
                ),
              ),
            );
          },
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('names the server the title comes from', (tester) async {
    await mergeLibraries();
    rememberOpenedCopies([_movie('m1', 'a'), _movie('m2', 'b')]);
    await pumpButtons(tester, _movie('m2', 'b'));

    expect(find.byIcon(Icons.dns_rounded), findsOneWidget);
    expect(find.text('Server b'), findsOneWidget);
  });

  testWidgets('is left out without libraries from several servers', (
    tester,
  ) async {
    rememberOpenedCopies([_movie('m1', 'a'), _movie('m2', 'b')]);
    await pumpButtons(tester, _movie('m2', 'b'));

    expect(find.byIcon(Icons.dns_rounded), findsNothing);
  });

  testWidgets('is left out once the libraries are no longer merged', (
    tester,
  ) async {
    // Kept from a merged card opened before the setting was turned off.
    await prefs.set(UserPreferences.enableMultiServerLibraries, true);
    rememberOpenedCopies([_movie('m1', 'a'), _movie('m2', 'b')]);
    await pumpButtons(tester, _movie('m2', 'b'));

    expect(find.byIcon(Icons.dns_rounded), findsNothing);
  });

  testWidgets('is left out when the other servers’ copies are not known', (
    tester,
  ) async {
    await mergeLibraries();
    await pumpButtons(tester, _movie('m2', 'b'));

    expect(find.byIcon(Icons.dns_rounded), findsNothing);
  });

  testWidgets('finds the other servers’ copies of a title opened elsewhere', (
    tester,
  ) async {
    await mergeLibraries();
    final mine = _withIds(_movie('m2', 'b'));
    final multiServer = stubCopySearch(
      () async => [mine, _withIds(_movie('m1', 'a'))],
    );

    await pumpButtons(tester, mine);
    await tester.pump();

    expect(find.text('Server b'), findsOneWidget);
    verify(() => multiServer.findCopiesOf(mine)).called(1);
  });

  // A recent row only fetches each server's newest titles, so a card can miss
  // a server that added the title long ago.
  testWidgets('adds the copies a merged card didn’t carry', (tester) async {
    await mergeLibraries();
    final mine = _withIds(_movie('m2', 'b'));
    rememberOpenedCopies([_withIds(_movie('m1', 'a')), mine]);
    final multiServer = stubCopySearch(
      () async => [mine, _withIds(_movie('m3', 'c'))],
    );

    await pumpButtons(tester, mine);
    await tester.pump();

    verify(
      () => multiServer.findCopiesOf(mine, exceptServerIds: {'a', 'b'}),
    ).called(1);
    expect(openedCopiesOf('b', 'm2').map((copy) => copy.serverId), [
      'a',
      'b',
      'c',
    ]);
  });

  testWidgets('a page left behind doesn’t drop copies opened since', (
    tester,
  ) async {
    await mergeLibraries();
    final mine = _withIds(_movie('m2', 'b'));
    final search = Completer<List<AggregatedItem>>();
    stubCopySearch(() => search.future);

    await pumpButtons(tester, mine);
    await tester.pumpWidget(const SizedBox());
    rememberOpenedCopies([
      _withIds(_movie('m1', 'a')),
      mine,
      _withIds(_movie('m3', 'c')),
    ]);
    search.complete([mine, _withIds(_movie('m1', 'a'))]);
    await tester.pump();

    expect(openedCopiesOf('b', 'm2').map((copy) => copy.serverId), [
      'a',
      'b',
      'c',
    ]);
  });

  testWidgets('is left out when every copy is on the same server', (
    tester,
  ) async {
    await mergeLibraries();
    rememberOpenedCopies([_movie('m1', 'b'), _movie('m2', 'b')]);
    await pumpButtons(tester, _movie('m2', 'b'));

    expect(find.byIcon(Icons.dns_rounded), findsNothing);
  });

  testWidgets('opens the copy picked from another server in its place', (
    tester,
  ) async {
    await mergeLibraries();
    rememberOpenedCopies([_movie('m1', 'a'), _movie('m2', 'b')]);
    await pumpButtons(tester, _movie('m2', 'b'));

    await tester.tap(find.byIcon(Icons.dns_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Server a'), findsOneWidget);

    await tester.tap(find.text('Server a'));
    await tester.pumpAndSettle();
    expect(opened.last, '/item/m1?serverId=a');
  });
}
