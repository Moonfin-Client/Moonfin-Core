import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/avatar_pack_service.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/profile_picture_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:server_emby/server_emby.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _device = DeviceInfo(
  id: 'device',
  name: 'Device',
  appName: 'Moonfin',
  appVersion: '1.0.0',
);

const _manifest = {
  'version': '1',
  'avatars': [
    {'id': 'avatar-001', 'group': 'people', 'label': 'Black curls'},
    {'id': 'avatar-002', 'group': 'people', 'label': 'Red cap'},
    {'id': 'avatar-141', 'group': 'animals', 'label': 'Fox'},
  ],
};

// The start of a WebP file, enough for the type to be read from its header.
final _webp = Uint8List.fromList([
  ...'RIFF'.codeUnits,
  4,
  0,
  0,
  0,
  ...'WEBP'.codeUnits,
  ...'VP8 '.codeUnits,
]);

/// A server with Moonbase, answering by path and keeping every request.
class _Server extends Interceptor {
  Object? avatar = _webp;
  Map<String, Object?> ping = {'installed': true, 'settingsSyncEnabled': true};
  final requests = <RequestOptions>[];

  Iterable<RequestOptions> get posts =>
      requests.where((r) => r.method == 'POST');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler h) {
    requests.add(options);
    final data = switch (options.uri.path) {
      '/Moonfin/Ping' => ping,
      '/Moonfin/Avatars' => _manifest,
      '/Moonfin/Avatars/avatar-002' => avatar,
      '/Users/Me' || '/Users/me' => {'Id': 'me', 'PrimaryImageTag': 'new'},
      _ => <String, Object>{},
    };
    h.resolve(Response(requestOptions: options, data: data));
  }
}

class _Store extends Fake implements AuthenticationStore {
  PrivateUser user = PrivateUser(
    id: 'me',
    name: 'Me',
    serverId: 's',
    accessToken: 't',
    lastUsed: DateTime(2026),
    imageTag: 'old',
  );

  @override
  PrivateUser? getUser(String serverId, String userId) =>
      userId == user.id ? user : null;

  @override
  Future<void> putUser(PrivateUser user) async => this.user = user;
}

class _Session extends Mock implements SessionRepository {}

JellyfinMediaServerClient _jellyfin(_Server server) =>
    JellyfinMediaServerClient(
        baseUrl: 'http://jf.test',
        deviceInfo: _device,
        interceptors: [server],
      )
      ..accessToken = 'token'
      ..userId = 'me';

