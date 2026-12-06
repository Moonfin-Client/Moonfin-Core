import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_silo/server_silo.dart';

import '../../../l10n/app_localizations.dart';
import 'subtitle_sync_controller.dart';

/// Syncing the selected subtitle to the audio on Silo: the subtitle's
/// timing, a Sync button, Reset timing once it was moved, and the job's
/// progress and result.
class SubtitleSyncPanel extends StatelessWidget {
  const SubtitleSyncPanel({
    super.key,
    required this.controller,
    required this.trackLabel,
  });

  final SubtitleSyncController controller;
  final String trackLabel;

  static String formatOffset(int ms) => '${ms >= 0 ? '+' : ''}$ms ms';

  /// The line that says how [controller]'s last action ended, or null.
  static String? outcomeText(
    AppLocalizations l10n,
    SubtitleSyncController controller,
  ) {
    final job = controller.finishedJob;
    return switch (controller.outcome) {
      SubtitleSyncOutcome.synced => l10n.subtitleSyncSynced(
        formatOffset(
          (job?.result ?? controller.state?.timing)?.offsetMs ?? 0,
        ),
      ),
      SubtitleSyncOutcome.alreadySynced => l10n.subtitleSyncAlreadySynced,
      SubtitleSyncOutcome.noMatch => l10n.subtitleSyncNoMatch,
      SubtitleSyncOutcome.failed => switch (job?.failure) {
        'no_audio' => l10n.subtitleSyncNoAudio,
        'unavailable' => l10n.subtitleSyncUnavailable,
        'subtitle_changed' => l10n.subtitleSyncChanged,
        _ => l10n.subtitleSyncFailed,
      },
      SubtitleSyncOutcome.reset => l10n.subtitleSyncResetDone,
      null => null,
    };
  }

  /// Why the last action stopped, or null.
  static String? errorText(
    AppLocalizations l10n,
    SubtitleSyncController controller,
  ) => controller.error == null
      ? null
      : controller.errorIsForbidden
      ? l10n.subtitleSyncForbidden
      : controller.errorIsStillRunning
      ? l10n.subtitleSyncStillRunning
      : l10n.subtitleSyncError;

  /// The note shown when a sync ends after the panel closed: the result,
  /// or why it stopped.
  static String? noteText(
    AppLocalizations l10n,
    SubtitleSyncController controller,
  ) => outcomeText(l10n, controller) ?? errorText(l10n, controller);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final timing = controller.state?.timing;
        final job = controller.state?.job;
        final outcome = outcomeText(l10n, controller);
        final warn =
            controller.outcome == SubtitleSyncOutcome.noMatch ||
            controller.outcome == SubtitleSyncOutcome.failed;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.subtitleSyncTitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: AppTypography.fontSizeSm,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (timing != null)
                    Text(
                      timing.isOriginal
                          ? l10n.subtitleSyncOriginalTiming
                          : formatOffset(timing.offsetMs),
                      style: TextStyle(
                        color: AppColorScheme.accent,
                        fontSize: AppTypography.fontSizeSm,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
              Text(
                trackLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: AppTypography.fontSizeXs,
                ),
              ),
              const SizedBox(height: 10),
              if (controller.loading || controller.busy)
                const LinearProgressIndicator(minHeight: 3)
              // A job given up on still reads as running: the error says why
              // it stopped.
              else if (errorText(l10n, controller) case final error?)
                _note(error, warn: true)
              else if (job != null && job.isActive) ...[
                LinearProgressIndicator(
                  value: job.progress == null || job.phase == 'queued'
                      ? null
                      : job.progress!.clamp(0.0, 1.0),
                  minHeight: 3,
                ),
                const SizedBox(height: 6),
                _note(_progressText(l10n, job)),
              ] else if (outcome != null)
                _note(outcome, warn: warn)
              else
                _note(l10n.subtitleSyncHint),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _button(
                    l10n.subtitleSyncAction,
                    controller.sync,
                    enabled: controller.canSync,
                    autofocus: true,
                  ),
                  if (timing != null && !timing.isOriginal) ...[
                    const SizedBox(width: 12),
                    _button(
                      l10n.subtitleSyncReset,
                      controller.reset,
                      enabled: controller.canReset,
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static String _progressText(
    AppLocalizations l10n,
    SiloSubtitleSyncJob job,
  ) {
    final phase = switch (job.phase) {
      'analyzing' => l10n.subtitleSyncAnalyzing,
      'matching' => l10n.subtitleSyncMatching,
      _ => l10n.subtitleSyncQueued,
    };
    final progress = job.progress;
    if (progress == null || job.phase == 'queued') return phase;
    return '$phase · ${(progress.clamp(0.0, 1.0) * 100).round()}%';
  }

  static Widget _note(String text, {bool warn = false}) => Text(
    text,
    style: TextStyle(
      color: warn ? Colors.orangeAccent : Colors.white70,
      fontSize: AppTypography.fontSizeXs,
    ),
  );

  /// A button that stays focusable while [enabled] is false (a sync
  /// running), so a remote's focus isn't dropped; it only looks dimmed.
  static Widget _button(
    String label,
    Future<void> Function() onPressed, {
    required bool enabled,
    bool autofocus = false,
  }) => OutlinedButton(
    autofocus: autofocus,
    onPressed: () {
      if (enabled) unawaited(onPressed());
    },
    style: OutlinedButton.styleFrom(
      side: ThemeRegistry.active.borders.chipBorder,
    ),
    child: Text(
      label,
      style: TextStyle(
        color: enabled ? Colors.white : Colors.white38,
      ),
    ),
  );
}
