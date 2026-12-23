import 'dart:async';
import 'dart:convert';

import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';

final _getIt = GetIt.instance;

void registerPreferenceModule(PreferenceStore store) {
  // Read here rather than when UserPreferences is first built, since a
  // background task can reach the server before anything asks for it.
  gAllowSelfSignedCertificates = store.get(
    UserPreferences.allowSelfSignedCerts,
  );
  const accepted = 'accepted_certificates';
  gAcceptedCertificates = (jsonDecode(store.getString(accepted) ?? '{}') as Map)
      .cast();
  gOnCertificateAccepted = () => unawaited(
    store.setString(accepted, jsonEncode(gAcceptedCertificates)),
  );
  _getIt.registerSingleton(store);
  _getIt.registerLazySingleton(() => UserPreferences(store));
}
