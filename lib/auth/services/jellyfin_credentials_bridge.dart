import 'jellyfin_credentials_bridge_model.dart';
import 'jellyfin_credentials_bridge_stub.dart'
    if (dart.library.js_interop) 'jellyfin_credentials_bridge_web.dart' as impl;

export 'jellyfin_credentials_bridge_model.dart';

Future<JellyfinBootstrapCredentials?> loadJellyfinBootstrapCredentials({
  String? preferredServerAddress,
}) {
  return impl.loadJellyfinBootstrapCredentials(
    preferredServerAddress: preferredServerAddress,
  );
}

/// The logins Jellyfin Web keeps in this browser.
List<JellyfinBootstrapCredentials> readJellyfinWebLogins() =>
    impl.readJellyfinWebLogins();

/// Keeps [loadJellyfinBootstrapCredentials] from offering a login until Moonfin
/// is opened from Jellyfin Web's button again.
void rememberMoonfinSignOut() => impl.rememberMoonfinSignOut();

/// Runs [action] while no other tab of this browser runs one.
Future<T> runInOneTab<T>(Future<T> Function() action) =>
    impl.runInOneTab(action);
