import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:server_plex/server_plex.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

/// Moonbase for Plex, with or without the notification center.
class _FakeCompanion extends Interceptor {
  _FakeCompanion({required this.center});

  final bool center;
  final asked = <String>[];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler h) {
    asked.add('${options.method} ${options.uri.path}');
    final data = switch (options.uri.path) {
      '/Moonfin/Ping' => {
        'installed': true,
        'settingsSyncEnabled': true,
        'notificationCenter': center,
      },
      '/Moonfin/Notifications/Prefs' => {'notifyOnNewMedia': true},
      _ => <String, Object>{},
    };
    h.resolve(Response(requestOptions: options, data: data));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(PluginSyncService, _FakeCompanion, MediaServerClient)> signIn({
    required bool center,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.pluginSyncEnabled, true);
    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );
    final companion = _FakeCompanion(center: center);
    final service = PluginSyncService(
      prefs,
      store,
      dio: Dio()..interceptors.add(companion),
    );
    final client = PlexMediaServerClient(
      baseUrl: 'http://192.168.50.91:32400',
      deviceInfo: const DeviceInfo(
        id: 'device',
        name: 'Device',
        appName: 'Moonfin',
        appVersion: '1.0.0',
      ),
    )..accessToken = 'pms-token';
    await service.refreshAvailability(client);
    companion.asked.clear();
    return (service, companion, client);
  }

  tearDown(() => GetIt.instance.reset());

  test('a Plex companion with the notification center keeps the choices',
      () async {
    final (service, companion, client) = await signIn(center: true);

    await service.syncNotificationPrefs(client);

    expect(GetIt.instance<SeerrPreferences>().notifyOnNewMedia, isTrue);
    expect(companion.asked, contains('GET /Moonfin/Notifications/Prefs'));
  });

  test('an older Plex companion is never asked for notification choices',
      () async {
    final (service, companion, client) = await signIn(center: false);

    await service.syncNotificationPrefs(client);
    await service.pushNotificationPrefs(client, changed: {'notifyOnNewMedia'});

    expect(
      companion.asked.where((r) => r.contains('/Notifications/')),
      isEmpty,
    );
  });
}
