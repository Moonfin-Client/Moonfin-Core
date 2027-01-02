import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteController, TvRemoteTouchEvent, TvRemoteTouchPhase;
import 'package:moonfin_design/moonfin_design.dart';

import 'seerr/seerr_media_type_badge.dart';
import 'focus/cinema_card_motion.dart';
import '../theme/cinema_typography.dart';
import '../../data/models/aggregated_item.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/preference_constants.dart';
import '../../util/artwork_request_size.dart';
import '../../util/platform_detection.dart';
import '../../util/tv_ui_scale.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/key_event_utils.dart';
import '../../util/item_watch_state.dart';
import '../../util/focus/scroll_utils.dart';
import 'anime_marker_badge.dart';
import 'bidi_text.dart';
import 'bounded_network_image.dart';
import 'focus/context_action.dart';
import 'focus/glass_focus_halo.dart';
import 'marquee_text.dart';
import 'live_tv/incomplete_recording.dart';
import 'media_badge.dart';
import 'poster_badges.dart';
import 'seerr/seerr_status_dot.dart';
import '../mixins/focus_state_mixin.dart';

class MediaCard extends StatefulWidget {
  /// How much a focused card grows. It grows from the bottom of its artwork,
  /// so all of the extra height lands above it and half the extra width past
  /// each side. A layout that packs cards against a clip boundary or each
  /// other has to leave that much room or the focused card loses its edges.
  ///
  /// A television gets the larger pop because it's read from across a room.
  /// Every television lays out on the same canvas, so which television it is
  /// doesn't come into it. A theme's own card focus scale replaces both.
  static double get focusScale =>
      AppColorScheme.cardFocusScale ?? (PlatformDetection.isTV ? 1.12 : 1.05);

  /// How much room to leave beside a card of [extent] so a focused one keeps
  /// its edges.
  ///
  /// Cards paint in the order they are laid out, so the one after the focused
  /// card covers whatever the growth pushed into the gap. Wide artwork grows
  /// by the same fraction of a much larger number, so a gap that suits a
  /// poster does not suit a banner.
  static double focusGap(double extent, {double minimum = 12.0}) =>
      minimum + (extent * (focusScale - 1) / 2);

  /// How far a focused card grows above artwork [imageHeight] tall, which is
  /// the room a row or grid leaves over its cards.
  static double focusHeadroom(double imageHeight, {required bool expansion}) =>
      expansion && !PlatformDetection.useMobileUi
      ? imageHeight * (focusScale - 1)
      : 0;

  /// How far a focused card's ring reaches past its artwork. A grid that clips
  /// at its top edge needs this on top of [focusHeadroom].
  static double get focusRingOutset => PlatformDetection.useMobileUi
      ? 0
      : _CardImage._focusRingInset * focusScale;

  /// The widest decode a card of this shape ever holds, in physical pixels.
  ///
  /// Public so a prefetch of a card's image uses the same cap the card does.
  /// A prefetch capped differently lands under a different cache key and the
  /// card decodes the image a second time.
  ///
  /// 960 and 640 at the 2x phone cap, scaled with the density cap so a 4K TV
  /// can hold the wide banners and thumbs it requests.
  static int decodeMaxWidthFor(double aspectRatio) =>
      ((aspectRatio > 1.2 ? 480 : 320) * artworkDevicePixelRatioCap()).round();

  static const double _labelGap = 6;

  static TextStyle _labelBaseStyle(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);

  static double _titleFontSize(TextStyle base) => (base.fontSize ?? 12) + 1.0;

  static double _lineHeight(TextScaler scaler, TextStyle style) =>
      (scaler.scale(style.fontSize ?? 12) * (style.height ?? 1.2)) + 2;

  /// How tall a titled card of [width] lays out, so a row can fit the cards it
  /// holds. Assumes a card that isn't a banner and takes its subtitle as a
  /// plain string.
  ///
  /// Focus growth isn't counted, since a titled card grows upward from the
  /// bottom of its artwork and its bottom edge stays put.
  static double layoutHeight(
    BuildContext context, {
    required double width,
    required double aspectRatio,
    bool hasSubtitle = false,
  }) {
    return width / aspectRatio + labelHeight(context, hasSubtitle: hasSubtitle);
  }

  /// Space below the artwork for the gap, title and optional plain subtitle.
  /// Uses the same text metrics as the card, including accessibility scaling.
  static double labelHeight(BuildContext context, {bool hasSubtitle = false}) {
    final scaler = MediaQuery.textScalerOf(context);
    final base = _labelBaseStyle(context);
    var height = _labelGap;
    height += _lineHeight(
      scaler,
      base.copyWith(fontSize: _titleFontSize(base)),
    );
    if (hasSubtitle) height += _lineHeight(scaler, base);
    return height;
  }

  /// How much taller a card grows for a [description].
  static double descriptionHeight(BuildContext context) =>
      2 *
      _lineHeight(MediaQuery.textScalerOf(context), _labelBaseStyle(context));

