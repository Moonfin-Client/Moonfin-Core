import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/live_tv_recording_state.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/recording_owners_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_phone_episodes.dart';
import 'package:moonfin/ui/widgets/live_tv/recorded_by.dart';
import 'package:moonfin/ui/widgets/live_tv/recording_owner_badge.dart';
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

class _Client extends Mock implements MediaServerClient {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _ItemsApi extends Mock implements ItemsApi {}

/// Answers the plugin's Lookup endpoint with [items] (id -> owner names) and,
/// when set, [recordings], and records each request path.
class _LookupAdapter implements HttpClientAdapter {
  final items = <String, List<String>>{};
  Set<String>? recordings;
  final requests = <String>[];

  /// The status every answer carries.
  int status = 200;

  /// Whether to turn down a request asking about these item ids.
  bool Function(List<Object?> itemIds)? refuses;

  /// While set, Lookup answers wait for it to complete.
  Completer<void>? gate;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.uri.path);
    await gate?.future;
    final data = options.data;
    final asked = data is Map ? data['itemIds'] as List? : null;
    final refused = refuses?.call(asked ?? const []) ?? false;
    final body = options.uri.path.endsWith('/Lookup')
        ? jsonEncode({
            'timers': <String, dynamic>{},
            'seriesTimers': <String, dynamic>{},
            'items': {
              for (final e in items.entries)
                e.key: [
                  for (final name in e.value)
                    {'userId': '${name.toLowerCase()}-id', 'name': name},
                ],
            },
            'recordingItemIds': ?recordings?.toList(),
          })
        : '{}';
    return ResponseBody.fromString(
      body,
      refused ? 500 : status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

// A finished Jellyfin recording comes back typed Episode, not Recording.
final _episode = AggregatedItem(
  id: 'episode1',
  serverId: 'server-1',
  rawData: const {
    'Id': 'episode1',
    'Name': 'Big Game',
    'Type': 'Episode',
    'CanDelete': true,
    'RunTimeTicks': 36000000000,
    'UserData': {
      'Played': false,
      'IsFavorite': false,
      'PlaybackPositionTicks': 0,
    },
  },
);

final _series = AggregatedItem(
  id: 'series1',
  serverId: 'server-1',
  rawData: const {
    'Id': 'series1',
    'Name': 'Big Show',
    'Type': 'Series',
    'IsFolder': true,
    'CanDelete': true,
    'UserData': {'Played': false, 'IsFavorite': false},
  },
);

void main() {
  final en = AppLocalizationsEn();
  late _LookupAdapter adapter;
  late RecordingOwnersService owners;
  late _ItemsApi itemsApi;
  late _Client client;
  late _Sync sync;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    sync = _Sync();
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
        serverId: 'server-1',
        accessToken: 't',
        lastUsed: DateTime(2026),
        canManageLiveTv: true,
      ),
    );
    GetIt.instance.registerSingleton<UserRepository>(users);

    final offline = _Offline();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(() => offline.getSeriesEpisodes(any())).thenAnswer((_) async => []);
    GetIt.instance.registerSingleton<OfflineRepository>(offline);

