part of '../item_detail_screen.dart';

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColorScheme.accentTitles
            ? AppColorScheme.accent
            : AppColorScheme.onBackground,
        fontWeight: FontWeight.bold,
        shadows: _textShadows,
        fontSize: _isCompact(context) ? 17 : null,
      ),
    );
  }
}

class DetailCastRow extends StatelessWidget {
  final List<Map<String, dynamic>> people;
  final ImageApi imageApi;
  final String? serverId;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final VoidCallback? onNavigateUp;

  const DetailCastRow({
    required this.people,
    required this.imageApi,
    this.serverId,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onNavigateUp,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final cardWidth = isMobile ? 80.0 : 100.0 * desktopScale;
    final avatarRadius = isMobile ? 35.0 : 45.0 * desktopScale;

    return SizedBox(
      height: ThemeRegistry.cinemaPresentation
          ? avatarRadius * 2 + 42 + MediaQuery.textScalerOf(context).scale(76)
          : isMobile ? 172 : 196 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        // The ring around each avatar adds the other 3.5.
        padding: const EdgeInsets.fromLTRB(
          4,
          _kDetailRowTopInset - 3.5,
          4,
          12,
        ),
        itemCount: people.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 12 : 16 * desktopScale),
        itemBuilder: (context, index) {
          final person = people[index];
          final name = person['Name'] as String? ?? '';
          final role = person['Role'] as String?;
          final personId = person['Id']?.toString();
          final tag = person['PrimaryImageTag'] as String?;

          final profilePath = person['ProfilePath'] as String?;
          String? imageUrl;
          if (personId != null && tag != null) {
            imageUrl = imageApi.getPrimaryImageUrl(
              personId,
              maxHeight: isMobile ? 140 : (200 * desktopScale).round(),
              tag: tag,
            );
          } else if (profilePath != null && profilePath.isNotEmpty) {
            imageUrl = '$seerrProfileBase$profilePath';
          }

          return _CastPersonCard(
            cardWidth: cardWidth,
            avatarRadius: avatarRadius,
            name: name,
            role: role,
            imageUrl: imageUrl,
            isMobile: isMobile,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onNavigateUp: onNavigateUp,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onTap: personId == null
                ? null
                : () => context.push(
                    // A person who only exists in Seerr has a TMDB id, which
                    // the library wouldn't know what to do with.
                    serverId == 'seerr'
                        ? Destinations.seerrPerson(personId)
                        : Destinations.item(personId, serverId: serverId),
                  ),
          );
        },
      ),
    );
  }
}

class _CastPersonCard extends StatefulWidget {
  final double cardWidth;
  final double avatarRadius;
  final String name;
  final String? role;
  final String? imageUrl;
  final bool isMobile;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback? onTap;
  final VoidCallback? onNavigateUp;

  const _CastPersonCard({
    required this.cardWidth,
    required this.avatarRadius,
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.isMobile,
    this.focusNode,
    this.onKeyEvent,
    this.onTap,
    this.onNavigateUp,
  });

  @override
  State<_CastPersonCard> createState() => _CastPersonCardState();
}