  final String? title;
  final String? subtitle;
  final Widget? subtitleWidget;

  /// Up to two lines under the subtitle, such as an episode's overview.
  final String? description;
  final String? imageUrl;

  /// Drawn in place of [imageUrl], for a card that paints its own artwork.
  final Widget? art;

  /// Drawn when [imageUrl] fails to load, instead of an icon for the type.
  final Widget? errorArt;
  final double width;
  final double aspectRatio;
  final VoidCallback? onTap;
  final VoidCallback? onPressStart;
  final VoidCallback? onPressEnd;
  final VoidCallback? onFocus;
  final VoidCallback? onFocusLost;
  final VoidCallback? onHoverStart;
  final VoidCallback? onHoverEnd;
  final VoidCallback? onLongPress;
  final bool cinemaLibrary;
  /// Cinema home rails share motion without adding library-only controls.
  final bool cinemaMotion;
  final bool isFavorite;
  final bool isPlayed;
  final int? unplayedCount;
  final double? playedPercentage;
  final WatchedIndicatorBehavior watchedBehavior;
  final String? itemType;
  final String? seerrMediaType;
  final int? seerrStatus;
  final Color? focusColor;
  final bool cardFocusExpansion;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  /// The title the remote's Play button starts while this card has focus.
  final AggregatedItem? playItem;
  final bool? externalIsFocused;
  final bool autofocus;
  final bool suppressImageFocusBorder;
  final Color? titleColor;
  final Color? subtitleColor;
  final bool isGenreFallback;

  /// Shows the whole image inside the card instead of filling the card and
  /// cropping it.
  final bool fitImage;

  /// Puts the title and subtitle on one line, which is what the very wide
  /// banner artwork has room for. The caller sets this rather than having the
  /// card guess from [aspectRatio].
  final bool isBanner;

  /// Off hides the title and subtitle under the artwork. The title still
  /// labels a card that has no artwork.
  final bool showLabel;

  /// Gives the label the classic home rows' larger type and spacing.
  final bool classicHomeLabel;

  /// Keeps a focused card's top edge still, so it grows down and its labels
  /// slide down with it.
  final bool focusGrowsDown;

  /// The item behind the subbed/dubbed pill. Set only for standalone items such as
  /// movies, which have no series to inherit a verdict from.
  final String? animeMarkerItemId;

  /// The item behind the admin's poster badges, such as VFQ. Set only for the server's
  /// own items: a Seerr card's id is a TMDB id, which the server could mistake for one
  /// of its own.
  final String? posterBadgeItemId;

  /// The item behind the Incomplete badge, for cards that can show a Live TV
  /// recording. The badge draws nothing unless the item is incomplete.
  final String? recordingItemId;

  /// Extra widgets layered over the poster image (inside its clip), e.g.
  /// format badges. Position each with [Positioned].
  final List<Widget> imageOverlays;

  /// Like [imageOverlays], but drawn under the badges.
  final List<Widget> imageUnderlays;

  /// The image's own aspect ratio, for a card that changes width while it
  /// keeps the same image. The image then decodes at the size it fills at
  /// that ratio, so its cache key holds still instead of stepping with the
  /// width, which would blank it while each new size decoded.
  final double? imageSourceAspectRatio;

  /// Set when an [imageOverlays] entry occupies the top-left corner so the
  /// favorite heart shifts down, like it does for the Seerr badge.
  final bool overlayOccupiesTopLeft;

  /// Drawn at the bottom left, above the progress bar. The admin's labels move
  /// up to make room for it, or go when the card is too short for that.
  final Widget? bottomBadge;

  const MediaCard({
    super.key,
    this.title,
    this.subtitle,
    this.subtitleWidget,
    this.description,
    this.imageUrl,
    this.art,
    this.errorArt,
    this.width = 150,
    this.aspectRatio = 2 / 3,
    this.onTap,
    this.onPressStart,
    this.onPressEnd,
    this.onFocus,
    this.onFocusLost,
    this.onHoverStart,
    this.onHoverEnd,
    this.onLongPress,
    this.cinemaLibrary = false,
    this.cinemaMotion = false,
    this.isFavorite = false,
    this.isPlayed = false,
    this.unplayedCount,
    this.playedPercentage,
    this.watchedBehavior = WatchedIndicatorBehavior.always,
    this.itemType,
    this.seerrMediaType,
    this.seerrStatus,
    this.focusColor,
    this.cardFocusExpansion = true,
    this.focusNode,
    this.onKeyEvent,
    this.playItem,
    this.externalIsFocused,
    this.autofocus = false,
    this.suppressImageFocusBorder = false,
    this.titleColor,
    this.subtitleColor,
    this.imageOverlays = const [],
    this.imageUnderlays = const [],
    this.imageSourceAspectRatio,
    this.overlayOccupiesTopLeft = false,
    this.bottomBadge,
    this.isGenreFallback = false,
    this.fitImage = false,
    this.isBanner = false,
    this.showLabel = true,
    this.classicHomeLabel = false,
    this.focusGrowsDown = false,
    this.animeMarkerItemId,
    this.posterBadgeItemId,
    this.recordingItemId,
  });

