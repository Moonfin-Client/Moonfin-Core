import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/services/background_service.dart';
import '../../../preference/user_preferences.dart';
import '../../widgets/baked_gradient.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/settings/preview_run_out.dart';

class HomeGradientScrim extends StatelessWidget {
  const HomeGradientScrim({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: BakedGradient(
        gradient: PreviewBleed.gradient(
          context,
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColorScheme.scrim.withValues(alpha: 0.8),
              AppColorScheme.scrim.withValues(alpha: 0.4),
              AppColorScheme.scrim.withValues(alpha: 0.8),
            ],
            stops: const [0.0, 0.3, 1.0],
          ),
        ),
      ),
    );
  }
}

class HomeBackdrop extends StatelessWidget {
  final String? url;
  final double blurAmount;
  final bool cinema;
  final bool reduced;

  /// Where it goes: behind the whole screen, in the top right corner fading
  /// into the background toward the left and the bottom, or only its top half
  /// fading out toward the middle.
  final String style;

  const HomeBackdrop({
    super.key,
    this.url,
    required this.blurAmount,
    this.cinema = false,
    this.reduced = false,
    this.style = UserPreferences.homeBackdropFullScreen,
  });

  @visibleForTesting
  static Widget topLayout(Widget backdrop) =>
      const HomeBackdrop(blurAmount: 0)._top(backdrop);

  @override
  Widget build(BuildContext context) {
    final switcher = FullscreenBackdropSwitcher(
      imageUrl: url,
      duration: cinema && (reduced || MediaQuery.disableAnimationsOf(context))
          ? Duration.zero
          : BackgroundService.transitionDuration,
      discardClearedImage: cinema,
      imageBuilder: (imageUrl) =>
          _blurredImage(context, imageUrl, cinema && reduced ? 0 : blurAmount),
    );
    return RepaintBoundary(
      child: switch (style) {
        UserPreferences.homeBackdropCorner => _corner(switcher),
        UserPreferences.homeBackdropTop => _top(switcher),
        _ => switcher,
      },
    );
  }

  // Glass has a see-through background, which would leave the image's edge
  // showing as a line.
  Color get _cover => AppColorScheme.background.withValues(alpha: 1);

  // Eased stops, so the image melts into the background rather than ending
  // on a visible line.
  Widget _fade(Alignment start, Alignment end) {
    final fade = _cover;
    return BakedGradient(
      gradient: LinearGradient(
        begin: start,
        end: end,
        colors: [
          fade,
          fade.withValues(alpha: 0.85),
          fade.withValues(alpha: 0.5),
          fade.withValues(alpha: 0.15),
          fade.withValues(alpha: 0),
        ],
        stops: const [0, 0.12, 0.3, 0.48, 0.6],
      ),
    );
  }

  Widget _corner(Widget backdrop) {
    return Align(
      alignment: Alignment.topRight,
      child: FractionallySizedBox(
        widthFactor: 0.7,
        heightFactor: 0.75,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Held back from the two faded edges, where it would show past the
            // fade as a faint line.
            Padding(
              padding: const EdgeInsets.only(left: 2, bottom: 2),
              child: backdrop,
            ),
            _fade(Alignment.centerLeft, Alignment.centerRight),
            _fade(Alignment.bottomCenter, Alignment.topCenter),
          ],
        ),
      ),
    );
  }

  /// Leaves the picture where the full screen one sits, fades it out toward
  /// the middle and hides the bottom half.
  Widget _top(Widget backdrop) {
    return Stack(
      fit: StackFit.expand,
      children: [
        backdrop,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _fade(Alignment.bottomCenter, Alignment.topCenter)),
            Expanded(child: ColoredBox(color: _cover)),
          ],
        ),
      ],
    );
  }

  Widget _blurredImage(BuildContext context, String imageUrl, double blur) {
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final pixelRatio = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 2.0);
    final targetPxWidth =
        (blur > 0
                ? viewportWidth * pixelRatio * 0.6
                : viewportWidth * pixelRatio)
            .round();
    final maxWidth = targetPxWidth.clamp(480, cinema && reduced ? 960 : 1280);
    return BoundedNetworkImage(
      imageUrl: imageUrl,
      scale: blur > 0 ? 0.3 : 1.0,
      minWidth: 320,
      maxWidth: maxWidth,
      blurSigma: blur > 0 ? GlassSettings.decorativeSigma(blur) : 0,
      priority: ImageFetchPriority.high,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}
