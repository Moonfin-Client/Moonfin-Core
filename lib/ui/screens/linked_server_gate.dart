import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../auth/models/server.dart';
import '../../auth/repositories/server_repository.dart';
import '../../auth/repositories/session_repository.dart';
import '../../auth/store/authentication_store.dart';
import '../../l10n/app_localizations.dart';
import '../navigation/deep_link_navigator.dart';
import '../navigation/destinations.dart';

/// The one of [servers] at [address]. A server at the same path wins, since
/// one host can have several. For an address without a path the host and port
/// are enough. Emby's invite leaves out its final `/emby` or `/mediabrowser`,
/// so that part never counts.
@visibleForTesting
Server? savedServerAt(String? address, Iterable<Server> servers) {
  final want = Uri.tryParse(address ?? '');
  if (want == null || want.host.isEmpty) return null;
  final ignored = RegExp(r'(/(emby|mediabrowser))?/*$', caseSensitive: false);
  String path(Uri uri) => uri.path.replaceFirst(ignored, '');
  Server? sameHost;
  for (final server in servers) {
    final have = Uri.tryParse(server.address);
    if (have == null ||
        have.host.toLowerCase() != want.host.toLowerCase() ||
        have.port != want.port) {
      continue;
    }
    if (path(have) == path(want)) return server;
    if (path(want).isEmpty) sameHost ??= server;
  }
  return sameHost;
}

/// Opens a link that carries a [code] on the server it is for. The link names
/// the server by its own id (Jellyfin's or Emby's server id, the PMS machine
/// id), which isn't the id the app saves servers under. On the signed-in
/// server it shows [builder]. A saved server at the link's address is switched
/// to through the deep link sign-in (which keeps its PIN and Kids Mode gates)
/// and [route] opened again. A server the app doesn't have yet is offered to
/// be added, after which the link is opened again.
class LinkedServerGate extends StatefulWidget {
  const LinkedServerGate({
    super.key,
    required this.route,
    required this.title,
    required this.addServerQuestion,
    required this.builder,
    this.code,
    this.serverId,
    this.address,
    this.switched = false,
  });

  final String route;
  final String title;
  final String Function(String address) addServerQuestion;
  final WidgetBuilder builder;
  final String? code;
  final String? serverId;
  final String? address;

  /// The link already went through a user switch, so it isn't tried again.
  final bool switched;

  @override
  State<LinkedServerGate> createState() => _LinkedServerGateState();
}

class _LinkedServerGateState extends State<LinkedServerGate> {
  late final Future<bool> _here = _onThisServer();
  bool _adding = false;
  bool _failed = false;

  Future<bool> _onThisServer() async {
    final id = widget.serverId;
    if (id == null || id.isEmpty) return true;
    final getIt = GetIt.instance;
    if (getIt.isRegistered<SessionRepository>() &&
        getIt<SessionRepository>().activeServerId == id) {
      return true;
    }
    if (getIt.isRegistered<MediaServerClient>()) {
      try {
        final info = await getIt<MediaServerClient>().systemApi
            .getPublicSystemInfo()
            .timeout(const Duration(seconds: 5));
        if ('${info['Id']}' == id) return true;
      } catch (_) {}
    }
    final saved = _savedAt(widget.address);
    if (saved != null && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _switchTo(saved));
    }
    return false;
  }

  static Server? _savedAt(String? address) {
    if (!GetIt.instance.isRegistered<ServerRepository>()) return null;
    return savedServerAt(address, GetIt.instance<ServerRepository>().servers);
  }

  void _switchTo(Server server) {
    if (!mounted) return;
    final users = GetIt.instance<AuthenticationStore>().getUsers(server.id)
      ..sort((a, b) => b.lastUsed.compareTo(a.lastUsed));
    final user = users.firstOrNull;
    // A switch the sign-in gates refused lands back here: sign in by hand.
    if (user == null || widget.switched) {
      context.go('${Destinations.server}?serverId=${server.id}');
      return;
    }
    final query = {
      'code': ?widget.code,
      'serverId': server.id,
      'userId': user.id,
      // For signing in by hand when the switch is refused.
      'address': ?widget.address,
    }.entries.map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}');
    navigateWhenReady('${widget.route}?${query.join('&')}');
  }

  Future<void> _add() async {
    final address = widget.address;
    if (address == null || address.isEmpty) return;
    setState(() {
      _adding = true;
      _failed = false;
    });
    try {
      final server = await GetIt.instance<ServerRepository>().addServer(
        address,
      );
      if (!mounted) return;
      if (server != null) {
        context.go('${Destinations.server}?serverId=${server.id}');
        return;
      }
    } catch (_) {}
    if (mounted) {
      setState(() {
        _adding = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
    future: _here,
    builder: (context, here) {
      if (here.data == true) return widget.builder(context);
      final l10n = AppLocalizations.of(context);
      final address = widget.address;
      final deciding =
          here.connectionState != ConnectionState.done ||
          _savedAt(address) != null;
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: deciding
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.dns_outlined, size: 56),
                      const SizedBox(height: 16),
                      Text(
                        widget.addServerQuestion(address ?? ''),
                        textAlign: TextAlign.center,
                      ),
                      if (_failed) ...[
                        const SizedBox(height: 8),
                        Text(
                          l10n.unableToConnectToServer,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        autofocus: true,
                        onPressed:
                            _adding || address == null || address.isEmpty
                            ? null
                            : _add,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.addServer),
                      ),
                    ],
                  ),
          ),
        ),
      );
    },
  );
}
