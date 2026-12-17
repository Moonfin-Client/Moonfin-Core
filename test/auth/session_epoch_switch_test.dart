import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/session_epoch.dart';
import 'package:moonfin/auth/store/authentication_preferences.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/socket_handler.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:server_core/server_core.dart';

// A switch that a newer account change overtakes must stop without
// touching the session, and a refusal that arrives for the account that was
// left must not sign out the one now in use.

DioException _unauthorized() => DioException(
  requestOptions: RequestOptions(path: '/Users/Me'),
  response: Response(
    requestOptions: RequestOptions(path: '/Users/Me'),
    statusCode: 401,
  ),
);

class _RejectingUsersApi extends Fake implements UsersApi {
  int calls = 0;
  Future<void>? gate;
  final asked = Completer<void>();

  @override
  Future<ServerUser> getCurrentUser() async {
    calls++;
    if (!asked.isCompleted) asked.complete();
    if (gate != null) await gate;
    throw _unauthorized();
  }
}

class _RecordingAuthApi extends Fake implements AuthApi {
  int logoutCalls = 0;

  @override
  Future<void> logout() async {
    logoutCalls++;
  }
}

class _PingSystemApi extends Fake implements SystemApi {
  _PingSystemApi(this.answers);

  bool answers;
  bool hangs = false;
  int pings = 0;

  @override
  Future<bool> ping() async {
    pings++;
    if (hangs) return Completer<bool>().future;
    return answers;
  }
}

class _TestClient extends Fake implements MediaServerClient {
  final usersApiFake = _RejectingUsersApi();
  final authApiFake = _RecordingAuthApi();
  final systemApiFake = _PingSystemApi(true);

  @override
  String? accessToken;

  @override
  String? userId;

  @override
  UsersApi get usersApi => usersApiFake;

  @override
  AuthApi get authApi => authApiFake;

  @override
  SystemApi get systemApi => systemApiFake;
}

class _TestClientFactory extends Fake implements MediaServerClientFactory {
  final client = _TestClient();
  int removedClients = 0;

  @override
  MediaServerClient getClient({
    required String serverId,
    required ServerType serverType,
    required String baseUrl,
  }) => client;

  @override
  MediaServerClient? getClientIfExists(String serverId) => client;

  @override
  void removeClient(String serverId) {
    removedClients++;
  }
}

class _TestAuthStore extends Fake implements AuthenticationStore {
  final PrivateUser user;
  int removedUsers = 0;

  _TestAuthStore(this.user);

  @override
  List<PrivateUser> getUsers(String serverId) => [user];

  @override
  Future<void> removeUser(String serverId, String userId) async {
    removedUsers++;
  }
}

class _TestAuthPrefs extends Fake implements AuthenticationPreferences {
  @override
  UserSelectBehavior get loginBehavior => UserSelectBehavior.lastUser;

  @override
  Future<void> setLastServerId(String id) async {}

  @override
  Future<void> setLastUserId(String id) async {}

  @override
  Future<void> clearAutoLogin() async {}
}

class _TestCredentialStore extends Fake implements CredentialStore {
  int deletedTokens = 0;

  @override
  Future<String?> getToken(String serverId) async => 'stored-token';

  @override
  Future<void> deleteToken(String serverId) async {
    deletedTokens++;
  }
}

class _TestSocketHandler extends Fake implements SocketHandler {
  @override
  void disconnect() {}
}

class _TestServerRepository extends Fake implements ServerRepository {
  final Server server;

  _TestServerRepository(this.server);

  @override
  Server? getServer(String id) => server;

  @override
  Future<Server> withCheckedType(Server server) async => server;
}

class _BlockingServerRepository extends _TestServerRepository {
  _BlockingServerRepository(super.server);

  final probe = Completer<Server>();
  final started = Completer<void>();

  @override
  Server? getServer(String id) => id == server.id ? server : null;

  @override
  Future<Server> withCheckedType(Server server) {
    started.complete();
    return probe.future;
  }
}

class _TestUserRepository extends Fake implements UserRepository {
  @override
  void setCurrentUser(User? user) {}
}

class _TestPluginSyncService extends Fake implements PluginSyncService {
  @override
  void resetState({
    bool notify = true,
    bool stopStream = true,
    bool keepIncompleteRecordings = false,
  }) {}
}


