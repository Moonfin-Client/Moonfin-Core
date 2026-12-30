part of '../item_detail_screen.dart';

class _Backdrop extends StatelessWidget {
  final String? url;
  final double blurAmount;

  const _Backdrop({this.url, required this.blurAmount});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: FullscreenBackdropSwitcher(
        imageUrl: url,
        duration: BackgroundService.transitionDuration,
        imageBuilder: (imageUrl) => _blurredImage(imageUrl, blurAmount),
      ),
    );
  }

  Widget _blurredImage(String imageUrl, double blur) {
    final blurred = blur > 0;
    return BoundedNetworkImage(
      imageUrl: imageUrl,
      memCacheWidth: blurred
          ? BackgroundService.backdropBlurredDecodeWidth
          : BackgroundService.backdropMaxWidth,
      blurSigma: blurred ? GlassSettings.decorativeSigma(blur) : 0,
      priority: ImageFetchPriority.high,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}

class _GradientScrim extends StatelessWidget {
  const _GradientScrim();

  @override
  Widget build(BuildContext context) {
    final scrim = AppColorScheme.scrim;
    return IgnorePointer(
      child: BakedGradient(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            scrim.withAlpha(0xCC),
            scrim.withAlpha(0x66),
            scrim.withAlpha(0xCC),
          ],
          stops: const [0.0, 0.3, 1.0],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final Map<String, dynamic>? selectedMediaSource;
  final FocusNode? overviewFocusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapseBiography;

  const _HeaderSection({
    required this.viewModel,
    required this.prefs,
    this.selectedMediaSource,
    this.overviewFocusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapseBiography,
  });

  @override
  Widget build(BuildContext context) {
    final item = viewModel.item!;
    final imageApi = viewModel.imageApi;
    final isEpisode = item.type == 'Episode';
    final episodeCode = item.seasonEpisodeLabel(AppLocalizations.of(context));
    final useDesktopLayout = _useDesktopDetailLayout(context);
    final isMobile = !useDesktopLayout;
    final mediaType = item.rawData['MediaType'] as String?;
    final isMusicItem = item.type == 'Audio' || mediaType == 'Audio';
    final visibility = DetailSectionVisibility.of(prefs);
    final showLyrics =
        useDesktopLayout &&
        isMusicItem &&
        viewModel.lyrics.isNotEmpty &&
        visibility.shows(DetailSection.lyrics);
    final isCollection = item.type == 'BoxSet';
    final seerrStatus = seerrItemStatus(viewModel);
    final logo = isEpisode
        ? null
        : detailLogoRef(item, visibility, seriesLogoFor: const {});
    final origSubtitle =
        item.partOfBook ??
        detailOriginalTitleLine(prefs, item, hasLogo: logo != null);

    final infoColumn = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isEpisode && item.seriesName != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text(
                  item.seriesName!,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                    shadows: _textShadows,
                    fontSize: isMobile ? 14 : null,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (episodeCode != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: AppRadius.circular(12),
                    ),
                    child: Text(
                      episodeCode,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                AnimeMarkerBadge(seriesId: item.seriesId, episodeId: item.id),
              ],
            ),
          ),
        if (logo != null)
          Padding(
            padding: EdgeInsets.only(bottom: origSubtitle != null ? 6 : 12),
            // Sized ahead of the logo, so the text under it stays put when it
            // loads.
            child: SizedBox(
              height: isMobile ? 56 : 80,
              child: Align(
                alignment: isMobile
                    ? Alignment.bottomCenter
                    : Alignment.bottomLeft,
                child: LogoView(
                  imageUrl: imageApi.getLogoImageUrl(
                    logo.id,
                    maxWidth: isMobile ? 240 : 350,
                    tag: logo.tag,
                  ),
                  maxHeight: isMobile ? 56 : 80,
                  maxWidth: isMobile ? 240 : 350,
                ),
              ),
            ),
          )
        else
          Text(
            detailHeading(prefs, item),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: AppColorScheme.accentTitles
                  ? AppColorScheme.accent
                  : AppColorScheme.onBackground,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
              fontSize: isMobile ? 24 : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        if (origSubtitle != null) ...[
          const SizedBox(height: 4),
          OriginalTitleSubtitle(
            text: origSubtitle,
            fontSize: isMobile ? 14 : 16,
            textAlign: isMobile ? TextAlign.center : null,
            shadows: _textShadows,
          ),
        ],
        const SizedBox(height: 8),
        DetailMetadataRow(
          item: item,
          selectedMediaSource: selectedMediaSource,
          episodes: viewModel.episodes,
          upcomingEpisode: viewModel.upcomingEpisode,
          seerrStatus: seerrStatus,
        ),
        IncompleteRecordingDetailLine(
          itemId: item.id,
          textAlign: isMobile ? TextAlign.center : null,
        ),
        RecordedByDetailLine(
          item: item,
          textAlign: isMobile ? TextAlign.center : null,
        ),
        if (RatingsRow.forDetailScreen(
          item: item,
          extraRatings: viewModel.ratings,
          ratingPages: viewModel.ratingPages,
          prefs: prefs,
        )
            case final ratings?) ...[
          const SizedBox(height: 8),
          ratings,
        ],
        if (detailTagline(item, visibility) case final tagline?) ...[
          const SizedBox(height: 6),
          BidiText(
            tagline,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.accentTitles
                  ? AppColorScheme.accent
                  : AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontStyle: FontStyle.italic,
              shadows: _textShadows,
              fontSize: isMobile ? 13 : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        ],
        if (detailOverview(item, prefs, isSeerr: viewModel.isSeerrOnly)
            case final overview?) ...[
          const SizedBox(height: 8),
          _OverviewText(
            text: overview,
            focusNode: overviewFocusNode,
            onArrowUp: onArrowUp,
            onArrowDown: onArrowDown,
            onArrowLeft: onArrowLeft,
            onCollapse: onCollapseBiography,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.onBackground,
              shadows: _textShadows,
              height: 1.4,
              fontSize: isMobile ? 13 : null,
            ),
            textAlign: isMobile ? TextAlign.center : null,
          ),
          const SizedBox(height: 8),
        ],
      ],
    );

    final Widget? posterWidget = visibility.shows(DetailSection.poster)
        ? (isEpisode
              ? _EpisodeThumbnail(item: item, imageApi: imageApi)
              : DetailPosterImage(item: item, imageApi: imageApi))
        : null;

    final safeTop = MediaQuery.of(context).padding.top;

    if (isMobile) {
      return Padding(
        padding: EdgeInsets.fromLTRB(16, safeTop + 60, 16, 12),
        child: Column(
          children: [
            if (posterWidget != null) ...[
              posterWidget,
              const SizedBox(height: 16),
            ],
            infoColumn,
          ],
        ),
      );
    }

    if (showLyrics) {
      return Padding(
        padding: EdgeInsets.fromLTRB(48, safeTop + 80, 48, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (posterWidget != null) ...[
              posterWidget,
              const SizedBox(width: 32),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoColumn,
                  const SizedBox(height: 16),
                  _LyricsPanel(lyrics: viewModel.lyrics),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        48,
        safeTop + (isCollection ? 96 : 80),
        48,
        isCollection ? 0 : 16,
      ),
      child: Row(
        crossAxisAlignment: isCollection
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          Expanded(child: infoColumn),
          if (posterWidget != null) ...[
            const SizedBox(width: 32),
            posterWidget,
          ],
        ],
      ),
    );
  }
}

class _LyricsPanel extends StatelessWidget {
  final LyricsData lyrics;

  const _LyricsPanel({required this.lyrics});

  @override
  Widget build(BuildContext context) {
    final lines = lyrics.lines
        .map((line) => line.text.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);
    if (lines.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 280),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.32),
        borderRadius: AppRadius.circular(10),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: Colors.white.withValues(alpha: 0.14),
          ),
        ),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: Text(
            lines.join('\n'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              shadows: _textShadows,
            ),
          ),
        ),
      ),
    );
  }
}

class _DownloadedBadge extends StatefulWidget {
  final String itemId;
  const _DownloadedBadge({required this.itemId});

  @override
  State<_DownloadedBadge> createState() => _DownloadedBadgeState();
}

class _DownloadedBadgeState extends State<_DownloadedBadge> {
  bool _downloaded = false;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _check();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _check();

  Future<void> _check() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.itemId);
    if (mounted && available != _downloaded) {
      setState(() => _downloaded = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_downloaded) return const SizedBox.shrink();
    return Positioned(
      bottom: 8,
      left: 6,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50),
          borderRadius: AppRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.download_done,
              color: Colors.white,
              size: 12,
            ),
            const SizedBox(width: 3),
            Text(
              AppLocalizations.of(context).downloaded,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                overflow: TextOverflow.clip,
              ),
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
