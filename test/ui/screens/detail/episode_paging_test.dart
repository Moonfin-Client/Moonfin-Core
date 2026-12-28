import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/ui/screens/detail/detail_screen_picker.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/kids/kids_detail_content.dart';
import 'package:moonfin/ui/widgets/focus/focus_pager.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _ImageApi extends Mock implements ImageApi {}

class _PluginSync extends Mock implements PluginSyncService {}

class _SessionRepository extends Mock implements SessionRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _QueueService extends Mock implements QueueService {}

Future<UserPreferences> _preferences() async {
  SharedPreferences.setMockInitialValues({});
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;
  late UserPreferences prefs;

  setUp(() async {
    await GetIt.instance.reset();
    client = _Client();
    itemsApi = _ItemsApi();
    prefs = await _preferences();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);

    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    // Minimalist hands non-video types to Spotlight, which asks for this.
    when(() => plugin.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    GetIt.instance.registerSingleton<UserRepository>(UserRepository());
    GetIt.instance.registerSingleton<PlaybackManager>(_PlaybackManager());
    GetIt.instance.registerSingleton<OfflineRepository>(_OfflineRepository());
    final playback = GetIt.instance<PlaybackManager>();
    when(() => playback.queueService).thenReturn(_QueueService());
    when(
      () => GetIt.instance<OfflineRepository>().getItem(any()),
    ).thenAnswer((_) async => null);
    when(
      () => GetIt.instance<OfflineRepository>().getSeriesEpisodes(any()),
    ).thenAnswer((_) async => const []);
    when(
      () => GetIt.instance<OfflineRepository>().getSeasonEpisodes(any()),
    ).thenAnswer((_) async => const []);
    final seerrStore = PreferenceStore();
    await seerrStore.init();
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(seerrStore, _SessionRepository()),
    );

    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    final imageApi = _ImageApi();
    when(
      () => imageApi.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/primary');
    when(
      () => imageApi.getLogoImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/logo');
    when(
      () => imageApi.getBackdropImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        index: any(named: 'index'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/backdrop');
    when(() => client.imageApi).thenReturn(imageApi);
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    GetIt.instance.registerSingleton<RowDataSource>(RowDataSource(client));
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    when(() => factory.serverIdOf(client)).thenReturn('srv');
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    final tmdb = TmdbRepository(client);
    GetIt.instance.registerSingleton<TmdbRepository>(tmdb);
    GetIt.instance.registerSingleton<MdbListRepository>(
      MdbListRepository(client, tmdb),
    );
  });

  tearDown(() => GetIt.instance.reset());

  const episodeCount = 30;

  Map<String, dynamic> episode(int n) => {
    'Id': 'ep-$n',
    'Name': 'Part $n',
    'Type': 'Episode',
    'IndexNumber': n,
    'ParentIndexNumber': 1,
    'SeasonId': 'season-1',
    'SeriesId': 'show',
    'SeriesName': 'The Show',
  };

  /// A [type] page in [style], or in Kids Mode, on a TV.
  Future<void> open(
    WidgetTester tester,
    String type,
    DetailScreenStyle? style, {
    double pixelRatio = 1,
  }) async {
    tester.view.devicePixelRatio = pixelRatio;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    HubFocusMemory.clearAll();
    await prefs.set(UserPreferences.kidsModeEnabled, style == null);
    if (style != null) await prefs.set(UserPreferences.detailScreenStyle, style);

    final id = switch (type) {
      'Series' => 'show',
      'Season' => 'season-1',
      _ => 'ep-1',
    };
    final item = type == 'Episode'
        ? episode(1)
        : {
            'Id': id,
            'Name': 'The $type',
            'Type': type,
            if (type == 'Season') ...{'SeriesId': 'show', 'IndexNumber': 1},
          };
    when(
      () => itemsApi.getItem(any(), mediaSourceId: any(named: 'mediaSourceId')),
    ).thenAnswer((_) async => item);
    when(
      () => itemsApi.getSeasons(any(), fields: any(named: 'fields')),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'season-1',
            'Name': 'Season 1',
            'Type': 'Season',
            'IndexNumber': 1,
            'ChildCount': episodeCount,
          },
        ],
      },
    );
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [for (var n = 1; n <= episodeCount; n++) episode(n)],
      },
    );
    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: id,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    addTearDown(vm.dispose);
    await vm.load();
    await vm.loadAllSeriesEpisodes();
    final play = FocusNode();
    addTearDown(play.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ListenableBuilder(
            listenable: Listenable.merge([vm, prefs]),
            builder: (context, _) => style == null
                ? KidsDetailContent(
                    viewModel: vm,
                    prefs: prefs,
                    onSelectedMediaSourceChanged: (_) {},
                    initialFocusNode: play,
                  )
                : buildDetailContent(
                    pickDetailScreen(type: type, style: style),
                    DetailContentArgs(
                      viewModel: vm,
                      prefs: prefs,
                      backdropUrl: ValueNotifier<String?>(null),
                      onSelectedMediaSourceChanged: (_) {},
                      autoPlay: false,
                      actionsExpanded: false,
                      onActionsExpandedChanged: (_) {},
                      onBackdropItemFocused: (_) {},
                      onPlayFromChapter: (_) {},
                      onToggleNavbar: (_) {},
                      onCollapseBiography: () {},
                      onOpenFullPage: () {},
                    ),
                  ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  final titles = find.descendant(
    of: find.byType(FocusPager),
    matching: find.textContaining(RegExp(r'\bPart \d+$')),
  );

  int number(Text title) =>
      int.parse((title.data ?? title.textSpan!.toPlainText()).split(' ').last);

  /// The number of the episode with focus, whichever way the style draws it.
  int focused(WidgetTester tester) {
    final row = find.byWidgetPredicate(
      (w) => w is LockedFocusRow && w.pageKeys,
    );
    if (row.evaluate().isNotEmpty) {
      final state = tester.state<LockedFocusRowState<dynamic>>(row.first);
      return state.hasFocusedItem ? state.focusedIndex + 1 : 0;
    }
    // With no card focused, the route's own scope has focus, around every card.
    final node = FocusManager.instance.primaryFocus!;
    if (node is FocusScopeNode) return 0;
    final card = node.context!;
    for (final title in titles.evaluate()) {
      var inside = false;
      title.visitAncestorElements((e) => !(inside = e == card));
      if (inside) {
        return number(title.widget as Text);
      }
    }
    return 0;
  }

  /// The focus node of the card holding [title].
  FocusNode cardOf(WidgetTester tester, Finder title) {
    var node = Focus.maybeOf(tester.element(title))!;
    while (!node.canRequestFocus || node.skipTraversal) {
      node = node.parent!;
    }
    return node;
  }

  /// The first and last episodes showing in a list or grid.
  (int, int) showing(WidgetTester tester) {
    final screen =
        Offset.zero & (tester.view.physicalSize / tester.view.devicePixelRatio);
    final numbers = [
      for (final title in titles.evaluate())
        if (screen.contains(tester.getCenter(find.byWidget(title.widget))))
          number(title.widget as Text),
    ]..sort();
    return (numbers.first, numbers.last);
  }

  // Android TVs lay out at 960 by 540, twice the pixels to each unit.
  for (final (name, type, style, tab) in [
    ('Classic season', 'Season', DetailScreenStyle.classic, null),
    ('Classic episode', 'Episode', DetailScreenStyle.classic, null),
    ('Frost', 'Series', DetailScreenStyle.frost, 'Episodes'),
    ('Kids Mode', 'Series', null, null),
    ('Marquee', 'Series', DetailScreenStyle.marquee, 'Season 1'),
    ('Minimalist', 'Series', DetailScreenStyle.minimalist, null),
    ('Modern show', 'Series', DetailScreenStyle.modern, 'Episodes'),
    ('Modern season', 'Season', DetailScreenStyle.modern, null),
    ('Nouveau', 'Series', DetailScreenStyle.nouveau, null),
    ('Premiere', 'Series', DetailScreenStyle.premiere, null),
    ('Spotlight', 'Season', DetailScreenStyle.spotlight, 'Episodes'),
    ('Stage', 'Series', DetailScreenStyle.stage, null),
  ]) {
    for (final pixelRatio in [1.0, 2.0]) {
      testWidgets('$name pages its episodes at ${pixelRatio}x', (
        tester,
      ) async {
        await open(tester, type, style, pixelRatio: pixelRatio);
        if (tab != null) {
          await tester.tap(find.text(tab).first);
          await settle(tester);
        }
        final row = find.byWidgetPredicate(
          (w) => w is LockedFocusRow && w.pageKeys,
        );
        if (row.evaluate().isNotEmpty) {
          tester
              .state<LockedFocusRowState<dynamic>>(row.first)
              .requestFocusAt(0);
        } else {
          if (titles.evaluate().isEmpty) {
            await tester.scrollUntilVisible(
              find.byType(FocusPager),
              200,
              scrollable: find.byType(Scrollable).first,
            );
            await settle(tester);
          }
          expect(titles, findsWidgets);
          cardOf(tester, titles.first).requestFocus();
        }
        await settle(tester);
        expect(focused(tester), 1);

        await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
        await settle(tester);
        expect(focused(tester), greaterThan(pixelRatio == 1 ? 2 : 1));

        if (row.evaluate().isEmpty) {
          // No episode goes by unseen.
          final (_, last) = showing(tester);
          await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
          await settle(tester);
          final (first, _) = showing(tester);
          expect(first, lessThanOrEqualTo(last + 1));
          await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
          await settle(tester);
        }

        for (var i = 0; i < 3 && focused(tester) != 1; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
          await settle(tester);
        }
        expect(focused(tester), 1);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('Marquee pages on from a clicked episode', (tester) async {
    await open(tester, 'Series', DetailScreenStyle.marquee);
    await tester.tap(find.text('Season 1').first);
    await settle(tester);
    final row = find.byWidgetPredicate((w) => w is LockedFocusRow && w.pageKeys);
    final second = find.descendant(
      of: row,
      matching: find.textContaining(RegExp(r'\bPart 2$')),
    );
    await tester.tap(second.first);
    await settle(tester);
    expect(
      FocusManager.instance.primaryFocus!.debugLabel,
      'marquee-row-click',
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await settle(tester);
    final paged = focused(tester);
    expect(paged, greaterThan(3));
    expect(
      FocusManager.instance.primaryFocus!.debugLabel,
      isNot('marquee-row-click'),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.pageDown);
    await settle(tester);
    expect(focused(tester), greaterThan(paged));
    // Ends the page's own retries to focus Play.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('Frost shows every episode paging from the foot of its list', (
    tester,
  ) async {
    await open(tester, 'Series', DetailScreenStyle.frost, pixelRatio: 2);
    await tester.tap(find.text('Episodes').first);
    await settle(tester);
    final list = tester.state<ScrollableState>(
      find.ancestor(of: titles.first, matching: find.byType(Scrollable)).first,
    );
    final view = tester.getRect(find.byWidget(list.widget));
    Iterable<int> whole() => [
      for (final title in titles.evaluate())
        if (view.contains(tester.getCenter(find.byWidget(title.widget))))
          number(title.widget as Text),
    ];
    final last = whole().last;
    cardOf(
      tester,
      find.textContaining(RegExp('\\bPart $last\$')).first,
    ).requestFocus();
    await tester.pump();
    list.position.jumpTo(0);
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await settle(tester);
    expect(focused(tester), greaterThan(last));
    expect(whole().first, lessThanOrEqualTo(last + 1));
    final middle = tester.getCenter(
      find.textContaining(RegExp('\\bPart ${focused(tester)}\$')).first,
    );
    expect(middle.dy, closeTo(view.center.dy, view.height / 6));
  });

  testWidgets('Classic shows every episode paging from the edge of its row', (
    tester,
  ) async {
    await open(tester, 'Episode', DetailScreenStyle.classic);
    cardOf(tester, titles.first).requestFocus();
    await settle(tester);
    // The last card showing, with the row not scrolled to it.
    final row = tester.state<ScrollableState>(
      find.ancestor(of: titles.first, matching: find.byType(Scrollable)).first,
    );
    row.position.jumpTo(0);
    await settle(tester);
    final (_, last) = showing(tester);
    cardOf(
      tester,
      find.textContaining(RegExp('\\bPart $last\$')).first,
    ).requestFocus();
    await tester.pump();
    row.position.jumpTo(0);
    await tester.pump();
    expect(focused(tester), last);

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await settle(tester);
    expect(focused(tester), greaterThan(last + 1));
    expect(showing(tester).$1, lessThanOrEqualTo(last + 1));
  });

  testWidgets("Modern pages from a season's heading into its episodes", (
    tester,
  ) async {
    await open(tester, 'Series', DetailScreenStyle.modern);
    await tester.tap(find.text('Episodes').first);
    await settle(tester);
    final heading = Focus.of(tester.element(find.text('Season 1').last));
    heading.requestFocus();
    await settle(tester);
    expect(heading.hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await settle(tester);
    expect(focused(tester), greaterThan(2));

    // Rewind goes back to the first episode, not onto the heading.
    await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
    await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
    await settle(tester);
    expect(focused(tester), 1);

    // Closing the season leaves focus on its heading.
    heading.requestFocus();
    await settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await settle(tester);
    expect(titles, findsNothing);
    expect(heading.hasPrimaryFocus, isTrue);
  });
}
