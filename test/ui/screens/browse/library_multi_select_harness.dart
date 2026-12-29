import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/back_chain.dart';
import 'package:moonfin/ui/navigation/deferred_route_pop.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_selection_bar.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';
import 'package:moonfin/util/focus/open_popup.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

/// A server with one library, which keeps what is marked watched.
class FakeServer {
  FakeServer(
    this.id, {
    int total = 12,
    this.type = 'Movie',
    this.collectionType = 'movies',
    this.serverType = ServerType.jellyfin,
    List<Map<String, dynamic>>? items,
  }) : items =
           items ??
           [
             for (var i = 0; i < total; i++)
               fakeItem('m$i', name: 'Title $i', type: type, year: 2000 + i),
           ];

  final String id;
  final String type;
  final String collectionType;
  final ServerType serverType;
  final List<Map<String, dynamic>> items;
  late final itemsApi = createItemsApi();
  late final userLibraryApi = FakeUserLibraryApi();
  late final MediaServerClient client = _client();

  FakeItemsApi createItemsApi() => FakeItemsApi(this);

  bool isPlayed(Map<String, dynamic> item) =>
      userLibraryApi.played[item['Id']] ??
      (item['UserData'] as Map)['Played'] as bool;

  MediaServerClient _client() {
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://$id');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(serverType);
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibraryApi);
    when(() => client.imageApi).thenReturn(_MockImageApi());
    return client;
  }
}

Map<String, dynamic> fakeItem(
  String id, {
  String? name,
  String type = 'Movie',
  int? year,
  bool played = false,
  String? tmdb,
}) => {
  'Id': id,
  'Name': name ?? id,
  'SortName': name ?? id,
  'Type': type,
  'ProductionYear': ?year,
  'ProviderIds': {'Tmdb': ?tmdb},
  'UserData': {'Played': played, 'IsFavorite': false},
};

class _MockClient extends Mock implements MediaServerClient {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class MockSession extends Mock implements SessionRepository {}

class _MockAuthStore extends Mock implements AuthenticationStore {}

class _MockMultiServer extends Mock implements MultiServerRepository {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  List<String> backdropUrlsFor(Object? item) => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class FakeUserLibraryApi extends Fake implements UserLibraryApi {
  @override
  bool get supportsNumericUserRatings => false;

  /// Every id sent, watched as `+id` and unwatched as `-id`.
  final sent = <String>[];
  final played = <String, bool>{};
  final fails = <String>{};

  /// Holds every request until it completes.
  Completer<void>? gate;
  int inFlight = 0;
  int mostInFlight = 0;

  @override
  Future<void> markPlayed(String itemId) => _mark(itemId, true);

  @override
  Future<void> unmarkPlayed(String itemId) => _mark(itemId, false);

  Future<void> _mark(String id, bool value) async {
    sent.add('${value ? '+' : '-'}$id');
    inFlight++;
    if (inFlight > mostInFlight) mostInFlight = inFlight;
    await gate?.future;
    inFlight--;
    if (fails.contains(id)) throw StateError('refused');
    played[id] = value;
  }
}

class FakeItemsApi extends Fake implements ItemsApi {
  FakeItemsApi(this.server);

  final FakeServer server;

  /// The start of every page of the library asked for.
  final pages = <int>[];
  final added = <(String target, List<String> ids)>[];

  /// What is in My Collection, which a grouped list shows in place of them.
  final members = <String>{};

  /// The pages after the first fail while this is on.
  bool failsLater = false;

  /// Holds the pages after the first until it completes.
  Completer<void>? laterGate;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final named = invocation.namedArguments;
    switch (invocation.memberName) {
      case #getItem:
        return Future.value({
          'Id': 'lib-1',
          'Name': 'Films',
          'Type': 'CollectionFolder',
          'CollectionType': server.collectionType,
        });
      case #getPlaylists:
        return Future.value({
          'Items': [
            {'Id': 'pl-1', 'Name': 'My Playlist'},
          ],
        });
      case #addToPlaylist || #addToCollection:
        if (invocation.memberName == #addToCollection) {
          members.addAll(invocation.positionalArguments[1] as List<String>);
        }
        added.add((
          invocation.positionalArguments[0] as String,
          List<String>.of(invocation.positionalArguments[1] as List<String>),
        ));
        return Future<void>.value();
      case #getItems:
        return _getItems(named);
      default:
        return Future.value(const <String, dynamic>{'Items': <dynamic>[]});
    }
  }

