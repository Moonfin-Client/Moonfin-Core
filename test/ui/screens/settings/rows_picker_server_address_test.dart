import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/home_sections_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

class _MockMultiServer extends Mock implements MultiServerRepository {}

class _MockSyncService extends Mock implements PluginSyncService {}

class _MockAuthStore extends Mock implements AuthenticationStore {}

Server saved(String id, String address) => Server(
  id: id,
  name: id,
  address: address,
  version: '10.10',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
);

MediaServerClient client(String baseUrl, String collection) {
  final items = _MockItemsApi();
  when(
    () => items.getItems(
      includeItemTypes: const ['BoxSet'],
      sortBy: 'SortName',
      sortOrder: 'Ascending',
      recursive: true,
      startIndex: 0,
      limit: 250,
    ),
  ).thenAnswer(
    (_) async => {
      'Items': [
        {'Id': collection, 'Name': collection},
      ],
      'TotalRecordCount': 1,
    },
  );
  final client = _MockClient();
  when(() => client.userId).thenReturn('user');
  when(() => client.baseUrl).thenReturn(baseUrl);
  when(() => client.itemsApi).thenReturn(items);
  return client;
}

HomeSectionConfig row(String serverId, String id, {bool enabled = true}) =>
    HomeSectionConfig.pluginDynamic(
      serverId: serverId,
      pluginSection: 'collection',
      pluginAdditionalData: id,
      pluginDisplayText: id,
      enabled: enabled,
    );

