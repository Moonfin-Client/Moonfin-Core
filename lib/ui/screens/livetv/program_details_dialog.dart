import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/series_recording_episodes.dart';
import '../../../data/services/recording_owners_service.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/emby_premiere_dialog.dart';
import '../../widgets/live_tv/recording_owner_line.dart';
import '../../widgets/live_tv/series_recording_dialog.dart';
import '../../widgets/live_tv/shared_recording_warning.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../util/error_message.dart';
import '../../widgets/overlay_sheet.dart';

/// The programme dialog shared by the classic and modern guides.
void openProgramDetails(
  BuildContext context, {
  required LiveTvGuideViewModel vm,
  required GuideProgram program,
  required String Function(DateTime) formatTime,
  required void Function(String channelId) watchChannel,
}) {
  final pageContext = context;
  final channel = vm.channelForId(program.channelId);
  final isFavoriteChannel = channel?.isFavorite ?? false;
  final hasTimer = program.hasTimer;
  final hasSeriesTimer = program.hasSeriesTimer;
  final now = DateTime.now();
  // That airing is over. Only a future or currently-airing showing can still be recorded.
  final isEnded = now.isAfter(program.endDate);
  final isFuture = now.isBefore(program.startDate);
  // Airing right now with a timer set: the recording is in progress, so
  // cancelling it is the action the dialog was almost certainly opened for.
  final isRecordingNow = hasTimer && !isEnded && !isFuture;
  final l10n = AppLocalizations.of(context);
  var dialogActionInProgress = false;
  final defaultActionFocusNode = FocusNode(
    debugLabel: 'GuideProgramDialogDefaultAction',
  );
  var defaultActionFocusRequested = false;
  final episodeLine = program.episodeLine;
  // Owners as read just before; all empty or unknown without the plugin's
  // owners support, which leaves the dialog as it always was.
  final owners = supportedRecordingOwners();
  final timerId = hasTimer
      ? program.rawData['TimerId']?.toString() ?? ''
      : '';
  final seriesTimerId = hasSeriesTimer
      ? program.rawData['SeriesTimerId']?.toString() ?? ''
      : '';
  final timerOthers = owners == null || timerId.isEmpty
      ? const <RecordingOwner>[]
      : owners.othersOf(OwnedKind.timer, timerId);
  final seriesOthers = owners == null || seriesTimerId.isEmpty
      ? const <RecordingOwner>[]
      : owners.othersOf(OwnedKind.series, seriesTimerId);
  final ownerOthers = [
    ...timerOthers,
    ...seriesOthers.where(
      (o) => !timerOthers.any((t) => t.userId == o.userId),
    ),
  ];
  final canManage = canManageLiveTv();
  // A series episode is joined through its series, so only a one-off
  // recording offers Add to My Recordings.
  final joinProgram =
      canManage &&
      !isEnded &&
      timerId.isNotEmpty &&
      !hasSeriesTimer &&
      owners?.isMine(OwnedKind.timer, timerId) == false;
  final joinSeries =
      canManage &&
      seriesTimerId.isNotEmpty &&
      owners?.isMine(OwnedKind.series, seriesTimerId) == false;

  showFocusRestoringDialog(
    context: context,
    builder: (dialogContext) {
      if (!defaultActionFocusRequested) {
        defaultActionFocusRequested = true;
        // On TV a navigator observer hands a freshly pushed route's first
        // focusable the focus from a post-frame callback registered at push
        // time, which lands after `autofocus` resolves. Re-assert from a
        // later callback so the intended action keeps it.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (defaultActionFocusNode.context != null) {
            defaultActionFocusNode.requestFocus();
          }
        });
      }
      // Add (Series) to My Recordings: joins the owners as things stand.
      Future<void> join(
        OwnedKind kind,
        String id,
        String done,
        String failed,
      ) async {
        if (dialogActionInProgress) return;
        dialogActionInProgress = true;
        try {
          await joinRecording(kind, id);
          if (!pageContext.mounted || !dialogContext.mounted) return;
          Navigator.of(dialogContext).pop();
          ScaffoldMessenger.of(
            pageContext,
          ).showSnackBar(SnackBar(content: Text(done)));
        } catch (_) {
          dialogActionInProgress = false;
          if (!pageContext.mounted) return;
          ScaffoldMessenger.of(
            pageContext,
          ).showSnackBar(SnackBar(content: Text(failed)));
        }
      }

      return AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          program.name,
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (ownerOthers.isNotEmpty) ...[
                RecordingOwnerLine(others: ownerOthers),
                const SizedBox(height: 8),
              ],
              Text(
                '${formatTime(program.startDate)} – ${formatTime(program.endDate)}',
                style: const TextStyle(color: Colors.white70),
              ),
              if (episodeLine.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  episodeLine,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
              if (hasSeriesTimer && !hasTimer && !isEnded) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.seriesRecordingSkipsShowing,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
              if (program.overview != null &&
                  program.overview!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  program.overview!,
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  if (program.isMovie)
                    Chip(
                      label: Text(l10n.movie),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (program.isSeries)
                    Chip(
                      label: Text(l10n.series),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (program.isSports)
                    Chip(
                      label: Text(l10n.sports),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (program.isNews)
                    Chip(
                      label: Text(l10n.news),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (program.isKids)
                    Chip(
                      label: Text(l10n.kids),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (program.isPremiere)
                    Chip(
                      label: Text(l10n.premiere),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          // Someone else's (or nobody's) one-off recording: joining comes
          // before Cancel, the only other thing an owner could do with it.
          if (joinProgram)
            adaptiveDialogAction(
              onPressed: () => join(
                OwnedKind.timer,
                timerId,
                l10n.programSetToRecord,
                l10n.unableToCreateRecording,
              ),
              child: Text(l10n.addToMyRecordings),
            ),
          // That airing is over. Single-episode recording no longer applies.
          if (canManage && !isEnded)
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              autofocus: isRecordingNow,
              focusNode: isRecordingNow ? defaultActionFocusNode : null,
              onPressed: () async {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                try {
                  final String? message;
                  if (hasTimer) {
                    // Refused while other users own the timer: they are
                    // named first, and only Cancel for Everyone goes on.
                    if (!await vm.toggleProgramRecording(program)) {
                      if (!dialogContext.mounted) return;
                      final confirmed = await confirmSharedCancel(
                        dialogContext,
                        supportedRecordingOwners()?.othersOf(
                              OwnedKind.timer,
                              timerId,
                            ) ??
                            const [],
                      );
                      if (!confirmed) {
                        dialogActionInProgress = false;
                        return;
                      }
                      await vm.toggleProgramRecording(
                        program,
                        sharedCancelConfirmed: true,
                      );
                    }
                    message = l10n.recordingCancelled;
                  } else {
                    final outcome = await recordAiring(
                      context: dialogContext,
                      programId: program.id,
                      programName: program.name,
                      programStart: program.startDate,
                      rawProgram: program.rawData,
                      createTimer: () => vm.toggleProgramRecording(program),
                      stillValid: () => dialogContext.mounted,
                      channel: channel == null
                          ? null
                          : recordPromptChannel(channel.number, channel.name),
                    );
                    // The guide refreshed before the future showing was
                    // added, or not at all when only the future showing was
                    // asked for, so refresh to show it.
                    if (outcome ==
                            RecordAiringOutcome.recordedWithLaterShowing ||
                        outcome == RecordAiringOutcome.laterShowingOnly) {
                      await vm.recordingChanged();
                    }
                    message = recordAiringMessage(
                      l10n,
                      outcome,
                      programId: program.id,
                    );
                  }
                  if (message == null) {
                    dialogActionInProgress = false;
                    return;
                  }
                  if (!pageContext.mounted || !dialogContext.mounted) return;
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(
                    pageContext,
                  ).showSnackBar(SnackBar(content: Text(message)));
                } catch (_) {
                  dialogActionInProgress = false;
                  if (!pageContext.mounted) return;
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    SnackBar(
                      content: Text(
                        hasTimer
                            ? l10n.failedToCancelRecording
                            : l10n.unableToCreateRecording,
                      ),
                    ),
                  );
                }
              },
              child: Text(
                hasTimer ? l10n.cancelRecordingAction : l10n.record,
              ),
            ),
          if (hasSeriesTimer && joinSeries)
            adaptiveDialogAction(
              onPressed: () => join(
                OwnedKind.series,
                seriesTimerId,
                l10n.seriesSetToRecord,
                l10n.unableToCreateSeriesRecording,
              ),
              child: Text(l10n.addSeriesToMyRecordings),
            )
          else if (canManage && hasSeriesTimer)
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              onPressed: () async {
                if (dialogActionInProgress) return;
                final seriesTimerId = program.rawData['SeriesTimerId']
                    ?.toString();
                if (seriesTimerId == null || seriesTimerId.isEmpty) return;
                dialogActionInProgress = true;
                try {
                  final changed = await changeSeriesRecordingEpisodes(
                    context: dialogContext,
                    liveTvApi: vm.liveTvApi,
                    seriesTimerId: seriesTimerId,
                  );
                  if (!changed) {
                    dialogActionInProgress = false;
                    return;
                  }
                  // Changing the rule already announced itself, so only
                  // this guide's programs need reading again.
                  await vm.reloadIfRecordingsChanged();
                  if (!pageContext.mounted || !dialogContext.mounted) return;
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    SnackBar(content: Text(l10n.seriesRecordingUpdated)),
                  );
                } catch (_) {
                  dialogActionInProgress = false;
                  if (!pageContext.mounted) return;
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    SnackBar(
                      content: Text(l10n.failedToUpdateSeriesRecording),
                    ),
                  );
                }
              },
              child: Text(l10n.seriesRecordingSettings),
            ),
          if (canManage && program.isSeries)
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              onPressed: () async {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                try {
                  SeriesRecordingEpisodes? episodes;
                  if (!hasSeriesTimer) {
                    episodes = await showSeriesRecordingEpisodesDialog(
                      context: dialogContext,
                    );
                    if (episodes == null) {
                      dialogActionInProgress = false;
                      return;
                    }
                  } else if (!await confirmRecordingCancel(
                    dialogContext,
                    OwnedKind.series,
                    seriesTimerId,
                  )) {
                    dialogActionInProgress = false;
                    return;
                  }
                  await vm.toggleSeriesRecording(
                    program,
                    episodes: episodes,
                  );
                  if (!pageContext.mounted || !dialogContext.mounted) return;
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    SnackBar(
                      content: Text(
                        hasSeriesTimer
                            ? l10n.seriesRecordingCancelled
                            : l10n.seriesSetToRecord,
                      ),
                    ),
                  );
                } catch (e) {
                  dialogActionInProgress = false;
                  if (!pageContext.mounted) return;
                  if (isPremiereError(e)) {
                    await showPremiereRequiredDialog(pageContext);
                    return;
                  }
                  ScaffoldMessenger.of(pageContext).showSnackBar(
                    SnackBar(
                      content: Text(
                        hasSeriesTimer
                            ? l10n.failedToCancelSeriesRecording
                            : l10n.unableToCreateSeriesRecording,
                      ),
                    ),
                  );
                }
              },
              child: Text(
                hasSeriesTimer
                    ? l10n.cancelSeriesRecording
                    : l10n.recordSeries,
              ),
            ),
          adaptiveDialogAction(
            focusRingColor: AppColorScheme.accent,
            onPressed: channel == null
                ? null
                : () async {
                    if (dialogActionInProgress) return;
                    dialogActionInProgress = true;
                    try {
                      await vm.toggleChannelFavorite(program.channelId);
                      if (!pageContext.mounted || !dialogContext.mounted) {
                        return;
                      }
                      Navigator.of(dialogContext).pop();
                      ScaffoldMessenger.of(pageContext).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFavoriteChannel
                                ? l10n.removedFromFavoriteChannels
                                : l10n.addedToFavoriteChannels,
                          ),
                        ),
                      );
                    } catch (_) {
                      dialogActionInProgress = false;
                      if (!pageContext.mounted) return;
                      ScaffoldMessenger.of(pageContext).showSnackBar(
                        SnackBar(
                          content: Text(l10n.failedToUpdateFavoriteChannel),
                        ),
                      );
                    }
                  },
            child: Text(
              isFavoriteChannel
                  ? l10n.unfavoriteChannel
                  : l10n.favoriteChannel,
            ),
          ),
          adaptiveDialogAction(
            focusRingColor: AppColorScheme.accent,
            autofocus: !isRecordingNow,
            focusNode: isRecordingNow ? null : defaultActionFocusNode,
            onPressed: () {
              if (dialogActionInProgress) return;
              dialogActionInProgress = true;
              Navigator.of(dialogContext).pop();
              watchChannel(program.channelId);
            },
            // A future or ended showing won't itself play. The label says so.
            child: Text(
              isEnded || isFuture ? l10n.watchChannelLive : l10n.watch,
            ),
          ),
          adaptiveDialogAction(
            focusRingColor: AppColorScheme.accent,
            onPressed: () {
              if (dialogActionInProgress) return;
              dialogActionInProgress = true;
              Navigator.of(dialogContext).pop();
            },
            child: Text(l10n.close),
          ),
        ],
      );
    },
  ).whenComplete(defaultActionFocusNode.dispose);
}
