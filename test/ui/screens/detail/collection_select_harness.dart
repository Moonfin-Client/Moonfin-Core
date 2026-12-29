import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/focus_route_observer.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_selection_bar.dart';
import 'package:moonfin/ui/screens/detail/frost/frost_detail_content.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_rows.dart';
import 'package:moonfin/ui/screens/detail/modern/widgets/details_tab_bar.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_poster_card.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';

import '../../../support/focus_crawler.dart';
import '../browse/library_multi_select_harness.dart' as page_harness
    show tapHeaderButton;
import '../browse/library_multi_select_harness.dart'
    hide card, selectedCards, tapCard, tapHeaderButton;

/// A style, and what the tests have to know about how it draws the titles of a
/// collection.
typedef SelectingStyle = ({
  DetailScreenStyle style,

  /// The rows from the top of the page, each with the types of its titles.
  List<Set<String>> rows,

  /// Whether those follow each other in one row or grid.
  bool together,

  /// Whether each row is a tab of its own, with one of them open. A remote goes
  /// by the tabs between the cards and the bar.
  bool tabs,

  /// Whether Up from the bar goes on to the page's tabs.
  bool tabsUnderBar,

  /// Whether the page is a panel over the one it was opened from, which has no
  /// navbar of its own.
  bool panel,

  /// Whether the titles are in a window over the page, which has the bar and a
  /// button of its own.
  bool window,
});

/// How each style shows them. One line for each.
final selectingStyles = <SelectingStyle>[
  _onPage(DetailScreenStyle.stage),
  _onPage(DetailScreenStyle.premiere),
  _onPage(DetailScreenStyle.classic),
  (
    style: DetailScreenStyle.quickLook,
    rows: _byType,
    together: false,
    tabs: false,
    tabsUnderBar: false,
    panel: true,
    window: false,
  ),
  _onPage(DetailScreenStyle.modern, tabs: true),
  _onPage(DetailScreenStyle.nouveau, rows: _asOnServer, together: true),
  _inWindow(DetailScreenStyle.spotlight),
  _inWindow(DetailScreenStyle.minimalist),
  _onPage(
    DetailScreenStyle.marquee,
    rows: _filmsFirst,
    together: true,
    tabsUnderBar: true,
  ),
  _onPage(DetailScreenStyle.frost, together: true),
];

SelectingStyle _onPage(
  DetailScreenStyle style, {
  List<Set<String>> rows = _byType,
  bool together = false,
  bool tabs = false,
  bool tabsUnderBar = false,
}) => (
  style: style,
  rows: rows,
  together: together,
  tabs: tabs,
  tabsUnderBar: tabsUnderBar,
  panel: false,
  window: false,
);

SelectingStyle _inWindow(DetailScreenStyle style) => (
  style: style,
  rows: _byType,
  together: false,
  tabs: false,
  tabsUnderBar: false,
  panel: false,
  window: true,
);

const _byType = [
  {'Movie'},
  {'Series'},
  {'BoxSet', 'Episode'},
];

const _asOnServer = [
  {'Movie', 'Series', 'BoxSet', 'Episode'},
];

/// The order of Play, which the shows here have nothing to play for.
const _filmsFirst = [
  {'Movie'},
  {'Series', 'BoxSet', 'Episode'},
];

/// A server with one collection, `box`, which [members] are in.
class FakeCollectionServer extends FakeServer {
  FakeCollectionServer({
    required List<Map<String, dynamic>> super.items,
    super.serverType,
  }) : super('a');

  @override
  FakeItemsApi createItemsApi() => FakeCollectionApi(this);
}

class FakeCollectionApi extends FakeItemsApi {
  FakeCollectionApi(super.server);

  static const box = {
    'Id': 'box',
    'Name': 'The Box',
    'Type': 'BoxSet',
    'Overview': 'What is in the box.',
    'UserData': {'Played': false, 'IsFavorite': false},
  };

  /// Every removal sent, and the titles it's refused for.
  final removed = <List<String>>[];
  final refuses = <String>{};

  /// The order of the playlist, where it isn't the collection's.
  List<String>? playlistOrder;

  /// Holds every removal until it completes.
  Completer<void>? removeGate;