  /// The genre name grows with the card, so it reads well both on a poster
  /// and on a focused thumbnail. Long names shrink to fit.
  static const _genreLabelRatio = 14 / 200;
  static const _genreLabelMinSize = 14.0;
  static const _genreLabelMaxSize = 24.0;

  /// The Seerr genre rows draw their own label and call this, so both come out
  /// the same size.
  static double genreLabelFontSize(double cardWidth) =>
      (cardWidth * _genreLabelRatio).clamp(
        _genreLabelMinSize,
        _genreLabelMaxSize,
      );

  /// Letter spacing grows with the text.
  static double genreLabelLetterSpacing(double fontSize) => fontSize * 0.18;

  static IconData iconForType(String? type) {
    switch (type) {
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        return Icons.folder_rounded;
      case 'Series':
        return Icons.tv;
      case 'Season':
        return Icons.format_list_numbered;
      case 'Movie':
        return Icons.movie;
      case 'Episode':
      case 'Video':
      case 'MusicVideo':
        return Icons.play_circle_outline;
      case 'Audio':
        return Icons.music_note;
      case 'MusicAlbum':
        return Icons.album;
      case 'MusicArtist':
      case 'Person':
        return Icons.person;
      case 'Photo':
        return Icons.photo;
      case 'PhotoAlbum':
        return Icons.photo_library;
      case 'BoxSet':
        return Icons.collections_bookmark;
      case 'Playlist':
        return Icons.playlist_play;
      case 'Book':
        return Icons.book;
      case 'AudioBook':
        return Icons.headphones;
      case 'BookSeries':
        return Icons.collections_bookmark;
      default:
        return Icons.movie;
    }
  }

  static double aspectRatioForType(String? type) {
    switch (type) {
      case 'Episode':
      case 'Program':
      case 'Recording':
      case 'Video':
      case 'MusicVideo':
        return 16 / 9;
      case 'MusicAlbum':
      case 'Audio':
      case 'MusicArtist':
      case 'Playlist':
      case 'Person':
        return 1;
      default:
        return 2 / 3;
    }
  }

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void initState() {
    super.initState();
    _addFocusListener();
  }

