import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/services/silo_household.dart';
import 'package:moonfin/auth/services/silo_token_storage.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:shared_preferences/shared_preferences.dart';

PrivateUser _profile(String id, int day, {bool pin = false}) => PrivateUser(
  id: id,
  name: id,
  serverId: 's1',
  accessToken: 'access-1',
  lastUsed: DateTime.utc(2026, 10, day),
  siloAccountId: '9',
  siloHasPin: pin,
);

const _device = DeviceInfo(
  id: 'device',
  name: 'Device',
  appName: 'Moonfin',
  appVersion: '1.0.0',
);

/// Answers the profile list only for account "c" and refuses every other
/// token, the way Silo answers an access token that is no longer good.
class _Profiles implements HttpClientAdapter {
  final sent = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final auth = options.headers['Authorization'];
    sent.add('${options.uri.path} $auth');
    if (auth != 'Bearer access-c') {
      return ResponseBody.fromString('{"status":401}', 401);
    }
    return ResponseBody.fromString(
      jsonEncode({
        'items': [
          {
            'id': 'kid-c',
            'name': 'Kid',
            'avatar_url': '/api/v2/artwork/profile-avatars/c/kid/w256.webp?exp=4102444800&sig=a',
          },
        ],
      }),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _Clients implements MediaServerClientFactory {
  _Clients(this.shared, this.server);

  final SiloMediaServerClient shared;
  final HttpClientAdapter server;

  @override
  MediaServerClient? getClientIfExists(String serverId) => shared;

  @override
  MediaServerClient createStandaloneClient({
    required String serverId,
    required ServerType serverType,
    required String baseUrl,
  }) => SiloMediaServerClient(
    baseUrl: baseUrl,
    deviceInfo: _device,
    httpClientAdapter: server,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Which profile another Silo server's rows are read as.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AuthenticationStore store;
  late SiloTokenStorage storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    store = AuthenticationStore();
    await store.init();
    storage = SiloTokenStorage(store);
    await store.putSiloTokens('s1', '9', {
      'access_token': 'access-1',
      'refresh_token': 'refresh-1',
      'expires_at': '2026-10-19T13:00:00.000Z',
      'lifetime_seconds': 3600,
    });
  });

  test('the most recently used profile, not the first stored', () {
    final users = [_profile('brady', 1), _profile('kid', 18)];

    expect(SiloHousehold.profileForOtherServer(users, storage)?.id, 'kid');
  });

  test('a locked profile without its PIN proof is skipped', () {
    final users = [_profile('brady', 1), _profile('teen', 18, pin: true)];

    expect(SiloHousehold.profileForOtherServer(users, storage)?.id, 'brady');
  });

  test('a locked profile with a live proof counts', () async {
    final teen = _profile('teen', 18, pin: true);
    await storage.saveProfileToken(teen, 'pvt_1');

    expect(
      SiloHousehold.profileForOtherServer([
        _profile('brady', 1),
        teen,
      ], storage)?.id,
      'teen',
    );
  });

  test('none when every profile is locked', () {
    expect(
      SiloHousehold.profileForOtherServer([
        _profile('teen', 18, pin: true),
      ], storage),
      isNull,
    );
  });

  test(
    'reads other accounts\' avatars without ever refreshing a token',
    () async {
      final now = DateTime.now().toUtc();
      SiloTokens pair(String n, {Duration left = const Duration(hours: 1)}) =>
          SiloTokens(
            accessToken: 'access-$n',
            refreshToken: 'refresh-$n',
            expiresAt: now.add(left),
            lifetime: const Duration(hours: 8),
          );
      for (final n in ['a', 'b', 'c']) {
        await storage.save('s2', n, pair(n));
      }
      await storage.save(
        's2',
        'd',
        pair('d', left: const Duration(minutes: -1)),
      );
      final server = _Profiles();
      final shared = SiloMediaServerClient(
        baseUrl: 'https://silo.example',
        deviceInfo: _device,
        httpClientAdapter: server,
      )..session.setTokens(pair('a'));

      final recorded = await refreshSiloAvatars(
        _Clients(shared, server),
        store,
        Server(
          id: 's2',
          name: 'Silo',
          address: 'https://silo.example',
          version: '1',
          serverType: ServerType.silo,
          dateAdded: DateTime(2026),
        ),
      );

      expect(recorded, isTrue);
      // "a" is signed in already and "d" has expired, so neither is read.
      expect(
        server.sent,
        unorderedEquals([
          '/api/v2/profiles Bearer access-b',
          '/api/v2/profiles Bearer access-c',
        ]),
      );
      expect(storage.read('s2', 'b')?.refreshToken, 'refresh-b');
      expect(
        shared.images.urlFor('kid-c', SiloImageType.primary),
        contains('/profile-avatars/c/kid/'),
      );
    },
  );
}
