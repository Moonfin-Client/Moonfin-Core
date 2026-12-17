import '../../../../data/models/calendar_entry.dart';
import '../../../../data/models/media_bar_slide_item.dart';
import '../../../../data/repositories/calendar_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../setup/setup_wizard_previews.dart';

typedef _Spot = ({
  int day,
  int? hour,
  int? season,
  int? episode,
  CalendarRelease release,
  CalendarBadge? badge,
  bool inLibrary,
  bool followed,
  bool monitored,
});

_Spot _airing(
  int day,
  int hour,
  int season,
  int episode, {
  CalendarBadge? badge,
  bool inLibrary = false,
  bool followed = false,
  bool monitored = true,
}) => (
  day: day,
  hour: hour,
  season: season,
  episode: episode,
  release: CalendarRelease.airing,
  badge: badge,
  inLibrary: inLibrary,
  followed: followed,
  monitored: monitored,
);

_Spot _movie(int day, CalendarRelease release, {bool inLibrary = false}) => (
  day: day,
  hour: null,
  season: null,
  episode: null,
  release: release,
  badge: null,
  inLibrary: inLibrary,
  followed: false,
  monitored: true,
);

/// Something for each calendar setting: both kinds, every status, a special,
/// badges, an unmonitored show, and followed shows next to ones that aren't.
/// Nothing is still to come today, so Countdown leads with tomorrow's badge on
/// a followed show.
final _spots = [
  _airing(0, 0, 2, 7),
  _airing(0, 2, 1, 4, inLibrary: true, followed: true),
  _airing(1, 0, 1, 5, monitored: false),
  _airing(1, 20, 0, 2, followed: true),
  _airing(1, 21, 3, 1, badge: CalendarBadge.seasonPremiere, followed: true),
  _movie(1, CalendarRelease.digital),
  _airing(2, 19, 1, 9),
  _movie(2, CalendarRelease.cinema),
  _airing(3, 19, 2, 8, badge: CalendarBadge.seasonFinale, followed: true),
  _movie(5, CalendarRelease.physical),
  _airing(-1, 19, 2, 6, inLibrary: true, followed: true),
  _movie(-2, CalendarRelease.digital, inLibrary: true),
];

const _idPrefix = 'sample:';

/// The viewer's own calendar, or one made up from their titles while it's
/// empty or can't load, so the calendar settings have something to show on.
class PreviewCalendarRepository implements CalendarRepository {
  PreviewCalendarRepository(this._real);

  final CalendarRepository _real;
  late AppLocalizations l10n;

  /// Picks the sample a style leads with, for a setting that shows on it. The
  /// ones before it are dropped.
  bool Function(CalendarEntry entry)? lead;

  @override
  Future<CalendarResult> load({
    required DateTime start,
    required DateTime end,
    bool unmonitored = false,
    bool refresh = false,
  }) async {
    final result = await _real.load(
      start: start,
      end: end,
      unmonitored: unmonitored,
      refresh: refresh,
    );
    if (result.entries.isNotEmpty) return result;
    bool leads(CalendarEntry e) => !e.inLibrary && (lead?.call(e) ?? false);
    final samples = [
      for (final entry in _samples())
        if (entry.monitored || unmonitored || leads(entry))
          if (!entry.day.isBefore(start) && entry.day.isBefore(end)) entry,
    ]..sort(compareCalendarEntries);
    if (samples.isEmpty) return result;
    final from = samples.indexWhere(leads);
    return CalendarResult(from > 0 ? samples.sublist(from) : samples);
  }

  List<CalendarEntry> _samples() {
    final titles = SetupPreviewData.items;
    if (titles.isEmpty) return const [];
    List<String> librariesOf(String type) => [
      for (final library in SetupPreviewData.libraries.value)
        if (library.collectionType == type ||
            library.collectionType == 'mixed' ||
            library.collectionType.isEmpty)
          library.id,
    ];
    final shows = librariesOf('tvshows');
    final movies = librariesOf('movies');
    return [
      for (final (i, spot) in _spots.indexed)
        _sample(
          i,
          spot,
          titles[i % titles.length],
          spot.episode == null ? movies : shows,
        ),
    ];
  }

  CalendarEntry _sample(
    int index,
    _Spot spot,
    MediaBarSlideItem title,
    List<String> libraryIds,
  ) {
    final id = '$_idPrefix$index';
    final now = DateTime.now();
    final episode = spot.episode;
    return CalendarEntry(
      key: id,
      kind: episode == null
          ? CalendarEntryKind.movie
          : CalendarEntryKind.episode,
      release: spot.release,
      date: DateTime(now.year, now.month, now.day + spot.day, spot.hour ?? 0),
      hasTime: spot.hour != null,
      title: title.title,
      episodeTitle: episode == null ? null : l10n.episodeNumber(episode),
      seasonNumber: spot.season,
      episodeNumber: episode,
      overview: title.overview,
      posterUrl: title.posterUrl,
      backdropUrl: title.backdropUrl,
      year: title.year,
      tmdbId: index + 1,
      hasFile: spot.inLibrary,
      monitored: spot.monitored,
      itemId: id,
      episodeId: spot.inLibrary ? id : null,
      libraryIds: libraryIds,
      badge: spot.badge,
    );
  }

  @override
  Future<Map<String, CalendarSeriesProgress>> seriesProgress(
    Set<String> seriesIds,
  ) async {
    if (!seriesIds.any((id) => id.startsWith(_idPrefix))) {
      return _real.seriesProgress(seriesIds);
    }
    return {
      for (final (i, spot) in _spots.indexed)
        if (seriesIds.contains('$_idPrefix$i'))
          '$_idPrefix$i': CalendarSeriesProgress(
            started: spot.followed,
            unplayed: 2,
          ),
    };
  }

  @override
  Future<Set<String>> reminderKeys({bool refresh = false}) =>
      _real.reminderKeys(refresh: refresh);

  // The preview takes no presses and doesn't own the repository.
  @override
  Future<bool> setReminder(CalendarEntry entry, bool on) async => false;

  @override
  void invalidate() {}

  @override
  void dispose() {}
}
