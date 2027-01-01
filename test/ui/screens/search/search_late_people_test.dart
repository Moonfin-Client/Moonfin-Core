import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/search_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/recent_searches_store.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/services/server_messages_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/search/recent_searches_list.dart';
import 'package:moonfin/ui/screens/search/search_screen.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/game_library.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The search screen renders inside the navigation chrome, so the whole
// chrome's dependency set has to be standing.
class _FakeUserRepository extends Fake implements UserRepository {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> get currentUserStream => const Stream.empty();
}

class _FakeUserViewsRepository extends ChangeNotifier
    implements UserViewsRepository {
  @override
  Future<List<AggregatedLibrary>> getUserViews() async => [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakePluginSyncService extends ChangeNotifier
    implements PluginSyncService {
  Map<String, dynamic>? smartAnswer;

  @override
  bool get seerrAvailable => false;


  @override

  bool get seerrEntryAvailable => false;

  @override
  bool get calendarAvailable => false;

  @override
  bool get smartSearchEnabled => smartAnswer != null;

  @override
  Future<Map<String, dynamic>?> fetchSmartSearch(
    MediaServerClient client,
    String query, {
    int limit = 20,
  }) async => smartAnswer;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSeerrRepository extends Fake implements SeerrRepository {
  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  bool get isAvailable => true;

  @override
  int get minSearchQueryLength => 1;

  @override
  Future<SeerrDiscoverPage> search(
    String query, {
    String? mediaType,
    int limit = 20,
    int offset = 0,
  }) async => const SeerrDiscoverPage();
}

class _FakeSessionRepository extends Fake implements SessionRepository {
  @override
  String? get activeUserId => null;
}

class _FakeGameLibraryRegistry extends Fake implements GameLibraryRegistry {
  @override
  Future<void> refresh() async {}
}

class _FakePlaybackManager extends Fake implements PlaybackManager {
  @override
  final PlayerState state = PlayerState();

  @override
  final QueueService queueService = QueueService();
}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {}

class _FakeServerMessages extends ChangeNotifier
    implements ServerMessagesService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MockClient extends Mock implements MediaServerClient {}

class _MockImageApi extends Mock implements ImageApi {}

/// Finds a movie and a folder straight away and holds the people search until
/// the test lets it answer.
class _FakeItemsApi extends Fake implements ItemsApi {
  // Made on the first search so it completes inside the test's fake clock.
  Completer<Map<String, dynamic>>? people;

  @override
  Future<Map<String, dynamic>> getPersons({
    required String searchTerm,
    int? limit,
    String? fields,
    String? enableImageTypes,
  }) => (people ??= Completer()).future;

  @override
  dynamic noSuchMethod(Invocation invocation) => Future.value(const {
    'Items': [
      {'Id': 'm1', 'Name': 'Movie One', 'Type': 'Movie'},
      {'Id': 'f1', 'Name': 'Folder One', 'Type': 'Folder'},
    ],
  });
}

void main() {
  late _FakeItemsApi itemsApi;
  late _FakePluginSyncService pluginSync;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    itemsApi = _FakeItemsApi();
    pluginSync = _FakePluginSyncService();

    final client = _MockClient();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.imageApi).thenReturn(_MockImageApi());
    when(() => client.gamesApi).thenReturn(null);
    when(() => client.baseUrl).thenReturn('http://jf');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);

    final getIt = GetIt.instance;
    getIt.registerSingleton<PreferenceStore>(store);
    getIt.registerSingleton<UserPreferences>(UserPreferences(store));
    getIt.registerSingleton<UserRepository>(_FakeUserRepository());
    getIt.registerSingleton<UserViewsRepository>(_FakeUserViewsRepository());
    getIt.registerSingleton<PluginSyncService>(pluginSync);
    getIt.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, _FakeSessionRepository()),
    );
    getIt.registerSingleton<GameLibraryRegistry>(_FakeGameLibraryRegistry());
    getIt.registerSingleton<PlaybackManager>(_FakePlaybackManager());
    getIt.registerSingleton<MediaServerClientFactory>(_FakeClientFactory());
    getIt.registerSingleton<ServerMessagesService>(_FakeServerMessages());
    getIt.registerSingleton<MediaServerClient>(client);
    getIt.registerSingleton<SearchRepository>(SearchRepository(client));
    getIt.registerSingleton<RecentSearchesStore>(RecentSearchesStore(store));
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    NavigationLayout.chromeFocusRoots.clear();
    await GetIt.instance.reset();
  });

  Future<void> searchWithPeoplePending(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SearchScreen(initialQuery: 'one'),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  Future<void> peopleAnswer(WidgetTester tester) async {
    itemsApi.people!.complete({
      'Items': [
        {'Id': 'p1', 'Name': 'Person One'},
      ],
    });
    await tester.pumpAndSettle();
  }

  testWidgets('results show while people are still searching', (tester) async {
    await searchWithPeoplePending(tester);

    expect(find.text('Movie One'), findsOneWidget);
    expect(find.text('Person One'), findsNothing);

    await peopleAnswer(tester);

    expect(find.text('Person One'), findsOneWidget);
  });

  testWidgets('people arriving late keep the picked tab selected', (
    tester,
  ) async {
    await searchWithPeoplePending(tester);
    await tester.tap(find.text('Folders: 1'));
    await tester.pumpAndSettle();
    expect(find.text('Folder One'), findsOneWidget);

    await peopleAnswer(tester);

    expect(find.text('Folder One'), findsOneWidget);
    expect(find.text('Person One'), findsNothing);
  });

  testWidgets('people arriving late leave focus on the card that had it', (
    tester,
  ) async {
    await searchWithPeoplePending(tester);
    Focus.of(tester.element(find.text('Folder One').first)).requestFocus();
    await tester.pumpAndSettle();

    await peopleAnswer(tester);

    expect(find.text('Person One'), findsOneWidget);
    expect(
      FocusManager.instance.primaryFocus,
      Focus.of(tester.element(find.text('Folder One').first)),
    );
  });

  testWidgets('smart search rows sit above the results and take D-pad focus', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    GetIt.instance.registerSingletonAsync<SeerrRepository>(
      () async => _FakeSeerrRepository(),
    );
    pluginSync.smartAnswer = {
      'Ready': true,
      'Items': [
        {'Id': 's1', 'Name': 'Smart One', 'Type': 'Movie'},
      ],
      'Seerr': [
        {'id': 7, 'mediaType': 'movie', 'title': 'Seerr Smart'},
      ],
    };
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SearchScreen(initialQuery: 'one two'),
      ),
    );
    // The TV field's cursor keeps blinking, so this never settles.
    Future<void> settle() => tester.pump(const Duration(seconds: 1));
    for (var i = 0; i < 3; i++) {
      await settle();
    }

    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(top('Smart Search'), lessThan(top('Smart Search on Seerr')));
    expect(top('Smart Search on Seerr'), lessThan(top('Movies')));

    FocusNode cardNode(String title) =>
        Focus.of(tester.element(find.text(title).first));
    cardNode('Smart One').requestFocus();
    await settle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await settle();
    expect(FocusManager.instance.primaryFocus, cardNode('Seerr Smart'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await settle();
    expect(FocusManager.instance.primaryFocus, cardNode('Movie One'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await settle();
    expect(FocusManager.instance.primaryFocus, cardNode('Seerr Smart'));

    itemsApi.people!.complete({'Items': []});
    await settle();
  });

  testWidgets(
    'dragging results that fit on screen closes the keyboard only on mobile',
    (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SearchScreen(initialQuery: 'one'),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      itemsApi.people!.complete({'Items': []});
      await tester.pumpAndSettle();

      final mobile = PlatformDetection.isMobile;
      Future<void> dragResults(String card) async {
        await tester.tap(find.byType(TextField));
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isTrue);

        await tester.drag(
          find.text(card),
          const Offset(0, -100),
          kind: mobile ? PointerDeviceKind.touch : PointerDeviceKind.trackpad,
        );
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, !mobile);
      }

      await dragResults('Movie One');
      await tester.tap(find.text('Folders: 1'));
      await tester.pumpAndSettle();
      await dragResults('Folder One');
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.android,
      TargetPlatform.macOS,
    }),
  );

  // The mic is the trailing icon in the pill, so right reaches it and left
  // comes back.
  testWidgets('TV D-pad moves from the field to the mic and back', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SearchScreen(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    bool micFocused() =>
        Focus.of(tester.element(find.byIcon(Icons.mic_none))).hasFocus;
    expect(micFocused(), isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(micFocused(), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(micFocused(), isFalse);
  });

  RecentSearchesStore recents() => GetIt.instance<RecentSearchesStore>();

  Future<void> openEmptySearch(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SearchScreen(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('recent searches show until something is typed', (tester) async {
    await recents().add('alien');
    await openEmptySearch(tester);
    expect(find.text('Recent Searches'), findsOneWidget);
    expect(find.text('alien'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'o');
    await tester.pump();
    expect(find.text('Recent Searches'), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    itemsApi.people?.complete({'Items': []});
    await tester.pumpAndSettle();
  });

  testWidgets('picking a recent search runs it and moves it to the top', (
    tester,
  ) async {
    await recents().add('alien');
    await recents().add('brazil');
    await openEmptySearch(tester);

    await tester.tap(find.text('alien'));
    await tester.pump(const Duration(seconds: 1));
    itemsApi.people?.complete({'Items': []});
    await tester.pumpAndSettle();
    expect(find.text('Movie One'), findsOneWidget);
    expect(recents().recent, ['alien', 'brazil']);
  });

  Future<void> openRoutedSearch(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const SearchScreen())],
      errorBuilder: (_, _) => const SizedBox.shrink(),
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(seconds: 1));
    if (itemsApi.people?.isCompleted == false) {
      itemsApi.people!.complete({'Items': []});
    }
    await tester.pumpAndSettle();
  }

  testWidgets('opening a result keeps its title, not the letters typed', (
    tester,
  ) async {
    await openRoutedSearch(tester);
    await type(tester, 'mo');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(recents().recent, ['mo']);

    await tester.tap(find.text('Movie One'));
    await tester.pumpAndSettle();
    expect(recents().recent, ['Movie One']);
  });

  testWidgets('opening a result leaves an earlier search alone', (
    tester,
  ) async {
    await recents().add('mo');
    await openRoutedSearch(tester);
    await type(tester, 'mo');
    await tester.tap(find.text('Movie One'));
    await tester.pumpAndSettle();
    expect(recents().recent, ['Movie One', 'mo']);
  });

  testWidgets('finishing a submitted search replaces its first letters', (
    tester,
  ) async {
    await openEmptySearch(tester);
    Future<void> submit(String text) async {
      await type(tester, text);
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
    }

    await submit('to');
    await submit('to');
    await submit('toy');
    expect(recents().recent, ['toy']);
    // Emptying the field starts another search.
    await type(tester, '');
    await submit('toy story');
    expect(recents().recent, ['toy story', 'toy']);
  });

  testWidgets('the X keeps nothing, even reached with Tab', (tester) async {
    await openEmptySearch(tester);
    await type(tester, 'dune');
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('dune'), findsNothing);
    expect(recents().recent, isEmpty);
  });

  testWidgets('a removed search can be kept again', (tester) async {
    await openEmptySearch(tester);
    Future<void> typeAndLeave() async {
      await type(tester, 'alien');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
    }

    await typeAndLeave();
    await type(tester, '');
    await tester.tap(find.byTooltip('Remove "alien" from recent searches'));
    await tester.pumpAndSettle();
    expect(recents().recent, isEmpty);
    await typeAndLeave();
    expect(recents().recent, ['alien']);
  });

  testWidgets('Down reaches the first search once the list has scrolled', (
    tester,
  ) async {
    for (var i = 0; i < 12; i++) {
      await recents().add('search $i');
    }
    await openEmptySearch(tester);
    tester.view.physicalSize = const Size(900, 420);
    await tester.pumpAndSettle();
    await tester.drag(find.text('search 9'), const Offset(0, -2000));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'recent_search_0',
    );
    expect(find.text('search 11').hitTestable(), findsOneWidget);
  });

  testWidgets('leaving the field keeps what was typed', (tester) async {
    await openEmptySearch(tester);
    Future<void> typeAndLeave(String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump(const Duration(seconds: 1));
      if (itemsApi.people?.isCompleted == false) {
        itemsApi.people!.complete({'Items': []});
      }
      await tester.pumpAndSettle();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
    }

    await typeAndLeave('mo');
    expect(recents().recent, ['mo']);
    await typeAndLeave('movie');
    expect(recents().recent, ['movie']);
    await typeAndLeave('alien');
    expect(recents().recent, ['alien', 'movie']);
    await typeAndLeave('');
    expect(recents().recent, ['alien', 'movie']);
  });

  testWidgets('recent searches can be removed one by one or all at once', (
    tester,
  ) async {
    for (final query in ['alien', 'brazil', 'casablanca']) {
      await recents().add(query);
    }
    await openEmptySearch(tester);

    await tester.tap(find.byTooltip('Remove "brazil" from recent searches'));
    await tester.pumpAndSettle();
    expect(find.text('brazil'), findsNothing);
    expect(recents().recent, ['casablanca', 'alien']);

    await tester.tap(find.text('Clear All'));
    await tester.pumpAndSettle();
    expect(find.text('Recent Searches'), findsNothing);
    expect(recents().recent, isEmpty);
  });

  testWidgets('Kids Mode leaves recent searches out', (tester) async {
    await recents().add('alien');
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.kidsModeEnabled,
      true,
    );
    await openEmptySearch(tester);
    expect(find.text('alien'), findsNothing);
  });

  testWidgets('Kids Mode keeps them off the TV keyboard', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await recents().add('alien');
    await openEmptySearch(tester);
    List<String>? suggested() => tester
        .widget<CustomTVTextField>(find.byType(CustomTVTextField))
        .recentSuggestions;
    expect(suggested(), ['alien']);
    await tester.pumpWidget(const SizedBox.shrink());
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.kidsModeEnabled,
      true,
    );
    await openEmptySearch(tester);
    expect(suggested(), isEmpty);
  });

  testWidgets('right to left, the remote follows the mirrored row', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: RecentSearchesList(
            searches: const ['alien'],
            onPick: (_) {},
            onRemove: (_) {},
            onClear: () {},
            onExitUp: () {},
            onExitLeft: () => true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    tester
        .state<RecentSearchesListState>(find.byType(RecentSearchesList))
        .focusFirst();
    await tester.pumpAndSettle();
    String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(focused(), 'recent_search_remove_0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(focused(), 'recent_search_0');
  });

  testWidgets('a TV remote walks the recent searches and back to the field', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await recents().add('alien');
    await recents().add('brazil');
    await openEmptySearch(tester);
    final field = FocusManager.instance.primaryFocus;
    String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump(const Duration(milliseconds: 300));
    }

    await press(LogicalKeyboardKey.arrowDown);
    expect(focused(), 'recent_search_0');
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.arrowRight);
    expect(focused(), 'recent_search_remove_1');
    // Focus stays in the column when the last row goes.
    await press(LogicalKeyboardKey.select);
    expect(recents().recent, ['brazil']);
    expect(focused(), 'recent_search_remove_0');
    await press(LogicalKeyboardKey.arrowDown);
    expect(focused(), 'recent_searches_clear');
    await press(LogicalKeyboardKey.arrowUp);
    expect(focused(), 'recent_search_0');
    await press(LogicalKeyboardKey.arrowUp);
    expect(FocusManager.instance.primaryFocus, field);
  });

  /// TV search with the mic in focus, and the recognizer answering whether
  /// it exists through [initialize]. Windows asks for no microphone permission.
  Future<FocusNode> focusTvMic(
    WidgetTester tester,
    Future<bool> Function() initialize,
  ) async {
    const speech = MethodChannel('plugin.csdcorp.com/speech_to_text');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      speech,
      (call) async => call.method == 'initialize' ? initialize() : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        speech,
        null,
      ),
    );
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SearchScreen(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    // Held on to, since the button shows a spinner while it starts.
    final mic = Focus.of(tester.element(find.byIcon(Icons.mic_none)));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(mic.hasPrimaryFocus, isTrue);
    return mic;
  }

  testWidgets('TV gives the mic its focus back when voice search cant start', (
    tester,
  ) async {
    final mic = await focusTvMic(tester, () async => false);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 500));
    expect(mic.hasPrimaryFocus, isTrue);
    // Lets the error's snackbar run out.
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('a voice search failing under another screen leaves it alone', (
    tester,
  ) async {
    final answer = Completer<bool>();
    final mic = await focusTvMic(tester, () => answer.future);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(MaterialPageRoute<void>(builder: (_) => const Scaffold())),
    );
    await tester.pump(const Duration(seconds: 1));
    final covering = FocusManager.instance.primaryFocus;

    answer.complete(false);
    await tester.pump(const Duration(milliseconds: 500));
    expect(mic.hasPrimaryFocus, isFalse);
    expect(FocusManager.instance.primaryFocus, covering);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
