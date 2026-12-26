part of '../item_detail_screen.dart';

class DetailPosterImage extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  /// Classic's own poster size when left out.
  final Size? size;

  const DetailPosterImage({
    super.key,
    required this.item,
    required this.imageApi,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final posterSize = size ?? classicDetailPosterSize(context);
    final w = posterSize.width;
    final h = posterSize.height;
    final dpr = MediaQuery.devicePixelRatioOf(context);

    // A person from Seerr has a profile picture where a title has a poster.
    final posterPath = item.type == 'Person'
        ? item.rawData['ProfilePath'] as String?
        : item.rawData['PosterPath'] as String?;
    if (item.primaryImageTag == null &&
        (posterPath == null || posterPath.isEmpty)) {
      return SizedBox(width: w, height: h);
    }

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: item.primaryImageTag == null
                  ? seerrImageUrl(
                      item.type == 'Person'
                          ? seerrProfileLargeBase
                          : seerrPosterBase,
                      posterPath!,
                    )
                  : imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: artworkRequestWidth(
                        h,
                        dpr,
                        ArtworkShape.poster,
                      ),
                      tag: item.primaryImageTag,
                    ),
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: MediaFavoriteBadge(size: 26),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: MediaWatchedBadge(size: 26),
            ),
          if (showsProgressBar(item.playedPercentage))
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
          _DownloadedBadge(itemId: item.id),
        ],
      ),
    );
  }
}

class _EpisodeThumbnail extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const _EpisodeThumbnail({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final isMobile = !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    final w = isMobile ? 200.0 : 280.0 * desktopScale;
    final h = isMobile ? 113.0 : 158.0 * desktopScale;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final maxW = artworkRequestWidth(w, dpr, ArtworkShape.landscape);

    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? resolveSeriesLandscapeThumbnailUrl(item, imageApi, maxWidth: maxW)
        : null;

    final imageUrl =
        seriesThumbUrl ??
        (item.primaryImageTag != null
            ? imageApi.getPrimaryImageUrl(
                item.id,
                maxWidth: maxW,
                tag: item.primaryImageTag,
              )
            : null);

    if (imageUrl == null) return SizedBox(width: w, height: h);

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: imageUrl,
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: MediaFavoriteBadge(size: 24),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: MediaWatchedBadge(size: 24),
            ),
          if (showsProgressBar(item.playedPercentage))
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DetailMetadataRow extends StatelessWidget {
  final AggregatedItem item;
  final Map<String, dynamic>? selectedMediaSource;
  final List<AggregatedItem> episodes;
  final UpcomingEpisodeInfo? upcomingEpisode;
  final SeerrMediaDetailState? seerrStatus;

  /// When true, render only the file size and technical badges (no year, rating,
  /// runtime, seasons, status, ends-at or genres). Used by the Modern Details
  /// tab, where those fields already live in the hero metadata row.
  final bool technicalOnly;

  /// Trailing badges from elsewhere, laid out with the technical chips.
  final List<Widget> extraBadges;

  /// More entries for the first line, after the year, rating and runtime.
  final List<Widget> extraParts;

  /// Centers both lines on any screen, for a title block that's centered.
  final bool centered;

  const DetailMetadataRow({
    required this.item,
    this.selectedMediaSource,
    this.episodes = const [],
    this.upcomingEpisode,
    this.seerrStatus,
    this.technicalOnly = false,
    this.extraBadges = const [],
    this.extraParts = const [],
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    final style = theme.textTheme.bodySmall?.copyWith(
      color: AppColorScheme.onSurface,
      fontWeight: FontWeight.w700,
      shadows: _textShadows,
    );

    final showTech = prefs.effectiveDetailShowTechnicalDetails;
    final tech = showTech
        ? technicalDetailsFor(item, selectedMediaSource)
        : null;

    // No episode label, since the title already says which episode this is.
    final parts = technicalOnly
        ? <Widget>[]
        : detailMetadataWidgets(
            context,
            detailMetadataParts(
              item,
              prefs: prefs,
              locale: Localizations.localeOf(context).toString(),
              mediaSource: selectedMediaSource,
              episodes: episodes,
              upcoming: upcomingEpisode,
              seerr: seerrStatus,
            ),
            style: style,
            ratingBadge: (rating) => _badge(theme, rating),
            runtimeLabel: formatRuntimeShort,
            genreSeparator: ' \u2022 ',
          );

    parts.addAll(extraParts);

    if (tech?.formattedSize != null) {
      parts.add(Text(tech!.formattedSize!, style: style));
    }

    if (parts.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      separated.add(parts[i]);
      if (i < parts.length - 1) {
        separated.add(
          Text(
            ' \u2022 ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColorScheme.onBackground.withValues(alpha: 0.6),
              shadows: _textShadows,
            ),
          ),
        );
      }
    }

    final badges = tech?.badges ?? const <String>[];

    final center = centered || !_useDesktopDetailLayout(context);

    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: center ? WrapAlignment.center : WrapAlignment.start,
          spacing: 2,
          runSpacing: 4,
          children: separated,
        ),
        if (badges.isNotEmpty || extraBadges.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
              alignment: center ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: [
                ...badges.map(
                  (b) => DetailTechChip(b, fontWeight: FontWeight.w600),
                ),
                ...extraBadges,
              ],
            ),
          ),
      ],
    );
  }

  Widget _badge(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColorScheme.accent.withValues(alpha: 0.15),
        border: AppColorScheme.edgeGlow
            ? Border.fromBorderSide(
                ThemeRegistry.active.borders.chipBorder.copyWith(
                  color: AppColorScheme.accent,
                ),
              )
            : null,
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          shadows: _textShadows,
        ),
      ),
    );
  }
}

/// A technical detail such as a codec or a resolution, in an outlined chip.
class DetailTechChip extends StatelessWidget {
  final String label;
  final FontWeight? fontWeight;
  final List<Shadow>? shadows;

  const DetailTechChip(
    this.label, {
    super.key,
    this.fontWeight,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: AppColorScheme.edgeGlow
                ? AppColorScheme.accent.withValues(alpha: 0.7)
                : Colors.white.withValues(alpha: 0.3),
          ),
        ),
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          fontWeight: fontWeight,
          shadows: shadows,
        ),
      ),
    );
  }
}

/// The file size in bold followed by the technical chips, or null with
/// neither. [sizeSeparator] puts a dot between the size and the chips.
Widget? detailTechRow(
  BuildContext context,
  AggregatedItem item,
  Map<String, dynamic>? mediaSource, {
  bool sizeSeparator = false,
}) {
  final theme = Theme.of(context);
  final tech = technicalDetailsFor(item, mediaSource);
  final size = tech.formattedSize;
  final pieces = <Widget>[
    if (size != null)
      Text(
        size,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: 0.75),
          fontWeight: FontWeight.w700,
          shadows: _textShadows,
        ),
      ),
    if (sizeSeparator && size != null && tech.badges.isNotEmpty)
      Text(
        ' · ',
        style: theme.textTheme.bodySmall?.copyWith(
          color: AppColorScheme.onBackground.withValues(alpha: 0.6),
          shadows: _textShadows,
        ),
      ),
    for (final badge in tech.badges)
      DetailTechChip(badge, shadows: _textShadows),
  ];
  if (pieces.isEmpty) return null;

  return Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: 8,
    runSpacing: 6,
    children: pieces,
  );
}
