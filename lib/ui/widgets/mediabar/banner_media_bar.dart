import 'dart:async';

import '../offline_aware_image.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_bar_slide_item.dart';
import 'media_bar_nav_arrow.dart';
import 'media_bar_new_release_label.dart';
import 'media_bar_title.dart';
import '../../../data/models/media_bar_state.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/app_router.dart';
import '../bounded_network_image.dart';
import '../media_bar.dart';
import '../rating_display.dart';
import '../../util/error_message.dart';
import 'media_bar_status_focus.dart';
import 'mobile_chrome_insets.dart';

class BannerMediaBar extends StatefulWidget {
  final MediaBarViewModel viewModel;
  final UserPreferences prefs;
  final double height;
  final bool externallyPaused;
  final FocusNode? focusNode;
  final void Function(MediaBarSlideItem item) onOpen;
  final void Function(MediaBarSlideItem item) onPlay;
  final Future<void> Function()? onNavigateDown;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateLeft;

  const BannerMediaBar({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.height,
    required this.onOpen,
    required this.onPlay,
    this.externallyPaused = false,
    this.focusNode,
    this.onNavigateDown,
    this.onNavigateUp,
    this.onNavigateLeft,
  });

  /// The space between the slide's logo, label and scores.
  static const gap = 8.0;

  /// The space above the year and runtime line.
  static const metaGap = 6.0;

  /// Where the dots sit, 12 down and 16 in from the right edge.
  static const dotsInsets = EdgeInsets.fromLTRB(16, 12, 16, 12);

  /// Where the slide's text sits, clear of the previous arrow when there is
  /// one.
  static EdgeInsets contentInsets({required bool arrows}) =>
      EdgeInsets.fromLTRB(arrows ? 72 : 20, 16, 20, 16);

  static double _sideInset() => PlatformDetection.useMobileUi ? 16 : 24;

  /// Room around the frame for the toolbar, the sidebar and the screen edges.
  static EdgeInsets insets(
    BuildContext context,
    UserPreferences prefs,
    double height,
  ) {
    final isMobile = PlatformDetection.useMobileUi;
    // The left sidebar is drawn over the banner, so the banner starts past it.
    final sidebarInset =
        !isMobile &&
            prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left
        ? 56.0
        : 0.0;
    return EdgeInsets.fromLTRB(
      _sideInset() + sidebarInset,
      mobileChromeInsets(context, prefs, height).top +
          topBarInset(context, prefs),
      _sideInset(),
      8,
    );
  }

  /// The slide's banner, which carries its title. A phone's bar is about
  /// 2:1, where a banner would be a thin strip, so it has none.
  static String? bannerOf(MediaBarSlideItem item) =>
      PlatformDetection.useMobileUi ? null : item.bannerUrl;

