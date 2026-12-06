import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_metadata_layout.dart';
import '../../../../preference/seerr_preferences.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/date_format_util.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/seerr/seerr_item_status.dart';
import '../../../widgets/seerr/seerr_status_pill.dart';
import '../item_detail_screen.dart';
import '../upcoming_episode_badge.dart';
import 'marquee_layout.dart';
import 'marquee_music.dart';
import 'marquee_theme.dart';

/// Whether [entry] draws as a pill rather than as text.
bool marqueeInfoIsPill(DetailMetadataItem entry) => switch (entry) {
  DetailMetadataItem.status ||
  DetailMetadataItem.seerrAvailability ||
  DetailMetadataItem.upcomingEpisodeDate => true,
  _ => false,
};

/// The user's info line entries split into text first and pills after, each
/// group in the user's order.
({List<DetailMetadataItem> text, List<DetailMetadataItem> pills})
marqueeInfoGroups(Iterable<DetailMetadataItem> ordered) => (
  text: [
    for (final e in ordered)
      if (!marqueeInfoIsPill(e)) e,
  ],
  pills: [
    for (final e in ordered)
      if (marqueeInfoIsPill(e)) e,
  ],
);

/// Which of the info line's entries a [MarqueeInfoLine] draws.
enum MarqueeInfoParts { all, text, pills }

/// The info line under the title: the text entries joined by "·", then the
/// pills side by side. A show's pills come right after its season count.
/// On the phone the pills go on a second line.
class MarqueeInfoLine extends StatelessWidget {
  final AggregatedItem item;
  final ItemDetailViewModel vm;

  /// The version picked for [item], whose runtime the line shows.
  final String? selectedMediaSourceId;
  final MarqueeMetrics metrics;

  /// A title not in the library draws its pills beside the strip instead.
  final MarqueeInfoParts parts;

