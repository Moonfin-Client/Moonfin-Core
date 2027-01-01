import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/services/jellyfin_credentials_bridge.dart';
import 'package:moonfin/auth/services/jellyfin_web_login.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A Jellyfin server that knows which tokens are signed in.
class _Server extends Fake implements MediaServerClientFactory {
  final tokens = <String>{'web'};
  final logouts = <String>[];
  bool quickConnect = true;
  bool silent = false;
  bool refusing = false;
  int? errorStatus;
  int approvals = 0;
  int trades = 0;
  Duration initiateDelay = Duration.zero;

  @override
  MediaServerClient createStandaloneClient({
    required String serverId,
    required ServerType serverType,
    required String baseUrl,
  }) => _Client(this);
}

class _Client extends Fake implements MediaServerClient, AuthApi, UsersApi {
  _Client(this.server);
  final _Server server;

  @override
  String? accessToken;

  @override
  AuthApi get authApi => this;

  @override
  UsersApi get usersApi => this;

  @override
  void dispose() {}

  Future<void> _answer({bool allowed = true}) async {
    if (server.silent) await Completer<void>().future;
    final request = RequestOptions();
    if (server.refusing) {
      throw DioException.connectionError(
        requestOptions: request,
        reason: 'refused',
      );
    }
    final status = server.errorStatus ?? (allowed ? null : 401);
    if (status == null) return;
    throw DioException(
      requestOptions: request,
      response: Response(requestOptions: request, statusCode: status),
    );
  }

  @override
  Future<ServerUser> getCurrentUser() async {
    await _answer(allowed: server.tokens.contains(accessToken));
    return const ServerUser(id: 'ann');
  }

  @override
  Future<Map<String, dynamic>> initiateQuickConnect() async {
    await Future<void>.delayed(server.initiateDelay);
    await _answer(allowed: server.quickConnect);
    return {'Code': '123456', 'Secret': 'secret'};
  }

  @override
  Future<bool> authorizeQuickConnect(String code, {String? userId}) async {
    server.approvals++;
    await _answer(allowed: server.tokens.contains(accessToken));
    return true;
  }

  @override
  Future<Map<String, dynamic>> authenticateWithQuickConnect(
    String secret,
  ) async {
    // The server keeps one token per device, so a new one ends the last.
    server.tokens.remove('own${server.trades}');
    server.trades++;
    server.tokens.add('own${server.trades}');
    return {'AccessToken': 'own${server.trades}'};
  }

  @override
  Future<void> logout() async => server.logouts.add(accessToken!);
}

final _jellyfin = Server(
  id: 'home',
  name: 'Home',
  address: 'http://server',
  version: '12.4.0',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
);

PrivateUser _user(String token, {String? webToken}) => PrivateUser(
  id: 'ann',
  name: 'Ann',
  serverId: 'home',
  accessToken: token,
  jellyfinWebToken: webToken,
  lastUsed: DateTime(2026),
);

JellyfinBootstrapCredentials _login(String token, {String userId = 'ann'}) =>
    JellyfinBootstrapCredentials(
      serverAddress: 'http://server',
      accessToken: token,
      userId: userId,
    );