  @override
  void didUpdateWidget(covariant MediaCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      _removeFocusListener(oldWidget.focusNode);
      _addFocusListener();
    }
  }

  @override
  void dispose() {
    _removeFocusListener(widget.focusNode);
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _addFocusListener() {
    widget.focusNode?.addListener(_onFocusNodeChanged);
  }

  void _removeFocusListener(FocusNode? node) {
    node?.removeListener(_onFocusNodeChanged);
  }

  void _onFocusNodeChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  /// Title and subtitle on one line, which is the shape banner artwork wants.
  /// A rich [MediaCard.subtitleWidget] can't be inlined here, so the caller
  /// renders it below instead, the same precedence the taller cards use.
  Widget _bannerLabel({
    required TextStyle titleStyle,
    required TextStyle subtitleStyle,
    required bool showMarquee,
  }) {
    const separator = '  •  ';
    final inlineSubtitle =
        widget.subtitleWidget == null &&
            widget.subtitle != null &&
            widget.subtitle!.isNotEmpty
        ? widget.subtitle
        : null;
    // Both branches share these spans so the subtitle keeps its own style
    // once the card is focused and the text starts scrolling.
    final spans = <InlineSpan>[
      TextSpan(text: widget.title!),
      if (inlineSubtitle != null) ...[
        TextSpan(text: separator, style: subtitleStyle),
        TextSpan(text: inlineSubtitle, style: subtitleStyle),
      ],
    ];
    return showMarquee
        ? MarqueeText(
            text: inlineSubtitle != null
                ? '${widget.title}$separator$inlineSubtitle'
                : widget.title!,
            style: titleStyle,
            spans: spans,
          )
        : BidiText.rich(
            TextSpan(style: titleStyle, children: spans),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          );
  }

  @override
  Widget build(BuildContext context) {
    final accentTitles = AppColorScheme.accentTitles;
    final glow = ThemeRegistry.active.textGlow.isNotEmpty;
    final classic = widget.classicHomeLabel;
    final baseTextStyle = MediaCard._labelBaseStyle(context);
    final subtitleColor =
        widget.subtitleColor ??
        (accentTitles
            ? AppColorScheme.accentSecondary
            : classic
            ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65)
            : Theme.of(context).colorScheme.onSurface.withAlpha(153));
    final cinema = widget.cinemaLibrary || widget.cinemaMotion;
    final baseTitleStyle = baseTextStyle.copyWith(
      color:
          widget.titleColor ??
          (accentTitles ? AppColorScheme.accent : AppColorScheme.onSurface),
      fontWeight: classic ? FontWeight.w600 : FontWeight.bold,
      fontSize: classic
          ? tvPx(22)
          : MediaCard._titleFontSize(baseTextStyle),
      height: classic ? 30 / 22 : null,
      shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
    );
    final titleStyle = cinema
        ? cinemaTitleStyle(baseTitleStyle, widget.title ?? '')!
        : baseTitleStyle;
    final subtitleStyle = baseTextStyle.copyWith(
      color: subtitleColor,
      fontSize: classic ? tvPx(20) : null,
      fontWeight: glow
          ? FontWeight.w600
          : (classic ? FontWeight.w400 : null),
      height: classic ? 28 / 20 : null,
      shadows: glow
          ? const [
              Shadow(blurRadius: 4, color: Colors.black),
              Shadow(blurRadius: 6, color: Colors.black87),
            ]
          : const [Shadow(blurRadius: 4, color: Colors.black54)],
    );
    final textScaler = MediaQuery.textScalerOf(context);
    // The classic home label takes its line heights straight from the canvas.
    double lineHeight(TextStyle style) => classic
        ? textScaler.scale(style.fontSize!) * style.height!
        : MediaCard._lineHeight(textScaler, style);
    final titleLineHeight = lineHeight(titleStyle);
    final subtitleLineHeight = lineHeight(subtitleStyle);
    final labelGap = classic ? tvPx(16) : MediaCard._labelGap;
    final externallyDriven = widget.externalIsFocused != null;
    final hasNodeFocus = widget.focusNode?.hasFocus ?? false;
    final effectiveFocused = externallyDriven
        ? (widget.externalIsFocused! || hovered)
        : (focused || hasNodeFocus);
    final reducedMotion = cinema && MediaQuery.disableAnimationsOf(context);
    final showMarquee = !reducedMotion && (hovered || effectiveFocused);
    final cardActive =
        widget.cardFocusExpansion &&
        (externallyDriven ? effectiveFocused : showFocusBorder);
    final focusCurve = cinema
        ? Curves.easeOutBack
        : PlatformDetection.isAppleTV
        ? Curves.easeOutCubic
        : Curves.linear;
    final inner = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => widget.onPressStart?.call(),
      onTapUp: (_) => widget.onPressEnd?.call(),
      onTapCancel: widget.onPressEnd,
      onTap: widget.onTap,
      onLongPressStart: (_) {
        widget.onPressEnd?.call();
        widget.onLongPress?.call();
      },
      onSecondaryTap: widget.onLongPress == null
          ? null
          : () => widget.onLongPress!(),
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, cardConstraints) {
            final cardWidth = cardConstraints.maxWidth.isFinite
                ? cardConstraints.maxWidth
                : (widget.width.isFinite ? widget.width : 150.0);
            final imageHeight = cardWidth / widget.aspectRatio;
            final card = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _withTvParallax(
                  active: cardActive,
                  child: AnimatedScale(
                    scale: cinema
                        ? (cardActive && !reducedMotion ? 1.04 : 1.0)
                        : (cardActive ? MediaCard.focusScale : 1.0),
                    duration: cinema
                        ? (reducedMotion
                            ? Duration.zero
                            : const Duration(milliseconds: 280))
                        : navigationAnimationDuration,
                    curve: focusCurve,
                    alignment: (widget.showLabel && widget.title != null) ||
                            widget.cardFocusExpansion
                        ? Alignment.bottomCenter
                        : Alignment.center,
                    child: _withCinemaClearance(_CardImage(
                      cinemaLibrary: widget.cinemaLibrary,
                      cinemaOverflow: widget.cinemaLibrary ? widget.onLongPress : null,
                      imageUrl: widget.imageUrl,
                      art: widget.art,
                      errorArt: widget.errorArt,
                      title: widget.title,
                      aspectRatio: widget.aspectRatio,
                      height: imageHeight,
                      isFavorite: widget.isFavorite,
                      isPlayed: widget.isPlayed,
                      unplayedCount: widget.unplayedCount,
                      playedPercentage: widget.playedPercentage,
                      watchedBehavior: widget.watchedBehavior,
                      focused: effectiveFocused,
                      hovered: hovered,
                      focusColor: widget.focusColor,
                      suppressFocusBorder: widget.suppressImageFocusBorder,
                      isCircular: widget.itemType == 'Person',
                      itemType: widget.itemType,
                      seerrMediaType: widget.seerrMediaType,
                      seerrStatus: widget.seerrStatus,
                      imageOverlays: widget.imageOverlays,
                      imageUnderlays: widget.imageUnderlays,
                      imageSourceAspectRatio: widget.imageSourceAspectRatio,
                      overlayOccupiesTopLeft: widget.overlayOccupiesTopLeft,
                      bottomBadge: widget.bottomBadge,
                      animeMarkerItemId: widget.animeMarkerItemId,
                      posterBadgeItemId: widget.posterBadgeItemId,
                      recordingItemId: widget.recordingItemId,
                      isGenreFallback: widget.isGenreFallback,
                      fitImage: widget.fitImage,
                    )),
                  ),
                ),
                if (widget.showLabel && widget.isBanner) ...[
                  if (widget.title != null) ...[
                    SizedBox(height: labelGap),
                    SizedBox(
                      height: titleLineHeight,
                      width: cardWidth,
                      child: _bannerLabel(
                        titleStyle: titleStyle,
                        subtitleStyle: subtitleStyle,
                        showMarquee: showMarquee,
                      ),
                    ),
                  ],
                  if (widget.subtitleWidget != null) ...[
                    SizedBox(height: widget.title != null ? 2 : 6),
                    widget.subtitleWidget!,
                  ],
                ] else if (widget.showLabel) ...[
                  if (widget.title != null) ...[
                    SizedBox(height: labelGap),
                    SizedBox(
                      height: titleLineHeight,
                      width: cardWidth,
                      child: showMarquee
                          ? MarqueeText(
                              text: widget.title!,
                              style: titleStyle,
                            )
                          : BidiText(
                              widget.title!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: titleStyle,
                            ),
                    ),
                  ],
                  if (widget.subtitleWidget != null) ...[
                    SizedBox(height: widget.title != null ? 2 : 6),
                    widget.subtitleWidget!,
                  ] else if (widget.subtitle != null &&
                      widget.subtitle!.isNotEmpty)
                    SizedBox(
                      height: subtitleLineHeight,
                      width: cardWidth,
                      child: showMarquee
                          ? MarqueeText(
                              text: widget.subtitle!,
                              style: subtitleStyle,
                            )
                          : BidiText(
                              widget.subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: subtitleStyle,
                            ),
                    ),
                  if (widget.description != null)
                    SizedBox(
                      width: cardWidth,
                      child: BidiText(
                        widget.description!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: subtitleStyle,
                      ),
                    ),
                ],
              ],
            );
            if (!widget.focusGrowsDown) return card;
            // The artwork scales up from its bottom edge, so moving the whole
            // card down by that growth on the same curve holds its top still.
            final growth = cardActive && !reducedMotion
                ? imageHeight * ((cinema ? 1.04 : MediaCard.focusScale) - 1)
                : 0.0;
            return TweenAnimationBuilder<double>(
              tween: Tween(end: growth),
              duration: cinema
                  ? (reducedMotion ? Duration.zero : const Duration(milliseconds: 280))
                  : navigationAnimationDuration,
              curve: focusCurve,
              builder: (context, dy, child) =>
                  Transform.translate(offset: Offset(0, dy), child: child),
              child: card,
            );
          },
        ),
      ),
    );

    final mouseRegion = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setHovered(true);
        widget.onHoverStart?.call();
      },
      onExit: (_) {
        setHovered(false);
        widget.onHoverEnd?.call();
      },
      child: externallyDriven
          ? inner
          : Focus(
              focusNode: widget.focusNode,
              autofocus: widget.autofocus,
              onKeyEvent: (node, event) {
                if (handlePlayKey(context, widget.playItem, event)) {
                  return KeyEventResult.handled;
                }
                if (widget.onLongPress != null) {
                  final handlerResult = _selectKeyHandler.handleKeyEvent(
                    event,
                    onTap: () => widget.onTap?.call(),
                    onLongPress: () => widget.onLongPress?.call(),
                  );
                  if (handlerResult != KeyEventResult.ignored) {
                    return handlerResult;
                  }
                } else if (event is KeyDownEvent &&
                    event.logicalKey.isSelectKey) {
                  widget.onTap?.call();
                  return KeyEventResult.handled;
                }
                return widget.onKeyEvent?.call(node, event) ??
                    KeyEventResult.ignored;
              },
              onFocusChange: (hasFocus) {
                setFocused(hasFocus);
                if (hasFocus) {
                  widget.onFocus?.call();
                } else {
                  widget.onFocusLost?.call();
                }
              },
              child: inner,
            ),
    );

    return SizedBox(
      width: widget.width,
      child: cinema
          ? CinemaCardMotion(active: cardActive, child: mouseRegion)
          : mouseRegion,
    );
  }

  Widget _withCinemaClearance(Widget child) =>
      widget.cinemaLibrary && widget.cardFocusExpansion
          ? FractionallySizedBox(widthFactor: 0.96, child: child)
          : child;

  Widget _withTvParallax({required bool active, required Widget child}) {
    if (widget.cinemaLibrary || widget.cinemaMotion ||
        !PlatformDetection.isAppleTV) return child;
    return _TvFocusParallax(active: active, child: child);
  }
}

