import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart'
    show SiloMediaServerClient, SiloSubtitleSyncStatus, siloSubtitleSyncKey;

import '../../../auth/repositories/user_repository.dart';
import '../../../auth/services/silo_token_storage.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/services/log_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/delay_limits.dart';
import '../../../playback/subtitle_cue_loader.dart';
import '../../../playback/subtitle_style.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/subtitle_appearance_schedule.dart';
import '../../../util/subtitle_track_logic.dart';
import '../overlay_sheet.dart';
import '../progress_snack_bar.dart';
import '../subtitle_upload_flow.dart';
import '../track_selector_dialog.dart';
import 'delay_footer.dart';
import 'subtitle_appearance_footer.dart';
import 'subtitle_delay_panel.dart';
import 'subtitle_sync_controller.dart';
import 'subtitle_sync_panel.dart';
import 'track_choices.dart';

/// Runs a change to the player, returning false when it was refused.
typedef PlayerMutation = Future<bool> Function(
  String label,
  FutureOr<void> Function() action,
);

/// Opens audio and subtitle track pickers with delay controls, subtitle appearance
/// controls and subtitle downloads. Shared by the full player and mini player.
abstract final class TrackPicker {
  /// The audio delay applied to this playback. Held here rather than by a screen,
  /// so the full player and the mini player show the same values while the
  /// video moves between them.
  static double audioDelay = 0;

  static void resetDelays() {
    // Backends outlive the player, so the next playback would otherwise keep
    // this delay while the picker shows none.
    if (audioDelay != 0 && GetIt.instance.isRegistered<PlaybackManager>()) {
      unawaited(GetIt.instance<PlaybackManager>().backend?.setAudioDelay(0));
    }
    audioDelay = 0;
  }

  static bool canDownloadRemoteSubtitles(AggregatedItem item) {
    final user = GetIt.instance<UserRepository>().currentUser;
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    return (user?.canManageSubtitles ?? false) &&
        item.mediaSources.isNotEmpty &&
        item.type != 'Photo' &&
        item.type != 'Book' &&
        !isAudio;
  }

