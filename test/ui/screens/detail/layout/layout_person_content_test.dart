import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/layout_tree/layout_tree_view.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';
import 'package:moonfin/ui/screens/detail/detail_backdrop.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/screens/detail/layout/layout_person_content.dart';
import 'package:moonfin/ui/screens/detail/person_links_row.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ImageApi extends Fake implements ImageApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => 'http://test-server/image';
}

class _PluginSync extends Mock implements PluginSyncService {}

class _SessionRepository extends Mock implements SessionRepository {}

/// Someone only in Seerr, with their links already found.
class _SeerrPersonViewModel extends ItemDetailViewModel {
  _SeerrPersonViewModel(MediaServerClient client)
    : super(
        itemId: 'tmdb:person:70851',
        client: client,
        mutations: ItemMutationRepository(client),
        mdbListRepository: MdbListRepository(client, TmdbRepository(client)),
        tmdbRepository: TmdbRepository(client),
      );

  @override
  AggregatedItem? get item => AggregatedItem(
    id: 'tmdb:person:70851',
    serverId: 'seerr',
    rawData: {
      'Name': 'Jack Black',
      'Type': 'Person',
      'Overview': List.filled(
        20,
        'He acted in a great many films and sang in a band.',
      ).join(' '),
      'ProviderIds': const {'Tmdb': '70851', 'Imdb': 'nm0085312'},
    },
  );

  @override
  TmdbPersonAccounts? get personAccounts => (
    imdbId: 'nm0085312',
    homepage: null,
    instagram: 'jackblack',
    twitter: null,
    facebook: null,
    tiktok: null,
    youtube: null,
  );

  @override
  bool get actionsSettled => true;
}

/// A library person with no backdrop of their own, in one film that has one.
class _LibraryPersonViewModel extends ItemDetailViewModel {
  _LibraryPersonViewModel(MediaServerClient client)
    : super(
        itemId: 'person-1',
        client: client,
        mutations: ItemMutationRepository(client),
        mdbListRepository: MdbListRepository(client, TmdbRepository(client)),
        tmdbRepository: TmdbRepository(client),
      );

  @override
  AggregatedItem? get item => AggregatedItem(
    id: 'person-1',
    serverId: 'server-1',
    rawData: const {'Id': 'person-1', 'Name': 'Ada', 'Type': 'Person'},
  );

  @override
  List<AggregatedItem> get filmography => [
    AggregatedItem(
      id: 'movie-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'movie-1',
        'Name': 'A Film',
        'Type': 'Movie',
        'BackdropImageTags': ['tag-1'],
      },
    ),
  ];

  @override
  bool get actionsSettled => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late _Client client;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    final seerrStore = PreferenceStore();
    await seerrStore.init();
    client = _Client();
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<PluginSyncService>(plugin)
      ..registerSingleton<UserRepository>(UserRepository())
      ..registerSingleton<SeerrPreferences>(
        SeerrPreferences(seerrStore, _SessionRepository()),
      )
      ..registerSingleton<MediaServerClient>(client);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  testWidgets("a Seerr person gets the action row with their links", (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);

    final root = parseScreenLayout({
      'type': 'column',
      'children': ['title', 'overview', 'actions'],
    }, personLayoutBlocks).root!;
    final vm = _SeerrPersonViewModel(client);
    addTearDown(vm.dispose);
    final initialFocusNode = FocusNode();
    addTearDown(initialFocusNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: LayoutPersonContent(
            root: root,
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            initialFocusNode: initialFocusNode,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    // With no heart, Display takes its focus, and the links sit below.
    expect(FocusManager.instance.primaryFocus, initialFocusNode);
    final linksRow = tester.widget<PersonLinksRow>(
      find.byType(PersonLinksRow),
    );
    expect(linksRow.links, isNotEmpty);
  });

  testWidgets("a person with no backdrop borrows one from their titles", (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.reset);
    // Keeps the picture from loading while its url is still handed down.
    await prefs.set(UserPreferences.detailsBackdropEnabled, false);

    final root = parseScreenLayout({
      'type': 'column',
      'children': ['title', 'actions'],
    }, personLayoutBlocks).root!;
    final vm = _LibraryPersonViewModel(client);
    addTearDown(vm.dispose);
    final initialFocusNode = FocusNode();
    addTearDown(initialFocusNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: LayoutPersonContent(
            root: root,
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            initialFocusNode: initialFocusNode,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final backdrop = tester.widget<DetailBackdropImage>(
      find.byType(DetailBackdropImage),
    );
    expect(backdrop.url, isNotNull);
  });

  testWidgets('buttons a theme puts below the first screen are scrolled to', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(960, 540);
    addTearDown(tester.view.reset);
    await prefs.set(UserPreferences.detailsBackdropEnabled, false);

    final vm = _LibraryPersonViewModel(client);
    addTearDown(vm.dispose);

    Future<double> scrolledWith(List<String> blocks) async {
      final play = FocusNode();
      addTearDown(play.dispose);
      await tester.pumpWidget(
        MaterialApp(
          key: UniqueKey(),
          theme: AppTheme.buildTheme(ThemeRegistry.active),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LayoutPersonContent(
              root: parseScreenLayout({
                'type': 'column',
                'children': blocks,
              }, personLayoutBlocks).root!,
              viewModel: vm,
              prefs: prefs,
              backdropUrl: ValueNotifier<String?>(null),
              initialFocusNode: play,
              onSelectedMediaSourceChanged: (_) {},
              actionsExpanded: false,
              onActionsExpandedChanged: (_) {},
            ),
          ),
        ),
      );
      // Focus lands, the scroll starts, and then it runs.
      for (var frame = 0; frame < 4; frame++) {
        await tester.pump(const Duration(milliseconds: 500));
      }
      expect(FocusManager.instance.primaryFocus, play);
      expect(play.rect.top, greaterThanOrEqualTo(0));
      expect(play.rect.bottom, lessThanOrEqualTo(540));
      return tester
          .state<ScrollableState>(
            find
                .ancestor(
                  of: find.byType(LayoutTreeView),
                  matching: find.byType(Scrollable),
                )
                .first,
          )
          .position
          .pixels;
    }

    expect(await scrolledWith(['backdrop', 'title', 'actions']), isPositive);
    // Buttons on the first screen leave the page at its top.
    expect(await scrolledWith(['title', 'actions', 'backdrop']), 0);
  });
}