EmbyMediaServerClient _emby(_Server server) =>
    EmbyMediaServerClient(
        baseUrl: 'http://emby.test',
        deviceInfo: _device,
        interceptors: [server],
      )
      ..accessToken = 'token'
      ..userId = 'me';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AvatarPack', () {
    test('reads the manifest and versions every picture address', () {
      final pack = AvatarPack.fromJson('http://jf.test', _manifest);
      expect(pack.version, '1');
      expect(pack.inGroup('people').map((a) => a.id), [
        'avatar-001',
        'avatar-002',
      ]);
      expect(pack.inGroup('animals').single.label, 'Fox');
      expect(
        pack.thumbUrl('avatar-141'),
        'http://jf.test/Moonfin/Avatars/avatar-141/Thumb?v=1',
      );
      expect(
        pack.imageUrl('avatar-141'),
        'http://jf.test/Moonfin/Avatars/avatar-141?v=1',
      );
    });

    test('skips entries without an id and survives a body that is no list', () {
      final pack = AvatarPack.fromJson('http://jf.test', {
        'version': 2,
        'avatars': [
          'avatar-001',
          {'group': 'people'},
          {'id': '', 'group': 'people'},
          {'id': 'avatar-009'},
        ],
      });
      expect(pack.version, '2');
      expect(pack.avatars.map((a) => a.id), ['avatar-009']);
      expect(pack.avatars.single.group, '');
      expect(AvatarPack.fromJson('http://jf.test', '<html>').avatars, isEmpty);
      expect(AvatarPack.fromJson('http://jf.test', null).avatars, isEmpty);
    });
  });

  test('lists the pack from Moonbase with the signed-in token, once', () async {
    final server = _Server();
    final client = _jellyfin(server);
    final service = AvatarPackService(
      client,
      dio: Dio()..interceptors.add(server),
    );

    final pack = await service.load();

    expect(pack.base, 'http://jf.test');
    expect(pack.avatars, hasLength(3));
    expect(await service.load(), same(pack));
    final list = server.requests.single;
    expect(list.uri.toString(), 'http://jf.test/Moonfin/Avatars');
    expect(list.headers['Authorization'], contains('Token="token"'));
  });

  group('the Ping flag', () {
    tearDown(() => GetIt.instance.reset());

    Future<bool> supportedAfterPing(Map<String, Object?> ping) async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      await prefs.set(UserPreferences.pluginSyncEnabled, true);
      final session = _Session();
      when(() => session.activeUserId).thenReturn('me');
      GetIt.instance.registerSingleton<SeerrPreferences>(
        SeerrPreferences(store, session),
      );
      final server = _Server()..ping = ping;
      final sync = PluginSyncService(
        prefs,
        store,
        dio: Dio()..interceptors.add(server),
      );
      await sync.refreshAvailability(_jellyfin(server));
      return sync.avatarsSupported;
    }

    test('turns the picker on when Moonbase says so', () async {
      expect(
        await supportedAfterPing({
          'installed': true,
          'settingsSyncEnabled': true,
          'avatarsSupported': true,
        }),
        isTrue,
      );
    });

    test('an older plugin leaves the flag out, which is off', () async {
      expect(
        await supportedAfterPing({
          'installed': true,
          'settingsSyncEnabled': true,
        }),
        isFalse,
      );
    });
  });

  for (final (name, signIn) in [('Jellyfin', _jellyfin), ('Emby', _emby)]) {
    group('$name upload', () {
      late _Server server;
      late _Store store;
      late AvatarPackService avatars;
      late ProfilePictureService pictures;
      late AvatarPack pack;

      setUp(() {
        server = _Server();
        store = _Store();
        final MediaServerClient client = signIn(server);
        avatars = AvatarPackService(
          client,
          dio: Dio()..interceptors.add(server),
        );
        pictures = ProfilePictureService(
          client,
          store,
          UserRepository(),
          serverId: 's',
          userId: 'me',
        );
        pack = AvatarPack.fromJson(client.baseUrl, _manifest);
      });

      test('sends the picture as base64 to the signed-in user only', () async {
        await avatars.apply(
          pack,
          'avatar-002',
          pictures,
          UserImageUpload.jellyfinAndEmby,
        );

        final download = server.requests.first;
        expect(download.uri.path, '/Moonfin/Avatars/avatar-002');
        expect(download.uri.queryParameters['v'], '1');
        final upload = server.posts.single;
        expect(upload.uri.path, '/Users/me/Images/Primary');
        expect(upload.contentType, 'image/webp');
        expect(base64Decode(upload.data as String), _webp);
        // The user is read again, so the new tag reaches every avatar.
        expect(store.user.imageTag, 'new');
      });

      for (final (what, body) in [
        ('an empty answer', <int>[]),
        ('a web page', utf8.encode('<html>Bad gateway</html>')),
      ]) {
        test('$what never reaches the server', () async {
          // Jellyfin 10.10 drops the old picture before it reads the body, so
          // a bad one leaves the user stuck.
          server.avatar = body;
          await expectLater(
            avatars.apply(
              pack,
              'avatar-002',
              pictures,
              UserImageUpload.jellyfinAndEmby,
            ),
            throwsA(isA<ProfilePictureUnsupported>()),
          );
          expect(server.posts, isEmpty);
          expect(store.user.imageTag, 'old');
        });
      }
    });
  }
}