class _TvFocusParallax extends StatefulWidget {
  final bool active;
  final Widget child;

  const _TvFocusParallax({required this.active, required this.child});

  @override
  State<_TvFocusParallax> createState() => _TvFocusParallaxState();
}

class _TvFocusParallaxState extends State<_TvFocusParallax>
    with SingleTickerProviderStateMixin {
  static const double _maxAngle = 0.10;
  static const double _ease = 0.18;

  late final _ticker = createTicker(_onTick);
  final ValueNotifier<Offset> _tilt = ValueNotifier<Offset>(Offset.zero);
  Offset _target = Offset.zero;
  bool _listening = false;

  @override
  void initState() {
    super.initState();
    if (widget.active) _attach();
  }

  @override
  void didUpdateWidget(_TvFocusParallax oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) {
      _attach();
    } else if (!widget.active && oldWidget.active) {
      _detach();
    }
  }

  @override
  void dispose() {
    _detach();
    _ticker.dispose();
    _tilt.dispose();
    super.dispose();
  }

  void _attach() {
    if (_listening) return;
    _listening = true;
    TvRemoteController.instance.addRawListener(_onTouch);
  }

  void _detach() {
    if (_listening) {
      TvRemoteController.instance.removeRawListener(_onTouch);
      _listening = false;
    }
    _target = Offset.zero;
    _startTicker();
  }

  void _onTouch(TvRemoteTouchEvent event) {
    if (!widget.active) return;
    switch (event.phase) {
      case TvRemoteTouchPhase.started:
      case TvRemoteTouchPhase.move:
      case TvRemoteTouchPhase.loc:
        _target = Offset(event.x.clamp(-1.0, 1.0), event.y.clamp(-1.0, 1.0));
        _startTicker();
      case TvRemoteTouchPhase.ended:
      case TvRemoteTouchPhase.cancelled:
        _target = Offset.zero;
        _startTicker();
      case TvRemoteTouchPhase.clickStart:
      case TvRemoteTouchPhase.clickEnd:
        break;
    }
  }

  void _startTicker() {
    if (!_ticker.isActive) _ticker.start();
  }

  void _onTick(Duration _) {
    final next = Offset.lerp(_tilt.value, _target, _ease)!;
    if (_target == Offset.zero && next.distance < 0.002) {
      _tilt.value = Offset.zero;
      _ticker.stop();
      return;
    }
    _tilt.value = next;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Offset>(
      valueListenable: _tilt,
      child: widget.child,
      builder: (context, tilt, child) {
        if (tilt == Offset.zero) return child!;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(tilt.dx * _maxAngle)
            ..rotateX(-tilt.dy * _maxAngle),
          child: child,
        );
      },
    );
  }
}

