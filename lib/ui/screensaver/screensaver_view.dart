import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/artwork_timing.dart';
import '../../util/clock_format.dart';
import '../widgets/baked_gradient.dart';
import '../widgets/offline_aware_image.dart';
import '../widgets/playback/loading_animation_widget.dart';
import 'bouncing_box.dart';
import 'screensaver_content_service.dart';
import 'screensaver_gradient_backdrops.dart';

class ScreensaverView extends StatefulWidget {
  const ScreensaverView({super.key});

  @override
  State<ScreensaverView> createState() => _ScreensaverViewState();
}

class _ScreensaverViewState extends State<ScreensaverView> {
  static const _splashDelay = Duration(seconds: 2);
  static const _slideDuration = Duration(seconds: 30);
  static const _crossfade = Duration(seconds: 1);

  final _prefs = GetIt.instance<UserPreferences>();
  late final ScreensaverContentService _service;

  List<ScreensaverItem> _items = const [];
  int _index = -1;
  bool _libraryEmpty = false;
  Timer? _slideTimer;

  @override
  void initState() {
    super.initState();
    _service = ScreensaverContentService(_prefs);
    if (_prefs.get(UserPreferences.screensaverBackdrop) ==
        ScreensaverBackdrop.library) {
      _startSlideshow();
    }
  }

  @override
  void dispose() {
    _slideTimer?.cancel();
    super.dispose();
  }

  Future<void> _startSlideshow() async {
    final splash = Future<void>.delayed(_splashDelay);
    final items = await _service.loadBatch();
    await splash;
    if (!mounted) return;
    if (items.isEmpty) {
      setState(() => _libraryEmpty = true);
      return;
    }
    setState(() {
      _items = items;
      _index = 0;
    });
    _precacheNext();
    _slideTimer = Timer.periodic(_slideDuration, (_) => _advance());
  }

  Future<void> _advance() async {
    if (!mounted || _items.isEmpty) return;
    if (_index + 1 >= _items.length) {
      final items = await _service.loadBatch();
      if (!mounted) return;
      if (items.isNotEmpty) {
        setState(() {
          _items = items;
          _index = 0;
        });
        _precacheNext();
        return;
      }
      setState(() => _index = 0);
      return;
    }
    setState(() => _index++);
    _precacheNext();
  }

  void _precacheNext() {
    if (_index + 1 < _items.length) {
      ArtworkDecode.precache(
        context,
        _items[_index + 1].backdropUrl,
        layoutWidth: MediaQuery.sizeOf(context).width,
        layoutHeight: MediaQuery.sizeOf(context).height,
        sourceAspectRatio: 16 / 9,
        scale: ScreensaverSlide.kenBurnsScale,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final backdrop = _prefs.get(UserPreferences.screensaverBackdrop);
    final dim = _prefs.get(UserPreferences.screensaverDimming).clamp(0, 90);
    final component = _prefs.get(UserPreferences.screensaverComponent);
    final movement = _prefs.get(UserPreferences.screensaverMovement);
    final position = _prefs.get(UserPreferences.screensaverPosition);
    final size = _prefs.get(UserPreferences.screensaverSize);

    final showSlides =
        backdrop == ScreensaverBackdrop.library &&
        !_libraryEmpty &&
        _index >= 0;

    return ColoredBox(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Backdrop layer
          if (showSlides) ...[
            AnimatedSwitcher(
              duration: _crossfade,
              child: ScreensaverSlide(
                key: ValueKey(_index),
                url: _items[_index].backdropUrl,
              ),
            ),
            const BakedGradient(
              gradient: RadialGradient(
                radius: 1.2,
                colors: [Color(0x33000000), Color(0xB3000000)],
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(56),
                child: AnimatedSwitcher(
                  duration: _crossfade,
                  layoutBuilder: (current, previous) => Stack(
                    alignment: Alignment.bottomLeft,
                    children: [...previous, ?current],
                  ),
                  child: _SlideTitle(
                    key: ValueKey(_index),
                    item: _items[_index],
                  ),
                ),
              ),
            ),
          ] else if (backdrop == ScreensaverBackdrop.moonfin ||
              backdrop == ScreensaverBackdrop.calm ||
              backdrop == ScreensaverBackdrop.neonPulse ||
              backdrop == ScreensaverBackdrop.aurora)
            AnimatedGradientBackdrop(backdrop: backdrop)
          else
            const ColoredBox(color: Colors.black),

          // Dimming layer
          if (dim > 0)
            ColoredBox(color: Colors.black.withValues(alpha: dim / 100)),

          // Additional Component layer
          if (component != ScreensaverComponent.none)
            _buildAdditionalComponent(
              component: component,
              movement: movement,
              position: position,
              size: size,
              dim: dim,
            ),
        ],
      ),
    );
  }

