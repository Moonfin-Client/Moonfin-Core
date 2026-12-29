import 'dart:async';

import '../../../l10n/app_localizations.dart';
import '../../../playback/sleep_timer_controller.dart';
import '../../widgets/audiobook/audiobook_time.dart';
import '../../widgets/playback/sleep_timer_menu.dart';

/// The sleep timer as the native Apple player shows it. The timer and its
/// menu's rows are decided here, and the player only draws them and sends back
/// the pick, so it offers the same choices as the Flutter player.
class NativeSleepTimerMenu {
  NativeSleepTimerMenu(
    this._controller, {
    required AppLocalizations Function() l10n,
    required void Function() onChanged,
    required void Function() onExpired,
    Duration Function()? position,
    Duration Function()? duration,
  }) : _l10n = l10n,
       _onChanged = onChanged,
       _position = position,
       _duration = duration {
    _controller.addListener(refresh);
    _expirySub = _controller.onVideoExpired.listen((_) => onExpired());
  }

  /// What the player sends when a row is picked.
  static const event = 'setSleepTimer';

  final SleepTimerController _controller;
  final AppLocalizations Function() _l10n;
  final void Function() _onChanged;

  /// Left out for a stream with no end, such as Live TV.
  final Duration Function()? _position;
  final Duration Function()? _duration;
  late final StreamSubscription<void> _expirySub;
  Object? _sent;

  int get _positionMs => _position?.call().inMilliseconds ?? 0;
  int get _durationMs => _duration?.call().inMilliseconds ?? 0;

  bool get stopsAtEndOfItem => _controller.mode == SleepTimerMode.endOfItem;

  List<SleepTimerChoice> get _choices => sleepTimerChoices(
    active: _controller.isActive,
    offerEndOfItem:
        SleepTimerController.endOfItemTargetMs(_positionMs, _durationMs) !=
        null,
    offerEndOfNextItem: _durationMs > 0 && _controller.canStopAtEndOfNextItem,
  );

  /// Whole minutes, rounded up. The countdown ticks every second, and each
  /// change here sends the player its metadata again.
  int get _minutesLeft => (_controller.remaining.inSeconds / 60).ceil();

  Object _state(List<SleepTimerChoice> choices) => (
    _controller.offeredForVideo,
    [for (final choice in choices) choice.kind.name].join(','),
    _controller.mode,
    _controller.totalRequested.inMinutes,
    _minutesLeft,
  );

  /// Asks for a push when the menu would read differently from the one the
  /// player holds.
  void refresh() {
    if (_sent != null && _state(_choices) != _sent) _onChanged();
  }

  /// Null leaves the button out of the player.
  Map<String, dynamic>? payload() {
    final l10n = _l10n();
    final choices = _choices;
    _sent = _state(choices);
    if (!_controller.offeredForVideo) return null;
    final running = runningSleepTimerChoice(choices, _controller);
    return {
      'active': _controller.isActive,
      'remaining': _controller.isActive
          ? l10n.audiobookSleepRemaining(
              formatAudiobookCompact(Duration(minutes: _minutesLeft)),
            )
          : '',
      'choices': [
        for (final (i, choice) in choices.indexed)
          {
            'kind': choice.kind.name,
            'minutes': ?choice.minutes,
            'label': sleepTimerChoiceLabel(l10n, choice),
            'selected': i == running,
            if (choice.kind == SleepTimerChoiceKind.custom)
              'choices': _customLengths(l10n),
          },
      ],
    };
  }

  /// The custom picker's steps as a list, which a remote, a finger and a Mac
  /// menu can all pick from. It opens on the length last used.
  List<Map<String, dynamic>> _customLengths(AppLocalizations l10n) {
    final last = lastSleepTimerCustomMinutes(_controller);
    return [
      for (
        var minutes = sleepTimerCustomStepMinutes;
        minutes <= sleepTimerCustomMaxMinutes;
        minutes += sleepTimerCustomStepMinutes
      )
        {
          'kind': SleepTimerChoiceKind.minutes.name,
          'minutes': minutes,
          'label': l10n.audiobookSleepMinutes(minutes),
          'selected': minutes == last,
        },
    ];
  }

  /// Runs the pick in [action], with the position and length as they are now.
  void handle(Map<String, dynamic> action) {
    final kind = SleepTimerChoiceKind.values.asNameMap()[action['kind']];
    if (kind == null) return;
    applySleepTimerChoice(
      _controller,
      SleepTimerChoice(kind, (action['minutes'] as num?)?.toInt()),
      positionMs: _positionMs,
      durationMs: _durationMs,
    );
  }

  void cancelTimer() => _controller.cancel();

  void dispose() {
    _controller.removeListener(refresh);
    unawaited(_expirySub.cancel());
  }
}
