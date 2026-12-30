import 'jellyfin_credentials_bridge_model.dart';

Future<JellyfinBootstrapCredentials?> loadJellyfinBootstrapCredentials({
  String? preferredServerAddress,
}) async {
  return null;
}

List<JellyfinBootstrapCredentials> readJellyfinWebLogins() => const [];

void rememberMoonfinSignOut() {}

Future<T> runInOneTab<T>(Future<T> Function() action) => action();