  /// Holds the page of the collection that starts there until it completes.
  final pageGates = <int, Completer<void>>{};

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final named = invocation.namedArguments;
    switch (invocation.memberName) {
      case #getItem when invocation.positionalArguments.first == 'box':
        return Future<Map<String, dynamic>>.value(box);
      case #getAncestors ||
          #getIntros ||
          #getSpecialFeatures ||
          #getAdditionalParts:
        return Future.value(const <Map<String, dynamic>>[]);
      case #removeFromCollection:
        return _remove(invocation.positionalArguments[1] as List<String>);
      case #getItems when named[#parentId] == 'box':
        // The scan for the playlist isn't a page of the collection.
        if (named[#startIndex] == null) {
          final order = playlistOrder;
          return Future<Map<String, dynamic>>.value({
            'Items': order == null
                ? server.items
                : [
                    for (final id in order)
                      server.items.firstWhere((item) => item['Id'] == id),
                  ],
          });
        }
        final gate = pageGates[named[#startIndex]];
        if (gate != null) {
          return gate.future.then<Map<String, dynamic>>(
            (_) => super.noSuchMethod(invocation),
          );
        }
        return super.noSuchMethod(invocation);
    }
    return super.noSuchMethod(invocation);
  }

  Future<void> _remove(List<String> ids) async {
    removed.add(ids);
    await removeGate?.future;
    if (ids.any(refuses.contains)) throw StateError('refused');
    server.items.removeWhere((item) => ids.contains(item['Id']));
  }
}

FakeCollectionApi get box => server.itemsApi as FakeCollectionApi;

/// Four films, three shows and a collection, mixed the way a server would.
List<Map<String, dynamic>> mixedTitles() => [
  for (final (i, type) in [
    'Movie',
    'Series',
    'Movie',
    'BoxSet',
    'Series',
    'Movie',
    'Series',
    'Movie',
  ].indexed)
    fakeItem('t$i', name: '$type $i', type: type, year: 2000 + i),
];

List<Map<String, dynamic>> films(int count) => [
  for (var i = 0; i < count; i++) fakeItem('m$i', name: 'Title $i'),
];

/// The names of [items] in the order [style] shows them.
List<String> shownOrder(
  SelectingStyle style,
  List<Map<String, dynamic>> items,
) => [
  for (final types in style.rows)
    for (final item in items)
      if (types.contains(item['Type'])) item['Name'] as String,
];

class _Offline extends Mock implements OfflineRepository {}

class _ThemeMusic extends Fake implements ThemeMusicService {
  @override
  Future<void> playForItem(AggregatedItem item) async {}

  @override
  Future<void> fadeOutAndStop() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _Servers extends Mock implements ServerRepository {}

class _Playback extends Mock implements PlaybackManager {}

Future<void> setUpCollection(FakeCollectionServer signedIn) async {
  HubFocusMemory.clearAll();
  await setUpLibrary(signedIn);
  final client = signedIn.client;
  final plugin = GetIt.instance<PluginSyncService>();
  when(() => plugin.collectionOrderSupported(client)).thenReturn(false);
  final images = client.imageApi;
  when(
    () => images.getPrimaryImageUrl(any(), maxHeight: any(named: 'maxHeight')),
  ).thenReturn('');
  final auth = GetIt.instance<AuthenticationStore>();
  when(() => auth.getUsers(any())).thenReturn(const []);
  final offline = _Offline();
  when(() => offline.getItem(any())).thenAnswer((_) async => null);
  when(() => offline.getSeriesEpisodes(any()))
      .thenAnswer((_) async => const []);
  when(() => offline.getSeasonEpisodes(any()))
      .thenAnswer((_) async => const []);
  final playback = _Playback();
  when(() => playback.state).thenReturn(PlayerState());
  when(() => playback.queueService).thenReturn(QueueService());
  GetIt.instance
    ..unregister<PlaybackManager>()
    ..registerSingleton<PlaybackManager>(playback)
    ..registerSingleton<ServerRepository>(_Servers())
    ..registerSingleton<TmdbRepository>(TmdbRepository(client))
    ..registerSingleton<RowDataSource>(RowDataSource(client))
    ..registerSingleton<OfflineRepository>(offline)
    ..registerSingleton<ThemeMusicService>(_ThemeMusic())
    ..registerSingleton<BlockedContentGate>(BlockedContentGate(client, prefs));
}

/// Opens the collection over an empty home page, or over a library with
/// [overLibrary]. Without [fromCard] it's opened by its address.
Future<void> pumpCollection(
  WidgetTester tester,
  Layout layout, {
  DetailScreenStyle style = DetailScreenStyle.stage,
  NavbarPosition navbar = NavbarPosition.top,
  Size? size,
  EdgeInsets padding = EdgeInsets.zero,
  bool overLibrary = false,
  bool fromCard = true,
}) async {
  useLayout(tester, layout, size: size);
  final scale = tester.view.devicePixelRatio;
  tester.view.padding = FakeViewPadding(
    top: padding.top * scale,
    bottom: padding.bottom * scale,
  );
  await prefs.set(UserPreferences.navbarPosition, navbar);
  await prefs.set(UserPreferences.detailScreenStyle, style);
  Widget page({bool quickLook = false}) => ItemDetailScreen(
    itemId: 'box',
    serverId: 'a',
    quickLook: quickLook,
    cardItem: fromCard
        ? const AggregatedItem(
            id: 'box',
            serverId: 'a',
            rawData: FakeCollectionApi.box,
          )
        : null,
  );
  router = GoRouter(
    initialLocation: overLibrary ? '/library' : '/',
    observers: [FocusRouteObserver(), routeLifecycleObserver],
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(body: Text('home page')),
        routes: [
          GoRoute(
            path: 'library',
            builder: (_, _) => const LibraryBrowseScreen(libraryId: 'lib-1'),
          ),
          GoRoute(
            path: 'item/box',
            // As the app opens it.
            pageBuilder: (_, state) =>
                style == DetailScreenStyle.quickLook &&
                    state.uri.queryParameters['full'] != 'true'
                ? CustomTransitionPage<void>(
                    key: state.pageKey,
                    opaque: false,
                    transitionsBuilder: (_, _, _, child) => child,
                    child: page(quickLook: true),
                  )
                : MaterialPage<void>(key: state.pageKey, child: page()),
          ),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(body: Text('opened ${state.uri}')),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: layout == Layout.tv ? tvAppBuilder : null,
      routerConfig: router,
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  unawaited(router.push('/item/box'));
  await tester.pump();
  await tester.pump(const Duration(seconds: 3));
  await settleFocus(tester);
}

/// Spotlight's and Minimalist's window with the titles.
final titlesWindow = find.byWidgetPredicate(
  (widget) => '${widget.runtimeType}' == '_SpotlightModalShell',
);

/// Opens that window the way its page does.
Future<void> openTitles(WidgetTester tester) async {
  // Spotlight's tile has it twice.
  await tester.tap(find.byIcon(Icons.collections_bookmark_outlined).first);
  await settleFocus(tester);
  await settle(tester);
}

/// Turns selecting on or off with the button on the page, or with the one in
/// the window that has the titles. The bar takes the place of that one, so its
/// X turns it off there. Frost's buttons go too on a phone.
Future<void> tapHeaderButton(WidgetTester tester) async {
  if (_frost.evaluate().isNotEmpty) {
    if (bar.evaluate().isNotEmpty && PlatformDetection.useMobileUi) {
      return tapBar(tester, Icons.close);
    }
    // Right to it, as scrolling to it would take the grid along.
    await tester.tap(find.byIcon(Icons.checklist));
    return settle(tester);
  }
  if (titlesWindow.evaluate().isEmpty) {
    return page_harness.tapHeaderButton(tester);
  }
  if (bar.evaluate().isNotEmpty) return tapBar(tester, Icons.close);
  await tester.tap(
    find.descendant(of: titlesWindow, matching: find.byIcon(Icons.checklist)),
  );
  await settle(tester);
}

final _frost = find.byType(FrostDetailContent);

/// The title a card shows, null for any other widget.
String? _titleOf(Element element) => switch (element.widget) {
  MediaCard(:final title) => title,
  NouveauPosterCard(:final title) => title,
  final widget when '${widget.runtimeType}' == '_FrostFocus' => _firstText(
    element,
  ),
  _ => null,
};

String? _firstText(Element element) {
  String? text;
  void visit(Element child) {
    if (text != null) return;
    if (child.widget case Text(:final data?)) {
      text = data;
    } else {
      child.visitChildren(visit);
    }
  }

  element.visitChildren(visit);
  return text;
}

Finder card(String title, {bool skipOffstage = true}) =>
    find.byElementPredicate(
      (element) => _titleOf(element) == title,
      skipOffstage: skipOffstage,
    );

/// The titles of the cards marked as selected, among those built.
Set<String> selectedCards(WidgetTester tester) => {
  for (final element in marks.evaluate())
    if ((element.widget as LibrarySelectionMark).selected)
      _titleAround(element)!,
};

/// The title of the card [element] is in.
String? _titleAround(Element element) {
  String? title;
  element.visitAncestorElements((ancestor) {
    title = _titleOf(ancestor);
    return title == null;
  });
  return title;
}

bool showsPlayed(WidgetTester tester, String title) =>
    switch (tester.widget(card(title))) {
      MediaCard(:final isPlayed) => isPlayed,
      NouveauPosterCard(:final isPlayed) => isPlayed,
      _ => throw StateError('No card for $title'),
    };

Future<void> tapCard(WidgetTester tester, String title) async {
  await tester.tap(card(title));
  await settle(tester);
}

/// Opens Modern's tab called [name].
Future<void> openTab(WidgetTester tester, String name) async {
  final tab = find.descendant(
    of: find.byType(DetailsTabBar),
    matching: find.text(name),
  );
  await Scrollable.ensureVisible(tester.element(tab), alignment: 0.5);
  await tester.pump();
  await tester.tap(tab);
  await settle(tester);
}

/// The row of titles that has the focus itself, in Marquee and in Nouveau,
/// where it's not the playlist under it.
final lockedRow = find.byWidgetPredicate(
  (widget) =>
      widget is LockedFocusRow &&
      (widget.hubKey.startsWith('marquee-films-') ||
          widget.hubKey.startsWith('nouveau-collection-') &&
              !widget.hubKey.contains('-playlist-')),
  skipOffstage: false,
);

int _placeInRow(LockedFocusRow row, String title) => row.items.indexWhere(
  (item) => (item is MarqueeCard ? item.title : item.name) == title,
);

/// Opens Frost's tab with the titles.
Future<void> openFrostItems(WidgetTester tester) async {
  final films = server.items.every((item) => item['Type'] == 'Movie');
  await tester.tap(find.text(films ? 'Movies' : 'Items').last);
  await settle(tester);
}

/// Scrolls the page until the card is in view, as a finger or a wheel does.
/// In Modern its tab opens first.
Future<void> showCard(WidgetTester tester, String title) async {
  if (lockedRow.evaluate().isNotEmpty) {
    final row = tester.widget<LockedFocusRow>(lockedRow);
    final index = _placeInRow(row, title);
    final position = row.controller!.position;
    position.jumpTo(
      (index * (row.itemExtent + row.itemSpacing)).clamp(0, position.maxScrollExtent).toDouble(),
    );
    await tester.pump();
  } else if (_frost.evaluate().isNotEmpty) {
    if (card(title).evaluate().isEmpty) await openFrostItems(tester);
  } else if (card(title, skipOffstage: false).evaluate().isEmpty) {
    final type = server.items.firstWhere(
      (item) => item['Name'] == title,
    )['Type'];
    await openTab(tester, switch (type) {
      'Movie' => 'Movies',
      'Series' => 'Series',
      _ => 'Other',
    });
  }
  // A list scrolled away from it has it built, but offstage.
  await tester.ensureVisible(
    card(title).evaluate().isNotEmpty
        ? card(title)
        : card(title, skipOffstage: false),
  );
  await settle(tester);
}

/// Scrolls the page back to its top.
Future<void> showTop(WidgetTester tester) async {
  await tester.drag(find.byType(ItemDetailScreen), const Offset(0, 2000));
  await settle(tester);
}

/// Focuses a card the way an arrow into its row does.
Future<void> focusTitle(WidgetTester tester, String title) async {
  await showCard(tester, title);
  if (lockedRow.evaluate().isNotEmpty) {
    final row = tester.state<LockedFocusRowState>(lockedRow);
    row.requestFocusAt(_placeInRow(row.widget, title));
  } else if (tester.widget(card(title)) case MediaCard(:final focusNode)) {
    focusNode!.requestFocus();
  } else {
    final tile = tester.widget(card(title)) as dynamic;
    (tile.focusNode as FocusNode).requestFocus();
  }
  await settleFocus(tester);
}

/// The title of the card with the focus.
String? get focusedTitle =>
    FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<MediaCard>()
        ?.title ??
    find
        .byWidgetPredicate(
          (w) =>
              w is NouveauPosterCard && w.isFocused ||
              w is MediaCard && w.externalIsFocused == true,
        )
        .evaluate()
        .map(_titleOf)
        .firstOrNull ??
    _focusedTile;

/// Frost's tile with the focus, which can be a tab too.
String? get _focusedTile {
  final context = FocusManager.instance.primaryFocus?.context;
  return context is Element ? _titleAround(context) : null;
}

bool get focusInBar =>
    focusLabel?.startsWith('library_selection:') ?? false;
