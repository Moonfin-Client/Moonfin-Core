import 'package:get_it/get_it.dart';

import '../auth/repositories/session_repository.dart';
import '../auth/store/authentication_store.dart';
import 'server_url.dart';

/// The addresses of the servers saved on this device other than the one at
/// [activeBaseUrl], normalized, or null when they can't be read. Saved
/// servers count whether or not they're signed in right now, with every
/// address they're known by (a Plex server's moves between home and away).
Set<String>? otherSavedServerAddresses(String activeBaseUrl) {
  if (!GetIt.instance.isRegistered<AuthenticationStore>()) return null;
  try {
    final active = normalizeServerBaseUrl(activeBaseUrl);
    final activeId = GetIt.instance.isRegistered<SessionRepository>()
        ? GetIt.instance<SessionRepository>().activeServerId
        : null;
    return {
      for (final server in GetIt.instance<AuthenticationStore>().getServers())
        if (server.id != activeId &&
            normalizeServerBaseUrl(server.address) != active)
          for (final address in [
            server.address,
            ?server.displayAddress,
            ...server.candidateAddresses,
          ])
            normalizeServerBaseUrl(address),
    };
  } catch (_) {
    return null;
  }
}

/// Whether a Home row stamped with [rowServerId] is the active server's at
/// [activeBaseUrl].
///
/// Moonbase stamps the rows it saves with whatever address its config page
/// was opened at, which is often not the one this client uses (a LAN address
/// against a public domain). So besides the same address however it's
/// spelled, a row whose address none of the [otherServers] has (from
/// [otherSavedServerAddresses]) is the active server's. While they're unknown
/// (null), only the same address counts.
bool isActiveServerRow(
  String? rowServerId,
  String activeBaseUrl,
  Set<String>? otherServers,
) {
  final row = normalizeServerBaseUrl(rowServerId ?? '');
  if (row == normalizeServerBaseUrl(activeBaseUrl)) return true;
  return otherServers != null && !otherServers.contains(row);
}
