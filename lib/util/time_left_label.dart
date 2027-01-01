import '../data/models/aggregated_item.dart';
import '../l10n/app_localizations.dart';
import 'item_watch_state.dart';

/// "12m left", "2h left" or "1h 5m left" for something stopped part way, or
/// null when there is nothing to resume or no runtime to count down from.
String? timeLeftLabel(AppLocalizations l10n, AggregatedItem item) {
  final runtime = item.runtime;
  final position = item.playbackPosition;
  if (runtime == null || position == null || !hasResumePosition(item)) {
    return null;
  }
  // Under a minute isn't worth a runtime either, see formatRuntimeShort.
  if (runtime.inMinutes <= 0) return null;
  // Rounded up, so the last minute reads "1m left" rather than "0m left".
  final minutes =
      ((runtime - position).inMicroseconds / Duration.microsecondsPerMinute)
          .ceil();
  if (minutes <= 0) return null;
  if (minutes < 60) return l10n.guideMinutesLeft(minutes);
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return m == 0 ? l10n.guideHoursLeft(h) : l10n.guideHoursMinutesLeft(h, m);
}

/// A card's one [line] with the [timeLeft] put first. A line too long for its
/// card only scrolls under focus or the mouse, so on a touch screen its end is
/// never seen, and "1h 22m" without its "left" reads as the runtime.
String? withTimeLeft(String? line, String? timeLeft) => timeLeft == null
    ? line
    : [timeLeft, if (line != null && line.isNotEmpty) line].join(' • ');
