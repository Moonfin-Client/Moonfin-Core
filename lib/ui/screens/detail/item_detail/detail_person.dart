part of '../item_detail_screen.dart';

class PersonHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final bool showBirthplace;

  const PersonHeader({
    required this.item,
    required this.imageApi,
    this.showBirthplace = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final avatarRadius = isMobile ? 60.0 : 80.0;
    final avatar = CircleAvatar(
      radius: avatarRadius,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      backgroundImage: imageUrl != null
          ? offlineAwareImageProvider(imageUrl)
          : null,
      child: imageUrl == null
          ? AdaptiveIcon(
              Icons.person,
              color: Colors.white54,
              size: isMobile ? 48 : 64,
            )
          : null,
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        Text(
          item.name,
          style:
              (isMobile
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.headlineLarge)
                  ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: _textShadows,
                  ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        const SizedBox(height: 8),
        PersonDates(item: item),
        if (showBirthplace && item.productionLocations.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
                shadows: _textShadows,
              ),
            ),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [avatar, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                avatar,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }
}

class PersonDates extends StatelessWidget {
  final AggregatedItem item;

  const PersonDates({required this.item});

  @override
  Widget build(BuildContext context) {
    final parts = personDateParts(
      item,
      AppLocalizations.of(context),
      locale: Localizations.localeOf(context).toString(),
    );
    if (parts.isEmpty) return const SizedBox.shrink();

    return Text(
      parts.join('  \u2022  '),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Colors.white.withValues(alpha: 0.7),
        shadows: _textShadows,
      ),
    );
  }
}

class PersonDatesVertical extends StatelessWidget {
  final AggregatedItem item;

  const PersonDatesVertical({required this.item});

  @override
  Widget build(BuildContext context) {
    final lines = personDateParts(
      item,
      AppLocalizations.of(context),
      locale: Localizations.localeOf(context).toString(),
    );
    if (lines.isEmpty) return const SizedBox.shrink();

    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Colors.white.withValues(alpha: 0.7),
      shadows: _textShadows,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: lines
          .map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(line, style: style, textAlign: TextAlign.center),
            ),
          )
          .toList(),
    );
  }
}

class ExpandableBiography extends StatefulWidget {
  final String text;
  final FocusNode? toggleFocusNode;
  final FocusNode? upTarget;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final VoidCallback? onCollapse;
  final TextStyle? style;
  final TextAlign? textAlign;

  static DateTime? lastCollapseTime;

  const ExpandableBiography({
    required this.text,
    this.toggleFocusNode,
    this.upTarget,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.onCollapse,
    this.style,
    this.textAlign,
  });

  @override
  State<ExpandableBiography> createState() => _ExpandableBiographyState();
}

class _ExpandableBiographyState extends State<ExpandableBiography> {
  bool _expanded = false;
  bool _focused = false;
  // Tracks the padding the toggle container puts around the text, so the
  // measurement runs against the width the text actually gets.
  static const double _contentHorizontalPadding = 12;
  final ScrollController _scrollbarController = ScrollController();

  @override
  void dispose() {
    _scrollbarController.dispose();
    super.dispose();
  }

  bool _handleUpWithoutToggle() {
    if (widget.onArrowUp != null) {
      widget.onArrowUp!();
      return true;
    }
    final upTarget = widget.upTarget;
    if (upTarget != null && upTarget.canRequestFocus) {
      upTarget.requestFocus();
      return true;
    }

    final navbarPosition = GetIt.instance<UserPreferences>().get(
      UserPreferences.navbarPosition,
    );
    if (navbarPosition != NavbarPosition.top) {
      return true;
    }

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      final scrollable = Scrollable.maybeOf(context);
      if (scrollable != null) {
        _animateScrollToTop(scrollable.position);
      }
      focusNavbar();
      return true;
    }