// Moonbase stamps the rows it saves with the address its config page was
// opened at, so the Rows picker must find them under another spelling of
// this server's address instead of listing a second copy.
void main() {
  late UserPreferences prefs;
  late _MockMultiServer multiServer;
  late _MockAuthStore authStore;

  setUp(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.displayCollectionsRows, true);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    GetIt.instance.registerSingleton<MediaServerClient>(
      client('http://server', 'Local'),
    );

    multiServer = _MockMultiServer();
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
          client: client('http://other', 'Marvel'),
        ),
      ],
    );
    GetIt.instance.registerSingleton<MultiServerRepository>(multiServer);

    // "pin" is saved but not signed in now, as with a Silo server whose
    // profiles all need a PIN.
    authStore = _MockAuthStore();
    when(() => authStore.getServers()).thenReturn([
      saved('local', 'http://server'),
      saved('other-id', 'http://other'),
      saved('pin', 'http://pin'),
      Server(
        id: 'plex',
        name: 'plex',
        address: 'https://plex.example',
        candidateAddresses: const ['http://10.0.0.9:32400'],
        version: '1.0',
        serverType: ServerType.plex,
        dateAdded: DateTime(2026),
      ),
    ]);
    when(() => authStore.getUsers(any())).thenReturn(const []);
    GetIt.instance.registerSingleton<AuthenticationStore>(authStore);

    final sync = _MockSyncService();
    when(() => sync.pluginAvailable).thenReturn(false);
    when(() => sync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 6000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const HomeSectionsScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  List<HomeSectionConfig> localRows() => [
    for (final c in prefs.homeSectionsConfig)
      if (c.pluginAdditionalData == 'Local') c,
  ];

  testWidgets('keeps a row saved with a trailing slash and another case', (
    tester,
  ) async {
    await prefs.setHomeSectionsConfig([row('HTTP://Server/', 'Local')]);
    await pump(tester);

    final rows = localRows();
    expect(rows, hasLength(1));
    expect(rows.single.serverId, 'HTTP://Server/');
    expect(rows.single.enabled, isTrue);
  });

  testWidgets('keeps a row saved under a LAN address no other server has', (
    tester,
  ) async {
    await prefs.setHomeSectionsConfig([row('http://192.168.1.5:8096', 'Local')]);
    await pump(tester);

    final rows = localRows();
    expect(rows, hasLength(1));
    expect(rows.single.serverId, 'http://192.168.1.5:8096');
    expect(rows.single.enabled, isTrue);
  });

  testWidgets('folds a duplicate into the switched-on row', (tester) async {
    await prefs.setHomeSectionsConfig([
      row('http://server', 'Local', enabled: false),
      row('http://192.168.1.5:8096', 'Local'),
    ]);
    await pump(tester);

    final rows = localRows();
    expect(rows, hasLength(1));
    expect(rows.single.serverId, 'http://192.168.1.5:8096');
    expect(rows.single.enabled, isTrue);
  });

  testWidgets('never folds away a switched-on row under an unknown address', (
    tester,
  ) async {
    await prefs.setHomeSectionsConfig([
      row('http://server', 'Local'),
      row('http://192.168.1.5:8096', 'Local'),
      row('http://10.1.1.1', 'Local'),
    ]);
    await pump(tester);

    expect(
      localRows().map((r) => r.serverId),
      unorderedEquals(['http://192.168.1.5:8096', 'http://10.1.1.1']),
    );
  });

  testWidgets('leaves rows of a saved server that is not signed in alone', (
    tester,
  ) async {
    when(() => multiServer.getLoggedInServers()).thenAnswer((_) async => []);
    await prefs.setHomeSectionsConfig([row('http://pin', 'Old')]);
    await pump(tester);

    expect(
      prefs.homeSectionsConfig.map((c) => c.stableId),
      contains('pluginDynamic:collections:http://pin:collection:Old'),
    );
  });

  testWidgets('leaves rows stamped with another server\'s other address '
      'alone', (tester) async {
    await prefs.setHomeSectionsConfig([
      row('http://10.0.0.9:32400', 'Local'),
    ]);
    await pump(tester);

    final rows = localRows();
    expect(rows, hasLength(2));
    expect(rows.map((r) => r.serverId), contains('http://10.0.0.9:32400'));
  });

  testWidgets('keeps playlist rows while the playlists cant be read', (
    tester,
  ) async {
    await prefs.set(UserPreferences.displayPlaylistsRows, true);
    when(
      () => GetIt.instance<MediaServerClient>().itemsApi.getItems(
        includeItemTypes: const ['Playlist'],
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        recursive: true,
        startIndex: 0,
        limit: 250,
      ),
    ).thenThrow(Exception('offline'));
    await prefs.setHomeSectionsConfig([
      HomeSectionConfig.pluginDynamic(
        serverId: 'http://server/',
        pluginSection: 'playlist',
        pluginAdditionalData: 'Mix',
        pluginDisplayText: 'Mix',
        pluginSource: HomeSectionPluginSource.playlists,
        enabled: true,
      ),
    ]);
    await pump(tester);

    final rows = [
      for (final c in prefs.homeSectionsConfig)
        if (c.pluginAdditionalData == 'Mix') c,
    ];
    expect(rows, hasLength(1));
    expect(rows.single.enabled, isTrue);
  });

  testWidgets('drops a row of this server\'s for a collection that is gone', (
    tester,
  ) async {
    await prefs.setHomeSectionsConfig([row('http://server/', 'Gone')]);
    await pump(tester);

    expect(
      prefs.homeSectionsConfig.where((c) => c.pluginAdditionalData == 'Gone'),
      isEmpty,
    );
  });

  testWidgets('leaves another signed-in server\'s rows alone', (tester) async {
    await prefs.setHomeSectionsConfig([row('http://other', 'Old')]);
    await pump(tester);

    expect(
      prefs.homeSectionsConfig.map((c) => c.stableId),
      contains('pluginDynamic:collections:http://other:collection:Old'),
    );
  });

  testWidgets('only matches the same address while the saved servers are '
      'unknown', (tester) async {
    GetIt.instance.unregister<AuthenticationStore>();
    await prefs.setHomeSectionsConfig([
      row('http://192.168.1.5:8096', 'Local'),
      row('http://192.168.1.5:8096', 'Gone'),
    ]);
    await pump(tester);

    expect(localRows(), hasLength(2));
    expect(
      prefs.homeSectionsConfig.where((c) => c.pluginAdditionalData == 'Gone'),
      hasLength(1),
    );
  });
}
