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
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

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

  Completer<List<Map<String, dynamic>>>? features;

  @override
  Future<List<Map<String, dynamic>>> getSpecialFeatures(String itemId) =>
      features?.future ?? Future.value(const []);

  Completer<Map<String, dynamic>>? seasons;
  Completer<Map<String, dynamic>>? episodes;

  @override
  Future<Map<String, dynamic>> getSeasons(String seriesId, {String? fields}) =>
      seasons?.future ?? Future.value(const {'Items': []});

  @override
  Future<Map<String, dynamic>> getEpisodes(
    String seriesId, {
    String? seasonId,
    String? fields,
  }) => episodes?.future ?? Future.value(const {'Items': []});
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

const _movieCard = AggregatedItem(
  id: 'item-1',
  serverId: 'srv1',
  rawData: {'Id': 'item-1', 'Name': 'From the card', 'Type': 'Movie'},
);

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

  Future<void> pumpScreen(
    WidgetTester tester,
    AggregatedItem card, {
    bool quickLook = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ItemDetailScreen(
          itemId: card.id,
          cardItem: card,
          quickLook: quickLook,
        ),
      ),
    );
  }

  // Premiere draws the name in capitals.
  Finder named(String name) =>
      find.textContaining(RegExp(name, caseSensitive: false));

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  for (final layout in [InterfaceLayout.tv, InterfaceLayout.phone]) {
    for (final style in DetailScreenStyle.values) {
      for (final type in ['Movie', 'Series']) {
        testWidgets('${style.name} on ${layout.name} draws a $type card, '
            'then the full item', (tester) async {
          if (layout == InterfaceLayout.tv) {
            tester.view.devicePixelRatio = 1;
            tester.view.physicalSize = const Size(1920, 1080);
            addTearDown(tester.view.reset);
          } else {
            usePhoneView(tester);
          }
          PlatformDetection.setInterfaceLayout(layout);
          await prefs.set(UserPreferences.detailScreenStyle, style);
          final raw = {'Id': 'item-1', 'Name': 'From the card', 'Type': type};

          await pumpScreen(
            tester,
            AggregatedItem(id: 'item-1', serverId: 'srv1', rawData: raw),
            quickLook: style == DetailScreenStyle.quickLook,
          );
          expect(named('From the card'), findsWidgets);
          expect(themeMusic.played, isEmpty);

          itemsApi.pending['item-1']!.complete({
            ...raw,
            'Name': 'The full item',
            'Overview': 'An overview',
          });
          await tester.pump();
          expect(named('From the card'), findsNothing);
          expect(named('The full item'), findsWidgets);
          expect(
            themeMusic.played,
            style == DetailScreenStyle.quickLook ? isEmpty : ['item-1'],
          );

          await unmount(tester);
        });
      }
    }
  }

  // The layouts that would shift when the full item lands hold their text
  // until then.
  const held = {
    InterfaceLayout.tv: {
      DetailScreenStyle.classic,
      DetailScreenStyle.modern,
      DetailScreenStyle.spotlight,
      DetailScreenStyle.nouveau,
      DetailScreenStyle.minimalist,
      DetailScreenStyle.premiere,
      DetailScreenStyle.frost,
      DetailScreenStyle.marquee,
    },
    InterfaceLayout.phone: {
      DetailScreenStyle.classic,
      DetailScreenStyle.modern,
      DetailScreenStyle.spotlight,
      DetailScreenStyle.nouveau,
      DetailScreenStyle.stage,
      DetailScreenStyle.marquee,
    },
  };

  Finder hidden(String name) => find.ancestor(
    of: named(name),
    matching: find.byWidgetPredicate(
      (w) => w is AnimatedOpacity && w.opacity == 0,
    ),
  );

  for (final MapEntry(key: layout, value: styles) in held.entries) {
    for (final style in DetailScreenStyle.values) {
      final holds = styles.contains(style);
      testWidgets('${style.name} on ${layout.name} '
          "${holds ? 'hides' : 'shows'} the card's text before the full "
          'item', (tester) async {
        if (layout == InterfaceLayout.tv) {
          tester.view.devicePixelRatio = 1;
          tester.view.physicalSize = const Size(1920, 1080);
          addTearDown(tester.view.reset);
        } else {
          usePhoneView(tester);
        }
        PlatformDetection.setInterfaceLayout(layout);
        await prefs.set(UserPreferences.detailScreenStyle, style);

        await pumpScreen(
          tester,
          _movieCard,
          quickLook: style == DetailScreenStyle.quickLook,
        );
        expect(hidden('From the card'), holds ? findsWidgets : findsNothing);

        itemsApi.pending['item-1']!.complete({
          ..._movieCard.rawData,
          'Name': 'The full item',
          'Overview': 'An overview',
        });
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump(const Duration(milliseconds: 300));
        expect(named('The full item'), findsWidgets);
        expect(hidden('The full item'), findsNothing);

        await unmount(tester);
      });
    }
  }

  testWidgets('holds the text until the late details are in, then shows it '
      'in place', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.premiere);
    itemsApi.features = Completer();

    await pumpScreen(tester, _movieCard);
    itemsApi.pending['item-1']!.complete({
      ..._movieCard.rawData,
      'Name': 'The full item',
      'Overview': 'An overview',
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(hidden('The full item'), findsWidgets);
    final title = tester.element(named('The full item').first);

    itemsApi.features!.complete(const []);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(hidden('The full item'), findsNothing);
    // Letting go of the hold doesn't rebuild the page underneath it.
    expect(tester.element(named('The full item').first), same(title));

    await unmount(tester);
  });

  /// Where each piece of text on screen sits, leaving out text held at
  /// opacity 0, which nobody can see move, and the buttons, which can still
  /// change once late lookups land after the action wait. A text can show
  /// twice, like "2 Seasons" in the info line and as the seasons row's title.
  Map<String, List<Offset>> visibleText(WidgetTester tester) {
    final hiddenBy = find.byWidgetPredicate(
      (w) =>
          (w is Opacity && w.opacity == 0) ||
          (w is AnimatedOpacity && w.opacity == 0) ||
          w is DetailActionButtons,
    );
    final hidden = find.descendant(of: hiddenBy, matching: find.byType(Text));
    final hiddenElements = hidden.evaluate().toSet();
    final found = <String, List<Offset>>{};
    for (final e in find.byType(Text).evaluate()) {
      if (hiddenElements.contains(e) || e.renderObject is! RenderBox) continue;
      (found[(e.widget as Text).data ?? '${e.widget.hashCode}'] ??= []).add(
        (e.renderObject! as RenderBox).localToGlobal(Offset.zero),
      );
    }
    return found;
  }

  for (final style in [
    DetailScreenStyle.minimalist,
    DetailScreenStyle.spotlight,
    DetailScreenStyle.marquee,
  ]) {
    testWidgets("${style.name} doesn't move a show's page when its seasons "
        'land late', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1920, 1080);
      addTearDown(tester.view.reset);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      await prefs.set(UserPreferences.detailScreenStyle, style);
      itemsApi
        ..seasons = Completer()
        ..episodes = Completer();
      const show = {'Id': 'item-1', 'Name': 'The show', 'Type': 'Series'};

      await pumpScreen(
        tester,
        const AggregatedItem(id: 'item-1', serverId: 'srv1', rawData: show),
      );
      itemsApi.pending['item-1']!.complete({
        ...show,
        'Overview': 'An overview',
        'ChildCount': 2,
        'People': [
          {'Id': 'p1', 'Name': 'An actor', 'Type': 'Actor'},
        ],
      });
      await tester.pump();
      // Past the action wait, so the page shows while the seasons are out.
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 300));
      final before = visibleText(tester);
      expect(before, isNotEmpty);

      itemsApi.seasons!.complete({
        'Items': [
          for (final n in [1, 2])
            {
              'Id': 's$n',
              'Name': 'Season $n',
              'Type': 'Season',
              'IndexNumber': n,
              'SeriesId': 'item-1',
              'ChildCount': 1,
            },
        ],
      });
      itemsApi.episodes!.complete({
        'Items': [
          for (final n in [1, 2])
            {
              'Id': 'e$n',
              'Name': 'Episode in season $n',
              'Type': 'Episode',
              'IndexNumber': 1,
              'ParentIndexNumber': n,
              'SeriesId': 'item-1',
              'SeasonId': 's$n',
            },
        ],
      });
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final after = visibleText(tester);
      for (final MapEntry(key: text, value: at) in before.entries) {
        if (after[text] case final moved?) {
          expect(moved, containsAll(at), reason: '"$text" moved');
        }
      }
      expect(before.keys, contains('The show'));

      await unmount(tester);
    });
  }

  testWidgets("a show offers Shuffle by its season count until the seasons "
      'land', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.classic,
    );
    itemsApi.seasons = Completer();
    const show = {
      'Id': 'item-1',
      'Name': 'The show',
      'Type': 'Series',
      'ChildCount': 2,
    };

    await pumpScreen(
      tester,
      const AggregatedItem(id: 'item-1', serverId: 'srv1', rawData: show),
    );
    itemsApi.pending['item-1']!.complete(show);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 300));
    expect(named('Shuffle'), findsOneWidget);

    itemsApi.seasons!.complete(const {'Items': []});
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(named('Shuffle'), findsNothing);

    await unmount(tester);
  });

  testWidgets('theme music waits for the full item to pass the parental gate', (
    tester,
  ) async {
    await prefs.set(UserPreferences.blockedParentalRatings, 'TV-MA');
    const raw = {'Id': 'item-1', 'Name': 'From the card', 'Type': 'Movie'};

    await pumpScreen(
      tester,
      const AggregatedItem(
        id: 'item-1',
        serverId: 'srv1',
        rawData: {...raw, 'OfficialRating': 'PG'},
      ),
    );
    expect(named('From the card'), findsWidgets);

    itemsApi.pending['item-1']!.complete({...raw, 'OfficialRating': 'TV-MA'});
    await tester.pump();
    expect(named('From the card'), findsNothing);
    expect(themeMusic.played, isEmpty);

    await unmount(tester);
  });

  testWidgets('theme music stays off when the full item fails to load', (
    tester,
  ) async {
    await pumpScreen(tester, _movieCard);
    itemsApi.pending['item-1']!.completeError(Exception('offline'));
    await tester.pump();
    expect(named('From the card'), findsNothing);
    expect(themeMusic.played, isEmpty);

    await unmount(tester);
  });

  testWidgets("coming back to the app doesn't play the card's theme", (
    tester,
  ) async {
    await pumpScreen(tester, _movieCard);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(themeMusic.played, isEmpty);

    itemsApi.pending['item-1']!.complete(_movieCard.rawData);
    await tester.pump();
    expect(themeMusic.played, ['item-1']);

    await unmount(tester);
  });

  testWidgets('the navbar stays up while a title loads, except over an '
      "album's hero on TV", (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    bool chrome() => tester
        .widget<NavigationLayout>(find.byType(NavigationLayout).first)
        .showNavigationChrome;

    // No card to start from, so nothing is known until the item comes.
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ItemDetailScreen(itemId: 'item-1'),
      ),
    );
    await tester.pump();
    expect(chrome(), isTrue, reason: 'hidden while the title loads');
    itemsApi.pending['item-1']!.complete(_movieCard.rawData);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(chrome(), isTrue);
    await unmount(tester);

    await pumpScreen(
      tester,
      const AggregatedItem(
        id: 'album-1',
        serverId: 'srv1',
        rawData: {'Id': 'album-1', 'Name': 'An album', 'Type': 'MusicAlbum'},
      ),
    );
    await tester.pump();
    expect(chrome(), isFalse, reason: "shown over the album's hero");
    await unmount(tester);

    // Without a card nothing says it's an album until it loads, so the navbar
    // goes once it does.
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ItemDetailScreen(itemId: 'album-2'),
      ),
    );
    await tester.pump();
    expect(chrome(), isTrue);
    itemsApi.pending['album-2']!.complete({
      'Id': 'album-2',
      'Name': 'Another album',
      'Type': 'MusicAlbum',
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(chrome(), isFalse);
    await unmount(tester);
  });

  for (final type in ['MusicAlbum', 'Playlist']) {
    testWidgets('a $type card the page has to wait on keeps the navbar away '
        'while it loads on TV', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1920, 1080);
      addTearDown(tester.view.reset);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      // An unrated card waits for the full item while a rating is blocked.
      await prefs.set(UserPreferences.blockedParentalRatings, 'TV-MA');
      bool chrome() => tester
          .widget<NavigationLayout>(find.byType(NavigationLayout).first)
          .showNavigationChrome;

      await pumpScreen(
        tester,
        AggregatedItem(
          id: 'list-1',
          serverId: 'srv1',
          rawData: {'Id': 'list-1', 'Name': 'A list', 'Type': type},
        ),
      );
      await tester.pump();
      expect(find.text('A list'), findsNothing, reason: 'card copy drawn');
      expect(chrome(), isFalse, reason: 'shown while it loads');
      itemsApi.pending['list-1']!.complete({
        'Id': 'list-1',
        'Name': 'A list',
        'Type': type,
      });
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(chrome(), isFalse);
      await unmount(tester);
    });
  }

  bool navbarShown(WidgetTester tester) => tester
      .widget<NavigationLayout>(find.byType(NavigationLayout))
      .showNavigationChrome;

  ScrollPosition pageScroll(WidgetTester tester) => tester
      .stateList<ScrollableState>(find.byType(Scrollable))
      .map((scrollable) => scrollable.position)
      .firstWhere(
        (p) =>
            p.axis == Axis.vertical &&
            p.hasContentDimensions &&
            p.maxScrollExtent > 0,
      );

  Future<void> pumpScrolledPage(
    WidgetTester tester,
    DetailScreenStyle style,
  ) async {
    // Short enough that every style has somewhere to scroll.
    usePhoneView(tester, size: const Size(390, 400));
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await prefs.set(UserPreferences.detailScreenStyle, style);
    await pumpScreen(tester, _movieCard);
    itemsApi.pending['item-1']!.complete({
      ..._movieCard.rawData,
      'Overview': 'An overview',
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(navbarShown(tester), isTrue);

    pageScroll(tester).jumpTo(100);
    await tester.pump();
    expect(navbarShown(tester), isFalse);
  }

  for (final style in const [
    DetailScreenStyle.classic,
    DetailScreenStyle.modern,
    DetailScreenStyle.spotlight,
    DetailScreenStyle.nouveau,
    DetailScreenStyle.stage,
    DetailScreenStyle.premiere,
    DetailScreenStyle.marquee,
  ]) {
    testWidgets('${style.name} hides the navbar while scrolled, through a '
        'settings change too', (tester) async {
      await pumpScrolledPage(tester, style);

      await prefs.set(
        UserPreferences.use24HourClock,
        !prefs.get(UserPreferences.use24HourClock),
      );
      await tester.pump();
      expect(navbarShown(tester), isFalse);

      pageScroll(tester).jumpTo(0);
      await tester.pump();
      expect(navbarShown(tester), isTrue);

      await unmount(tester);
    });
  }

  testWidgets('a style that comes in under a scrolled page shows the navbar', (
    tester,
  ) async {
    await pumpScrolledPage(tester, DetailScreenStyle.stage);

    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.classic,
    );
    await tester.pump();
    expect(navbarShown(tester), isTrue);

    await unmount(tester);
  });
}
