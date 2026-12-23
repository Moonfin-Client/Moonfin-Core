import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/di/modules/preference_module.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async {
    await GetIt.instance.reset();
    gAllowSelfSignedCertificates = false;
    gAcceptedCertificates = {};
    gOnCertificateAccepted = () {};
  });

  Future<void> registerWith(Map<String, Object> stored) async {
    SharedPreferences.setMockInitialValues(stored);
    final store = PreferenceStore();
    await store.init();
    registerPreferenceModule(store);
  }

  test(
    'a stored opt-in is in place before anything reaches a server',
    () async {
      await registerWith({'pref_allow_self_signed_certs': true});

      expect(gAllowSelfSignedCertificates, isTrue);
    },
  );

  test('certificates stay checked when the user never opted in', () async {
    gAllowSelfSignedCertificates = true;
    await registerWith({});

    expect(gAllowSelfSignedCertificates, isFalse);
  });

  test('an accepted certificate is still known after a restart', () async {
    await registerWith({});
    expect(gAcceptedCertificates, isEmpty);
    acceptCertificate('media.example:443', 'abc');
    await GetIt.instance.reset();

    final store = PreferenceStore();
    await store.init();
    gAcceptedCertificates = {};
    registerPreferenceModule(store);
    expect(gAcceptedCertificates, {'media.example:443': 'abc'});
  });
}
