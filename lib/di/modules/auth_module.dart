import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get_it/get_it.dart';

import '../../auth/repositories/auth_repository.dart';
import '../../auth/repositories/emby_connect_repository.dart';
import '../../auth/repositories/plex_repository.dart';
import '../../auth/repositories/server_repository.dart';
import '../../auth/repositories/server_user_repository.dart';
import '../../auth/repositories/session_repository.dart';
import '../../auth/repositories/user_repository.dart';
import '../../auth/services/jellyfin_web_login.dart';
import '../../auth/store/authentication_preferences.dart';
import '../../auth/store/authentication_store.dart';
import '../../data/services/emby_connect_service.dart';
import '../../data/services/plex_tv_service.dart';
import '../../auth/store/credential_store.dart';
import '../../auth/store/client_certificate_store.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../data/services/socket_handler.dart';
import '../../platform/web_runtime_config.dart';

final _getIt = GetIt.instance;

void registerAuthModule() {
  _getIt.registerLazySingleton(() => createCredentialStore());
  _getIt.registerLazySingleton(() => createClientCertificateStore());
  // The web has no secure storage, so its tokens stay with the rest.
  _getIt.registerLazySingleton(
    () => AuthenticationStore(kIsWeb ? null : _getIt<CredentialStore>()),
  );
  _getIt.registerLazySingleton(() => AuthenticationPreferences(_getIt()));
  _getIt.registerLazySingleton(() => EmbyConnectService(deviceInfo: _getIt()));
  _getIt.registerLazySingleton(() => PlexTvService(deviceInfo: _getIt()));
  _getIt.registerLazySingleton(() => UserRepository());
  _getIt.registerLazySingleton(
    () => ServerRepository(_getIt(), _getIt(), _getIt()),
  );
  _getIt.registerLazySingleton(
    () => ServerUserRepository(_getIt()),
  );
  // SessionRepository can be looked up before the app module registers, so
  // everything it takes is registered here.
  _getIt.registerLazySingleton(() => SocketHandler());
  _getIt.registerLazySingleton(() => PluginSyncService(_getIt(), _getIt()));
  _getIt.registerLazySingleton(() => JellyfinWebLogin(_getIt(), _getIt()));
  _getIt.registerLazySingleton(
    () => SessionRepository(
      _getIt(),
      _getIt(),
      _getIt(),
      _getIt(),
      _getIt(),
      _getIt(),
      _getIt(),
      _getIt<PluginSyncService>(),
      jellyfinWebLogin: webRuntimeConfig.pluginMode ? _getIt() : null,
    ),
  );
  _getIt.registerLazySingleton(
    () => AuthRepository(_getIt(), _getIt(), _getIt(), _getIt()),
  );
  _getIt.registerLazySingleton(
    () => EmbyConnectRepository(_getIt(), _getIt(), _getIt(), _getIt()),
  );
  _getIt.registerLazySingleton(
    () => PlexRepository(_getIt(), _getIt(), _getIt(), _getIt()),
  );
}
