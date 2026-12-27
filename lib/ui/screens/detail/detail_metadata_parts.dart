import 'package:flutter/widgets.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/upcoming_episode_info.dart';
import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/detail_metadata_layout.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/date_format_util.dart';
import '../../../util/playback_time_label.dart';
import '../../widgets/bidi_text.dart';
import '../../widgets/seerr/seerr_status_pill.dart';
import '../../widgets/status_pill.dart';
import 'item_detail_screen.dart';
import 'upcoming_episode_badge.dart';

/// One piece of a details page's metadata line, as data. A style leaves out
/// the ones it has no room for.
sealed class DetailMetadataPart {
  const DetailMetadataPart();

  /// The setting that shows, hides and orders this piece.
  DetailMetadataItem get entry;
}

final class ReleaseDatePart extends DetailMetadataPart {
  const ReleaseDatePart(this.text);
  final String text;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.year;
}

final class RatingPart extends DetailMetadataPart {
  const RatingPart(this.rating);
  final String rating;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.parentalRating;
}

final class SeasonCountPart extends DetailMetadataPart {
  const SeasonCountPart(this.count);
  final int count;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.runtimeAndSeasons;
}

final class EpisodeCountPart extends DetailMetadataPart {
  const EpisodeCountPart(this.count);
  final int count;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.runtimeAndSeasons;
}

final class EpisodeNumberPart extends DetailMetadataPart {
  const EpisodeNumberPart(this.season, this.episode, {this.last});
  final int season;
  final int episode;

  /// The final episode of a multi-episode file, null for a single episode.
  final int? last;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.runtimeAndSeasons;
}

/// How long it runs, and when it would end if started now.
final class RuntimePart extends DetailMetadataPart {
  const RuntimePart(this.runtime, this.endsAt);
  final Duration runtime;

  /// Null for a title only in Seerr, which has no file to finish.
  final String? endsAt;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.runtimeAndSeasons;
}

final class SeriesStatusPart extends DetailMetadataPart {
  const SeriesStatusPart(this.status);
  final String status;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.status;
}

final class UpcomingEpisodePart extends DetailMetadataPart {
  const UpcomingEpisodePart(this.info);
  final UpcomingEpisodeInfo info;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.upcomingEpisodeDate;
}

/// The first three genres.
final class GenresPart extends DetailMetadataPart {
  const GenresPart(this.genres);
  final List<String> genres;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.genres;
}

final class SeerrStatusPart extends DetailMetadataPart {
  const SeerrStatusPart(this.state);
  final SeerrMediaDetailState state;
  @override
  DetailMetadataItem get entry => DetailMetadataItem.seerrAvailability;
}

