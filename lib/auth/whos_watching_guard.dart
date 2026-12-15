import '../preference/preference_constants.dart';

/// Keeps time while the app is away (in the background, or under the
/// screensaver), so coming back after long enough can open Who's watching?
/// again instead of carrying on as whoever was signed in last.
///
/// Only the timing lives here. Whether it is safe to leave the current
/// screen (playback, Kids Mode, nobody signed in) is the caller's to decide.
class WhosWatchingGuard {
  WhosWatchingGuard({DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  DateTime? _awaySince;

  /// Marks the moment the app went away. The first mark wins, so the
  /// screensaver coming up and then the app being backgrounded still counts
  /// from when the screensaver started.
  void markAway() => _awaySince ??= _clock();

  /// How long the app was away, or null if it was never marked. Clears the
  /// mark either way.
  Duration? markBack() {
    final since = _awaySince;
    _awaySince = null;
    if (since == null) return null;
    return _clock().difference(since);
  }

  static bool shouldAsk(WhosWatchingTimeout timeout, Duration away) =>
      timeout.minutes > 0 && away >= Duration(minutes: timeout.minutes);
}
