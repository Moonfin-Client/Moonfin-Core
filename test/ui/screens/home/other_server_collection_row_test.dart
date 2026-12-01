import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/home_row_cache_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _DataSource extends Mock implements RowDataSource {}

class _MediaBar extends Mock implements MediaBarViewModel {}

class _MultiServer extends Mock implements MultiServerRepository {}

class _PluginSync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _AuthStore extends Mock implements AuthenticationStore {}

Server saved(String id, String address) => Server(
  id: id,
  name: id,
  address: address,
  version: '10.10',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
);

class _Cache extends Fake implements HomeRowCacheStore {
  @override
  Future<List<HomeRow>?> read(String cacheKey) async => null;

  @override
  Future<void> write(String cacheKey, List<HomeRow> rows) async {}
}

// Issue #1028: a collection picked from another signed-in server loads from
// that server while multi-server libraries are on.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late _DataSource source;
  late _ItemsApi otherItems;
  late _MultiServer multiServer;

  setUpAll(
    () => registerFallbackValue(HomeSectionPluginSource.collections),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.setHomeSectionsConfig([
      for (final cfg in HomeSectionConfig.defaults())
        cfg.copyWith(enabled: false),
      HomeSectionConfig.pluginDynamic(
        serverId: 'http://other',
        pluginSection: 'collection',
        pluginAdditionalData: 'marvel',
        pluginDisplayText: 'Marvel',
      ),
    ]);
    await prefs.set(UserPreferences.displayCollectionsRows, true);
    await prefs.set(
      UserPreferences.lastExternalRowsRefreshTime,
      DateTime.now().millisecondsSinceEpoch,
    );

    final pluginSync = _PluginSync();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
    GetIt.instance.registerSingleton<SeerrPreferences>(_SeerrPrefs());

    source = _DataSource();
    otherItems = _ItemsApi();
    when(
      () => otherItems.getItems(
        parentId: 'marvel',
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        recursive: any(named: 'recursive'),
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
        enableImageTypes: any(named: 'enableImageTypes'),
        imageTypeLimit: any(named: 'imageTypeLimit'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'iron-man', 'Name': 'Iron Man', 'Type': 'Movie'},
        ],
        'TotalRecordCount': 1,
      },
    );
    final otherClient = _Client();
    when(() => otherClient.baseUrl).thenReturn('http://other');
    when(() => otherClient.itemsApi).thenReturn(otherItems);
    multiServer = _MultiServer();
    when(() => multiServer.getLoggedInServers()).thenAnswer(
      (_) async => [
        ServerUserSession(
          server: Server(
            id: 'other-id',
            name: 'Other',
            address: 'http://other',
            version: '4.10',
            serverType: ServerType.emby,
            dateAdded: DateTime(2026),
          ),
          userId: 'user',
          client: otherClient,
        ),
      ],
    );
  });

  tearDown(() => GetIt.instance.reset());

  HomeViewModel model() {
    final client = _Client();
    when(() => client.userId).thenReturn('user');
    when(() => client.baseUrl).thenReturn('http://server');
    final mediaBar = _MediaBar();
    when(() => mediaBar.load(force: any(named: 'force')))
        .thenAnswer((_) async {});
    final vm = HomeViewModel(
      dataSource: source,
      prefs: prefs,
      client: client,
      mediaBarViewModel: mediaBar,
      multiServerRepo: multiServer,
      cacheStore: _Cache(),
    );
    addTearDown(vm.dispose);
    return vm;
  }

  void verifyActiveServerUnused() => verifyNever(
    () => source.loadDynamicSection(
      rowId: any(named: 'rowId'),
      section: any(named: 'section'),
      title: any(named: 'title'),
      serverId: any(named: 'serverId'),
      additionalData: any(named: 'additionalData'),
      pluginSource: any(named: 'pluginSource'),
      forceRefresh: any(named: 'forceRefresh'),
    ),
  );

  test('loads from its own server with multi-server libraries on', () async {
    await prefs.set(UserPreferences.enableMultiServerLibraries, true);
    final vm = model();
    await vm.load();

    final row = vm.rows.single;
    expect(row.title, 'Marvel');
    expect(row.items.single.id, 'iron-man');
    expect(row.items.single.serverId, 'other-id');
    verifyActiveServerUnused();
  });

  test('stays off Home with multi-server libraries off', () async {
    await prefs.set(UserPreferences.enableMultiServerLibraries, false);
    final vm = model();
    await vm.load();

    expect(vm.rows, isEmpty);
    verifyActiveServerUnused();
  });

  // Moonbase stamps the rows it saves with the address its config page was
  // opened at, which no saved server may have.
  group('a row stamped with an address no other saved server has', () {
    late _AuthStore authStore;

    Future<void> addPlaylistRow(String serverId) async {
      await prefs.setHomeSectionsConfig([
        ...prefs.homeSectionsConfig,
        HomeSectionConfig.pluginDynamic(
          serverId: serverId,
          pluginSection: 'playlist',
          pluginAdditionalData: 'mix',
          pluginDisplayText: 'Mix',
          pluginSource: HomeSectionPluginSource.playlists,
        ),
      ]);
    }

    setUp(() async {
      await addPlaylistRow('http://192.168.1.5:8096');
      await prefs.set(UserPreferences.displayPlaylistsRows, true);
      // "pin" is saved but not signed in now, as with a Silo server whose
      // profiles all need a PIN.
      authStore = _AuthStore();
      when(() => authStore.getServers()).thenReturn([
        saved('local', 'http://server'),
        saved('other-id', 'http://other'),
        saved('pin', 'http://pin'),
      ]);
      GetIt.instance.registerSingleton<AuthenticationStore>(authStore);
      when(
        () => source.loadDynamicSection(
          rowId: any(named: 'rowId'),
          section: any(named: 'section'),
          title: any(named: 'title'),
          serverId: any(named: 'serverId'),
          additionalData: any(named: 'additionalData'),
          pluginSource: any(named: 'pluginSource'),
          forceRefresh: any(named: 'forceRefresh'),
        ),
      ).thenAnswer(
        (inv) async => HomeRow(
          id: inv.namedArguments[#rowId] as String,
          title: 'Mix',
          rowType: HomeRowType.latestMedia,
        ),
      );
    });

    void verifyLoadedHere() => verify(
      () => source.loadDynamicSection(
        rowId: any(named: 'rowId'),
        section: 'playlist',
        title: any(named: 'title'),
        serverId: 'http://server',
        additionalData: 'mix',
        pluginSource: HomeSectionPluginSource.playlists,
        forceRefresh: any(named: 'forceRefresh'),
      ),
    ).called(1);

    test('loads from this server with multi-server libraries on', () async {
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model().load();
      verifyLoadedHere();
    });

    test('loads from this server with multi-server libraries off', () async {
      await prefs.set(UserPreferences.enableMultiServerLibraries, false);
      await model().load();
      verifyLoadedHere();
    });

    test('a saved server\'s row stays off Home while it is signed out', () async {
      await prefs.setHomeSectionsConfig([
        for (final c in prefs.homeSectionsConfig)
          if (c.pluginAdditionalData != 'mix') c,
      ]);
      await addPlaylistRow('http://pin');
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model().load();
      verifyActiveServerUnused();
    });

    test('stays off Home while the saved servers are unknown', () async {
      when(() => authStore.getServers()).thenThrow(Exception('locked'));
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model().load();
      verifyActiveServerUnused();
    });
  });
}