class _CardImage extends StatelessWidget {
  final String? imageUrl;
  final Widget? art;
  final Widget? errorArt;
  final String? title;
  final double aspectRatio;
  final double height;
  final bool isFavorite;
  final bool isPlayed;
  final int? unplayedCount;
  final double? playedPercentage;
  final WatchedIndicatorBehavior watchedBehavior;
  final bool focused;
  final bool hovered;
  final Color? focusColor;
  final bool suppressFocusBorder;
  final bool cinemaLibrary;
  final VoidCallback? cinemaOverflow;
  final bool isCircular;
  final String? itemType;
  final String? seerrMediaType;
  final int? seerrStatus;
  final List<Widget> imageOverlays;
  final List<Widget> imageUnderlays;
  final double? imageSourceAspectRatio;
  final bool overlayOccupiesTopLeft;
  final Widget? bottomBadge;
  final bool isGenreFallback;
  final bool fitImage;
  final String? animeMarkerItemId;
  final String? posterBadgeItemId;
  final String? recordingItemId;

  const _CardImage({
    this.imageUrl,
    this.art,
    this.errorArt,
    this.title,
    required this.aspectRatio,
    required this.height,
    required this.isFavorite,
    required this.isPlayed,
    this.unplayedCount,
    this.playedPercentage,
    required this.watchedBehavior,
    required this.focused,
    this.hovered = false,
    this.focusColor,
    this.suppressFocusBorder = false,
    this.cinemaLibrary = false,
    this.cinemaOverflow,
    this.isCircular = false,
    this.itemType,
    this.seerrMediaType,
    this.seerrStatus,
    this.imageOverlays = const [],
    this.imageUnderlays = const [],
    this.imageSourceAspectRatio,
    this.overlayOccupiesTopLeft = false,
    this.bottomBadge,
    this.isGenreFallback = false,
    this.fitImage = false,
    this.animeMarkerItemId,
    this.posterBadgeItemId,
    this.recordingItemId,
  });

  /// How far the focus ring sits outside the artwork. The ring is 3px thick
  /// and drawn inside its own box, so this also decides the gap between the
  /// two. Too small a gap and an antialiased poster corner bleeds over the
  /// ring, which reads as the image escaping its rounded container.
  static const _focusRingInset = 5.0;