  /// The slide's banner or backdrop, and the shade on the left under the
  /// text.
  static List<Widget> art(BuildContext context, MediaBarSlideItem item) => [
    if (bannerOf(item) case final url?)
      _banner(context, url, item)
    else
      _backdrop(context, item),
    const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xE6000000), Color(0x00000000)],
        ),
      ),
    ),
  ];

  static Widget _backdrop(BuildContext context, MediaBarSlideItem item) {
    final url = item.backdropUrl;
    if (url == null) {
      return ColoredBox(color: AppColorScheme.surface);
    }
    return BoundedNetworkImage(
      imageUrl: url,
      memCacheWidth: MediaBar.backdropDecodeWidth(context),
      errorBuilder: (_, _, _) => ColoredBox(color: AppColorScheme.surface),
    );
  }

  /// The banner whole, since cropping it would cut the title painted into
  /// it, over a blurred copy that fills whatever space its shape leaves.
  static Widget _banner(
    BuildContext context,
    String url,
    MediaBarSlideItem item,
  ) => Stack(
    fit: StackFit.expand,
    children: [
      BoundedNetworkImage(
        imageUrl: url,
        scale: 0.3,
        minWidth: 320,
        maxWidth: 640,
        blurSigma: 24,
      ),
      BoundedNetworkImage(
        imageUrl: url,
        fit: BoxFit.contain,
        minWidth: 640,
        maxWidth: 1280,
        errorBuilder: (_, _, _) => _backdrop(context, item),
      ),
    ],
  );

  static List<Shadow> get _shadows => [
    Shadow(blurRadius: 10, color: AppColorScheme.scrim.withValues(alpha: 0.8)),
  ];

  static Widget logo(MediaBarSlideItem item) => item.logoUrl != null
      ? Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 240,
            height: 56,
            child: OfflineAwareImage(
              imageUrl: item.logoUrl!,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              fadeInDuration: Duration.zero,
              errorWidget: (_, _, _) =>
                  MediaBarTitle(title: item.title, shadows: _shadows),
            ),
          ),
        )
      : MediaBarTitle(title: item.title, shadows: _shadows);

  static Widget release(MediaBarNewReleaseInfo release) =>
      MediaBarNewReleaseLine(
        release: release,
        showMessage: !PlatformDetection.useMobileUi,
      );

  /// The year, runtime and age rating, or null when the slide has none.
  static Widget? meta(BuildContext context, MediaBarSlideItem item) {
    final meta = <String>[
      if (item.year != null) '${item.year}',
      if (item.itemType != 'Series' && item.runtime != null)
        _formatRuntime(item.runtime!),
      if (item.officialRating != null) item.officialRating!,
    ].join('  ·  ');
    if (meta.isEmpty) return null;
    return Text(
      meta,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: AppColorScheme.onSurface.withValues(alpha: 0.75),
        fontWeight: FontWeight.w600,
        shadows: _shadows,
      ),
    );
  }

  static RatingsRow? ratings(
    MediaBarSlideItem item,
    Map<String, double> ratings,
    UserPreferences prefs,
  ) => RatingsRow.forMediaBar(
    item: item,
    ratings: ratings,
    prefs: prefs,
    showLabels: false,
    showBadges: false,
  );

  static String _formatRuntime(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    return h > 0 ? '${h}h ${m}m' : '${m}m';
  }

  @override
  State<BannerMediaBar> createState() => _BannerMediaBarState();
}

/// The Banner bar's rounded frame, ringed in the accent color while it has
/// focus.
class BannerFrame extends StatelessWidget {
  final bool focused;
  final double height;
  final Widget child;

  const BannerFrame({
    super.key,
    required this.focused,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 180),
    decoration: BoxDecoration(
      borderRadius: AppRadius.circular(16),
      border: Border.all(
        color: focused ? AppColorScheme.accent : Colors.transparent,
        width: 2.5,
      ),
      boxShadow: focused
          ? [
              BoxShadow(
                color: AppColorScheme.accent.withValues(alpha: 0.4),
                blurRadius: 18,
              ),
            ]
          : null,
    ),
    child: ClipRRect(
      borderRadius: AppRadius.circular(14),
      child: SizedBox(height: height, child: child),
    ),
  );
}

class _BannerMediaBarState extends State<BannerMediaBar> {
  static const _keyLongPressThreshold = Duration(milliseconds: 500);
  Timer? _autoAdvance;
  int _index = 0;
  List<String> _slideIds = const [];
  bool _focused = false;
  DateTime? _keyDownTime;
  bool _routeCurrent = true;
  late bool _homeShowing;

  @override
  void initState() {
    super.initState();
    _homeShowing = _isHomeShowing();
    _slideIds = MediaBar.idsOf(widget.viewModel.items);
    appRouter.routerDelegate.addListener(_syncHomeShowing);
    widget.viewModel.addListener(_onChanged);
    widget.prefs.addListener(_onChanged);
    _startAutoAdvance();
    _ensureRatingsForCurrent();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _routeCurrent = ModalRoute.isCurrentOf(context) ?? true;
    _syncHomeShowing();
  }

  // A route pushed over Home, or another tab, covers the bar, so it stops
  // turning until Home is back.
  bool _isHomeShowing() =>
      _routeCurrent &&
      MediaBar.isHomePath(
        appRouter.routerDelegate.currentConfiguration.uri.path,
      );