Server _server() => Server(
  id: 'server-1',
  name: 'Test',
  address: 'https://server.test',
  version: '10.11.0',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime.utc(2026, 8, 21),
);

PrivateUser _user() => PrivateUser(
  id: 'user-1',
  name: 'viewer',
  serverId: 'server-1',
  accessToken: 'token',
  lastUsed: DateTime.utc(2026, 8, 21),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => GetIt.instance.reset());

  test('a switch overtaken by a newer one leaves the session alone', () async {
    final serverRepo = _BlockingServerRepository(_server());
    final epoch = SessionEpoch();
    final repo = SessionRepository(
      _TestAuthStore(_user()),
      _TestAuthPrefs(),
      _TestCredentialStore(),
      _TestClientFactory(),
      _TestSocketHandler(),
      serverRepo,
      _TestUserRepository(),
      _TestPluginSyncService(),
      sessionEpoch: epoch,
    );
    final change = repo.accountChangeCount;
    final firstSwitch = repo.switchCurrentSession(
      serverId: 'server-1',
      userId: 'user-1',
    );
    await serverRepo.started.future;
    final before = epoch.value;
    expect(repo.overtakenSince(change), isFalse);

    // A newer change starts while the first one waits on the server.
    expect(
      await repo.switchCurrentSession(serverId: 'missing', userId: 'user-2'),
      isFalse,
    );
    expect(epoch.value, before + 1);

    serverRepo.probe.complete(_server());
    expect(await firstSwitch, isFalse);
    expect(repo.activeServerId, isNull);
    expect(repo.activeUserId, isNull);
    expect(
      repo.overtakenSince(change),
      isTrue,
      reason: 'its caller leaves the screen to the newer switch',
    );
  });

  test('a switch refused on its own is not taken as overtaken', () async {
    final repo = SessionRepository(
      _TestAuthStore(_user()),
      _TestAuthPrefs(),
      _TestCredentialStore(),
      _TestClientFactory(),
      _TestSocketHandler(),
      _BlockingServerRepository(_server()),
      _TestUserRepository(),
      _TestPluginSyncService(),
      sessionEpoch: SessionEpoch(),
    );
    final change = repo.accountChangeCount;
    expect(
      await repo.switchCurrentSession(serverId: 'missing', userId: 'user-2'),
      isFalse,
    );
    expect(repo.overtakenSince(change), isFalse);
  });

  test('a token refusal for an account that was left signs nobody out',
      () async {
    final serverRepo = _TestServerRepository(_server());
    final clientFactory = _TestClientFactory();
    final credentialStore = _TestCredentialStore();
    final authStore = _TestAuthStore(_user());
    final epoch = SessionEpoch();
    final refusal = Completer<void>();
    clientFactory.client.usersApiFake.gate = refusal.future;
    final repo = SessionRepository(
      authStore,
      _TestAuthPrefs(),
      credentialStore,
      clientFactory,
      _TestSocketHandler(),
      serverRepo,
      _TestUserRepository(),
      _TestPluginSyncService(),
      sessionEpoch: epoch,
    );
    final switching = repo.switchCurrentSession(
      serverId: 'server-1',
      userId: 'user-1',
      validateToken: true,
    );
    await clientFactory.client.usersApiFake.asked.future;

    // The account changes while the token check is out.
    epoch.bump();
    refusal.complete();

    expect(await switching, isFalse);
    expect(credentialStore.deletedTokens, 0);
    expect(authStore.removedUsers, 0);
    expect(clientFactory.removedClients, 0);
  });

  test('a refusal for the account still in use signs it out', () async {
    final clientFactory = _TestClientFactory();
    final credentialStore = _TestCredentialStore();
    final repo = SessionRepository(
      _TestAuthStore(_user()),
      _TestAuthPrefs(),
      credentialStore,
      clientFactory,
      _TestSocketHandler(),
      _TestServerRepository(_server()),
      _TestUserRepository(),
      _TestPluginSyncService(),
      sessionEpoch: SessionEpoch(),
    );

    expect(
      await repo.switchCurrentSession(
        serverId: 'server-1',
        userId: 'user-1',
        validateToken: true,
      ),
      isFalse,
    );
    expect(credentialStore.deletedTokens, 1);
  });
}