  @override
  Widget build(BuildContext context) {
    final radius = isCircular ? 999.0 : 8.0;
    final showBorder = !suppressFocusBorder && (focused || hovered);
    final borderColor = cinemaLibrary ? ThemeRegistry.active.borders.focusBorder.color :
        focusColor ??
        (GlassFocusHalo.appleStyleActive
            ? Colors.white
            : Theme.of(context).colorScheme.primary);
    final borders = ThemeRegistry.active.borders;
    final showGlow =
        showBorder && !cinemaLibrary &&
        borders.focusGlow.isNotEmpty &&
        AppColorScheme.cardFocusGlow;
    final seerrStyle = SeerrMediaStatus.hasDot(seerrStatus)
        ? seerrBadgeStyle()
        : null;
    final showSeerrDot = seerrStyle == SeerrBadgeStyle.badge;
    final bannerInset = seerrStyle == SeerrBadgeStyle.banner
        ? kSeerrStatusBannerHeight
        : 0.0;
    final labelBottom =
        (showsProgressBar(playedPercentage) ? 18.0 : 6.0) +
        (bottomBadge == null ? 0 : 26);

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          if (showGlow)
            Positioned(
              top: -_focusRingInset,
              bottom: -_focusRingInset,
              left: -_focusRingInset,
              right: -_focusRingInset,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: isCircular
                        ? AppRadius.circular(radius + _focusRingInset)
                        : borders.cardRadius +
                              AppRadius.circular(_focusRingInset),
                    boxShadow: borders.focusGlow,
                  ),
                ),
              ),
            ),
          ClipRRect(
            borderRadius: isCircular
                ? AppRadius.circular(radius)
                : borders.cardRadius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  color: (itemType == 'Network' || itemType == 'Studio')
                      ? AppColorScheme.card
                      : (imageUrl != null
                            ? AppColorScheme.card.withValues(alpha: 0.2)
                            : Colors.transparent),
                  padding: (itemType == 'Network' || itemType == 'Studio')
                      ? const EdgeInsets.all(8.0)
                      : EdgeInsets.zero,
                  child: art ?? (imageUrl != null
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            BoundedNetworkImage(
                              imageUrl: imageUrl!,
                              fit:
                                  fitImage ||
                                      itemType == 'Network' ||
                                      itemType == 'Studio'
                                  ? BoxFit.contain
                                  : BoxFit.cover,
                              fadeInDuration: Duration.zero,
                              maxWidth: MediaCard.decodeMaxWidthFor(
                                imageSourceAspectRatio ?? aspectRatio,
                              ),
                              sourceAspectRatio: imageSourceAspectRatio,
                              errorBuilder: (_, _, _) =>
                                  errorArt ??
                                  _PlaceholderIcon(
                                    itemType: itemType,
                                    title: title,
                                  ),
                            ),
                            ...imageUnderlays,
                            if (isGenreFallback) ...[
                              Container(
                                color: Colors.black.withValues(alpha: 0.45),
                              ),
                              if (title != null && title!.isNotEmpty)
                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    final fontSize =
                                        MediaCard.genreLabelFontSize(
                                          constraints.maxWidth,
                                        );
                                    return Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            title!.toUpperCase(),
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: fontSize,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing:
                                                  MediaCard.genreLabelLetterSpacing(
                                                    fontSize,
                                                  ),
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: 0.9),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ],
                        )
                      : _PlaceholderIcon(itemType: itemType, title: title)),
                ),
                if (isFavorite ||
                    _showSeerrMediaTypeBadge ||
                    animeMarkerItemId != null ||
                    posterBadgeItemId != null ||
                    recordingItemId != null)
                  Positioned(
                    top: bannerInset + (overlayOccupiesTopLeft ? 32 : 6),
                    left: 6,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_showSeerrMediaTypeBadge) ...[
                          SeerrMediaTypeBadge(mediaType: seerrMediaType),
                          if (animeMarkerItemId != null || isFavorite)
                            const SizedBox(height: 4),
                        ],
                        // The gap sits inside the pill rather than in a sibling
                        // box, because the pill draws nothing until an audio
                        // verdict resolves and an empty one must take no space.
                        if (animeMarkerItemId != null)
                          AnimeItemAudioBadge(
                            itemId: animeMarkerItemId!,
                            scale: 0.85,
                            padding: isFavorite ||
                                    posterBadgeItemId != null ||
                                    recordingItemId != null
                                ? const EdgeInsets.only(bottom: 4)
                                : EdgeInsets.zero,
                          ),
                        // Takes no space until the server says the item has some.
                        if (posterBadgeItemId != null)
                          PosterBadges(
                            itemId: posterBadgeItemId!,
                            scale: 0.85,
                            padding: isFavorite || recordingItemId != null
                                ? const EdgeInsets.only(bottom: 4)
                                : EdgeInsets.zero,
                          ),
                        // Takes no space until the item turns out incomplete.
                        if (recordingItemId != null)
                          IncompleteRecordingBadge(
                            itemId: recordingItemId,
                            padding: isFavorite
                                ? const EdgeInsets.only(bottom: 4)
                                : EdgeInsets.zero,
                          ),
                        if (isFavorite)
                          const MediaFavoriteBadge(size: 22),
                      ],
                    ),
                  ),
                if (bannerInset > 0)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: SeerrStatusBanner(status: seerrStatus),
                  ),
                if (showSeerrDot)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: SeerrStatusDot(status: seerrStatus),
                  )
                else if (_showWatchedIndicator)
                  Positioned(
                    top: bannerInset + 6,
                    right: 6,
                    child: _buildWatchedIndicator(),
                  ),
                if (showsProgressBar(playedPercentage))
                  Positioned(
                    left: 6,
                    right: 6,
                    bottom: 6,
                    child: ClipRRect(
                      borderRadius: AppRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: playedPercentage! / 100,
                        minHeight: 6,
                        backgroundColor: AppColorScheme.scrim.withValues(
                          alpha: 0.54,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColorScheme.accent,
                        ),
                      ),
                    ),
                  ),
                // The other corners, clear of the Seerr banner, the watched tick,
                // the progress bar and the bottom badge.
                if (posterBadgeItemId != null)
                  Positioned.fill(
                    child: PosterBadgeCorners(
                      itemId: posterBadgeItemId!,
                      scale: 0.85,
                      top:
                          bannerInset +
                          (showSeerrDot || _showWatchedIndicator ? 34 : 6),
                      // Raised labels need 42 px to stay below the heart.
                      bottom:
                          bottomBadge == null ||
                              height - bannerInset - labelBottom >= 42
                          ? labelBottom
                          : null,
                    ),
                  ),
                if (bottomBadge != null)
                  Positioned(
                    left: 6,
                    right: 6,
                    bottom: showsProgressBar(playedPercentage) ? 16 : 6,
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: bottomBadge,
                    ),
                  ),
                if (cinemaOverflow != null)
                  PositionedDirectional(
                    end: 4,
                    bottom: 16,
                    child: IconButton(
                      tooltip: AppLocalizations.of(context).spotlightMoreActions,
                      style: IconButton.styleFrom(
                        minimumSize: const Size.square(48),
                        tapTargetSize: MaterialTapTargetSize.padded,
                        backgroundColor: const Color(0xe61b1b20),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: cinemaOverflow,
                      icon: const Icon(Icons.more_horiz),
                    ),
                  ),
                ...imageOverlays,
              ],
            ),
          ),
          if (showBorder)
            Positioned(
              top: cinemaLibrary ? 0 : -_focusRingInset,
              bottom: cinemaLibrary ? 0 : -_focusRingInset,
              left: cinemaLibrary ? 0 : -_focusRingInset,
              right: cinemaLibrary ? 0 : -_focusRingInset,
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: cinemaLibrary && !isCircular ? borders.cardRadius : isCircular
                        ? AppRadius.circular(radius + _focusRingInset)
                        : borders.cardRadius +
                              AppRadius.circular(_focusRingInset),
                    border: Border.fromBorderSide(
                      borders.focusBorder.copyWith(
                        color: borderColor,
                        // Cards never draw thinner than the 3 px ring they
                        // always had.
                        width: cinemaLibrary ? 2.5 : math.max(3.0, borders.focusBorder.width),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  bool get _showWatchedIndicator => showsWatchedIndicator(
    behavior: cinemaLibrary ? WatchedIndicatorBehavior.always : watchedBehavior,
    isPlayed: isPlayed,
    itemType: itemType,
    unplayedCount: unplayedCount,
  );

  bool get _showSeerrMediaTypeBadge {
    final type = seerrMediaType?.toLowerCase();
    return type == 'movie' || type == 'tv';
  }

  Widget _buildWatchedIndicator() {
    if (isPlayed) {
      return MediaWatchedBadge(size: 22);
    }
    if (unplayedCount != null && unplayedCount! > 0) {
      return MediaUnplayedBadge(count: unplayedCount!);
    }
    return const SizedBox.shrink();
  }
}

class _PlaceholderIcon extends StatelessWidget {
  final String? itemType;
  final String? title;

  const _PlaceholderIcon({this.itemType, this.title});

  @override
  Widget build(BuildContext context) {
    if (itemType != 'Person') {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
              Theme.of(context).colorScheme.secondary.withValues(alpha: 0.05),
              Colors.transparent,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: title != null && title!.isNotEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title!.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2.5,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
              )
            : null,
      );
    }

    return Center(
      child: Icon(
        MediaCard.iconForType(itemType),
        size: 32,
        color: AppColorScheme.onSurface.withValues(alpha: 0.38),
      ),
    );
  }
}
