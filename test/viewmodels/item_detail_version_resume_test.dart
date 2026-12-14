import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _ServerRepository extends Mock implements ServerRepository {}

class _PluginSyncService extends Mock implements PluginSyncService {}

/// The user data a server holds per item id, and how it answers for them.
class _ItemsApi extends Fake implements ItemsApi {
  List<String> sourceIds = const ['opened', 'other'];
  Map<String, Map<String, dynamic>> userData = {};
  Map<String, int> runTimeTicks = {};
  final requested = <String>{};

  /// Holds back the answer for an item until its completer is done.
  final held = <String, Completer<void>>{};

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) async {
    requested.add(itemId);
    await held[itemId]?.future;
    final data = userData[itemId];
    if (data == null) throw Exception('404: $itemId');
    return {
      'Id': itemId,
      'Name': 'A movie',
      'Type': 'Movie',
      'MediaSources': [
        for (final id in sourceIds) {'Id': id, 'Name': id},
      ],
      'RunTimeTicks': runTimeTicks[itemId],
      'UserData': {...data},
    };
  }
}

class _UserLibraryApi extends Fake implements UserLibraryApi {
  _UserLibraryApi(this.items);

  final _ItemsApi items;

  @override
  Future<void> markFavorite(String itemId) async =>
      items.userData[itemId]!['IsFavorite'] = true;

  @override
  Future<void> markPlayed(String itemId) async {
    for (final held in items.userData.values) {
      held.addAll({'Played': true, 'PlaybackPositionTicks': 0});
    }
  }
}

Map<String, dynamic> _at(int ticks, {String? last, bool played = false}) => {
  'PlaybackPositionTicks': ticks,
  'Played': played,
  'IsFavorite': false,
  'LastPlayedDate': ?last,
};