  void _syncHomeShowing() {
    final showing = _isHomeShowing();
    if (showing == _homeShowing) return;
    _homeShowing = showing;
    _startAutoAdvance();
  }

  @override
  void didUpdateWidget(BannerMediaBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.externallyPaused != oldWidget.externallyPaused) {
      _startAutoAdvance();
    }
  }

  @override
  void dispose() {
    _autoAdvance?.cancel();
    appRouter.routerDelegate.removeListener(_syncHomeShowing);
    widget.viewModel.removeListener(_onChanged);
    widget.prefs.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    final ids = MediaBar.idsOf(widget.viewModel.items);
    if (!listEquals(ids, _slideIds)) {
      _slideIds = ids;
      _index = 0;
      _startAutoAdvance();
      _ensureRatingsForCurrent();
    }
    setState(() {});
  }

  void _ensureRatingsForCurrent() {
    final items = widget.viewModel.items;
    if (_index < items.length) {
      unawaited(widget.viewModel.ensureRatings(items[_index].itemId));
    }
  }

  void _startAutoAdvance() {
    _autoAdvance?.cancel();
    if (widget.externallyPaused || !_homeShowing) return;
    if (MediaBar.waitsForFocus(widget.focusNode)) return;
    if (!widget.prefs.get(UserPreferences.mediaBarAutoAdvance)) return;
    final intervalMs = widget.prefs.get(UserPreferences.mediaBarIntervalMs);
    _autoAdvance = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      final items = widget.viewModel.items;
      if (items.length <= 1 || !mounted) return;
      setState(() => _index = (_index + 1) % items.length);
      _ensureRatingsForCurrent();
    });
  }

  void _setIndex(int next) {
    final items = widget.viewModel.items;
    if (items.isEmpty) return;
    setState(() => _index = next % items.length);
    _ensureRatingsForCurrent();
    _startAutoAdvance();
  }

  KeyEventResult _handleKey(KeyEvent event, MediaBarSlideItem item) {
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      if (event is KeyDownEvent) {
        _keyDownTime = DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) {
        final downTime = _keyDownTime;
        _keyDownTime = null;
        if (downTime == null) return KeyEventResult.handled;
        if (DateTime.now().difference(downTime) >= _keyLongPressThreshold) {
          widget.onPlay(item);
        } else {
          widget.onOpen(item);
        }
      }
      return KeyEventResult.handled;
    }

    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final items = widget.viewModel.items;
    if (key == LogicalKeyboardKey.arrowDown) {
      unawaited(widget.onNavigateDown?.call());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final isPhysicalLeftKey = key == LogicalKeyboardKey.arrowLeft;
      final advances = isPhysicalLeftKey == isRtl;
      final beforeIndex = _index;
      if (advances) {
        if (items.length > 1) _setIndex(_index + 1);
      } else if (_index > 0) {
        _setIndex(_index - 1);
      }
      if (_index == beforeIndex &&
          isPhysicalLeftKey &&
          widget.onNavigateLeft != null) {
        widget.onNavigateLeft!();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _wrapStatusFocus(Widget child, {VoidCallback? onSelect}) {
    return MediaBarStatusFocus(
      focusNode: widget.focusNode,
      skipTraversal: true,
      onNavigateUp: widget.onNavigateUp,
      onNavigateDown: widget.onNavigateDown,
      onNavigateLeft: widget.onNavigateLeft,
      onSelect: onSelect,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.viewModel.items;
    if (items.isEmpty) {
      final state = widget.viewModel.state;
      if (state is! MediaBarLoading && state is! MediaBarError) {
        return const SizedBox.shrink();
      }
      final phoneInset = mobileChromeInsets(
        context,
        widget.prefs,
        widget.height,
      ).top;
      final topInset = phoneInset + topBarInset(context, widget.prefs);
      if (state is MediaBarLoading) {
        final loadingHeight = (widget.height - phoneInset - 12.0).clamp(
          0.0,
          double.infinity,
        );
        return Padding(
          padding: EdgeInsets.fromLTRB(_sideInset, topInset, _sideInset, 8),
          child: _wrapStatusFocus(
            SizedBox(
              height: loadingHeight,
              width: double.infinity,
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
        );
      }
      final message = describeError(
        (state as MediaBarError).error,
        AppLocalizations.of(context),
      );
      return Padding(
        padding: EdgeInsets.fromLTRB(_sideInset, topInset, _sideInset, 8),
        child: _wrapStatusFocus(
          SizedBox(
            height: 72,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.slideshow, color: AppColorScheme.accent),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColorScheme.onSurface,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      widget.viewModel.load(context: context, force: true),
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
          onSelect: () => widget.viewModel.load(context: context, force: true),
        ),
      );
    }
    final index = _index.clamp(0, items.length - 1);
    final item = items[index];

    final bannerUrl = BannerMediaBar.bannerOf(item);
    final showArrows = items.length > 1 && PlatformDetection.useDesktopUi;
    final content = BannerMediaBar.contentInsets(arrows: showArrows);

    return Padding(
      padding: BannerMediaBar.insets(context, widget.prefs, widget.height),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: (f) {
          _keyDownTime = null;
          if (mounted) setState(() => _focused = f);
          // On TV the slides only turn while the bar has focus.
          if (PlatformDetection.isTV) _startAutoAdvance();
        },
        onKeyEvent: (node, event) => _handleKey(event, item),
        child: BannerFrame(
          focused: _focused,
          height: widget.height,
          child: GestureDetector(
            onTap: () => widget.onOpen(item),
            onHorizontalDragEnd: items.length > 1
                ? (details) {
                    final v = details.primaryVelocity ?? 0;
                    if (v < -300) {
                      _setIndex(_index + 1);
                    } else if (v > 300) {
                      _setIndex(_index == 0 ? items.length - 1 : _index - 1);
                    }
                  }
                : null,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ...BannerMediaBar.art(context, item),
                Positioned(
                  left: content.left,
                  right: content.right,
                  bottom: content.bottom,
                  child: _content(
                    context,
                    item,
                    // The banner carries the title already.
                    showTitle: bannerUrl == null,
                  ),
                ),
                if (items.length > 1)
                  Positioned(
                    top: BannerMediaBar.dotsInsets.top,
                    right: BannerMediaBar.dotsInsets.right,
                    child: BannerDots(count: items.length, active: index),
                  ),
                if (showArrows)
                  ...mediaBarNavArrows(
                    context,
                    onPrevious: index > 0 ? () => _setIndex(index - 1) : null,
                    onNext: () => _setIndex(index + 1),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double get _sideInset => BannerMediaBar._sideInset();

  Widget _content(
    BuildContext context,
    MediaBarSlideItem item, {
    bool showTitle = true,
  }) {
    final meta = BannerMediaBar.meta(context, item);
    final ratings = BannerMediaBar.ratings(
      item,
      widget.viewModel.ratingsFor(item.itemId),
      widget.prefs,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTitle) BannerMediaBar.logo(item),
        if (item.newRelease case final release?) ...[
          if (showTitle) const SizedBox(height: BannerMediaBar.gap),
          BannerMediaBar.release(release),
        ],
        if (meta != null) ...[
          if (showTitle || item.newRelease != null)
            const SizedBox(height: BannerMediaBar.metaGap),
          meta,
        ],
        if (ratings != null) ...[
          const SizedBox(height: BannerMediaBar.gap),
          ratings,
        ],
      ],
    );
  }
}

/// Up to seven short dots, the current one long.
class BannerDots extends StatelessWidget {
  final int count;
  final int active;

  const BannerDots({super.key, required this.count, required this.active});

  @override
  Widget build(BuildContext context) {
    final shown = count > 7 ? 7 : count;
    final start = (active - shown ~/ 2).clamp(0, count - shown < 0 ? 0 : count - shown);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = start; i < start + shown; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: i == active ? 16 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == active
                  ? AppColorScheme.onSurface
                  : AppColorScheme.onSurface.withValues(alpha: 0.4),
              borderRadius: AppRadius.circular(3),
            ),
          ),
      ],
    );
  }
}
