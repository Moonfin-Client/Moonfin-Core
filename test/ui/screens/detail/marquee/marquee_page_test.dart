import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../../support/pump_cards.dart';
import '../../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _Client extends Mock implements MediaServerClient {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _PluginSync extends Mock implements PluginSyncService {}

class _ItemsApi extends Mock implements ItemsApi {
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
  final played = <String>[];

  @override
  Future<void> playForItem(AggregatedItem item) async => played.add(item.id);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  late _ItemsApi itemsApi;
  late _ThemeMusic themeMusic;
  late UserPreferences prefs;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    final client = _Client();
    itemsApi = _ItemsApi();
    themeMusic = _ThemeMusic();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final offline = _OfflineRepository();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(() => offline.getSeriesEpisodes(any()))
        .thenAnswer((_) async => const []);
    final playback = _PlaybackManager();
    when(() => playback.state).thenReturn(PlayerState());
    when(() => playback.queueService).thenReturn(QueueService());
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.seerrEntryAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    final tmdb = TmdbRepository(client);
    GetIt.instance
      ..unregister<PlaybackManager>()
      ..registerSingleton<PlaybackManager>(playback)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<TmdbRepository>(tmdb)
      ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<OfflineRepository>(offline)
      ..registerSingleton<BackgroundService>(_BackgroundService())
      ..registerSingleton<ThemeMusicService>(themeMusic)
      ..registerSingleton<BlockedContentGate>(
        BlockedContentGate(client, prefs),
      );
  });

  tearDown(tearDownBottomNav);

  const movie = {
    'Id': 'item-1',
    'Name': 'Arrival',
    'Type': 'Movie',
    'ProductionYear': 2016,
    'OfficialRating': 'PG-13',
    'CommunityRating': 7.9,
    'RunTimeTicks': 116 * 60 * 10000000,
    'Genres': ['Drama', 'Sci-Fi', 'Mystery'],
    'Taglines': ['Why are they here?'],
    'Overview': 'A linguist works with the military to talk to visitors.',
    'Studios': [
      {'Name': 'Paramount'},
      {'Name': 'FilmNation'},
    ],
    'Chapters': [
      {'Name': 'Opening', 'StartPositionTicks': 0},
      {'Name': 'Arrival', 'StartPositionTicks': 5820000000},
      {'Name': 'The Shell', 'StartPositionTicks': 12750000000},
    ],
    'People': [
      {
        'Id': 'p1',
        'Name': 'Amy Adams',
        'Role': 'Louise Banks',
        'Type': 'Actor',
      },
      {'Id': 'p2', 'Name': 'Jeremy Renner', 'Role': 'Ian', 'Type': 'Actor'},
      {'Id': 'p3', 'Name': 'Denis Villeneuve', 'Type': 'Director'},
      {'Id': 'p4', 'Name': 'Eric Heisserer', 'Type': 'Writer'},
    ],
    'MediaSources': [
      {
        'Id': 'ms1',
        'Container': 'mkv',
        'Size': 18200000000,
        'Bitrate': 52100000,
        'RunTimeTicks': 116 * 60 * 10000000,
        'MediaStreams': [
          {
            'Type': 'Video',
            'Index': 0,
            'Codec': 'hevc',
            'Profile': 'Main 10',
            'Width': 3840,
            'Height': 1606,
            'VideoRange': 'HDR',
            'VideoRangeType': 'HDR10',
          },
          {
            'Type': 'Audio',
            'Index': 1,
            'Language': 'eng',
            'DisplayTitle': 'English - TrueHD - 7.1 - Default',
            'IsDefault': true,
          },
          {
            'Type': 'Subtitle',
            'Index': 2,
            'Language': 'eng',
            'DisplayTitle': 'English - SRT',
          },
        ],
      },
    ],
  };

  final screens = {
    'TV': (InterfaceLayout.tv, const Size(960, 540)),
    'desktop': (InterfaceLayout.desktop, const Size(1440, 900)),
    'phone': (InterfaceLayout.phone, const Size(400, 870)),
  };

  for (final MapEntry(key: name, value: (layout, size)) in screens.entries) {
    testWidgets('a movie lays out on $name, on every tab', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      PlatformDetection.setInterfaceLayout(layout);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      await prefs.set(
        UserPreferences.detailScreenStyle,
        DetailScreenStyle.marquee,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildTheme(ThemeRegistry.active),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ItemDetailScreen(itemId: 'item-1'),
        ),
      );
      itemsApi.pending['item-1']!.complete(movie);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await pumpCards(tester);

      expect(find.text('Why are they here?'), findsOneWidget);
      expect(find.textContaining('Chapters'), findsOneWidget);
      expect(find.text('1 · Opening'), findsOneWidget);
      expect(find.textContaining('1h 56m'), findsWidgets);
      // A card keeps its own width and leaves the gap to the next one.
      final first = tester.getRect(
        find.ancestor(
          of: find.text('1 · Opening'),
          matching: find.byType(MediaCard),
        ),
      );
      final second = tester.getRect(
        find.ancestor(
          of: find.text('2 · Arrival'),
          matching: find.byType(MediaCard),
        ),
      );
      expect(second.left - first.right, greaterThanOrEqualTo(12));
      // The strip stays on one line, with the media line right under it on
      // the phone and right beside it elsewhere.
      final play = tester.getRect(find.text('Play'));
      final audio = tester.getRect(find.text('ENG').first);
      if (layout == InterfaceLayout.phone) {
        expect(audio.top - play.bottom, lessThan(40));
        // The tab bar fits the screen and the strip spans it: its last
        // button ends at the right margin.
        final lastTab = tester.getRect(find.text('Details'));
        expect(lastTab.right, lessThanOrEqualTo(size.width - 16));
        final more = tester.getRect(find.byIcon(Icons.more_horiz).last);
        expect(more.right, greaterThan(size.width - 16 - 48));
      } else {
        expect((audio.center.dy - play.center.dy).abs(), lessThan(4));
      }

      // The people are on the first tab, with no tab of their own.
      expect(find.text('Cast & Crew'), findsNothing);
      expect(find.text('Amy Adams'), findsOneWidget);
      expect(find.text('Directors and writers'), findsOneWidget);
      // A row that slides sideways on every layout, the phone included.
      expect(
        find.ancestor(
          of: find.text('Amy Adams'),
          matching: find.byType(LockedFocusRow<Map<String, dynamic>>),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Details'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Paramount'), findsOneWidget);
      expect(find.text('HEVC Main 10 · HDR10'), findsOneWidget);

      await tester.tap(find.text('Movie'));
      await tester.pump(const Duration(milliseconds: 600));
      await pumpCards(tester);
      expect(find.text('1 · Opening'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('a desktop movie without chapters still has its cast up front', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ItemDetailScreen(itemId: 'item-1'),
      ),
    );
    itemsApi.pending['item-1']!.complete({...movie}..remove('Chapters'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('Chapters'), findsNothing);
    expect(find.text('Amy Adams'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a long synopsis opens to its full text on a click', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ItemDetailScreen(itemId: 'item-1'),
      ),
    );
    final long = List.filled(40, 'A linguist talks to visitors.').join(' ');
    itemsApi.pending['item-1']!.complete({...movie, 'Overview': long});
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final cut = tester.getSize(find.text(long)).height;
    await tester.tap(find.text('More'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Less'), findsOneWidget);
    expect(tester.getSize(find.text(long)).height, greaterThan(cut));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Opens a collection of [count] films whose saved order runs newest first,
  /// the opposite of the server's pages. [onPage] runs before each page is
  /// answered, so a test can hold or fail one.
  Future<void> openCollection(
    WidgetTester tester, {
    required int count,
    required InterfaceLayout layout,
    required Size size,
    required Future<void> Function(int start) onPage,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(layout);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );
    final films = [
      for (var i = 0; i < count; i++)
        {
          'Id': 'film-$i',
          'Name': 'Film $i',
          'Type': 'Movie',
          'ProductionYear': 1960 + i,
          'ServerId': 'server-1',
        },
    ];
    when(
      () => itemsApi.getItems(
        parentId: 'box-1',
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer((call) async {
      final start = call.namedArguments[#startIndex] as int? ?? 0;
      final limit = call.namedArguments[#limit] as int? ?? count;
      await onPage(start);
      return {
        'Items': films.skip(start).take(limit).toList(),
        'TotalRecordCount': count,
      };
    });
    final plugin = GetIt.instance<PluginSyncService>();
    final client = GetIt.instance<MediaServerClient>();
    when(() => plugin.collectionOrderSupported(client)).thenReturn(true);
    when(() => plugin.fetchCustomCollectionOrder(client, 'box-1')).thenAnswer(
      (_) async => [for (final f in films.reversed) f['Id']! as String],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ItemDetailScreen(itemId: 'box-1'),
      ),
    );
    itemsApi.pending['box-1']!.complete({
      'Id': 'box-1',
      'Name': 'Many Films',
      'Type': 'BoxSet',
    });
    await settle(tester);
  }

  testWidgets('a collection in its own order reads every page before the '
      'films row settles', (tester) async {
    final pageTwo = Completer<void>();
    await openCollection(
      tester,
      count: 60,
      layout: InterfaceLayout.desktop,
      size: const Size(1440, 900),
      onPage: (start) async {
        if (start == 50) await pageTwo.future;
      },
    );

    expect(find.textContaining('50 films'), findsNothing);
    expect(find.text('Film 49'), findsNothing);
    pageTwo.complete();
    await settle(tester);
    verify(
      () => itemsApi.getItems(
        parentId: 'box-1',
        startIndex: 50,
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
      ),
    ).called(1);
    expect(find.textContaining('60 films'), findsWidgets);
    // The newest film, from the second page, leads the row.
    expect(find.text('Film 59'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a page that loads late leaves the films row and its focus alone', (
    tester,
  ) async {
    final pageTwo = Completer<void>();
    final pageThree = Completer<void>();
    var fail = true;
    await openCollection(
      tester,
      count: 160,
      layout: InterfaceLayout.tv,
      size: const Size(960, 540),
      onPage: (start) async {
        if (start == 50 && fail) throw Exception('offline');
        if (start == 50) await pageTwo.future;
        if (start == 100) await pageThree.future;
      },
    );

    String? focused() => FocusManager.instance.primaryFocus?.debugLabel;

    // The second page failed, so the row shows what the first one brought.
    final row = find.byWidgetPredicate((w) => w is LockedFocusRow);
    expect(row, findsOneWidget);

    // Focus near the end asks for that page again.
    fail = false;
    tester.state<LockedFocusRowState<dynamic>>(row).requestFocusAt(45);
    await tester.pump(const Duration(milliseconds: 50));
    final onRow = focused();
    expect(onRow, isNotNull);
    pageTwo.complete();
    await settle(tester);
    expect(row, findsOneWidget, reason: 'the row stays while pages load');
    expect(focused(), onRow);
    pageThree.complete();
    await settle(tester);
    await settle(tester);
    expect(row, findsOneWidget);
    expect(focused(), onRow);
    expect(find.textContaining('160 films'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
