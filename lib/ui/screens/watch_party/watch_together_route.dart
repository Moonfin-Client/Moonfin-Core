import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../syncplay/syncplay_manager.dart';
import '../../../watch_party/silo_watch_party_manager.dart';
import '../../navigation/destinations.dart';
import '../linked_server_gate.dart';
import '../syncplay/syncplay_screen.dart';
import 'silo_watch_party_screen.dart';

/// The Watch Parties screen for the active server. Silo has its own Watch
/// Party. Jellyfin lists Moonbase's rooms with SyncPlay's groups beside
/// them, or falls back to SyncPlay alone without Moonbase. Emby and Plex
/// have Moonbase's rooms only. [joinCode] joins a room as it opens.
///
/// The widget type only depends on the server, so a route that rebuilds
/// when a party starts or ends keeps its screen, and a join code is only
/// used once.
Widget watchTogetherScreen({String? joinCode}) => _hasSyncPlay
    ? _JellyfinWatchParties(joinCode: joinCode)
    : SiloWatchPartyScreen(joinCode: joinCode);

bool get _hasSyncPlay {
  final getIt = GetIt.instance;
  return getIt.isRegistered<MediaServerClient>() &&
      getIt<MediaServerClient>().features.supportsSyncPlay;
}

/// Whether the user picks what kind of party they start: Jellyfin with
/// Moonbase rooms, once Moonbase has answered.
bool offersWatchPartyChoice() =>
    _hasSyncPlay &&
    GetIt.instance.isRegistered<SiloWatchPartyManager>() &&
    GetIt.instance<SiloWatchPartyManager>().moonbaseAvailable;

/// Whether starting a party here starts a SyncPlay group instead of a
/// Moonbase room.
bool startsSyncPlay() {
  if (!_hasSyncPlay) return false;
  if (!GetIt.instance<SiloWatchPartyManager>().moonbaseAvailable) return true;
  return GetIt.instance<UserPreferences>().get(
        UserPreferences.watchPartyService,
      ) ==
      WatchPartyServiceChoice.syncplay;
}

class _JellyfinWatchParties extends StatefulWidget {
  const _JellyfinWatchParties({this.joinCode});

  final String? joinCode;

  @override
  State<_JellyfinWatchParties> createState() => _JellyfinWatchPartiesState();
}

class _JellyfinWatchPartiesState extends State<_JellyfinWatchParties> {
  final _party = GetIt.instance<SiloWatchPartyManager>();

  /// A SyncPlay group open when the screen opened shows SyncPlay's screen.
  late final bool _inSyncPlay =
      !_party.inRoom &&
      GetIt.instance.isRegistered<SyncPlayManager>() &&
      GetIt.instance<SyncPlayManager>().state.enabled;

  late final Future<WatchPartyService> _service = _party.isMoonbase
      ? Future.value(WatchPartyService.moonbase)
      : _party.availability();

  @override
  Widget build(BuildContext context) {
    if (_inSyncPlay) return const SyncPlayScreen();
    return FutureBuilder<WatchPartyService>(
      future: _service,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(
              title: Text(AppLocalizations.of(context).watchParties),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.data != WatchPartyService.moonbase) {
          return const SyncPlayScreen();
        }
        return SiloWatchPartyScreen(
          joinCode: widget.joinCode,
          service: WatchPartyService.moonbase,
        );
      },
    );
  }
}

/// Where a party push or invite link lands: the room, on the server the invite
/// names.
class WatchPartyLinkScreen extends StatelessWidget {
  const WatchPartyLinkScreen({
    super.key,
    this.code,
    this.serverId,
    this.address,
    this.switched = false,
  });

  final String? code;
  final String? serverId;
  final String? address;

  /// The link already went through a user switch, so it isn't tried again.
  final bool switched;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LinkedServerGate(
      route: Destinations.watchParty,
      code: code,
      serverId: serverId,
      address: address,
      switched: switched,
      title: l10n.watchParties,
      addServerQuestion: l10n.watchPartyAddServerQuestion,
      builder: (_) => watchTogetherScreen(joinCode: code),
    );
  }
}