  Widget _buildAdditionalComponent({
    required ScreensaverComponent component,
    required ScreensaverMovement movement,
    required ScreensaverPosition position,
    required ScreensaverSize size,
    required int dim,
  }) {
    if (component == ScreensaverComponent.none) {
      return const SizedBox.shrink();
    }

    final scale = size.scaleFactor;
    final (double width, double height) = switch (component) {
      ScreensaverComponent.none => (0.0, 0.0),
      ScreensaverComponent.moonfinLogo => (320.0 * scale, 140.0 * scale),
      ScreensaverComponent.clock => (200.0 * scale, 56.0 * scale),
      ScreensaverComponent.runner => (120.0 * scale, 120.0 * scale),
    };

    Widget renderContent({required bool movingLeft}) {
      switch (component) {
        case ScreensaverComponent.none:
          return const SizedBox.shrink();
        case ScreensaverComponent.moonfinLogo:
          return Image.asset(
            'assets/images/logo_and_text.png',
            fit: BoxFit.contain,
          );
        case ScreensaverComponent.clock:
          return ScreensaverClock(
            opacity: 1 - (dim / 100) * 0.7,
            use24Hour: _prefs.get(UserPreferences.use24HourClock),
            fontSize: 32 * scale,
          );
        case ScreensaverComponent.runner:
          return Center(
            child: RunnerAnimation(
              size: 96 * scale,
              flipHorizontal: movingLeft,
              speed: movement.loadingSpeed,
            ),
          );
      }
    }

    if (movement.isBouncing) {
      return BouncingBox(
        childWidth: width,
        childHeight: height,
        speedMultiplier: movement.speedMultiplier,
        builder: (context, movingLeft) => renderContent(movingLeft: movingLeft),
      );
    }

    return Align(
      alignment: position.alignment,
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: SizedBox(
          width: width,
          height: height,
          child: renderContent(movingLeft: false),
        ),
      ),
    );
  }
}

extension ScreensaverPositionX on ScreensaverPosition {
  Alignment get alignment => switch (this) {
        ScreensaverPosition.topLeft => Alignment.topLeft,
        ScreensaverPosition.topCenter => Alignment.topCenter,
        ScreensaverPosition.topRight => Alignment.topRight,
        ScreensaverPosition.middleLeft => Alignment.centerLeft,
        ScreensaverPosition.middle => Alignment.center,
        ScreensaverPosition.middleRight => Alignment.centerRight,
        ScreensaverPosition.bottomLeft => Alignment.bottomLeft,
        ScreensaverPosition.bottomCenter => Alignment.bottomCenter,
        ScreensaverPosition.bottomRight => Alignment.bottomRight,
      };
}

extension ScreensaverSizeX on ScreensaverSize {
  double get scaleFactor => switch (this) {
        ScreensaverSize.thumbnail => 0.45,
        ScreensaverSize.small => 0.70,
        ScreensaverSize.medium => 1.0,
        ScreensaverSize.large => 1.5,
      };
}


/// The artwork of one slide of the library screensaver, slowly zooming in.
/// Public only so a test can drive it.
@visibleForTesting
class ScreensaverSlide extends StatefulWidget {
  /// Where the Ken Burns zoom ends.
  static const kenBurnsScale = 1.1;

  const ScreensaverSlide({super.key, required this.url});

  final String url;

  @override
  State<ScreensaverSlide> createState() => _ScreensaverSlideState();
}

class _ScreensaverSlideState extends State<ScreensaverSlide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _kenBurns;
  late final _zoom = Tween<double>(
    begin: 1.0,
    end: ScreensaverSlide.kenBurnsScale,
  ).animate(_kenBurns);
  bool _reportedFailure = false;

  /// The error builder runs during build and the log notifies its listeners
  /// at once, so the report waits for the frame to end rather than marking
  /// another screen dirty mid build. Once per slide, since the builder runs
  /// again on every rebuild of the failed image.
  void _reportFailure(String url, Object error) {
    if (_reportedFailure) return;
    _reportedFailure = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ArtworkTimings.screensaverSlideFailed(url, error);
    });
  }

  @override
  void initState() {
    super.initState();
    _kenBurns = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..forward();
  }

  @override
  void dispose() {
    _kenBurns.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: OfflineAwareImage(
        imageUrl: widget.url,
        // The zoom ends at kenBurnsScale, so decode for that size or the
        // last seconds of every slide paint an upscaled frame.
        sourceAspectRatio: 16 / 9,
        decodeScale: ScreensaverSlide.kenBurnsScale,
        // Scaled in here, where it's part of the image's own picture. Around
        // the image it would be a layer, and Skia moves those by whole pixels,
        // which makes a zoom this slow shake.
        imageBuilder: (_, image) => ScaleTransition(
          scale: _zoom,
          child: Image(
            image: image,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.low,
          ),
        ),
        placeholder: (_, _) => const ColoredBox(color: Colors.black),
        errorWidget: (_, url, error) {
          _reportFailure(url, error);
          return const ColoredBox(color: Colors.black);
        },
      ),
    );
  }
}

/// A slide's logo, or its name without one.
class _SlideTitle extends StatelessWidget {
  const _SlideTitle({super.key, required this.item});

  final ScreensaverItem item;

  @override
  Widget build(BuildContext context) {
    final name = Text(
      item.name,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 36,
        fontWeight: FontWeight.w600,
      ),
    );
    final logoUrl = item.logoUrl;
    if (logoUrl == null) return name;
    return OfflineAwareImage(
      imageUrl: logoUrl,
      width: 400,
      height: 120,
      fit: BoxFit.contain,
      alignment: Alignment.bottomLeft,
      placeholder: (_, _) => const SizedBox.shrink(),
      errorWidget: (_, _, _) => name,
    );
  }
}

class ScreensaverClock extends StatefulWidget {
  const ScreensaverClock({
    super.key,
    required this.opacity,
    required this.use24Hour,
    this.fontSize = 32,
  });

  final double opacity;
  final bool use24Hour;
  final double fontSize;

  @override
  State<ScreensaverClock> createState() => _ScreensaverClockState();
}

class _ScreensaverClockState extends State<ScreensaverClock> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        formatClockTime(DateTime.now(), use24Hour: widget.use24Hour),
        style: TextStyle(
          color: Colors.white.withValues(alpha: widget.opacity),
          fontSize: widget.fontSize,
          fontWeight: FontWeight.w500,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