const _earlier = '2026-12-01T10:00:00Z';
const _later = '2026-12-05T10:00:00Z';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;
  late _ServerRepository servers;

  /// [version] null leaves the server without a stored record.
  void useServer(ServerType type, String? version) {
    when(() => client.serverType).thenReturn(type);
    when(() => servers.getServer('srv1')).thenReturn(
      version == null
          ? null
          : Server(
              id: 'srv1',
              name: 'Server',
              address: 'http://server',
              version: version,
              serverType: type,
              dateAdded: DateTime(2026),
            ),
    );
  }

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    client = _Client();
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(_UserLibraryApi(itemsApi));
    when(() => client.baseUrl).thenReturn('http://server');
    final factory = _ClientFactory();
    when(() => factory.serverIdOf(client)).thenReturn('srv1');
    servers = _ServerRepository();
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PluginSyncService>(pluginSync)
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..registerSingleton<ServerRepository>(servers);
    useServer(ServerType.jellyfin, '12.4.0');
  });

  tearDown(() async {
    userDataSync.reset();
    await GetIt.instance.reset();
  });

  ItemDetailViewModel createViewModel({String? serverId = 'srv1'}) {
    final tmdbRepository = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'opened',
      serverId: serverId,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdbRepository),
      tmdbRepository: tmdbRepository,
    );
    addTearDown(vm.dispose);
    return vm;
  }

  /// What the version selector and the detail screen do for a picked version.
  Future<void> pick(ItemDetailViewModel vm, String id) {
    vm.pickedMediaSourceId = id;
    return vm.load(mediaSourceId: id);
  }

  group('a server that keeps the position on the opened item', () {
    final cases = <String, (ServerType, String?, List<String>)>{
      'Jellyfin 10.11': (
        ServerType.jellyfin,
        '10.11.11',
        ['opened', 'other'],
      ),
      'Jellyfin of an unknown version': (
        ServerType.jellyfin,
        '',
        ['opened', 'other'],
      ),
      'Jellyfin without a stored record': (
        ServerType.jellyfin,
        null,
        ['opened', 'other'],
      ),
      // Their source ids aren't item ids, the opened version's included.
      'Emby': (
        ServerType.emby,
        '4.9.5.0',
        ['mediasource_opened', 'mediasource_other'],
      ),
      'Plex': (ServerType.plex, '1.43.0', ['101', '102']),
      'Silo': (ServerType.silo, '12.0.0', ['101', '102']),
    };
    for (final MapEntry(key: name, value: (type, version, sourceIds))
        in cases.entries) {
      void setUpServer() {
        useServer(type, version);
        itemsApi
          ..sourceIds = sourceIds
          ..userData = {
            'opened': _at(5000, last: _later),
            if (sourceIds.contains('other')) 'other': _at(0),
          };
      }

      test('$name: every version shows that position', () async {
        setUpServer();
        final vm = createViewModel();
        await vm.load();
        expect(vm.item?.playbackPositionTicks, 5000);
        expect(vm.pickedMediaSourceId, isNull);

        await pick(vm, sourceIds.last);
        expect(vm.item?.playbackPositionTicks, 5000);

        userDataSync.publishAll({'opened': _at(7000)}, replace: true);
        expect(vm.item?.playbackPositionTicks, 7000);
      });

      test('$name: no other version is asked for', () async {
        setUpServer();
        final vm = createViewModel();
        await vm.load();
        await pick(vm, sourceIds.last);
        expect(itemsApi.requested, {'opened'});
      });
    }
  });

  group('Jellyfin 12, which keeps a position per version', () {
    // It lists the version in progress first.
    setUp(() => itemsApi.sourceIds = const ['other', 'opened']);

    test('opens on the version the server lists first, if in progress',
        () async {
      itemsApi.userData = {
        'opened': _at(1000, last: _later),
        'other': _at(5000, last: _later),
      };
      var vm = createViewModel();
      await vm.load();
      expect(vm.item?.id, 'opened');
      expect(vm.item?.playbackPositionTicks, 5000);
      expect(vm.pickedMediaSourceId, 'other');

      itemsApi.sourceIds = const ['opened', 'other'];
      vm = createViewModel();
      await vm.load();
      expect(vm.item?.playbackPositionTicks, 1000);
      expect(vm.pickedMediaSourceId, isNull);
    });

    test('finishing the opened version moves to the one still in progress, '
        'position and version together', () async {
      itemsApi
        ..sourceIds = const ['opened', 'other']
        ..userData = {'opened': _at(1000), 'other': _at(5000)};
      for (final reload in <Future<void> Function(ItemDetailViewModel)>[
        (vm) => vm.load(),
        (vm) => vm.toggleFavorite(),
      ]) {
        itemsApi.sourceIds = const ['opened', 'other'];
        itemsApi.userData['opened'] = _at(1000);
        final vm = createViewModel();
        await vm.load();
        expect(vm.pickedMediaSourceId, isNull);
        itemsApi.sourceIds = const ['other', 'opened'];
        itemsApi.userData['opened'] = _at(0, played: true);
        await reload(vm);
        expect(vm.item?.playbackPositionTicks, 5000);
        expect(vm.pickedMediaSourceId, 'other');
      }
    });

    test('the length goes with the position', () async {
      itemsApi
        ..userData = {'opened': _at(0), 'other': _at(5000)}
        ..runTimeTicks = {'opened': 25000, 'other': 20000};
      final vm = createViewModel();
      await vm.load();
      expect(vm.item?.rawData['RunTimeTicks'], 20000);
      userDataSync.publishAll({'other': _at(6000)}, replace: true);
      expect(vm.item?.rawData['RunTimeTicks'], 20000);
      await pick(vm, 'opened');
      expect(vm.item?.rawData['RunTimeTicks'], 25000);
    });

    test('picks nothing when the first version is not in progress', () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(0)};
      final vm = createViewModel();
      await vm.load();
      expect(vm.item?.playbackPositionTicks, 0);
      expect(vm.pickedMediaSourceId, isNull);
    });

    test('a version that fails to load shows no position', () async {
      itemsApi.userData = {'opened': _at(1000)};
      final vm = createViewModel();
      await vm.load();
      expect(vm.item?.playbackPositionTicks, 1000);
      expect(vm.pickedMediaSourceId, isNull);

      await pick(vm, 'other');
      expect(vm.item?.playbackPositionTicks ?? 0, 0);
    });

    test('finds the server when the page was opened without its id', () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
      final vm = createViewModel(serverId: null);
      await vm.load();
      expect(vm.item?.playbackPositionTicks, 5000);
      expect(vm.pickedMediaSourceId, 'other');
    });

    test('a picked version shows its own position, or none', () async {
      itemsApi
        ..sourceIds = ['opened', 'other', 'unwatched']
        ..userData = {
          'opened': _at(1000, last: _later),
          'other': _at(5000, last: _earlier),
          'unwatched': _at(0),
        };
      final vm = createViewModel();
      await pick(vm, 'other');
      expect(vm.item?.playbackPositionTicks, 5000);
      await pick(vm, 'unwatched');
      expect(vm.item?.playbackPositionTicks, 0);
      await pick(vm, 'opened');
      expect(vm.item?.playbackPositionTicks, 1000);
    });

    for (final (name, start) in [
      ('pick', (ItemDetailViewModel vm) => pick(vm, 'other')),
      ('heart', (ItemDetailViewModel vm) => vm.toggleFavorite()),
    ]) {
      test('a slow answer from an earlier $name does not replace a later pick',
          () async {
        itemsApi.userData = {'opened': _at(1000), 'other': _at(5000)};
        final vm = createViewModel();
        await pick(vm, 'other');

        final slow = itemsApi.held['other'] = Completer<void>();
        final earlier = start(vm);
        await pumpEventQueue();
        await pick(vm, 'opened');
        slow.complete();
        await earlier;
        await pumpEventQueue();

        expect(vm.pickedMediaSourceId, 'opened');
        expect(vm.item?.playbackPositionTicks, 1000);
      });
    }

    test('a reload after playback keeps to the picked version', () async {
      itemsApi.userData = {
        'opened': _at(1000, last: _later),
        'other': _at(5000, last: _earlier),
      };
      final vm = createViewModel();
      await pick(vm, 'other');
      itemsApi.userData['other'] = _at(6000, last: _earlier);
      await vm.load();
      expect(vm.item?.playbackPositionTicks, 6000);
    });

    for (final (age, last) in [('newer', _later), ('older', _earlier)]) {
      test("a reload with the opened version picked ignores another version's "
          '$age position', () async {
        itemsApi.userData = {
          'opened': _at(1000, last: '2026-12-03T10:00:00Z'),
          'other': _at(5000, last: last),
        };
        final vm = createViewModel();
        await pick(vm, 'opened');
        await vm.load();
        expect(vm.item?.playbackPositionTicks, 1000);

        userDataSync.publishAll({'opened': _at(1500)}, replace: true);
        expect(vm.item?.playbackPositionTicks, 1500);
      });
    }

    for (final picked in [false, true]) {
      test('the heart keeps the position of the '
          '${picked ? 'picked' : 'resumed'} version', () async {
        itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
        final vm = createViewModel();
        await (picked ? pick(vm, 'other') : vm.load());
        await vm.toggleFavorite();
        expect(vm.item?.isFavorite, isTrue);
        expect(vm.item?.playbackPositionTicks, 5000);
      });
    }

    test("a live update of the opened item changes its flags, not the shown "
        "version's position", () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
      final vm = createViewModel();
      await vm.load();
      userDataSync.publishAll({
        'opened': {..._at(0, played: true), 'IsFavorite': true},
      }, replace: true);
      expect(vm.item?.isFavorite, isTrue);
      expect(vm.item?.isPlayed, isTrue);
      expect(vm.item?.playbackPositionTicks, 5000);
    });

    test('a live update of the shown version moves the position', () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
      final vm = createViewModel();
      await vm.load();
      // Playback reports a record for each version.
      userDataSync.publishAll({
        'opened': _at(0),
        'other': _at(7000),
      }, replace: true);
      expect(vm.item?.playbackPositionTicks, 7000);
      userDataSync.publishAll({'other': _at(0)}, replace: true);
      expect(vm.item?.playbackPositionTicks, 0);
    });

    test('marking it watched leaves nothing to resume', () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
      final vm = createViewModel();
      await vm.load();
      await vm.togglePlayed();
      expect(vm.item?.isPlayed, isTrue);
      expect(vm.item?.playbackPositionTicks, 0);
    });

    test('live updates that change nothing shown stay quiet', () async {
      itemsApi.userData = {'opened': _at(0), 'other': _at(5000)};
      final vm = createViewModel();
      await vm.load();
      // Kept by the sync, so every later update is checked against them too.
      userDataSync.publishAll({
        'opened': _at(0),
        'other': _at(5000),
      }, replace: true);
      await pumpEventQueue();
      var notified = 0;
      vm.addListener(() => notified++);
      for (var ticks = 1; ticks <= 3; ticks++) {
        userDataSync.publishAll({'elsewhere': _at(ticks)}, replace: true);
      }
      expect(notified, 0);
    });
  });
}
