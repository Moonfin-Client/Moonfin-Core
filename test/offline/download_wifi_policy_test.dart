import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/download_notification_service.dart';
import 'package:moonfin/data/services/download_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeClient implements MediaServerClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeNetwork extends ConnectivityPlatform
    with MockPlatformInterfaceMixin {
  List<ConnectivityResult> links = const [];

  @override
  Future<List<ConnectivityResult>> checkConnectivity() async => links;

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      const Stream.empty();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ConnectivityPlatform originalNetwork;
  late _FakeNetwork network;
  late UserPreferences prefs;
  late DownloadService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.downloadWifiOnly, true);
    await GetIt.instance.reset();
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    originalNetwork = ConnectivityPlatform.instance;
    ConnectivityPlatform.instance = network = _FakeNetwork();
    service = DownloadService(_FakeClient(), DownloadNotificationService());
  });

  tearDown(() async {
    service.dispose();
    ConnectivityPlatform.instance = originalNetwork;
    await GetIt.instance.reset();
  });

  for (final (link, allowed) in [
    (ConnectivityResult.wifi, true),
    (ConnectivityResult.ethernet, true),
    (ConnectivityResult.mobile, false),
    (ConnectivityResult.none, false),
  ]) {
    test('WiFi-only ${allowed ? 'allows' : 'refuses'} ${link.name}', () async {
      network.links = [link];
      expect(await service.wifiPolicyAllowsDownload(), allowed);
    });
  }

  test('any connection is allowed when WiFi-only is off', () async {
    await prefs.set(UserPreferences.downloadWifiOnly, false);
    network.links = [ConnectivityResult.mobile];
    expect(await service.wifiPolicyAllowsDownload(), isTrue);
  });
}
