import 'dart:async';

import 'package:flutter/material.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_silo/playback_silo.dart';

import '../../../l10n/app_localizations.dart';
import '../../../playback/native_apple_player_backend.dart';

/// The viewer's text for a message from
/// `PlaybackManager.endedByServerStream`: Silo's fixed English one is
/// translated (an administrator's reason follows it on its own line),
/// anything else is shown as the server put it.
String playbackEndedByServerText(BuildContext context, String message) =>
    message.startsWith(siloEndedOnServerMessage)
    ? AppLocalizations.of(context).siloPlaybackEndedOnServer +
          message.substring(siloEndedOnServerMessage.length)
    : message;

/// Shows why the server ended playback. The snack bar stays up on the
/// screen the player closes to.
void showPlaybackEndedByServer(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(playbackEndedByServerText(context, message))),
  );
}

/// Shows [message] over the native player, or in a snack bar while that isn't
/// on screen.
void showNativePlayerMessage(
  BuildContext context,
  NativeApplePlayerBackend? backend,
  String message,
) {
  if (backend == null || !backend.isPlayerOnScreen) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
    return;
  }
  unawaited(
    backend.showMessage(
      message,
      closeLabel: AppLocalizations.of(context).close,
    ),
  );
}

/// What to tell the viewer when playback couldn't start or was lost, or null
/// when [state] isn't a failure or carries no reason.
String? playbackFailureText(BuildContext context, PlaybackBringupState state) {
  if (state.phase != PlaybackBringupPhase.failed) return null;
  final error = state.error?.trim();
  if (error == null || error.isEmpty) return null;
  final l10n = AppLocalizations.of(context);
  return switch (error) {
    // Internal sentinels the manager uses to tag why it gave up.
    liveStreamLostError || streamStarvedError => l10n.playbackStreamLost,
    unsupportedVideoError => l10n.playbackVideoUnsupported,
    // Silo's fixed refusals come from playback_silo in English.
    siloPlaybackUnavailableMessage => l10n.siloPlaybackUnavailable,
    siloUpgradeRequiredMessage => l10n.siloPlaybackUpdateRequired,
    siloEndedOnServerMessage => l10n.siloPlaybackEndedOnServer,
    _ => error,
  };
}