/// The pieces of [item]'s metadata line in the viewer's order, without the
/// ones they hid. [only] limits it to the entries a style's line holds.
/// [mediaSource] is the picked version, whose runtime counts, and a season
/// adds up its [episodes].
List<DetailMetadataPart> detailMetadataParts(
  AggregatedItem item, {
  required UserPreferences prefs,
  required String locale,
  Map<String, dynamic>? mediaSource,
  List<AggregatedItem> episodes = const [],
  UpcomingEpisodeInfo? upcoming,
  SeerrMediaDetailState? seerr,
  List<DetailMetadataItem> only = DetailMetadataItem.values,
}) {
  final hidden = detailMetadataLayout.hidden(prefs);
  final series = item.type == 'Series';

  List<DetailMetadataPart> partsOf(DetailMetadataItem entry) {
    switch (entry) {
      case DetailMetadataItem.year:
        final date = formatDetailReleaseDate(
          item,
          showFullDate: prefs.get(UserPreferences.detailShowFullDate),
          locale: locale,
        );
        return [if (date != null && date.isNotEmpty) ReleaseDatePart(date)];
      case DetailMetadataItem.parentalRating:
        final rating = item.officialRating?.trim();
        return [if (rating != null && rating.isNotEmpty) RatingPart(rating)];
      case DetailMetadataItem.runtimeAndSeasons:
        final seasons = item.childCount;
        final episodeCount = episodes.isNotEmpty
            ? episodes.length
            : (item.childCount ?? 0);
        final (season, episode) = (item.parentIndexNumber, item.indexNumber);
        final runtime = series
            ? null
            : detailRuntimeForItem(item, mediaSource, episodes: episodes);
        return [
          if (series && seasons != null) SeasonCountPart(seasons),
          if (item.type == 'Season' && episodeCount > 0)
            EpisodeCountPart(episodeCount),
          if (item.type == 'Episode' && season != null && episode != null)
            EpisodeNumberPart(season, episode, last: item.indexNumberEnd),
          if (runtime != null)
            RuntimePart(
              runtime,
              item.serverId == 'seerr'
                  ? null
                  : detailEndsAt(
                      item,
                      runtime,
                      use24Hour: prefs.get(UserPreferences.use24HourClock),
                      episodes: episodes,
                    ),
            ),
        ];
      case DetailMetadataItem.status:
        final status = item.status;
        return [
          if (series && status != null && SeriesStatus.of(status) != null)
            SeriesStatusPart(status),
        ];
      case DetailMetadataItem.upcomingEpisodeDate:
        return [if (series && upcoming != null) UpcomingEpisodePart(upcoming)];
      case DetailMetadataItem.genres:
        return [
          if (item.genres.isNotEmpty) GenresPart(item.genres.take(3).toList()),
        ];
      case DetailMetadataItem.seerrAvailability:
        return [if (seerr != null) SeerrStatusPart(seerr)];
    }
  }

  return [
    for (final entry in detailMetadataLayout.ordered(only, (e) => e.id, prefs))
      if (!hidden.contains(entry.id)) ...partsOf(entry),
  ];
}

/// [parts] as widgets, in order and without separators, for a style to lay
/// out. Text is set in [style], and a style passes the rest of its own look:
/// [ratingBadge] draws the rating instead of plain text, [runtimeIcon] sits
/// before the runtime, [runtimeLabel] writes it, [genreSeparator] joins the
/// genres, and the episode number shows only with an [episodeLabel].
List<Widget> detailMetadataWidgets(
  BuildContext context,
  List<DetailMetadataPart> parts, {
  required TextStyle? style,
  Widget Function(String rating)? ratingBadge,
  Widget? runtimeIcon,
  String Function(Duration runtime) runtimeLabel = formatRuntimeShort,
  String Function(int season, int episode, int? last)? episodeLabel,
  String genreSeparator = ' · ',
}) {
  final l10n = AppLocalizations.of(context);
  final widgets = <Widget>[];
  void addText(String value) {
    if (value.isNotEmpty) widgets.add(BidiText(value, style: style));
  }

  for (final part in parts) {
    switch (part) {
      case ReleaseDatePart(:final text):
        addText(text);
      case RatingPart(:final rating):
        if (ratingBadge != null) {
          widgets.add(ratingBadge(rating));
        } else {
          addText(rating);
        }
      case SeasonCountPart(:final count):
        addText(l10n.seasonCount(count));
      case EpisodeCountPart(:final count):
        addText(l10n.episodeCount(count));
      case EpisodeNumberPart(:final season, :final episode, :final last):
        if (episodeLabel != null) addText(episodeLabel(season, episode, last));
      case RuntimePart(:final runtime, :final endsAt):
        final label = BidiText(runtimeLabel(runtime), style: style);
        widgets.add(
          runtimeIcon == null
              ? label
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [runtimeIcon, const SizedBox(width: 4), label],
                ),
        );
        if (endsAt != null) addText(l10n.endsAt(endsAt));
      case SeriesStatusPart(:final status):
        widgets.add(SeriesStatusPill(status: status));
      case UpcomingEpisodePart(:final info):
        widgets.add(UpcomingEpisodeBadge(text: info.format(context)));
      case GenresPart(:final genres):
        addText(genres.join(genreSeparator));
      case SeerrStatusPart(:final state):
        widgets.add(SeerrStatusPills(state: state, onlyNoteworthy: true));
    }
  }
  return widgets;
}