    return false;
  }

  bool _textOverflows(BoxConstraints constraints, TextStyle? style) {
    final maxWidth = constraints.maxWidth.isFinite
        ? (constraints.maxWidth - (_contentHorizontalPadding * 2)).clamp(
            0.0,
            double.infinity,
          )
        : constraints.maxWidth;
    if (maxWidth <= 0) {
      return false;
    }
    final limit =
        (GetIt.instance<UserPreferences>()
                .get(UserPreferences.desktopUiScale)
                .scaleFactor >=
            1.2)
        ? 2
        : 4;
    final tp = TextPainter(
      text: TextSpan(text: widget.text, style: style),
      maxLines: limit,
      textDirection: TextDirection.ltr,
      // UI scaling arrives as a text scaler, so measuring without it reads
      // short at the larger sizes and the text ends up clipped with no way to
      // expand it.
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: maxWidth);
    return tp.didExceedMaxLines;
  }

  bool _stepScrollDirect({required bool down}) {
    if (!_scrollbarController.hasClients) return false;
    final maxScroll = _scrollbarController.position.maxScrollExtent;
    final currentScroll = _scrollbarController.offset;
    if (down) {
      if (currentScroll < maxScroll) {
        _scrollbarController.animateTo(
          (currentScroll + 40.0).clamp(0.0, maxScroll),
          duration: const Duration(milliseconds: 80),
          curve: Curves.easeOut,
        );
        return true;
      }
    } else {
      if (currentScroll > 0.0) {
        _scrollbarController.animateTo(
          (currentScroll - 40.0).clamp(0.0, double.infinity),
          duration: const Duration(milliseconds: 80),
          curve: Curves.easeOut,
        );
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final style =
        widget.style ??
        Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.white.withValues(alpha: 0.9),
          shadows: _textShadows,
          height: 1.5,
        );
    final l10n = AppLocalizations.of(context);
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final overflows = _textOverflows(constraints, style);
        final canToggle = overflows;

        return Focus(
          focusNode: canToggle ? widget.toggleFocusNode : null,
          canRequestFocus: canToggle,
          skipTraversal: !canToggle,
          onFocusChange: (focused) {
            if (_focused != focused) {
              setState(() => _focused = focused);
            }
          },
          onKeyEvent: (_, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }

            final isBackKey =
                event.logicalKey == LogicalKeyboardKey.escape ||
                event.logicalKey == LogicalKeyboardKey.goBack ||
                event.logicalKey == LogicalKeyboardKey.browserBack ||
                event.logicalKey == LogicalKeyboardKey.gameButtonB ||
                event.logicalKey == LogicalKeyboardKey.backspace;
            if (_expanded && isBackKey) {
              setState(() {
                _expanded = false;
              });
              ExpandableBiography.lastCollapseTime = DateTime.now();
              widget.onCollapse?.call();
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              if (widget.onArrowLeft != null) {
                widget.onArrowLeft!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              if (widget.onArrowRight != null) {
                widget.onArrowRight!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowUp &&
                (!canToggle || !_expanded)) {
              return _handleUpWithoutToggle()
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowDown &&
                (!canToggle || !_expanded)) {
              if (widget.onArrowDown != null) {
                widget.onArrowDown!();
                return KeyEventResult.handled;
              }
            }

            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _stepScrollDirect(down: true);
              return KeyEventResult.handled;
            }
            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _stepScrollDirect(down: false);
              return KeyEventResult.handled;
            }
            if (canToggle && isActivateKey(event)) {
              setState(() => _expanded = !_expanded);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: canToggle
                ? () => setState(() => _expanded = !_expanded)
                : null,
            child: AnimatedSize(
              alignment: Alignment.topCenter,
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              child: Container(
                constraints: (canToggle && _expanded)
                    ? const BoxConstraints(maxHeight: 220.0)
                    : const BoxConstraints(),
                padding: canToggle ? const EdgeInsets.all(12) : EdgeInsets.zero,
                decoration: canToggle
                    ? BoxDecoration(
                        borderRadius: AppRadius.circular(12),
                        border: Border.all(
                          color: _focused
                              ? focusColor
                              : Colors.white.withValues(alpha: 0.08),
                          width: _focused ? 1.5 : 1.0,
                        ),
                        color: _focused
                            ? focusColor.withValues(alpha: 0.04)
                            : Colors.white.withValues(alpha: 0.02),
                      )
                    : const BoxDecoration(),
                child: _expanded
                    ? NotificationListener<ScrollNotification>(
                        onNotification: (notification) => true, // Stop bubbling
                        child: SingleChildScrollView(
                          controller: _scrollbarController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.text,
                                style: style,
                                textAlign: widget.textAlign,
                              ),
                              if (canToggle) ...[
                                const SizedBox(height: 8),
                                Text(
                                  l10n.showLess,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColorScheme.accent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.text,
                            style: style,
                            maxLines:
                                (GetIt.instance<UserPreferences>()
                                        .get(UserPreferences.desktopUiScale)
                                        .scaleFactor >=
                                    1.2)
                                ? 2
                                : 4,
                            overflow: TextOverflow.ellipsis,
                            textAlign: widget.textAlign,
                          ),
                          if (canToggle) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.readMore,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColorScheme.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The title and subtitle a person's credit card shows. An episode goes by its
/// show, with the episode under it.
({String title, String? subtitle}) filmographyLabels(AggregatedItem item) {
  if (item.type != 'Episode') {
    return (
      title: item.name,
      subtitle: item.personRole ?? item.productionYear?.toString(),
    );
  }
  final episode = switch ((item.parentIndexNumber, item.indexNumber)) {
    (final season?, final episode?) => 'S$season:E$episode',
    _ => null,
  };
  return (
    title: item.seriesName ?? item.name,
    subtitle: episode != null ? '$episode - ${item.name}' : item.name,
  );
}

class FilmographyRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const FilmographyRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final cardHeight = posterSize.portraitHeight.toDouble() * platformScale;

    // Check if the items are of type 'Episode' (landscape aspect ratio 16/9)
    final isEpisode = items.isNotEmpty && items.first.type == 'Episode';
    final cardAspectRatio = isEpisode ? 16 / 9 : 2 / 3;

    final cardWidth = isMobile
        ? (isEpisode ? 160.0 : 120.0)
        : cardHeight * cardAspectRatio;
    final descriptions = [
      for (final item in items) isEpisode ? detailOverview(item, prefs) : null,
    ];
    final descriptionHeight = descriptions.any((d) => d != null)
        ? MediaCard.descriptionHeight(context)
        : 0.0;
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile
            ? 240.0
            : cardHeight + (56 * metadataScale) + descriptionHeight);

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          final labels = filmographyLabels(item);

          return MediaCard(
            posterBadgeItemId: item.id,
            title: labels.title,
            subtitle: labels.subtitle,
            description: descriptions[index],
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : null,
            width: cardWidth,
            aspectRatio: cardAspectRatio,
            focusColor: Color(prefs.get(UserPreferences.focusColor).colorValue),
            cardFocusExpansion: detailCardFocusExpansion,
            isFavorite: item.isFavorite,
            isPlayed: item.isPlayed,
            playedPercentage: item.playedPercentage,
            watchedBehavior: watchedBehavior,
            itemType: item.type,
            focusNode: index == 0 ? firstFocusNode : null,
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

class SeerrAppearancesRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  /// Sizes the posters to match a row beside it rather than the Home poster
  /// size.
  final double? customCardWidth;

  const SeerrAppearancesRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
    this.customCardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final custom = customCardWidth;
    final cardHeight = custom != null
        ? custom * 1.5
        : posterSize.portraitHeight.toDouble() * platformScale;

    final cardWidth = custom ?? (isMobile ? 120.0 : cardHeight * (2 / 3));
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile ? 240.0 : cardHeight + (56 * metadataScale));
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final separatorWidth = isMobile ? 8.0 : 12 * desktopScale;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];

          return MediaCard(
            title: item.displayTitle,
            subtitle: item.character,
            imageUrl: item.posterPath != null
                ? seerrImageUrl(seerrPosterBase, item.posterPath!)
                : null,
            width: cardWidth,
            aspectRatio: 2 / 3,
            focusColor: focusColor,
            cardFocusExpansion: detailCardFocusExpansion,
            suppressFocusGlow: suppressFocusGlow,
            seerrMediaType: item.mediaType,
            seerrStatus: item.mediaInfo?.status,
            focusNode: index == 0 ? firstFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onTap: () {
              final mediaType = item.mediaType ?? 'movie';
              context.push(
                Destinations.seerrMedia(
                  item.id.toString(),
                  mediaType: mediaType,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class SeerrCrewCreditsRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const SeerrCrewCreditsRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final cardHeight = posterSize.portraitHeight.toDouble() * platformScale;

    final cardWidth = isMobile ? 120.0 : cardHeight * (2 / 3);
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile ? 240.0 : cardHeight + (56 * metadataScale));
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];

          return MediaCard(
            title: item.displayTitle,
            subtitle: item.job ?? item.department,
            imageUrl: item.posterPath != null
                ? 'https://image.tmdb.org/t/p/w342${item.posterPath}'
                : null,
            width: cardWidth,
            aspectRatio: 2 / 3,
            focusColor: focusColor,
            cardFocusExpansion: detailCardFocusExpansion,
            suppressFocusGlow: suppressFocusGlow,
            seerrMediaType: item.mediaType,
            seerrStatus: item.mediaInfo?.status,
            focusNode: index == 0 ? firstFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onTap: () {
              final mediaType = item.mediaType ?? 'movie';
              context.push(
                Destinations.seerrMedia(
                  item.id.toString(),
                  mediaType: mediaType,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _PersonDisplaySettingsDialog extends StatefulWidget {
  final UserPreferences prefs;

  const _PersonDisplaySettingsDialog({required this.prefs});

  @override
  State<_PersonDisplaySettingsDialog> createState() =>
      _PersonDisplaySettingsDialogState();
}

class _PersonDisplaySettingsDialogState
    extends State<_PersonDisplaySettingsDialog> {
  late String _sortOption;
  late bool _groupItems;
  DateTime? _lastTapTime;

  @override
  void initState() {
    super.initState();
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  void didUpdateWidget(covariant _PersonDisplaySettingsDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final dividerColor = onSurface.withValues(alpha: 0.12);
    final sectionColor = onSurface.withValues(alpha: 0.72);
    final dialogWidth = (MediaQuery.sizeOf(context).width - 32).clamp(
      280.0,
      380.0,
    );

    return Dialog(
      backgroundColor: AppColorScheme.surface.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.circular(20),
        side: ThemeRegistry.active.borders.chipBorder.copyWith(
          color: onSurface.withValues(alpha: 0.18),
        ),
      ),
      child: SizedBox(
        width: dialogWidth,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.displayOptions,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: onSurface,
                ),
              ),
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.sortBy,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _radioTile(
              label: l10n.settingsAlphabetical,
              selected: _sortOption == 'alphabetical',
              onTap: () => _updateSort('alphabetical'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateAscending,
              selected: _sortOption == 'releaseDateAsc',
              onTap: () => _updateSort('releaseDateAsc'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateDescending,
              selected: _sortOption == 'releaseDateDesc',
              onTap: () => _updateSort('releaseDateDesc'),
              accent: accent,
              onSurface: onSurface,
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.groupContributions,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _checkboxTile(
              label: l10n.groupMultipleRoles,
              checked: _groupItems,
              onTap: () => _updateGroup(!_groupItems),
              accent: accent,
              onSurface: onSurface,
            ),
          ],
        ),
      ),
    );
  }

  bool _shouldThrottleTap() {
    final now = DateTime.now();
    if (_lastTapTime != null &&
        now.difference(_lastTapTime!) < const Duration(milliseconds: 300)) {
      return true;
    }
    _lastTapTime = now;
    return false;
  }

  void _updateSort(String option) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _sortOption = option;
    });
    widget.prefs.set(UserPreferences.personPageSortOption, option);
  }

  void _updateGroup(bool value) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _groupItems = value;
    });
    widget.prefs.set(UserPreferences.personPageGroupItems, value);
  }

  Widget _radioTile({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    Color? accent,
    required Color onSurface,
  }) {
    final effectiveAccent = accent ?? AppColorScheme.accent;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: selected
                        ? effectiveAccent
                        : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: selected ? effectiveAccent : Colors.transparent,
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: selected
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkboxTile({
    required String label,
    required bool checked,
    required VoidCallback onTap,
    required Color accent,
    required Color onSurface,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(4),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: checked ? accent : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: checked ? accent : Colors.transparent,
              ),
              child: checked
                  ? Center(
                      child: Text(
                        '✓',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: checked
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef PersonDisplaySettingsDialog = _PersonDisplaySettingsDialog;