  const MarqueeInfoLine({
    super.key,
    required this.item,
    required this.vm,
    this.selectedMediaSourceId,
    required this.metrics,
    this.parts = MarqueeInfoParts.all,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    final hidden = detailMetadataLayout.hidden(prefs);
    final ordered = [
      for (final e in detailMetadataLayout.ordered(
        DetailMetadataItem.values,
        (e) => e.id,
        prefs,
      ))
        if (!hidden.contains(e.id)) e,
    ];
    final groups = marqueeInfoGroups(ordered);

    final textEntries = parts == MarqueeInfoParts.pills
        ? const <DetailMetadataItem>[]
        : groups.text;
    final texts = [
      for (final e in textEntries) ..._textOf(e, context, l10n, prefs),
    ];
    final pills = parts == MarqueeInfoParts.text
        ? const <Widget>[]
        : [for (final e in groups.pills) ?_pillOf(e, context, l10n)];
    if (texts.isEmpty && pills.isEmpty) return const SizedBox.shrink();
    final m = metrics;
    if (parts == MarqueeInfoParts.pills) {
      return Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8 * m.scale,
        runSpacing: 4,
        children: pills,
      );
    }

    final style = TextStyle(
      fontSize: m.infoFont,
      fontWeight: FontWeight.w600,
      color: MarqueeTheme.muted,
    );
    final line = texts.isEmpty
        ? null
        : Text(
            texts.join(' · '),
            maxLines: m.isPhone ? 2 : 1,
            overflow: TextOverflow.ellipsis,
            textAlign: m.isPhone ? TextAlign.center : TextAlign.start,
            style: style,
          );
    if (m.isPhone) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          ?line,
          if (pills.isNotEmpty)
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: pills,
            ),
        ],
      );
    }
    // A show: "2019 · TV-MA · 4 Seasons", its pills, then the rest.
    final seasonsAt = textEntries.indexOf(DetailMetadataItem.runtimeAndSeasons);
    if (item.type == 'Series' && pills.isNotEmpty && seasonsAt >= 0) {
      final head = [
        for (final e in textEntries.take(seasonsAt + 1))
          ..._textOf(e, context, l10n, prefs),
      ];
      final tail = [
        for (final e in textEntries.skip(seasonsAt + 1))
          ..._textOf(e, context, l10n, prefs),
      ];
      Text text(String value) => Text(
        value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8 * m.scale,
        children: [
          if (head.isNotEmpty) text(head.join(' · ')),
          ...pills,
          if (tail.isNotEmpty) Flexible(child: text('· ${tail.join(' · ')}')),
        ],
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8 * m.scale,
      children: [
        if (line != null) Flexible(child: line),
        ...pills,
      ],
    );
  }

  /// A collection's titles, the ones the library lacks included.
  List<AggregatedItem> get _collection => [
    ...vm.collectionItems,
    ...vm.missingCollectionItems,
  ];

  List<String> _textOf(
    DetailMetadataItem entry,
    BuildContext context,
    AppLocalizations l10n,
    UserPreferences prefs,
  ) {
    switch (entry) {
      case DetailMetadataItem.year when item.type == 'BoxSet':
        return [?marqueeYearSpan(_collection)];
      case DetailMetadataItem.runtimeAndSeasons when item.type == 'BoxSet':
        // How many films, then their total time, or how many the library
        // holds when Seerr lists the others.
        final owned = vm.collectionItems;
        final missing = vm.missingCollectionItems;
        if (owned.isEmpty && missing.isEmpty) return const [];
        final total = owned.fold(
          Duration.zero,
          (sum, f) => sum + (f.runtime ?? Duration.zero),
        );
        return [
          l10n.marqueeFilmCount(owned.length + missing.length),
          if (missing.isNotEmpty)
            l10n.marqueeInLibrary(owned.length)
          else if (total > Duration.zero)
            formatRuntimeShort(total),
        ];
      case DetailMetadataItem.year:
        final date = formatDetailReleaseDate(
          item,
          showFullDate: prefs.get(UserPreferences.detailShowFullDate),
          locale: Localizations.localeOf(context).toString(),
        );
        return [?date];
      case DetailMetadataItem.parentalRating:
        return [?item.officialRating];
      case DetailMetadataItem.runtimeAndSeasons:
        if (item.type == 'Series') {
          final count = item.childCount;
          return [if (count != null) l10n.seasonCount(count)];
        }
        // Jellyfin gives every book a one second runtime, read as "0m".
        if (item.type == 'Book') return const [];
        // Music and playlists count what they hold, then its total time,
        // with no "Ends at": "13 tracks · 1h 14m".
        if (item.type == 'MusicAlbum' || item.type == 'Playlist') {
          final tracks = vm.tracks;
          if (tracks.isEmpty) return const [];
          return [
            item.type == 'Playlist'
                ? l10n.marqueeItemCount(tracks.length)
                : l10n.trackCount(tracks.length),
            ?marqueeTotalLabel(tracks),
          ];
        }
        if (item.type == 'MusicArtist') {
          return [
            if (vm.albums.isNotEmpty) l10n.spotlightAlbumsCount(vm.albums.length),
            if (vm.tracks.isNotEmpty) l10n.trackCount(vm.tracks.length),
            ?marqueeTotalLabel(vm.tracks),
          ];
        }
        final runtime = detailRuntimeForItem(
          item,
          selectedMediaSourceForItem(item, selectedMediaSourceId),
        );
        if (runtime == null) return const [];
        // A title not in the library has no file to finish.
        if (vm.isSeerrOnly) return [formatRuntimeShort(runtime)];
        final ends = formatPlaybackEndsAt(
          context,
          position: item.playbackPosition ?? Duration.zero,
          duration: runtime,
          use24Hour: prefs.get(UserPreferences.use24HourClock),
        );
        return [formatRuntimeShort(runtime), if (ends.isNotEmpty) ends];
      case DetailMetadataItem.genres:
        return [if (item.genres.isNotEmpty) item.genres.take(3).join(', ')];
      default:
        return const [];
    }
  }

  Widget? _pillOf(
    DetailMetadataItem entry,
    BuildContext context,
    AppLocalizations l10n,
  ) {
    switch (entry) {
      case DetailMetadataItem.status:
        final status = item.status;
        if (item.type != 'Series' || status == null) return null;
        final ended = status.toLowerCase() == 'ended';
        return _Pill(
          text: ended ? l10n.ended : l10n.continuing,
          color: ended
              ? MarqueeTheme.statusError
              : MarqueeTheme.statusAvailable,
          fontSize: metrics.infoFont - 1,
        );
      // Only the show's own page says how much of it the server has.
      case DetailMetadataItem.seerrAvailability
          when item.type == 'Episode' || item.type == 'Season':
        return null;
      case DetailMetadataItem.seerrAvailability:
        // A title not in the library says "Not requested" too.
        final state =
            vm.isSeerrOnly &&
                GetIt.instance<SeerrPreferences>().showRequestStatus
            ? vm.seerr?.state
            : seerrItemStatus(vm);
        if (state == null || state.tmdbId == 0) return null;
        return SeerrStatusPills(state: state, onlyNoteworthy: !vm.isSeerrOnly);
      case DetailMetadataItem.upcomingEpisodeDate:
        final upcoming = vm.upcomingEpisode;
        if (item.type != 'Series' || upcoming == null) return null;
        return UpcomingEpisodeBadge(text: upcoming.format(context));
      default:
        return null;
    }
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;

  const _Pill({
    required this.text,
    required this.color,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: MarqueeTheme.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// "2001–2003" from the titles' years, one year when they agree, null with
/// none.
String? marqueeYearSpan(List<AggregatedItem> items) {
  final years = [for (final i in items) ?i.productionYear];
  if (years.isEmpty) return null;
  years.sort();
  return years.first == years.last
      ? '${years.first}'
      : '${years.first}–${years.last}';
}

