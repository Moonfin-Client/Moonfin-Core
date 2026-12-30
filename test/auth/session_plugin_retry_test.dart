import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/store/authentication_preferences.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/socket_handler.dart';
import 'package:moonfin/ui/navigation/home_refresh_bus.dart';
import 'package:server_core/server_core.dart';

class _Client extends Fake implements MediaServerClient {}

class _ClientFactory extends Fake implements MediaServerClientFactory {
  final client = _Client();

  @override
  MediaServerClient? getClientIfExists(String serverId) => client;
}

class _Socket extends Fake implements SocketHandler {
  @override
  void retryNow() {}
}

class _Users extends Fake implements UserRepository {
  @override
  User? currentUser = PrivateUser(
    id: 'user-1',
    name: 'kis',
    serverId: 'server-1',
    accessToken: 'token',
    lastUsed: DateTime.utc(2026, 12, 30),
  );
}

/// Counts sign-in syncs. [unanswered] is what the next one leaves behind, and
/// [hold] keeps a run going until it completes.
class _PluginSync extends Fake implements PluginSyncService {
  bool unanswered = true;
  bool unansweredAfterSync = false;
  bool available = true;
  int syncs = 0;
  Completer<void>? hold;

  @override
  bool get signInSyncUnanswered => unanswered;

  @override
  bool get pluginAvailable => available;

  @override
  Future<void> syncOnLogin(MediaServerClient client, {String? serverId}) async {
    syncs++;
    await hold?.future;
    unanswered = unansweredAfterSync;
  }

  @override
  Future<void> syncNotificationPrefs(MediaServerClient client) async {}

  @override
  Future<bool> configureSeerr(
    MediaServerClient client, {
    String? username,
    String? password,
  }) async => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _PluginSync plugin;
  late SessionRepository repo;
  late int homeRefreshes;

  setUp(() {
    plugin = _PluginSync();
    repo = SessionRepository(
      _AuthStore(),
      _AuthPrefs(),
      _Credentials(),
      _ClientFactory(),
      _Socket(),
      _Servers(),
      _Users(),
      plugin,
    );
    repo.setActiveSessionForTest('server-1', 'user-1');
    homeRefreshes = 0;
    void count() => homeRefreshes++;
    homeRefreshBus.addListener(count);
    addTearDown(() => homeRefreshBus.removeListener(count));
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('an unanswered sign-in sync runs again when the server answers',
      () async {
    repo.onNetworkRegained();
    await settle();

    expect(plugin.syncs, 1);
    expect(homeRefreshes, 1);
  });

  test('an answered sign-in sync is not run again', () async {
    plugin.unanswered = false;

    repo.onNetworkRegained();
    repo.onAppResumed();
    await settle();

    expect(plugin.syncs, 0);
  });

  test('coming back to the app runs it again too', () async {
    repo.onAppResumed();
    await settle();

    expect(plugin.syncs, 1);
  });

  test('retries close together run once', () async {
    plugin.unansweredAfterSync = true;

    repo.onNetworkRegained();
    await settle();
    repo.onAppResumed();
    await settle();

    expect(plugin.syncs, 1);
  });

  test('a retry asked for during a run follows it if it got no answer',
      () async {
    plugin.unansweredAfterSync = true;
    plugin.hold = Completer<void>();

    repo.onNetworkRegained();
    await settle();
    repo.onNetworkRegained();
    plugin.hold!.complete();
    plugin.hold = null;
    await settle();
    await settle();

    expect(plugin.syncs, 2);
  });

  test('a retry asked for during a run that got an answer is dropped',
      () async {
    plugin.hold = Completer<void>();

    repo.onNetworkRegained();
    await settle();
    repo.onNetworkRegained();
    plugin.hold!.complete();
    await settle();
    await settle();

    expect(plugin.syncs, 1);
  });

  test('Home is not refreshed for a user who signed in meanwhile', () async {
    plugin.hold = Completer<void>();

    repo.onNetworkRegained();
    await settle();
    repo.setActiveSessionForTest('server-1', 'user-2');
    plugin.hold!.complete();
    await settle();
    await settle();

    expect(plugin.syncs, 1);
    expect(homeRefreshes, 0);
  });
}

class _AuthStore extends Fake implements AuthenticationStore {}

class _AuthPrefs extends Fake implements AuthenticationPreferences {}

class _Credentials extends Fake implements CredentialStore {}

class _Servers extends Fake implements ServerRepository {}
