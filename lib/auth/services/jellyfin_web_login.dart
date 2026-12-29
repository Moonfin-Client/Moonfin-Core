import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/media_server_client_factory.dart';
import '../models/server.dart';
import '../models/user.dart';
import '../store/authentication_store.dart';
import 'jellyfin_credentials_bridge.dart';

/// Logins taken over from Jellyfin Web in the same browser.
///
/// The server files a socket under the app its token was made for, so with the
/// borrowed token Moonfin's own session never gets a remote command or a
/// SyncPlay message. Quick Connect turns it into a token of Moonfin's own.
class JellyfinWebLogin {
  JellyfinWebLogin(
    this._authStore,
    this._clientFactory, {
    this._readLogins = readJellyfinWebLogins,
    this._rememberSignOut = rememberMoonfinSignOut,
    this._limit = const Duration(seconds: 4),
  });

  final AuthenticationStore _authStore;
  final MediaServerClientFactory _clientFactory;
  final List<JellyfinBootstrapCredentials> Function() _readLogins;
  final void Function() _rememberSignOut;

  /// How long a start waits on the server before it goes on without an answer.
  final Duration _limit;

  /// The borrowed token Quick Connect gave nothing for, so one start doesn't
  /// ask twice.
  String? _refused;
  final _logger = Logger();

  /// Runs [action] in one tab at a time, on the logins as they are saved now. A
  /// second token for this browser would end the first, so the next tab picks up
  /// the one the first tab saved.
  Future<T> inOneTab<T>(Future<T> Function() action) => runInOneTab(() async {
    await _authStore.reload();
    return action();
  });

  /// Saves [user], signed in with Jellyfin Web's token, with a token of
  /// Moonfin's own. A login Moonfin already has for them stays, and without
  /// Quick Connect the borrowed token does. Goes inside [inOneTab].
  Future<PrivateUser> signIn(Server server, PrivateUser user) async {
    if (server.serverType != ServerType.jellyfin) {
      await _authStore.putUser(user);
      return user;
    }
    final borrowed = user.copyWith(jellyfinWebToken: user.accessToken);
    final signedIn =
        await _savedLogin(server, borrowed) ??
        await _trade(server, borrowed) ??
        borrowed;
    await _authStore.putUser(signedIn);
    return signedIn;
  }

  /// The saved [user] ready to sign in with, or null when the login came from
  /// Jellyfin Web and they have signed out there since.
  Future<PrivateUser?> restore(Server server, PrivateUser user) async {
    if (server.serverType != ServerType.jellyfin) return user;
    final logins = _readLogins();
    final webToken = user.jellyfinWebToken;
    // Logins saved before Moonfin had its own token carry no mark.
    final borrowed = webToken == null
        ? logins.any((login) => login.accessToken == user.accessToken)
        : user.accessToken == webToken;
    if (borrowed) {
      return user.accessToken == _refused
          ? user
          : inOneTab(() => signIn(server, user));
    }
    if (webToken == null ||
        logins.any((login) => login.userId == user.id) ||
        await _accepted(server, webToken)) {
      return user;
    }
    await _ask(server, user.accessToken, (client) => client.authApi.logout());
    return null;
  }

  /// Keeps the server page from signing straight back in from Jellyfin Web
  /// after Sign Out on a server of type [type].
  void rememberSignOut(ServerType? type) {
    if (type == ServerType.jellyfin) _rememberSignOut();
  }

  /// The login Moonfin has of its own for the user of [borrowed], if the server
  /// still takes it.
  Future<PrivateUser?> _savedLogin(Server server, PrivateUser borrowed) async {
    final saved = _authStore.getUser(server.id, borrowed.id);
    if (saved == null ||
        saved.accessToken.isEmpty ||
        saved.accessToken == saved.jellyfinWebToken ||
        saved.accessToken == borrowed.accessToken ||
        !await _accepted(server, saved.accessToken)) {
      return null;
    }
    return saved.copyWith(
      // One typed into Moonfin stays unmarked.
      jellyfinWebToken: saved.jellyfinWebToken == null
          ? null
          : borrowed.accessToken,
    );
  }

  /// False only when the server turned [token] down.
  Future<bool> _accepted(Server server, String token) async {
    var accepted = true;
    await _ask(server, token, (client) async {
      try {
        await client.usersApi.getCurrentUser();
      } on DioException catch (e) {
        accepted = e.response?.statusCode != 401;
      }
    });
    return accepted;
  }

  Future<PrivateUser?> _trade(Server server, PrivateUser borrowed) async {
    final deadline = DateTime.now().add(_limit);
    final token = await _ask(server, borrowed.accessToken, (client) async {
      final request = await client.authApi.initiateQuickConnect();
      // Approving it now would end a token another tab may have by then.
      if (DateTime.now().isAfter(deadline)) return null;
      await client.authApi.authorizeQuickConnect(request['Code'] as String);
      final result = await client.authApi.authenticateWithQuickConnect(
        request['Secret'] as String,
      );
      return result['AccessToken'] as String?;
    });
    if (token == null) {
      _refused = borrowed.accessToken;
      _logger.w('Quick Connect gave Moonfin no token of its own');
      return null;
    }
    return borrowed.copyWith(accessToken: token);
  }

  Future<T?> _ask<T>(
    Server server,
    String token,
    Future<T> Function(MediaServerClient client) request,
  ) async {
    final client = _clientFactory.createStandaloneClient(
      serverId: server.id,
      serverType: server.serverType,
      baseUrl: server.address,
    )..accessToken = token;
    try {
      return await request(client).timeout(_limit);
    } catch (_) {
      return null;
    } finally {
      client.dispose();
    }
  }
}
