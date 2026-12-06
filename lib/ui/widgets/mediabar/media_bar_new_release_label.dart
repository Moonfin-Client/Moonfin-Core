import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_bar_slide_item.dart';
import '../../../l10n/app_localizations.dart';

/// What a slide says when it's new, like the "New season" a streaming service
/// puts on its home page: a series whose episodes aired lately, or a new
/// movie. A small label, then the season, episode or tagline in large type so
/// it reads at a glance, even from the couch. A thin bar ties both lines to
/// the logo above.
///
/// Bare text on the artwork, like the rest of the bar. Neutral on purpose: the
/// accent means focus and progress here, and the artwork supplies the color.
class MediaBarNewReleaseLine extends StatelessWidget {
  final MediaBarNewReleaseInfo release;

  /// The season or episode under the label. Phones keep the label alone.
  final bool showMessage;

  /// Centered layouts drop the bar, which only works against a left edge.
  final CrossAxisAlignment alignment;

  const MediaBarNewReleaseLine({
    super.key,
    required this.release,
    this.showMessage = true,
    this.alignment = CrossAxisAlignment.start,
  });

  static final _shadows = [
    Shadow(blurRadius: 4, color: AppColorScheme.scrim.withValues(alpha: 0.54)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final label = switch (release.kind) {
      MediaBarNewRelease.newSeries => l10n.mediaBarNewSeries,
      MediaBarNewRelease.newSeason => l10n.mediaBarNewSeason,
      MediaBarNewRelease.newEpisodes =>
        release.seasonCount == null && release.episodeCount == 1
            ? l10n.mediaBarNewEpisode
            : l10n.mediaBarNewEpisodes,
      MediaBarNewRelease.newMovie => l10n.mediaBarNewMovie,
    };
    final detail = showMessage ? _detail(l10n) : null;
    // A tagline is a quote from the poster, so it reads as one: italic, and
    // allowed a second line since taglines run long.
    final quote = showMessage && release.kind == MediaBarNewRelease.newMovie
        ? release.tagline
        : null;

    final text = Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            shadows: _shadows,
          ),
        ),
        if (quote != null)
          Text(
            quote,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: alignment == CrossAxisAlignment.center
                ? TextAlign.center
                : TextAlign.start,
            // The same type as the other lines, only slanted.
            style: theme.textTheme.headlineSmall?.copyWith(
              color: AppColorScheme.onSurface,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w700,
              height: 1.15,
              shadows: _shadows,
            ),
          )
        else if (detail != null)
          Text(
            detail,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: AppColorScheme.onSurface,
              fontWeight: FontWeight.w700,
              height: 1.15,
              shadows: _shadows,
            ),
          ),
      ],
    );

    // The bar stays with the label alone too, so every flagged slide reads
    // the same. Phones show the label alone and keep it bare.
    if (alignment == CrossAxisAlignment.center || !showMessage) return text;

    return IntrinsicHeight(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColorScheme.onSurface,
              borderRadius: AppRadius.circular(1),
            ),
            child: const SizedBox(width: 2),
          ),
          const SizedBox(width: 10),
          Flexible(child: text),
        ],
      ),
    );
  }

  String? _detail(AppLocalizations l10n) {
    final episode = release.episode;
    final first = release.firstEpisode;
    final seasons = release.seasonCount;
    return switch (release.kind) {
      MediaBarNewRelease.newSeries ||
      MediaBarNewRelease.newSeason => l10n.seasonNumber(release.season),
      MediaBarNewRelease.newEpisodes when seasons != null && seasons > 1 =>
        l10n.seasonCount(seasons),
      _ when episode != null && first != null && first < episode =>
        _episodeRange(l10n, release.season, first, episode),
      _ when episode != null => l10n.seasonEpisodeLabel(
        release.season,
        episode,
      ),
      _ => null,
    };
  }

  /// Inserts the range endpoint at the episode number so locales with a
  /// trailing episode unit (e.g. zh_Hant "第4季 第1集") render "第4季 第1–3集".
  static String _episodeRange(
    AppLocalizations l10n,
    int season,
    int first,
    int last,
  ) {
    final base = l10n.seasonEpisodeLabel(season, first);
    final start = '$first';
    final index = base.lastIndexOf(start);
    return index >= 0
        ? base.replaceRange(index, index + start.length, '$first–$last')
        : '$base–$last';
  }
}