  /// [runMutation] wraps each track change (the full player uses it to keep
  /// one change in flight and hold back navigation meanwhile), and
  /// [onSubtitlesChanged] runs after a subtitle change lands.
  /// [onDialogOpenChanged] reports each dialog opening and closing, for an
  /// opener outside the navigator that the dialog's barrier doesn't cover.
  /// [onSubtitleDelayOpenChanged] reports only the subtitle delay opening and
  /// closing, so the player can clear its controls off the subtitles meanwhile.
  static Future<void> show(
    BuildContext context, {
    required PlaybackManager manager,
    required bool audio,
    required MediaServerClient Function(AggregatedItem item) clientFor,
    bool secondary = false,
    bool chooseSubtitleSlot = true,
    bool useRootNavigator = true,
    PlayerMutation? runMutation,
    VoidCallback? onSubtitlesChanged,
    ValueChanged<bool>? onDialogOpenChanged,
    ValueChanged<bool>? onSubtitleDelayOpenChanged,
    Set<LogicalKeyboardKey> closeKeys = const {},
  }) async {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    final item = manager.queueService.currentItem;
    final canDownloadRemote =
        !audio &&
        !secondary &&
        item is AggregatedItem &&
        canDownloadRemoteSubtitles(item);
    final canUploadFile =
        canDownloadRemote &&
        supportsSubtitleUpload(clientFor(item).itemsApi);
    final mutate = runMutation ?? _runDirectly;

    // Asked alongside the track list so the picker doesn't wait for it.
    final syncStatus =
        !audio && !secondary && chooseSubtitleSlot && _selectedHasSyncKey(manager)
        ? _siloSyncStatus(item, clientFor)
        : null;
    final choices = await TrackChoices.load(
      manager,
      l10n,
      audio: audio,
      secondary: secondary,
      preferredSecondaryLanguage: secondary
          ? prefs.get(UserPreferences.preferredSecondarySubtitleLanguage)
          : '',
    );
    final streams = choices.streams;
    final showSlots =
        !audio &&
        !secondary &&
        chooseSubtitleSlot &&
        manager.backend is SecondarySubtitleBackend &&
        // A secondary track that's already showing keeps the step so it can
        // still be turned off.
        (manager.secondarySubtitleStreamIndex != null ||
            (prefs.get(UserPreferences.secondarySubtitlesEnabled) &&
                streams.any((stream) {
                  final index = stream['Index'];
                  return index is int &&
                      index != manager.subtitleStreamIndex &&
                      manager.canUseAsSecondarySubtitle(index);
                })));
    final showControls = audio || secondary || chooseSubtitleSlot;
    // In the Primary/Secondary step too, like the subtitle delay.
    final syncTarget = syncStatus != null && showControls
        ? await _siloSyncTarget(manager, streams, syncStatus)
        : null;
    String trackLabel(int? index) {
      if (index == null || index < 0) return l10n.off;
      final trackNumber = streams.indexWhere((entry) => entry['Index'] == index);
      if (trackNumber < 0) return l10n.streamTypeFallback('Subtitle', index + 1);
      final stream = streams[trackNumber];
      for (final key in ['DisplayTitle', 'Title', 'Language']) {
        final title = (stream[key] as String?)?.trim();
        if (title != null && title.isNotEmpty) return title;
      }
      return l10n.streamTypeFallback('Subtitle', trackNumber + 1);
    }

    final options = <TrackOption>[
      if (showSlots) ...[
        TrackOption(
          label: l10n.primarySubtitleSlot,
          subtitle: trackLabel(manager.subtitleStreamIndex),
        ),
        TrackOption(
          label: l10n.secondarySubtitleSlot,
          subtitle: trackLabel(manager.secondarySubtitleStreamIndex),
        ),
      ] else ...[
        ...choices.options,
        if (canDownloadRemote)
          TrackOption(
            label: l10n.downloadSubtitlesLabel,
            subtitle: l10n.searchOpenSubtitlesPlugin,
          ),
        if (canUploadFile)
          TrackOption(
            label: l10n.uploadSubtitlesLabel,
            subtitle: l10n.uploadSubtitlesHint(subtitleUploadExtensionsLabel()),
          ),
      ],
    ];
    if (!context.mounted) return;

    final backend = manager.backend;
    final SecondarySubtitleBackend? secondaryControls =
        backend is SecondarySubtitleBackend
        ? backend as SecondarySubtitleBackend
        : null;
    final SecondarySubtitleAppearanceBackend? secondaryAppearance =
        backend is SecondarySubtitleAppearanceBackend
        ? backend as SecondarySubtitleAppearanceBackend
        : null;
    final supportsSecondarySize =
        secondaryAppearance?.supportsSecondarySubtitleSize ??
        secondaryControls?.supportsSecondarySubtitleStyle ==
            true;
    final supportsSecondaryColor =
        secondaryAppearance?.supportsSecondarySubtitleColor ??
        secondaryControls?.supportsSecondarySubtitleStyle ==
            true;
    final delayLimits = !showControls
        ? null
        : secondary
        ? secondaryControls?.supportsSecondarySubtitleDelay == true
              ? (
                  -PlaybackManager.secondarySubtitleMaxDelaySeconds,
                  PlaybackManager.secondarySubtitleMaxDelaySeconds,
                )
              : null
        : delayLimitsFor(backend, audio: audio);
    // The audio delay is shown as a total: the saved default for the current
    // output plus what was dialed in for this playback. Rounded to whole
    // milliseconds so the sum doesn't pick up floating point noise.
    final audioBase = audio && backend is SavedAudioDelay
        ? (backend as SavedAudioDelay).audioDelayBaseSeconds
        : 0.0;
    double ms(double seconds) => (seconds * 1000).roundToDouble() / 1000;
    double? shifted(double? limit) =>
        limit == null ? null : ms(limit + audioBase);
    final delay = secondary
        ? manager.secondarySubtitleDelaySeconds
        : audio
        ? ms(audioDelay + audioBase)
        : backend?.subtitleDelaySeconds ?? 0;
    final delayLabel = audio ? l10n.audioDelay : l10n.subtitleDelay;
    String formatDelay(double seconds) => seconds == 0
        ? l10n.none
        : '${seconds >= 0 ? '+' : ''}${(seconds * 1000).round()} ms';
    final syncRow = syncTarget == null ? null : options.length;
    if (syncTarget != null) {
      options.add(
        TrackOption(
          label: l10n.subtitleSyncTitle,
          subtitle: trackLabel(syncTarget.streamIndex),
          icon: Icons.graphic_eq,
        ),
      );
    }
    if (delayLimits != null) {
      options.add(
        TrackOption(
          label: delayLabel,
          subtitle: formatDelay(delay),
          icon: Icons.av_timer,
        ),
      );
    }
    Widget? footer;
    if (!audio &&
        showControls &&
        (secondary || streams.any(isTextSubtitleStream)) &&
        (!secondary ||
            supportsSecondarySize ||
            supportsSecondaryColor ||
            secondaryControls?.supportsSecondarySubtitlePosition == true)) {
      final style = SubtitleStyle.forResolution(
        prefs,
        manager.currentResolution,
      );
      Future<void> saveSecondaryAppearance<T>(Preference<T> key, T value) async {
        await prefs.set(key, value);
        await syncSecondarySubtitleStyle(manager, prefs);
      }

      footer = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (delayLimits == null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                height: 1,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          SubtitleAppearanceFooter(
            showStyle: !secondary || supportsSecondarySize,
            showPosition:
                !secondary ||
                secondaryControls!.supportsSecondarySubtitlePosition,
            showColor: secondary && supportsSecondaryColor,
            secondary: secondary,
            minOffset: secondary ? secondarySubtitleMinOffset : 0.0,
            maxOffset: secondary
                ? secondarySubtitleMaxOffset
                : primarySubtitleMaxOffset,
            offsetStep: 0.02,
            initialFontSize: secondary
                ? prefs.get(UserPreferences.secondarySubtitleSizeAdjustment)
                : style.fontSize,
            initialOffset: secondary
                ? prefs.get(UserPreferences.secondarySubtitleOffsetPosition)
                : storedPrimarySubtitleOffset(prefs, manager.currentResolution),
            initialTextColor: switch (prefs.get(
              UserPreferences.secondarySubtitleTextColor,
            )) {
              -1 => null,
              final color => color,
            },
            defaultTextColor: style.textColor,
            onFontSizeChanged: (fontSize) => unawaited(
              secondary
                  ? saveSecondaryAppearance(
                      UserPreferences.secondarySubtitleSizeAdjustment,
                      fontSize,
                    )
                  : setPrimarySubtitleSize(manager, prefs, fontSize),
            ),
            onOffsetChanged: (offset) => unawaited(
              secondary
                  ? saveSecondaryAppearance(
                      UserPreferences.secondarySubtitleOffsetPosition,
                      offset,
                    )
                  : setPrimarySubtitleAppearance(
                      manager,
                      prefs,
                      verticalOffset: offset,
                    ),
            ),
            onTextColorChanged: (textColor) => unawaited(
              saveSecondaryAppearance(
                UserPreferences.secondarySubtitleTextColor,
                textColor ?? -1,
              ),
            ),
          ),
        ],
      );
    }
    final result = await _whileOpen(
      onDialogOpenChanged,
      () => TrackSelectorDialog.show(
        context,
        title: showSlots
            ? l10n.subtitles
            : audio
            ? l10n.audioTrack
            : secondary
            ? l10n.secondarySubtitleTrack
            : l10n.subtitleTrack,
        options: options,
        selectedIndex: showSlots ? null : choices.selectedIndex,
        dividerBefore:
            syncRow ?? (delayLimits == null ? null : options.length - 1),
        useRootNavigator: useRootNavigator,
        footer: footer,
        closeKeys: closeKeys,
      ),
    );
    if (result == null || !context.mounted) return;
    if (syncTarget != null && result == syncRow) {
      await _syncSubtitle(
        context,
        manager: manager,
        target: syncTarget,
        trackLabel: trackLabel(syncTarget.streamIndex),
        useRootNavigator: useRootNavigator,
        mutate: mutate,
        onSubtitlesChanged: onSubtitlesChanged,
        onDialogOpenChanged: onDialogOpenChanged,
      );
      return;
    }
    if (delayLimits != null && result == options.length - 1) {
      final label = secondary ? l10n.secondaryDelayAdjustment : delayLabel;
      void onDelayChanged(double d) => secondary
          ? unawaited(manager.setSecondarySubtitleDelay(d))
          : _applyDelay(manager, audio: audio, delay: ms(d - audioBase));
      final cues = audio
          ? null
          : SubtitleCueLoader.load(
              manager,
              secondary
                  ? manager.secondarySubtitleStreamIndex
                  : manager.subtitleStreamIndex,
              client: item is AggregatedItem ? clientFor(item) : null,
              itemId: item is AggregatedItem ? item.id : null,
            );
      await _whileOpen(
        (open) {
          onDialogOpenChanged?.call(open);
          if (!audio) onSubtitleDelayOpenChanged?.call(open);
        },
        () => _showDelayBar(
          context,
          useRootNavigator: useRootNavigator,
          top: !audio,
          wide: cues != null,
          bar: audio
              ? DelayFooter(
                  initialDelay: delay,
                  label: label,
                  minDelay: shifted(delayLimits.$1),
                  maxDelay: shifted(delayLimits.$2),
                  onDelayChanged: onDelayChanged,
                  formatDelay: formatDelay,
                  resetDelay: audioBase,
                )
              : SubtitleDelayPanel(
                  initialDelay: delay,
                  label: label,
                  minDelay: delayLimits.$1,
                  maxDelay: delayLimits.$2,
                  onDelayChanged: onDelayChanged,
                  formatDelay: formatDelay,
                  state: manager.state,
                  cues: cues,
                ),
        ),
      );
      return;
    }
    if (showSlots) {
      await show(
        context,
        manager: manager,
        audio: false,
        secondary: result == 1,
        chooseSubtitleSlot: false,
        clientFor: clientFor,
        useRootNavigator: useRootNavigator,
        runMutation: runMutation,
        onSubtitlesChanged: onSubtitlesChanged,
        onDialogOpenChanged: onDialogOpenChanged,
        onSubtitleDelayOpenChanged: onSubtitleDelayOpenChanged,
      );
      return;
    }
    final streamIndex = choices.streamIndexFor(result);
    if (secondary) {
      if (streamIndex == null) return;
      final target = streamIndex == -1 ? null : streamIndex;
      try {
        await mutate(
          target == null
              ? 'secondary_subtitles_off'
              : 'secondary_subtitle_$target',
          () => manager.changeSecondarySubtitleTrack(target),
        );
      } catch (error) {
        GetIt.instance<LogService>().playback(
          'Could not change the secondary subtitle track',
          level: LogLevel.warning,
          error: error,
        );
      }
      return;
    }
    if (!audio) {
      if (streamIndex == -1) {
        await mutate('subtitles_off', manager.disableSubtitles);
        onSubtitlesChanged?.call();
        return;
      }
      if (canDownloadRemote && result - 1 == streams.length) {
        await _downloadRemoteSubtitles(
          context,
          manager: manager,
          item: item,
          client: clientFor(item),
          subtitleStreams: streams,
          audioStreams: choices.allStreams
              .where((s) => s['Type'] == 'Audio')
              .toList(),
          mutate: mutate,
          onSubtitlesChanged: onSubtitlesChanged,
          onDialogOpenChanged: onDialogOpenChanged,
        );
        return;
      }
      if (canUploadFile && result - 2 == streams.length) {
        await _uploadSubtitleFile(
          context,
          manager: manager,
          item: item,
          client: clientFor(item),
          subtitleStreams: streams,
          mutate: mutate,
          onSubtitlesChanged: onSubtitlesChanged,
          onDialogOpenChanged: onDialogOpenChanged,
          useRootNavigator: useRootNavigator,
        );
        return;
      }
      if (streamIndex != null) {
        await mutate(
          'subtitle_$streamIndex',
          () => manager.changeSubtitleTrack(streamIndex),
        );
        onSubtitlesChanged?.call();
      }
    } else if (streamIndex != null) {
      await mutate(
        'audio_$streamIndex',
        () => manager.changeAudioTrack(streamIndex),
      );
    }
  }

  static Future<bool> _runDirectly(
    String label,
    FutureOr<void> Function() action,
  ) async {
    await action();
    return true;
  }

  static Future<T?> _whileOpen<T>(
    ValueChanged<bool>? onOpenChanged,
    Future<T?> Function() open,
  ) async {
    onOpenChanged?.call(true);
    try {
      return await open();
    } finally {
      onOpenChanged?.call(false);
    }
  }

  /// The delay on its own, in a slim bar with nothing dimming the picture, so
  /// the effect of each step can be seen while it's made. The subtitle delay
  /// sits at the top, clear of the subtitles it moves, and is [wide] when it
  /// carries the timeline.
  static Future<void> _showDelayBar(
    BuildContext context, {
    required Widget bar,
    required bool useRootNavigator,
    bool top = false,
    bool wide = false,
  }) => showFocusRestoringDialog<void>(
    context: context,
    useRootNavigator: useRootNavigator,
    barrierColor: Colors.transparent,
    builder: (_) => Dialog(
      alignment: top ? Alignment.topCenter : Alignment.bottomCenter,
      insetPadding: top
          ? const EdgeInsets.fromLTRB(24, 24, 24, 0)
          : const EdgeInsets.fromLTRB(24, 0, 24, 24),
      backgroundColor: Colors.transparent,
      child: playerDialogPanel(
        constraints: BoxConstraints(maxWidth: wide ? 640 : 480),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: bar,
      ),
    ),
  );

  static bool _selectedHasSyncKey(PlaybackManager manager) {
    final index = manager.subtitleStreamIndex;
    return index != null &&
        index >= 0 &&
        (manager.currentResolution?.mediaStreams ?? const []).any(
          (s) => s['Index'] == index && s[siloSubtitleSyncKey] is String,
        );
  }

  /// The Silo client and its subtitle sync status for [item], or null when
  /// it isn't on Silo. A status that's slow to come counts as off.
  static Future<(SiloMediaServerClient, SiloSubtitleSyncStatus)?>?
  _siloSyncStatus(
    Object? item,
    MediaServerClient Function(AggregatedItem item) clientFor,
  ) {
    if (item is! AggregatedItem) return null;
    // The client factory wraps each client for offline use.
    final client = siloClientOf(clientFor(item));
    if (client == null) return null;
    return () async {
      try {
        final status = await client.subtitleSyncApi.status().timeout(
          const Duration(seconds: 3),
        );
        return (client, status);
      } catch (error) {
        GetIt.instance<LogService>().playback(
          'Could not read whether Silo can sync subtitles',
          level: LogLevel.warning,
          error: error,
        );
        return null;
      }
    }();
  }

  /// The selected subtitle when Silo can sync it to the audio: a stored
  /// subtitle or a sidecar the playback plan gave a sync key, on a server
  /// where this viewer may sync.
  static Future<_SiloSyncTarget?> _siloSyncTarget(
    PlaybackManager manager,
    List<Map<String, dynamic>> streams,
    Future<(SiloMediaServerClient, SiloSubtitleSyncStatus)?> syncStatus,
  ) async {
    final index = manager.subtitleStreamIndex;
    final fileId = manager.currentResolution?.mediaSourceId;
    if (index == null || index < 0) return null;
    if (fileId == null || fileId.isEmpty) return null;
    final stream = streams.firstWhere(
      (s) => s['Index'] == index,
      orElse: () => const {},
    );
    final key = stream[siloSubtitleSyncKey];
    if (key is! String || key.isEmpty) return null;
    final silo = await syncStatus;
    if (silo == null || !silo.$2.canSyncKey(key)) return null;
    return _SiloSyncTarget(
      client: silo.$1,
      fileId: fileId,
      key: key,
      streamIndex: index,
    );
  }

  /// One controller per subtitle (file and sync key) while a panel shows it
  /// or its sync is followed, so a panel opened again during a sync shows
  /// that sync instead of following the job twice.
  static final _syncs = <(String, String), SubtitleSyncController>{};

  /// Opens the sync panel for [target]. Once Silo serves the subtitle with
  /// new timing the track is loaded again. A sync still running when the
  /// panel closes is followed to the end, while the file plays, and its
  /// result shown in a note.
  static Future<void> _syncSubtitle(
    BuildContext context, {
    required PlaybackManager manager,
    required _SiloSyncTarget target,
    required String trackLabel,
    required bool useRootNavigator,
    required PlayerMutation mutate,
    VoidCallback? onSubtitlesChanged,
    ValueChanged<bool>? onDialogOpenChanged,
  }) async {
    final syncKey = (target.fileId, target.key);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    // Offline queues hold plain addresses, which have no item id.
    String? currentItemId() => switch (manager.queueService.currentItem) {
      final AggregatedItem item => item.id,
      _ => null,
    };

    final itemId = currentItemId();
    // A re-resolve (an audio change, error recovery) leaves no resolution
    // for a moment; the same item still counts as playing.
    bool stillPlaying() {
      if (itemId == null || currentItemId() != itemId) return false;
      final fileId = manager.currentResolution?.mediaSourceId;
      return fileId == null || fileId == target.fileId;
    }

    Future<void> reload() async {
      // Silo serves new cues behind the same address.
      SubtitleCueLoader.forget();
      // Not when the viewer moved on to another track or file meanwhile.
      if (manager.subtitleStreamIndex != target.streamIndex ||
          manager.currentResolution?.mediaSourceId != target.fileId) {
        return;
      }
      try {
        final ran = await mutate(
          'subtitle_sync_${target.streamIndex}',
          () => manager.changeSubtitleTrack(
            target.streamIndex,
            userInitiated: false,
            refreshStreams: true,
          ),
        );
        if (!ran) {
          GetIt.instance<LogService>().playback(
            'Another player change was under way; the synced subtitle '
            'shows from the next reload',
            level: LogLevel.warning,
          );
          return;
        }
        onSubtitlesChanged?.call();
      } catch (error) {
        GetIt.instance<LogService>().playback(
          'Could not reload the synced subtitle',
          level: LogLevel.warning,
          error: error,
        );
      }
    }

    final shared = _syncs[syncKey];
    final controller =
        shared ??
        SubtitleSyncController(
          api: target.client.subtitleSyncApi,
          fileId: target.fileId,
          syncKey: target.key,
          onApplied: reload,
        );
    // A sync followed from an earlier panel now reloads through this one's
    // player.
    controller
      ..onApplied = reload
      ..keepGoing = stillPlaying
      ..retain();
    if (shared == null) {
      _syncs[syncKey] = controller;
      unawaited(controller.load());
    }
    try {
      await _whileOpen(
        onDialogOpenChanged,
        () => _showDelayBar(
          context,
          useRootNavigator: useRootNavigator,
          top: true,
          bar: SubtitleSyncPanel(
            controller: controller,
            trackLabel: trackLabel,
          ),
        ),
      );
      final done = controller.done;
      if (done != null) {
        await done;
        final text = SubtitleSyncPanel.noteText(l10n, controller);
        if (text != null && controller.claimNote()) {
          messenger.showSnackBar(SnackBar(content: Text(text)));
        }
      }
    } finally {
      if (controller.release()) {
        _syncs.remove(syncKey);
        controller.dispose();
      }
    }
  }

  static void _applyDelay(
    PlaybackManager manager, {
    required bool audio,
    required double delay,
  }) {
    if (audio) {
      audioDelay = delay;
      manager.backend?.setAudioDelay(delay);
    } else {
      manager.backend?.setSubtitleDelay(delay);
    }
  }

  static Future<void> _uploadSubtitleFile(
    BuildContext context, {
    required PlaybackManager manager,
    required AggregatedItem item,
    required MediaServerClient client,
    required List<Map<String, dynamic>> subtitleStreams,
    required PlayerMutation mutate,
    VoidCallback? onSubtitlesChanged,
    ValueChanged<bool>? onDialogOpenChanged,
    bool useRootNavigator = true,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final existingIndexes = subtitleStreams
        .map((stream) => stream['Index'] as int?)
        .whereType<int>()
        .toSet();

    // What is playing now. The upload and the wait for the new stream take a
    // while, and playback can move on meanwhile.
    final itemId = item.id;
    final mediaSourceId = manager.currentResolution?.mediaSourceId;
    bool stillPlaying() => subtitleTargetUnchanged(
      itemId: itemId,
      mediaSourceId: mediaSourceId,
      currentItemId: manager.queueService.currentItem?.id,
      currentMediaSourceId: manager.currentResolution?.mediaSourceId,
    );

    final result = await uploadSubtitleFromFile(
      context,
      client: client,
      item: item,
      existingStreams: subtitleStreams,
      mediaSourceId: mediaSourceId,
      useRootNavigator: useRootNavigator,
      wrapDialog: (open) => _whileOpen(onDialogOpenChanged, open),
      awaitNewStream: (outcome) => awaitNewSubtitleStream(
        client: client,
        item: item,
        existingIndexes: existingIndexes,
        mediaSourceId: mediaSourceId,
        keepGoing: () => context.mounted && stillPlaying(),
        outcome: outcome,
      ),
    );
    if (result == null) return;

    // Report the result through the messenger taken before the upload, even if
    // the picker that started it has closed meanwhile.
    var selected = false;
    final streamIndex = result.stream?['Index'] as int?;
    if (streamIndex != null && context.mounted && stillPlaying()) {
      final accepted = await mutate('uploaded_subtitle_$streamIndex', () async {
        // Checked again here: the change may have waited behind another one.
        if (!stillPlaying()) return;
        await manager.changeSubtitleTrack(streamIndex, refreshStreams: true);
        selected = true;
      });
      selected = selected && accepted;
      if (selected && context.mounted) onSubtitlesChanged?.call();
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          subtitleUploadResultMessage(l10n, result, selected: selected),
        ),
      ),
    );
  }

  static Future<void> _downloadRemoteSubtitles(
    BuildContext context, {
    required PlaybackManager manager,
    required AggregatedItem item,
    required MediaServerClient client,
    required List<Map<String, dynamic>> subtitleStreams,
    required List<Map<String, dynamic>> audioStreams,
    required PlayerMutation mutate,
    VoidCallback? onSubtitlesChanged,
    ValueChanged<bool>? onDialogOpenChanged,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final languages = remoteSubtitleLanguages(subtitleStreams, audioStreams);

    List<Map<String, dynamic>> results;
    try {
      results = await withProgressSnackBar(
        messenger,
        l10n.searchingSubtitles,
        () => searchRemoteSubtitlesIn(
          client.itemsApi,
          item.id,
          languages,
          mediaSourceId: manager.currentResolution?.mediaSourceId,
        ),
      );
    } catch (error) {
      if (!context.mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(error, l10n, action: l10n.search),
          ),
        ),
      );
      return;
    }

    if (!context.mounted) return;
    if (results.isEmpty) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.noRemoteSubtitlesFound(languages.join(', '))),
        ),
      );
      return;
    }

    final result = await _whileOpen(
      onDialogOpenChanged,
      () => TrackSelectorDialog.show(
        context,
        title: l10n.downloadSubtitles,
        options: results.map((subtitle) {
          final label =
              subtitle['Name'] as String? ??
              subtitle['Author'] as String? ??
              l10n.subtitles;
          final subtitleText = remoteSubtitleDetails(subtitle, l10n);
          return TrackOption(
            label: label,
            subtitle: subtitleText.isNotEmpty ? subtitleText : null,
            subtitleMaxLines: 2,
            badges: remoteSubtitleFlags(subtitle, l10n),
          );
        }).toList(),
      ),
    );

    if (!context.mounted || result == null || result >= results.length) {
      return;
    }

    final subtitleId = results[result]['Id']?.toString();
    if (subtitleId == null || subtitleId.isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.selectedSubtitleInvalid)),
      );
      return;
    }

    final existingIndexes = subtitleStreams
        .map((stream) => stream['Index'] as int?)
        .whereType<int>()
        .toSet();

    try {
      final newStream = await withProgressSnackBar(
        messenger,
        l10n.downloadingSubtitle,
        () async {
          await client.itemsApi.downloadRemoteSubtitle(item.id, subtitleId);
          return awaitNewSubtitleStream(
            client: client,
            item: item,
            existingIndexes: existingIndexes,
            mediaSourceId: manager.currentResolution?.mediaSourceId,
            keepGoing: () => context.mounted,
          );
        },
      );
      if (!context.mounted) return;

      if (newStream != null) {
        final streamIndex = newStream['Index'] as int?;
        if (streamIndex != null) {
          unawaited(
            mutate(
              'downloaded_subtitle_$streamIndex',
              () => manager.changeSubtitleTrack(
                streamIndex,
                refreshStreams: true,
              ),
            ).then((_) {
              if (context.mounted) onSubtitlesChanged?.call();
            }),
          );
        }
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n.subtitleDownloadedSelected(
                newStream['DisplayTitle'] as String? ??
                    newStream['Title'] as String? ??
                    newStream['Language'] as String? ??
                    l10n.unknown,
              ),
            ),
          ),
        );
        return;
      }

      messenger.showSnackBar(
        SnackBar(content: Text(l10n.subtitleDownloadedPending)),
      );
    } catch (error) {
      if (!context.mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(error, l10n, action: l10n.download),
          ),
        ),
      );
    }
  }
}

class _SiloSyncTarget {
  const _SiloSyncTarget({
    required this.client,
    required this.fileId,
    required this.key,
    required this.streamIndex,
  });

  final SiloMediaServerClient client;
  final String fileId;
  final String key;
  final int streamIndex;
}
