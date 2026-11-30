import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../preference/user_preferences.dart';

/// PlaybackManager permits a 15-second ready wait and can retry once through a
/// server transcode. This leaves enough room for both attempts plus their
/// handoff.
const channelTuneTimeout = Duration(seconds: 35);

/// Tunes a live channel with the same server and playback options on every player.
Future<PlaybackBringupState?> tuneLiveTvChannel({
  required GuideChannel channel,
  required MediaServerClient client,
  required PlaybackManager manager,
  required UserPreferences prefs,
}) {
  unawaited(prefs.set(UserPreferences.liveTvLastChannelId, channel.id));
  final factory = GetIt.instance.maybeGet<MediaServerClientFactory>();
  final item = AggregatedItem(
    id: channel.id,
    serverId: factory?.serverIdOf(client) ?? client.baseUrl,
    rawData: channel.rawData,
  );
  final allowDirect = prefs.get(UserPreferences.liveTvDirectPlayEnabled);
  return observeChannelTune(
    channelId: channel.id,
    states: manager.bringupStateStream,
    timeout: channelTuneTimeout,
    start: () => manager.playItems(
      [item],
      enableDirectPlay: allowDirect,
      // Keep the server remux available with direct play off. Its HLS stream
      // exposes a live window that the raw transport stream lacks.
      enableDirectStream: true,
      // Playback can still fall back to a server transcode.
      enableTranscoding: true,
    ),
  );
}

/// Starts one channel tune and waits for that attempt's terminal bring-up
/// state. A terminal event is accepted only after an in-progress event exposes
/// the attempt's session token, so late events from an older tune are ignored.
Future<PlaybackBringupState?> observeChannelTune({
  required String channelId,
  required Stream<PlaybackBringupState> states,
  required Future<void> Function() start,
  required Duration timeout,
}) async {
  final terminal = Completer<PlaybackBringupState>();
  int? sessionToken;
  final subscription = states.listen((state) {
    if (state.itemId != channelId) return;
    final token = state.sessionToken;
    if (state.phase.isInProgress && token != null) {
      if (sessionToken == null || token > sessionToken!) {
        sessionToken = token;
      }
      return;
    }
    if (sessionToken == null || token != sessionToken) return;
    if ((state.phase == PlaybackBringupPhase.ready ||
            state.phase == PlaybackBringupPhase.failed) &&
        !terminal.isCompleted) {
      terminal.complete(state);
    }
  });

  PlaybackBringupState? result;
  try {
    await Future.wait<void>([
      start(),
      terminal.future.then<void>((state) => result = state),
    ], eagerError: true).timeout(timeout);
  } catch (_) {
    return null;
  } finally {
    await subscription.cancel();
  }
  return result;
}
