import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/home_refresh_bus.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDataSource extends Mock implements RowDataSource {}

class _MockClient extends Mock implements MediaServerClient {}

class _MockMediaBar extends Mock implements MediaBarViewModel {}

class _MockMultiServer extends Mock implements MultiServerRepository {}

class _MockSync extends Mock implements PluginSyncService {}

class _MockSeerrPrefs extends Mock implements SeerrPreferences {}

_MockClient _clientAt(String address) {
  final client = _MockClient();
  when(() => client.baseUrl).thenReturn(address);
  return client;
}

ServerUserSession _session(String id, String name) => ServerUserSession(
  server: Server(
    id: id,
    name: name,
    address: 'http://$id.test',
    version: '10.11.0',
    serverType: ServerType.jellyfin,
    dateAdded: DateTime(2026),
  ),
  userId: 'user',
  client: _clientAt('http://$id.test'),
);

// Issue #1332: a Home tap or a pull down refreshes Home with a new media bar
// set, while the refreshes that run on their own keep the current one.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('only a Home tap asks for a new media bar, and only once', () {
    final bus = HomeRefreshBus();
    bus.request();
    expect(bus.consumeNewMediaBar(), isFalse);

    bus.request(newMediaBar: true);
    expect(bus.consumeNewMediaBar(), isTrue);
    expect(bus.consumeNewMediaBar(), isFalse);
  });

  group('HomeViewModel.refresh', () {
    late _MockMediaBar mediaBar;
    late HomeViewModel model;
    late UserPreferences prefs;
    late _MockMultiServer multiServer;

    setUp(() async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      prefs = UserPreferences(store);
      await prefs.setHomeSectionsConfig([
        for (final config in HomeSectionConfig.defaults())
          config.copyWith(enabled: false),
      ]);
      await prefs.set(
        UserPreferences.lastExternalRowsRefreshTime,
        DateTime.now().millisecondsSinceEpoch,
      );

      final sync = _MockSync();
      when(() => sync.seerrAvailable).thenReturn(false);
      when(() => sync.pluginAvailable).thenReturn(false);
      GetIt.instance.registerSingleton<PluginSyncService>(sync);
      GetIt.instance.registerSingleton<SeerrPreferences>(_MockSeerrPrefs());

      final client = _MockClient();
      when(() => client.userId).thenReturn('user');
      when(() => client.baseUrl).thenReturn('http://server.test');
      mediaBar = _MockMediaBar();
      when(
        () => mediaBar.load(force: any(named: 'force')),
      ).thenAnswer((_) async {});
      multiServer = _MockMultiServer();
      when(multiServer.getLoggedInServers).thenAnswer(
        (_) async => [_session('a', 'Attic'), _session('b', 'Basement')],
      );
      model = HomeViewModel(
        dataSource: _MockDataSource(),
        prefs: prefs,
        client: client,
        mediaBarViewModel: mediaBar,
        multiServerRepo: multiServer,
      );
    });

    tearDown(() async {
      model.dispose();
      debugDefaultTargetPlatformOverride = null;
      await GetIt.instance.reset();
    });

    test('keeps the media bar set by default', () async {
      await model.refresh();
      verifyNever(() => mediaBar.load(force: true));
    });

    test('loads a new media bar set when asked', () async {
      await model.refresh(newMediaBar: true);
      verify(() => mediaBar.load(force: true)).called(1);
    });

    test('names the servers only while multi-server libraries are on', () async {
      await model.refresh();
      expect(model.serverNames, isEmpty);

      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model.refresh();
      expect(model.serverNames, {'a': 'Attic', 'b': 'Basement'});

      await prefs.set(UserPreferences.enableMultiServerLibraries, false);
      await model.refresh();
      expect(model.serverNames, isEmpty);
    });

    test('names no server when only one is signed in', () async {
      when(
        multiServer.getLoggedInServers,
      ).thenAnswer((_) async => [_session('a', 'Attic')]);
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model.refresh();
      expect(model.serverNames, isEmpty);
    });

    test('names the signed-in server under its address too', () async {
      // Pinned and seasonal rows carry the address as their server id.
      final attic = _session('server', 'Attic');
      final basement = _session('b', 'Basement');
      when(
        multiServer.getLoggedInServers,
      ).thenAnswer((_) async => [attic, basement]);
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model.refresh();
      expect(model.serverNames, {
        'server': 'Attic',
        'http://server.test': 'Attic',
        'b': 'Basement',
      });
    });

    test('a slow lookup cannot bring names back once turned off', () async {
      final sessions = [_session('a', 'Attic'), _session('b', 'Basement')];
      final slow = Completer<List<ServerUserSession>>();
      // Only the first lookup, the names' own, is slow.
      var calls = 0;
      when(
        multiServer.getLoggedInServers,
      ).thenAnswer((_) => calls++ == 0 ? slow.future : Future.value(sessions));
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      await model.refresh();
      await prefs.set(UserPreferences.enableMultiServerLibraries, false);
      await model.refresh();
      expect(calls, greaterThan(0));
      slow.complete(sessions);
      await pumpEventQueue();
      expect(model.serverNames, isEmpty);
    });

    test('turning the servers off mid-load takes their names away', () async {
      final sessions = [_session('a', 'Attic'), _session('b', 'Basement')];
      final slow = Completer<List<ServerUserSession>>();
      // Holds up the load itself as well as the names.
      when(multiServer.getLoggedInServers).thenAnswer((_) => slow.future);
      await prefs.set(UserPreferences.enableMultiServerLibraries, true);
      final loading = model.refresh();
      await pumpEventQueue();
      expect(model.isLoading, isTrue);

      final seen = <Map<String, String>>[];
      model.addListener(() => seen.add(model.serverNames));
      await prefs.set(UserPreferences.enableMultiServerLibraries, false);
      await model.refresh();
      slow.complete(sessions);
      await loading;
      await pumpEventQueue();
      expect(seen, everyElement(isEmpty));
      expect(model.serverNames, isEmpty);
    });
  });
}