void main() {
  late _Server server;
  late AuthenticationStore store;
  var webLogins = <JellyfinBootstrapCredentials>[];
  var signOuts = 0;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    server = _Server();
    store = AuthenticationStore();
    await store.init();
    await store.putServer(_jellyfin);
    webLogins = [_login('web')];
    signOuts = 0;
  });

  JellyfinWebLogin webLogin([AuthenticationStore? tab]) => JellyfinWebLogin(
    tab ?? store,
    server,
    readLogins: () => webLogins,
    rememberSignOut: () => signOuts++,
    limit: const Duration(milliseconds: 20),
  );

  PrivateUser? saved() => store.getUser('home', 'ann');

  test('a borrowed token is swapped for one of its own and saved', () async {
    final user = await webLogin().signIn(_jellyfin, _user('web'));
    expect(user.accessToken, 'own1');
    expect(saved()!.accessToken, 'own1');
    expect(saved()!.jellyfinWebToken, 'web');
    expect(server.tokens, contains('web'));
  });

  test('without Quick Connect the borrowed token stays', () async {
    server.quickConnect = false;
    final login = webLogin();
    expect((await login.signIn(_jellyfin, _user('web'))).accessToken, 'web');
    expect(saved()!.jellyfinWebToken, 'web');

    // The sign-in goes on to restore the same user, and the next start asks
    // again.
    server.quickConnect = true;
    expect((await login.restore(_jellyfin, saved()!))!.accessToken, 'web');
    expect((await webLogin().restore(_jellyfin, saved()!))!.accessToken, 'own1');
  });

  test('a server that never answers does not hold up the start', () async {
    server.silent = true;
    expect(
      (await webLogin().signIn(_jellyfin, _user('web'))).accessToken,
      'web',
    );
  });

  test('a swap that ran out of time is not carried on later', () async {
    server.initiateDelay = const Duration(milliseconds: 40);
    final user = await webLogin().signIn(_jellyfin, _user('web'));
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(user.accessToken, 'web');
    expect(server.approvals, 0);
  });

  test('a second tab picks up the token the first one got', () async {
    final otherTab = AuthenticationStore();
    await otherTab.init();
    await webLogin().signIn(_jellyfin, _user('web'));
    final other = webLogin(otherTab);
    final user = await other.inOneTab(
      () => other.signIn(_jellyfin, _user('web')),
    );
    expect(user.accessToken, 'own1');
    expect(otherTab.getUser('home', 'ann')!.accessToken, 'own1');
    expect(server.trades, 1);
  });

  test('a login typed into Moonfin is kept', () async {
    server.tokens.add('typed');
    await store.putUser(_user('typed'));
    final user = await webLogin().signIn(_jellyfin, _user('web'));
    expect(user.accessToken, 'typed');
    expect(user.jellyfinWebToken, isNull);
    expect(server.trades, 0);
  });

  test('its own login is kept with the token Jellyfin Web has now', () async {
    server.tokens.add('own');
    await store.putUser(_user('own', webToken: 'old'));
    final user = await webLogin().signIn(_jellyfin, _user('web'));
    expect(user.accessToken, 'own');
    expect(saved()!.jellyfinWebToken, 'web');
    expect(server.trades, 0);
  });

  test('a login of its own the server ended is replaced', () async {
    await store.putUser(_user('gone', webToken: 'old'));
    final user = await webLogin().signIn(_jellyfin, _user('web'));
    expect(user.accessToken, 'own1');
  });

  test('a borrowed login saved before is swapped at the next start', () async {
    await store.putUser(_user('web'));
    expect((await webLogin().restore(_jellyfin, saved()!))!.accessToken, 'own1');
    expect(saved()!.jellyfinWebToken, 'web');
  });

  test('its own login is left alone at the next start', () async {
    final user = _user('own', webToken: 'web');
    expect(await webLogin().restore(_jellyfin, user), same(user));
    expect(server.trades, 0);
  });

  test('signing out of Jellyfin Web signs Moonfin out too', () async {
    webLogins = [_login('other', userId: 'bob')];
    server.tokens.remove('web');
    expect(
      await webLogin().restore(_jellyfin, _user('own', webToken: 'web')),
      isNull,
    );
    expect(server.logouts, ['own']);
  });

  test('unreadable storage or a failing server signs nobody out', () async {
    webLogins = [];
    final user = _user('own', webToken: 'web');
    expect(await webLogin().restore(_jellyfin, user), same(user));
    server.tokens.remove('web');
    server.errorStatus = 503;
    expect(await webLogin().restore(_jellyfin, user), same(user));
    server.refusing = true;
    expect(await webLogin().restore(_jellyfin, user), same(user));
    server.silent = true;
    expect(await webLogin().restore(_jellyfin, user), same(user));
    expect(server.logouts, isEmpty);
  });

  test('a typed login stays when Jellyfin Web is signed out', () async {
    webLogins = [];
    server.tokens.clear();
    final user = _user('typed');
    expect(await webLogin().restore(_jellyfin, user), same(user));
  });

  test('only a Jellyfin sign-out is remembered', () {
    webLogin()
      ..rememberSignOut(ServerType.emby)
      ..rememberSignOut(ServerType.jellyfin);
    expect(signOuts, 1);
  });
}