class _CastPersonCardState extends State<_CastPersonCard> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final isNavigationEvent =
              event is KeyDownEvent || event is KeyRepeatEvent;
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onNavigateUp != null) {
            widget.onNavigateUp!();
            return KeyEventResult.handled;
          }
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (widget.onTap != null && isActivateKey(event)) {
            widget.onTap!();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.cardWidth,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: ThemeRegistry.cinemaPresentation &&
                          MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 120),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.focusBorder.copyWith(
                        color: showFocusBorder
                            ? focusColor
                            : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                  ),
                  child: CircleAvatar(
                    radius: widget.avatarRadius,
                    backgroundColor: ThemeRegistry.cinemaPresentation
                        ? AppColorScheme.surfaceVariant
                        : Colors.white.withValues(alpha: 0.1),
                    backgroundImage: widget.imageUrl != null
                        ? offlineAwareImageProvider(widget.imageUrl!)
                        : null,
                    child: widget.imageUrl == null
                        ? AdaptiveIcon(
                            Icons.person,
                            color: Colors.white54,
                            size: widget.isMobile ? 24 : 32,
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColorScheme.accentTitles
                        ? AppColorScheme.accent
                        : AppColorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: widget.isMobile ? 11 : null,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (widget.role != null)
                  Text(
                    widget.role!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColorScheme.accentTitles
                          ? AppColorScheme.accentSecondary
                          : AppColorScheme.onSurface.withValues(alpha: 0.6),
                      fontSize: widget.isMobile ? 10 : 11,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DetailSimilarRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final ValueChanged<AggregatedItem>? onItemLongPress;
  final double? customCardWidth;
  final double? customHeight;

  const DetailSimilarRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
    this.customCardWidth,
    this.customHeight,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final titleColor =
        AppColorScheme.accentTitles ? AppColorScheme.accent : null;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth =
        customCardWidth ?? (isMobile ? 120.0 : 150.0 * desktopScale);
    final separatorWidth = isMobile ? 8.0 : 12 * desktopScale;
    var tallestCard = 0.0;
    for (final item in items) {
      final cardHeight = MediaCard.layoutHeight(
        context,
        width: cardWidth,
        aspectRatio: MediaCard.aspectRatioForType(item.type),
      );
      if (cardHeight > tallestCard) tallestCard = cardHeight;
    }

    return SizedBox(
      height: customHeight ?? _kDetailRowTopInset * 2 + tallestCard,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];
          final ar = MediaCard.aspectRatioForType(item.type);
          final isSeerrItem =
              item.id.startsWith('tmdb:') || item.serverId == 'seerr';
          return MediaCard(
            cinemaMotion: ThemeRegistry.cinemaPresentation,
            posterBadgeItemId: isSeerrItem ? null : item.id,
            title: item.name,
            titleColor: titleColor,
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : (item.rawData['PosterPath'] != null &&
                          (item.rawData['PosterPath'] as String).isNotEmpty
                      ? seerrImageUrl(
                          seerrPosterBase,
                          item.rawData['PosterPath'] as String,
                        )
                      : null),
            width: cardWidth,
            aspectRatio: ar,
            focusColor: focusColor,
            cardFocusExpansion: detailCardFocusExpansion,
            isFavorite: isSeerrItem ? false : item.isFavorite,
            isPlayed: isSeerrItem ? false : item.isPlayed,
            playedPercentage: isSeerrItem ? null : item.playedPercentage,
            watchedBehavior: isSeerrItem
                ? WatchedIndicatorBehavior.never
                : watchedBehavior,
            itemType: item.type,
            imageOverlays: [
              if (isSeerrItem)
                const Positioned(
                  top: 4,
                  right: 4,
                  child: SeerrBadge(size: 18),
                ),
            ],
            focusNode: index == 0 ? firstItemFocusNode : null,
            playItem: item,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: isSeerrItem || onItemLongPress == null
                ? null
                : () => onItemLongPress!(item),
            onTap: () {
              if (item.serverId == 'seerr') {
                final mediaType =
                    item.seerrMediaType ??
                    (item.type == 'Series' ? 'tv' : 'movie');
                final tmdbId = item.tmdbId;
                final targetId = (tmdbId != null && tmdbId.isNotEmpty)
                    ? tmdbId
                    : item.id.replaceAll(
                        RegExp(r'^tmdb:(?:movie:|tv:)?'),
                        '',
                      );
                context.push(
                  Destinations.seerrMedia(
                    targetId,
                    mediaType: mediaType,
                    title: item.name,
                  ),
                );
              } else {
                context.push(
                  Destinations.itemOrPhoto(
                    item.id,
                    serverId: item.serverId,
                    type: item.type,
                    channelId: item.channelId,
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

class DetailFeaturesRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const DetailFeaturesRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final accentTitles = AppColorScheme.accentTitles;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 140.0 : 170.0 * desktopScale;
    const padding = EdgeInsets.fromLTRB(0, _kDetailRowTopInset, 0, 4);

    var tallestCard = 0.0;
    for (final item in items) {
      final cardHeight = MediaCard.layoutHeight(
        context,
        width: cardWidth,
        aspectRatio: MediaCard.aspectRatioForType(item.type),
        hasSubtitle: item.subtitle?.isNotEmpty ?? false,
      );
      if (cardHeight > tallestCard) tallestCard = cardHeight;
    }

    return SizedBox(
      height: tallestCard + padding.vertical,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: padding,
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          return MediaCard(
            posterBadgeItemId: item.id,
            title: item.name,
            subtitle: item.subtitle,
            titleColor: accentTitles ? AppColorScheme.onSurface : null,
            subtitleColor: accentTitles
                ? AppColorScheme.accentSecondary.withValues(alpha: 0.85)
                : null,
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : null,
            width: cardWidth,
            aspectRatio: MediaCard.aspectRatioForType(item.type),
            focusColor: Color(prefs.get(UserPreferences.focusColor).colorValue),
            cardFocusExpansion: detailCardFocusExpansion,
            isFavorite: item.isFavorite,
            isPlayed: item.isPlayed,
            playedPercentage: item.playedPercentage,
            watchedBehavior: watchedBehavior,
            itemType: item.type,
            focusNode: index == 0 ? firstItemFocusNode : null,
            playItem: item,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: onItemLongPress != null
                ? () => onItemLongPress!(item)
                : null,
            onTap: () => context.push(
              Destinations.item(item.id, serverId: item.serverId),
            ),
          );
        },
      ),
    );
  }
}

class DetailChaptersRow extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final ValueChanged<Duration> onPlayFromChapter;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;

  /// A node for every card, for a page that keeps focus memory per card.
  final FocusNode Function(int index)? itemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const DetailChaptersRow({
    super.key,
    required this.item,
    required this.imageApi,
    required this.onPlayFromChapter,
    this.scrollController,
    this.firstItemFocusNode,
    this.itemFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final chapters = item.chapters;
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final chapterCardWidth = isMobile ? 220.0 : 280.0 * desktopScale;
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final chapterImageWidth = (chapterCardWidth * devicePixelRatio).ceil();
    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? resolveSeriesLandscapeThumbnailUrl(
            item,
            imageApi,
            maxWidth: chapterImageWidth,
          )
        : null;

    return SizedBox(
      height: isMobile ? 180 : 210 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: chapters.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          final ticks = chapter['StartPositionTicks'] as int? ?? 0;
          final position = Duration(microseconds: ticks ~/ 10);
          final name = (chapter['Name'] as String?)?.trim().isNotEmpty == true
              ? (chapter['Name'] as String)
              : AppLocalizations.of(context).chapterNumber(index + 1);
          final imageTag = chapter['ImageTag'] as String?;
          final chapterImageUrl =
              seriesThumbUrl ??
              imageApi.getChapterImageUrl(
                item.id,
                index: index,
                maxWidth: chapterImageWidth,
                tag: imageTag,
              );

          return _ChapterListCard(
            chapterName: name,
            chapterImageUrl: chapterImageUrl,
            chapterCardWidth: chapterCardWidth,
            isMobile: isMobile,
            position: position,
            focusNode:
                itemFocusNode?.call(index) ??
                (index == 0 ? firstItemFocusNode : null),
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onTap: () => onPlayFromChapter(position),
            formatDuration: _formatDuration,
          );
        },
      ),
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (h > 0) {
      return '$h:$m:$s';
    }
    return '${d.inMinutes}:$s';
  }
}

class _ChapterListCard extends StatefulWidget {
  final String chapterName;
  final String chapterImageUrl;
  final double chapterCardWidth;
  final bool isMobile;
  final Duration position;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback onTap;
  final String Function(Duration) formatDuration;

  const _ChapterListCard({
    required this.chapterName,
    required this.chapterImageUrl,
    required this.chapterCardWidth,
    required this.isMobile,
    required this.position,
    this.focusNode,
    this.onKeyEvent,
    required this.onTap,
    required this.formatDuration,
  });

  @override
  State<_ChapterListCard> createState() => _ChapterListCardState();
}

class _ChapterListCardState extends State<_ChapterListCard>
    with FocusStateMixin {
  String _normalizeTimeString(String s) {
    s = s.trim();
    final parts = s.split(':');
    if (parts.length == 2) {
      final m = int.tryParse(parts[0]);
      final sec = parts[1];
      if (m != null) return '$m:$sec';
    } else if (parts.length == 3) {
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final sec = parts[2];
      if (h != null && m != null) {
        if (h == 0) return '$m:$sec';
        return '$h:${m.toString().padLeft(2, '0')}:$sec';
      }
    }
    return s;
  }

  String _cleanChapterDisplay(
    String rawName,
    Duration position,
    String Function(Duration) formatDuration,
  ) {
    final lDuration = formatDuration(position);
    final normDuration = _normalizeTimeString(lDuration);

    final parts = rawName.split(RegExp(r'\s*-\s*'));
    final normalizedParts = parts.map(_normalizeTimeString).toList();

    final uniqueParts = <String>[];
    for (final part in normalizedParts) {
      if (part.isEmpty) continue;
      if (!uniqueParts.contains(part)) {
        uniqueParts.add(part);
      }
    }

    if (uniqueParts.isNotEmpty && uniqueParts.last == normDuration) {
      uniqueParts.removeLast();
    }

    if (uniqueParts.isEmpty) {
      return normDuration;
    }
    return '${uniqueParts.join(' - ')} - $normDuration';
  }

  @override
  Widget build(BuildContext context) {
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.chapterCardWidth,
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.circular(10),
                      border: showFocusBorder
                          ? Border.fromBorderSide(
                              ThemeRegistry.active.borders.focusBorder.copyWith(
                                color: focusColor,
                                width: 2,
                              ),
                            )
                          : Border.fromBorderSide(
                              ThemeRegistry.active.borders.cardBorder.copyWith(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: AppRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: AppRadius.circular(9),
                        child: SizedBox(
                          width: double.infinity,
                          child: Image.network(
                            widget.chapterImageUrl,
                            headers: serverImageHeaders,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.white.withValues(alpha: 0.08),
                              alignment: Alignment.center,
                              child: AdaptiveIcon(
                                Icons.movie,
                                size: widget.isMobile ? 22 : 26,
                                color: Colors.white.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _cleanChapterDisplay(
                    widget.chapterName,
                    widget.position,
                    widget.formatDuration,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
