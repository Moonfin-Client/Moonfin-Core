import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:server_core/server_core.dart';

class _AuthStore extends Fake implements AuthenticationStore {
  final saved = <Server>[];
  final removed = <String>[];
  Completer<void>? holdPut;
  var putWaiting = false;

  @override
  Future<void> putServer(Server server) async {
    putWaiting = holdPut != null;
    await holdPut?.future;
    saved.add(server);
  }

  @override
  Future<void> removeServer(String serverId) async => removed.add(serverId);
}

void main() {
  // These tests talk to a real local server, so they skip
  // TestWidgetsFlutterBinding.
  late HttpServer http;
  late Map<String, Object> routes;
  Completer<void>? holdProbe;
  late _AuthStore store;
  final factory = MediaServerClientFactory(
    deviceInfo: const DeviceInfo(
      id: 'device',
      name: 'Device',
      appName: 'Moonfin',
      appVersion: '1.0.0',
    ),
  );

  setUp(() async {
    store = _AuthStore();
    routes = {};
    http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    http.listen((request) async {
      await holdProbe?.future;
      final body = routes[request.uri.path];
      if (body == null) {
        request.response.statusCode = HttpStatus.notFound;
      } else {
        request.response
          ..headers.contentType = ContentType.json
          ..write(jsonEncode(body));
      }
      await request.response.close();
    });
  });

  tearDown(() {
    holdProbe = null;
    return http.close(force: true);
  });

  /// A repository that already holds [server], with nothing saved yet.
  Future<ServerRepository> holding(Server server) async {
    final repo = ServerRepository(store, factory);
    await repo.saveServer(server);
    store.saved.clear();
    return repo;
  }

  Server saved(ServerType type, {String? address}) => Server(
    id: 'server-1',
    name: 'Media',
    address: address ?? 'http://127.0.0.1:${http.port}',
    version: '4.10.2.0',
    serverType: type,
    dateAdded: DateTime(2026),
  );

  // Emby 4.10 sends no ProductName, only a four-part version.
  const embyInfo = {'ServerName': 'Media', 'Version': '4.10.2.0', 'Id': 'abc'};

  test('an Emby server saved as Jellyfin is corrected and saved', () async {
    routes = {'/System/Info/Public': embyInfo};

    final server = saved(ServerType.jellyfin);
    final checked = await (await holding(server)).withCheckedType(server);

    expect(checked.serverType, ServerType.emby);
    expect(store.saved.single.serverType, ServerType.emby);
  });

  test('a server saved with the right type is left alone', () async {
    routes = {'/System/Info/Public': embyInfo};

    final server = saved(ServerType.emby);
    final checked = await (await holding(server)).withCheckedType(server);

    expect(checked.serverType, ServerType.emby);
    expect(store.saved, isEmpty);
  });

  test('a server that reports a new version is saved with it', () async {
    routes = {
      '/System/Info/Public': {
        'ServerName': 'Media',
        'ProductName': 'Jellyfin Server',
        'Version': '12.4.0',
        'Id': 'abc',
      },
    };

    final server = saved(ServerType.jellyfin);
    final checked = await (await holding(server)).withCheckedType(server);

    expect(checked.serverType, ServerType.jellyfin);
    expect(checked.version, '12.4.0');
    expect(store.saved.single.version, '12.4.0');
  });

  test('a server removed while it is checked is not saved again', () async {
    routes = {
      '/System/Info/Public': {
        'ServerName': 'Media',
        'ProductName': 'Jellyfin Server',
        'Version': '12.4.0',
        'Id': 'abc',
      },
    };
    holdProbe = Completer<void>();
    final server = saved(ServerType.jellyfin);
    final repo = await holding(server);

    final checked = repo.withCheckedType(server);
    await repo.deleteServer(server.id);
    holdProbe!.complete();
    await checked;
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(repo.getServer(server.id), isNull);
    expect(store.saved, isEmpty);
  });

  test('a server removed while it is being saved stays removed', () async {
    routes = {
      '/System/Info/Public': {
        'ServerName': 'Media',
        'ProductName': 'Jellyfin Server',
        'Version': '12.4.0',
        'Id': 'abc',
      },
    };
    final server = saved(ServerType.jellyfin);
    final repo = await holding(server);
    store.holdPut = Completer<void>();

    final checked = repo.withCheckedType(server);
    while (!store.putWaiting) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    await repo.deleteServer(server.id);
    store.holdPut!.complete();
    await checked;
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(repo.getServer(server.id), isNull);
    expect(store.removed, [server.id, server.id]);
  });

  test('an edit made while the new version is saved is kept', () async {
    routes = {
      '/System/Info/Public': {
        'ServerName': 'Media',
        'ProductName': 'Jellyfin Server',
        'Version': '12.4.0',
        'Id': 'abc',
      },
    };
    final server = saved(ServerType.jellyfin);
    final repo = await holding(server);
    store.holdPut = Completer<void>();

    final checked = repo.withCheckedType(server);
    while (!store.putWaiting) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    final renamed = server.copyWith(name: 'Renamed');
    final updating = repo.updateServer(renamed);
    store.holdPut!.complete();
    await updating;
    await checked;
    await Future<void>.delayed(const Duration(milliseconds: 200));

    final result = await checked;
    expect(result.name, 'Renamed');
    expect(result.version, '12.4.0');
    expect(repo.getServer(server.id)?.name, 'Renamed');
    expect(repo.getServer(server.id)?.version, '12.4.0');
    expect(store.saved.last.name, 'Renamed');
    expect(store.saved.last.version, '12.4.0');
  });

  test('a server that does not answer keeps its saved type', () async {
    final unreachable = saved(
      ServerType.jellyfin,
      address: 'http://127.0.0.1:1',
    );

    final checked = await (await holding(unreachable))
        .withCheckedType(unreachable);

    expect(checked.serverType, ServerType.jellyfin);
    expect(store.saved, isEmpty);
  });

  test('the factory swaps a cached client of the wrong type', () {
    final jellyfin = factory.getClient(
      serverId: 'swap',
      serverType: ServerType.jellyfin,
      baseUrl: 'http://127.0.0.1:1',
    );
    final emby = factory.getClient(
      serverId: 'swap',
      serverType: ServerType.emby,
      baseUrl: 'http://127.0.0.1:1',
    );

    expect(jellyfin.serverType, ServerType.jellyfin);
    expect(emby.serverType, ServerType.emby);
    factory.removeClient('swap');
  });
}