    final queue = _Queue();
    final playback = _Playback();
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);

    client = _Client();
    when(() => client.baseUrl).thenReturn('http://server.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'dev1',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
    );
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    adapter = _LookupAdapter();
    owners = RecordingOwnersService(
      client: () => client,
      dio: Dio()..httpClientAdapter = adapter,
    );
    GetIt.instance.registerSingleton<RecordingOwnersService>(owners);
  });

  tearDown(() async {
    owners.dispose();
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pumpButtons(
    WidgetTester tester, {
    AggregatedItem? item,
    List<AggregatedItem> loadedEpisodes = const [],
  }) async {
    final shown = item ?? _episode;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final vm = _ViewModel();
    when(() => vm.item).thenReturn(shown);
    when(() => vm.episodes).thenReturn(loadedEpisodes);
    when(() => vm.seriesEpisodes).thenReturn(const []);
    when(() => vm.seasons).thenReturn(const []);
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.seasonsLoaded).thenReturn(true);
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.actionsSettled).thenReturn(true);
    when(() => vm.supportsPersonalRating).thenReturn(false);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.features).thenReturn(const []);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: SingleChildScrollView(
            child: DetailActionButtons(
              viewModel: vm,
              itemId: shown.id,
              onSelectedMediaSourceChanged: (_) {},
            ),
          ),
        ),
      ),
    );
    // The owners lookup runs on real async time.
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets(
    'a finished recording typed Episode offers Add to My Recordings and warns '
    'before a shared delete',
    (tester) async {
      owners.setSupported(true);
      adapter.items['episode1'] = ['Alex'];
      await pumpButtons(tester);
      expect(adapter.requests, contains('/Moonfin/LiveTv/Owners/Lookup'));
      expect(owners.isMine(OwnedKind.item, 'episode1'), isFalse);

      // Add to My Recordings lives behind More.
      expect(find.byIcon(Icons.bookmark_add_outlined), findsNothing);
      await tester.tap(find.byIcon(Icons.expand_more));
      await tester.pump();
      expect(find.byIcon(Icons.bookmark_add_outlined), findsOneWidget);

      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.delete_forever));
      await tester.pump();
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
      expect(find.text(en.sharedDeleteOne('Alex')), findsOneWidget);
      await tester.tap(find.text(en.sharedKeep));
      await tester.pumpAndSettle();
      expect(find.text(en.sharedDeleteOne('Alex')), findsNothing);
    },
  );

  testWidgets('an unowned item typed Episode offers no claim', (tester) async {
    owners.setSupported(true);
    await pumpButtons(tester);
    expect(adapter.requests, contains('/Moonfin/LiveTv/Owners/Lookup'));
    expect(owners.isRecording('episode1'), isNull);
    if (find.byIcon(Icons.expand_more).evaluate().isNotEmpty) {
      await tester.tap(find.byIcon(Icons.expand_more));
      await tester.pump();
    }
    expect(find.byIcon(Icons.bookmark_add_outlined), findsNothing);
  });

  testWidgets('an unowned recording the plugin names can be claimed', (
    tester,
  ) async {
    owners.setSupported(true);
    adapter.recordings = {'episode1'};
    await pumpButtons(tester);
    expect(owners.isRecording('episode1'), isTrue);
    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pump();
    expect(find.byIcon(Icons.bookmark_add_outlined), findsOneWidget);
  });

  testWidgets('owners changing during a lookup read them once more, at most', (
    tester,
  ) async {
    owners.setSupported(true);
    adapter.items['episode1'] = ['Alex'];
    adapter.gate = Completer<void>();
    await pumpButtons(tester);
    const lookup = '/Moonfin/LiveTv/Owners/Lookup';
    expect(adapter.requests, [lookup]);

    // A recording changes twice while that lookup is still out.
    notifyLiveTvRecordingsChanged();
    notifyLiveTvRecordingsChanged();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(adapter.requests, [lookup]);

    // Its answer is dropped with the old cache, so one more read follows.
    adapter.gate!.complete();
    adapter.gate = null;
    for (var i = 0; i < 3; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(adapter.requests, [lookup, lookup]);
    expect(owners.isMine(OwnedKind.item, 'episode1'), isFalse);
  });

  testWidgets('owners are read again when support arrives after the screen', (
    tester,
  ) async {
    adapter.items['episode1'] = ['Alex'];
    await pumpButtons(tester);
    expect(adapter.requests, isEmpty);
    owners.setSupported(true);
    // Let the lookup start, then answer it on real async time.
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(adapter.requests, contains('/Moonfin/LiveTv/Owners/Lookup'));
    expect(owners.isMine(OwnedKind.item, 'episode1'), isFalse);
  });

  Future<void> pressDelete(WidgetTester tester) async {
    if (find.byIcon(Icons.delete_forever).evaluate().isEmpty) {
      if (find.byIcon(Icons.settings).evaluate().isEmpty) {
        await tester.tap(find.byIcon(Icons.expand_more));
        await tester.pump();
      }
      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byIcon(Icons.delete_forever));
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('deleting one recording says so while the plugin is down', (
    tester,
  ) async {
    when(
      () => sync.refreshAvailability(client),
    ).thenAnswer((_) async => false);
    owners.setSupported(true);
    adapter.status = 503;
    await tester.runAsync(() => owners.lookup(itemIds: ['other']));
    expect(owners.supported, isFalse);
    await pumpButtons(tester);
    await pressDelete(tester);
    expect(find.text(en.sharedDeleteUnknownOne), findsOneWidget);
    await tester.tap(find.text(en.sharedKeep));
    await tester.pumpAndSettle();

    owners.setSupported(false);
    await pressDelete(tester);
    expect(find.text(en.sharedDeleteUnknownOne), findsNothing);
    expect(find.text(en.deleteItem), findsOneWidget);
  });

  group('deleting a whole show', () {
    void serveEpisodes(Future<Map<String, dynamic>> Function() answer) {
      when(
        () => itemsApi.getItems(
          parentId: 'series1',
          recursive: true,
          includeItemTypes: const ['Episode'],
          startIndex: any(named: 'startIndex'),
          imageTypeLimit: 0,
          enableUserData: false,
        ),
      ).thenAnswer((_) => answer());
    }

    Future<Map<String, dynamic>> twoEpisodes() async => {
      'Items': [
        {'Id': 'episode1'},
        {'Id': 'episode2'},
      ],
      'TotalRecordCount': 2,
    };

    testWidgets('names everyone else who recorded any episode', (tester) async {
      owners.setSupported(true);
      serveEpisodes(twoEpisodes);
      adapter.items
        ..['episode1'] = ['Me']
        ..['episode2'] = ['Me', 'Alex'];
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expect(find.text(en.sharedDeleteOne('Alex')), findsOneWidget);
    });

    testWidgets('asks the usual question when only the user recorded it', (
      tester,
    ) async {
      owners.setSupported(true);
      serveEpisodes(twoEpisodes);
      adapter.items['episode1'] = ['Me'];
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expect(find.text(en.sharedKeep), findsNothing);
      expect(find.text(en.deleteConfirmMessage('Big Show')), findsOneWidget);
    });

    testWidgets('still warns from the loaded episodes when listing hangs', (
      tester,
    ) async {
      owners.setSupported(true);
      serveEpisodes(() => Completer<Map<String, dynamic>>().future);
      adapter.items['episode1'] = ['Alex'];
      await pumpButtons(tester, item: _series, loadedEpisodes: [_episode]);
      await pressDelete(tester);
      expect(find.text(en.sharedDeleteOne('Alex')), findsNothing);

      await tester.pump(const Duration(seconds: 5));
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pumpAndSettle();
      // The rest of the episodes went unchecked, so it says that too.
      expect(
        find.text(
          '${en.sharedDeleteOne('Alex')}\n\n${en.sharedDeleteMaybeMore}',
        ),
        findsOneWidget,
      );
    });

    void expectUnchecked() {
      expect(find.text(en.sharedDeleteUnknown), findsOneWidget);
      expect(find.text(en.deleteConfirmMessage('Big Show')), findsNothing);
    }

    testWidgets('says so when the episodes cannot be listed', (tester) async {
      owners.setSupported(true);
      serveEpisodes(() async => throw Exception('offline'));
      adapter.items['episode1'] = ['Me'];
      await pumpButtons(tester, item: _series, loadedEpisodes: [_episode]);
      await pressDelete(tester);
      expectUnchecked();

      await tester.tap(find.text(en.sharedKeep));
      await tester.pumpAndSettle();
      expect(find.text(en.sharedDeleteUnknown), findsNothing);
      expect(find.text(en.deleteConfirmMessage('Big Show')), findsNothing);
    });

    testWidgets('says so when the list stops short of its total', (
      tester,
    ) async {
      owners.setSupported(true);
      var asked = 0;
      serveEpisodes(
        () async => {
          'Items': [
            if (asked++ == 0) {'Id': 'episode1'},
          ],
          'TotalRecordCount': 2,
        },
      );
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expectUnchecked();
    });

    testWidgets('says so when the server repeats a page', (tester) async {
      owners.setSupported(true);
      serveEpisodes(
        () async => {
          'Items': [
            {'Id': 'episode1'},
            {'Id': 'episode2'},
          ],
          'TotalRecordCount': 4,
        },
      );
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expectUnchecked();
    });

    testWidgets('reads on when the server gives no total', (tester) async {
      owners.setSupported(true);
      final pages = [
        ['episode1'],
        ['episode2'],
        <String>[],
      ];
      serveEpisodes(
        () async => {
          'Items': [
            for (final id in pages.removeAt(0)) {'Id': id},
          ],
        },
      );
      adapter.items['episode2'] = ['Alex'];
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expect(find.text(en.sharedDeleteOne('Alex')), findsOneWidget);
    });

    testWidgets('says so while the plugin is not answering', (tester) async {
      when(
        () => sync.refreshAvailability(client),
      ).thenAnswer((_) async => false);
      owners.setSupported(true);
      serveEpisodes(twoEpisodes);
      adapter.status = 503;
      await tester.runAsync(() => owners.lookup(itemIds: ['other']));
      expect(owners.supported, isFalse);
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expectUnchecked();
      await tester.tap(find.text(en.sharedKeep));
      await tester.pumpAndSettle();

      // Once it says it doesn't keep owners, there is nothing to check.
      owners.setSupported(false);
      await pressDelete(tester);
      expect(find.text(en.sharedDeleteUnknown), findsNothing);
      expect(find.text(en.deleteConfirmMessage('Big Show')), findsOneWidget);
    });

    testWidgets('says so when one batch of owners fails', (tester) async {
      owners.setSupported(true);
      serveEpisodes(
        () async => {
          'Items': [
            for (var i = 0; i < 250; i++) {'Id': 'show$i'},
          ],
          'TotalRecordCount': 250,
        },
      );
      // Alex's episode is in the batch that fails.
      adapter
        ..items['show0'] = ['Me']
        ..refuses = (ids) => ids.contains('show249');
      await pumpButtons(tester, item: _series);
      await pressDelete(tester);
      expectUnchecked();

      // With no screen left to tell, the failed lookup isn't tried again.
      await tester.pumpWidget(const SizedBox.shrink());
      final asked = adapter.requests.length;
      await tester.pump(const Duration(minutes: 5));
      expect(adapter.requests, hasLength(asked));
    });
  });

  group('who recorded it', () {
    Future<void> pumpRecordedBy(
      WidgetTester tester,
      List<String> names, {
      AggregatedItem? item,
    }) async {
      adapter.items['episode1'] = names;
      await tester.runAsync(() => owners.lookupUnknownItems(['episode1']));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: Column(
            children: [
              RecordedByDetailLine(item: item ?? _episode),
              RecordedByBadge(item: item ?? _episode, cardWidth: 200),
            ],
          ),
        ),
      );
    }

    for (final (names, text) in [
      (['Alex'], en.recordedByOne('Alex')),
      (['Alex', 'Me'], en.recordedByTwo('Me', 'Alex')),
      (['Alex', 'Sam', 'Me'], en.recordedByMany('Me', 2)),
    ]) {
      testWidgets('reads "$text"', (tester) async {
        owners.setSupported(true);
        await pumpRecordedBy(tester, names);
        expect(find.text(text), findsOneWidget);
        expect(find.byType(RecordingOwnerBadge), findsOneWidget);
      });
    }

    testWidgets('says nothing for an unowned episode', (tester) async {
      owners.setSupported(true);
      await pumpRecordedBy(tester, const []);
      expect(find.byType(Text), findsNothing);
      expect(find.byType(RecordingOwnerBadge), findsNothing);
    });

    testWidgets('says nothing without the plugin', (tester) async {
      await pumpRecordedBy(tester, const ['Alex']);
      expect(adapter.requests, isEmpty);
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('says nothing while it is still recording', (tester) async {
      owners.setSupported(true);
      await pumpRecordedBy(
        tester,
        const ['Alex'],
        item: AggregatedItem(
          id: 'episode1',
          serverId: 'server-1',
          rawData: {..._episode.rawData, 'Status': 'InProgress'},
        ),
      );
      expect(find.byType(Text), findsNothing);
    });

    test('known owners are not asked for again', () async {
      owners.setSupported(true);
      adapter.items['episode1'] = ['Alex'];
      await Future.wait([
        owners.lookupUnknownItems(['episode1']),
        owners.lookupUnknownItems(['episode1']),
      ]);
      await owners.lookupUnknownItems(['EPISODE-1']);
      expect(adapter.requests, hasLength(1));
    });
  });

  testWidgets('a lookup the plugin turned away is tried again a minute later', (
    tester,
  ) async {
    // The plugin's Ping still says it keeps owners.
    when(() => sync.refreshAvailability(client)).thenAnswer((_) async {
      owners.setSupported(true);
      return true;
    });
    owners.setSupported(true);
    adapter
      ..items['episode1'] = ['Alex']
      ..status = 503;
    void ask() => unawaited(owners.lookupUnknownItems(['episode1']));
    owners.addListener(ask);
    Future<void> settle() async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump(const Duration(milliseconds: 10));
      }
    }

    ask();
    await settle();
    expect(owners.supported, isTrue);
    expect(adapter.requests, hasLength(1));

    adapter.status = 200;
    await tester.pump(const Duration(seconds: 59));
    await settle();
    expect(adapter.requests, hasLength(1));

    await tester.pump(const Duration(seconds: 1));
    await settle();
    expect(adapter.requests, hasLength(2));
    expect(owners.ownersOf(OwnedKind.item, 'episode1'), hasLength(1));
  });

  group('after a failed lookup', () {
    late int asks;

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump(const Duration(milliseconds: 10));
      }
    }

    void listen() {
      asks = 0;
      owners.addListener(() {
        asks++;
        unawaited(owners.lookupUnknownItems(['episode1']));
      });
    }

    testWidgets('the owners are asked for again a minute later', (
      tester,
    ) async {
      owners.setSupported(true);
      listen();
      adapter
        ..items['episode1'] = ['Alex']
        ..status = 500;
      // A plain lookup, as the Recordings screen makes.
      unawaited(owners.lookup(itemIds: ['episode1']));
      await settle(tester);
      expect(owners.supported, isTrue);
      expect(adapter.requests, hasLength(1));

      adapter.status = 200;
      await tester.pump(const Duration(minutes: 1));
      await settle(tester);
      expect(adapter.requests, hasLength(2));
      expect(owners.ownersOf(OwnedKind.item, 'episode1'), hasLength(1));
    });

    testWidgets('other items are still asked for, and one retry covers all', (
      tester,
    ) async {
      owners.setSupported(true);
      owners.addListener(() {});
      adapter.items['episode1'] = ['Alex'];
      unawaited(owners.lookup(itemIds: ['episode1']));
      await settle(tester);
      expect(adapter.requests, hasLength(1));

      // A refresh fails, which keeps the owners already shown.
      adapter.status = 500;
      unawaited(owners.lookup(itemIds: ['episode1']));
      await settle(tester);
      expect(owners.ownersOf(OwnedKind.item, 'episode1'), hasLength(1));

      await tester.pump(const Duration(seconds: 30));
      unawaited(owners.lookup(itemIds: ['episode3']));
      await settle(tester);
      expect(adapter.requests, hasLength(3));

      adapter
        ..status = 200
        ..items['episode1'] = ['Alex', 'Sam']
        ..items['episode2'] = ['Kim'];
      unawaited(owners.lookupUnknownItems(['episode2', 'episode3']));
      await settle(tester);
      expect(adapter.requests, hasLength(4));
      expect(owners.ownersOf(OwnedKind.item, 'episode2'), hasLength(1));
      expect(owners.isMine(OwnedKind.item, 'episode3'), isNull);

      await tester.pump(const Duration(seconds: 30));
      await settle(tester);
      expect(adapter.requests, hasLength(5));
      expect(owners.ownersOf(OwnedKind.item, 'episode1'), hasLength(2));
      expect(owners.isMine(OwnedKind.item, 'episode3'), isFalse);
    });

    testWidgets('an outage is pinged each minute until it is over', (
      tester,
    ) async {
      var pings = 0;
      when(() => sync.refreshAvailability(client)).thenAnswer((_) async {
        final back = ++pings == 3;
        owners.setSupported(back, answered: back);
        return back;
      });
      owners.setSupported(true);
      listen();
      adapter
        ..items['episode1'] = ['Alex']
        ..status = 503;
      unawaited(owners.lookup(itemIds: ['episode1']));
      await settle(tester);
      expect(pings, 1);
      expect(owners.supported, isFalse);

      adapter.status = 200;
      await tester.pump(const Duration(minutes: 1));
      await settle(tester);
      expect(pings, 2);
      expect(owners.supported, isFalse);

      await tester.pump(const Duration(minutes: 1));
      await settle(tester);
      expect(pings, 3);
      expect(owners.ownersOf(OwnedKind.item, 'episode1'), hasLength(1));

      await tester.pump(const Duration(minutes: 5));
      expect(pings, 3);
      expect(asks, lessThan(10));
    });
  });

  testWidgets('many owners stay clear of the play icon in Marquee on a phone', (
    tester,
  ) async {
    owners.setSupported(true);
    adapter.items['episode1'] = ['Me', 'Alex', 'Sam', 'Kim'];
    await tester.runAsync(() => owners.lookupUnknownItems(['episode1']));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MarqueeEpisodeList(
            episodes: [_episode],
            imageUrlOf: (_) => null,
            overviewOf: (_) => null,
            onPlay: (_) {},
            onOpen: (_) {},
          ),
        ),
      ),
    );
    final badge = tester.getRect(find.byType(RecordingOwnerBadge));
    final play = tester.getRect(find.byIcon(Icons.play_circle_fill_rounded));
    expect(badge.overlaps(play), isFalse);
  });
}