  Future<Map<String, dynamic>> _getItems(Map<Symbol, dynamic> named) async {
    final types = named[#includeItemTypes] as List<String>?;
    if (types?.length == 1 &&
        types!.single == 'BoxSet' &&
        server.type != 'BoxSet') {
      return {
        'Items': [
          {'Id': 'col-1', 'Name': 'My Collection'},
        ],
      };
    }
    if (named[#parentId] == 'col-1') {
      return {
        'Items': [for (final id in members) fakeItem(id)],
      };
    }
    final ids = named[#ids] as List<String>?;
    final start = named[#startIndex] as int? ?? 0;
    final light = (named[#fields] as String?)?.startsWith('ProviderIds');
    if (ids == null && light != true) {
      pages.add(start);
      if (start > 0) await laterGate?.future;
      if (start > 0 && failsLater) throw StateError('offline');
    }
    final unplayed =
        (named[#filters] as List<String>?)?.contains('IsUnplayed') ?? false;
    final grouped = named[#collapseBoxSetItems] == true;
    final all = [
      if (grouped && members.isNotEmpty)
        fakeItem('col-1', name: 'My Collection', type: 'BoxSet'),
      for (final item in server.items)
        if ((ids == null || ids.contains(item['Id'])) &&
            !(grouped && members.contains(item['Id'])) &&
            !(unplayed && server.isPlayed(item)))
          {
            ...item,
            'UserData': {
              ...item['UserData'] as Map,
              'Played': server.isPlayed(item),
              'PlaybackPositionTicks': 0,
            },
          },
    ];
    return {
      'Items': all.skip(start).take(named[#limit] as int? ?? 100).toList(),
      'TotalRecordCount': all.length,
    };
  }
}

late UserPreferences prefs;
late FakeServer server;
late MockSession session;
late GoRouter router;

/// What the app told Android each time about taking Back itself.
final systemBacks = <bool>[];

/// Registers what the library page reaches for, with [server] signed in and
/// [others] merged with it when there are any.
Future<void> setUpLibrary(
  FakeServer signedIn, {
  List<FakeServer> others = const [],
}) async {
  server = signedIn;
  prefs = (await setUpBottomNav()).prefs;
  await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
  await prefs.set(UserPreferences.showAlphabeticalFilters, false);
  final servers = [signedIn, ...others];
  final factory = MediaServerClientFactory(
    deviceInfo: const DeviceInfo(
      id: 'device-1',
      name: 'Test',
      appName: 'Moonfin',
      appVersion: '0.0.0',
    ),
  );
  for (final server in servers) {
    factory.putClient(server.id, server.client);
  }
  final plugin = _MockPluginSync();
  when(() => plugin.seerrAvailable).thenReturn(false);
  when(() => plugin.seerrEntryAvailable).thenReturn(false);
  when(() => plugin.pluginAvailable).thenReturn(false);
  when(() => plugin.calendarAvailable).thenReturn(false);
  session = MockSession();
  when(() => session.accountSelectionGeneration).thenReturn(1);
  when(() => session.activeServerId).thenReturn(signedIn.id);
  Server stored(FakeServer server) => Server(
    id: server.id,
    name: 'Server ${server.id}',
    address: 'http://${server.id}',
    version: '10.11.0',
    serverType: server.serverType,
    dateAdded: DateTime(2026),
  );
  final auth = _MockAuthStore();
  when(auth.getServers).thenReturn(servers.map(stored).toList());
  final multi = _MockMultiServer();
  when(() => multi.mergedLibrary(any())).thenAnswer(
    (_) async => (
      name: 'Merged',
      complete: true,
      sources: [
        for (final server in servers)
          (
            session: ServerUserSession(
              server: stored(server),
              userId: 'user-1',
              client: server.client,
            ),
            libraryId: 'lib-1',
          ),
      ],
    ),
  );
  GetIt.instance
    ..unregister<PluginSyncService>()
    ..registerSingleton<PluginSyncService>(plugin)
    ..unregister<MediaServerClientFactory>()
    ..registerSingleton<MediaServerClientFactory>(factory)
    ..registerSingleton<MediaServerClient>(signedIn.client)
    ..registerSingleton<SessionRepository>(session)
    ..registerSingleton<AuthenticationStore>(auth)
    ..registerSingleton<MultiServerRepository>(multi)
    ..registerSingleton<ItemMutationRepository>(
      ItemMutationRepository(signedIn.client),
    )
    ..registerSingleton<MdbListRepository>(
      MdbListRepository(signedIn.client, TmdbRepository(signedIn.client)),
    )
    ..registerSingleton<BackgroundService>(_FakeBackgroundService());
}

Future<void> tearDownLibrary() async {
  DialogBackSuppressor.newBackPress();
  userDataSync.reset();
  await tearDownBottomNav();
}

enum Layout { phone, desktop, tv }

void useLayout(WidgetTester tester, Layout layout, {Size? size}) {
  switch (layout) {
    case Layout.tv:
      useTvView(tester);
    case Layout.desktop:
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      tester.view.physicalSize = size ?? const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    case Layout.phone:
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      usePhoneView(tester, size: size ?? const Size(390, 844));
  }
}

/// Pumps [screen] over an empty home page, the way the router shows it, or
/// with nothing under it when it's the [onlyPage].
Future<void> pumpLibrary(
  WidgetTester tester,
  Layout layout, {
  LibraryBrowseScreen screen = const LibraryBrowseScreen(libraryId: 'lib-1'),
  LibraryStyle style = LibraryStyle.classic,
  Size? size,
  bool onlyPage = false,
}) async {
  systemBacks.clear();
  useLayout(tester, layout, size: size);
  await prefs.set(UserPreferences.libraryStyle, style);
  router = GoRouter(
    initialLocation: '/library',
    observers: [routeLifecycleObserver],
    routes: [
      if (onlyPage) GoRoute(path: '/library', builder: (_, _) => screen),
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(body: Text('home page')),
        routes: [
          if (!onlyPage) GoRoute(path: 'library', builder: (_, _) => screen),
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
      onNavigationNotification: (notification) {
        systemBacks.add(notification.canHandlePop);
        return true;
      },
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
}

/// Lets a tap or key land without waiting for a spinner to stop.
Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(milliseconds: 100));
}

Finder card(String title) => find.byWidgetPredicate(
  (widget) => widget is MediaCard && widget.title == title,
);

final bar = find.byType(LibrarySelectionBar);
final marks = find.byType(LibrarySelectionMark);
final opened = find.textContaining('opened /');
final confirmDialog = find.byWidgetPredicate((w) => w is AlertDialog);

/// The bar's count, which on a phone is only a number to the eye.
Finder selectedCount(int count) => find.byWidgetPredicate(
  (widget) => widget is Text && widget.semanticsLabel == '$count selected',
);

/// One of the bar's buttons by its icon.
Finder barButton(IconData icon) =>
    find.descendant(of: bar, matching: find.byIcon(icon));

/// The titles of the cards marked as selected, among those built.
Set<String> selectedCards(WidgetTester tester) => {
  for (final element in find.byType(MediaCard).evaluate())
    if ((element.widget as MediaCard).imageOverlays
        .whereType<LibrarySelectionMark>()
        .any((mark) => mark.selected))
      (element.widget as MediaCard).title!,
};

/// Presses the header's button.
Future<void> tapHeaderButton(WidgetTester tester) async {
  final button = find.byIcon(Icons.checklist);
  await tester.ensureVisible(
    button.evaluate().isEmpty
        ? find.byIcon(Icons.checklist, skipOffstage: false)
        : button,
  );
  await tester.pump();
  // Out from under a toolbar that stays over the page.
  if (button.hitTestable().evaluate().isEmpty) {
    Scrollable.of(tester.element(button)).position.pointerScroll(-120);
    await tester.pump();
  }
  await tester.tap(button);
  await settle(tester);
}

Future<void> tapCard(WidgetTester tester, String title) async {
  await tester.tap(card(title));
  await settle(tester);
}

Future<void> tapBar(WidgetTester tester, IconData icon) async {
  await tester.ensureVisible(barButton(icon));
  await tester.pump();
  await tester.tap(barButton(icon));
  await settle(tester);
}

/// Answers the confirmation with its second button, or cancels it.
Future<void> answer(WidgetTester tester, {bool yes = true}) async {
  await tester.tap(
    find.descendant(of: confirmDialog, matching: find.byType(TextButton)).at(
      yes ? 1 : 0,
    ),
  );
  await settle(tester);
}

Future<void> clickHolding(
  WidgetTester tester,
  LogicalKeyboardKey key,
  Finder target,
) async {
  await tester.sendKeyDownEvent(key);
  await tester.tap(target, kind: PointerDeviceKind.mouse);
  await tester.sendKeyUpEvent(key);
  await settle(tester);
}

Future<void> rightClick(WidgetTester tester, Finder target) async {
  await tester.tap(
    target,
    kind: PointerDeviceKind.mouse,
    buttons: kSecondaryButton,
  );
  await settle(tester);
}

Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await settleFocus(tester);
}

/// Checks that all of the bar's button with the focus is on screen, as a bar
/// too narrow for every button scrolls.
void expectFocusInBar(WidgetTester tester) {
  final button = FocusManager.instance.primaryFocus!.rect;
  final view = tester.getRect(
    find.descendant(of: bar, matching: find.byType(SingleChildScrollView)),
  );
  expect(button.left, greaterThanOrEqualTo(view.left - 0.01));
  expect(button.right, lessThanOrEqualTo(view.right + 0.01));
}

/// Puts the focus on a card the way an arrow from the header would.
Future<void> focusCard(WidgetTester tester, {int index = 0}) async {
  final node = [
    for (final element in find.byType(MediaCard).evaluate())
      (element.widget as MediaCard).focusNode!,
  ].firstWhere((node) => node.debugLabel == 'grid_item:$index');
  node.requestFocus();
  await settle(tester);
}

String? get focusLabel => FocusManager.instance.primaryFocus?.debugLabel;

NavigatorState get _navigator =>
    router.routerDelegate.navigatorKey.currentState!;

BackState _backState(BackPress press) {
  final focus = FocusManager.instance.primaryFocus;
  final popup = press.isKey
      ? openPopupFor(focus: focus, root: _navigator)
      : null;
  Route<dynamic>? top;
  _navigator.popUntil((route) {
    top = route;
    return true;
  });
  return BackState(
    isTV: PlatformDetection.isTV,
    suppressorPending: DialogBackSuppressor.hasPending,
    sheetOpen: OverlaySheetController.hasOpenSheet,
    hasInterceptors: InlineBackInterceptor.wouldHandleBack,
    pagelessOnTop: !press.isKey && top!.settings is! Page,
    popupOpen: popup != null,
    focusInsidePopup: popup != null && focusIsInside(focus, popup.route),
    canPop: router.canPop(),
  );
}

/// Runs Back through the app's own chain, as app.dart does.
Future<void> _back(WidgetTester tester, BackPress press) async {
  var step = nextBackStep(_backState(press), press);
  if (step == BackStep.runInterceptors) {
    if (InlineBackInterceptor.handleBack()) {
      if (press.androidGoBack) DialogBackSuppressor.markDismissed();
      return;
    }
    step = nextBackStep(_backState(press), press, skipInterceptors: true);
  }
  switch (step) {
    case BackStep.swallow:
      break;
    case BackStep.consumeSuppressedPop:
      DialogBackSuppressor.consume();
    case BackStep.closeSheet:
      OverlaySheetController.closeTopSheet();
    case BackStep.schedulePop:
      scheduleRoutePop(router, isMounted: () => true);
    case BackStep.popPageless:
      unawaited(_navigator.maybePop());
    case BackStep.popPopup:
      unawaited(_navigator.maybePop());
      if (press.androidGoBack) DialogBackSuppressor.markDismissed();
    case BackStep.passThrough when press.isKey:
      await tester.sendKeyEvent(
        press.androidGoBack
            ? LogicalKeyboardKey.goBack
            : LogicalKeyboardKey.escape,
        physicalKey: PhysicalKeyboardKey.escape,
      );
    case BackStep.passThrough:
      await tester.binding.handlePopRoute();
    default:
      fail('Back took $step');
  }
}

/// Back on Android 13 and newer, which only sends popRoute.
Future<void> backAsPopRoute(WidgetTester tester) async {
  await _back(tester, const BackPress.popRoute());
  await settle(tester);
}

/// Back on Android 12 and older: a key, then popRoute for its key up.
Future<void> backAsKey(WidgetTester tester) async {
  DialogBackSuppressor.newBackPress();
  await _back(tester, const BackPress.key(androidGoBack: true));
  await tester.pump();
  await _back(tester, const BackPress.popRoute());
  await settle(tester);
}

/// Esc, or Back from anything else that has a keyboard.
Future<void> pressEsc(WidgetTester tester) async {
  DialogBackSuppressor.newBackPress();
  await _back(tester, const BackPress.key());
  await settle(tester);
}
