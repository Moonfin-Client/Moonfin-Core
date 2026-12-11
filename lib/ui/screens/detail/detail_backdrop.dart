import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../preference/user_preferences.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/offline_aware_image.dart';
import 'detail_layout_metrics.dart';

/// The details background slider, from 0 to 25. Each style turns it into its
/// own darkening or blur.
double detailBackdropAmount(UserPreferences prefs) => prefs
    .get(UserPreferences.detailsBackgroundBlurAmount)
    .toDouble()
    .clamp(0.0, 25.0);

/// A details page's backdrop picture, with nothing over it. It's empty when
/// there's no [url] or the viewer switched backdrops off. Each style lays its
/// own darkening and gradients over it.
///
/// It crossfades to a new [url] over [duration], or with [crossfade] off
/// swaps at once. [blur] blurs it by the details background slider where the
/// device can afford it, and [fit] follows the backdrop size setting.
class DetailBackdropImage extends StatelessWidget {
  const DetailBackdropImage({
    super.key,
    required this.url,
    required this.prefs,
    this.alignment = Alignment.topCenter,
    this.duration = const Duration(milliseconds: 350),
    this.crossfade = true,
    this.blur = false,
    this.fit = true,
  });

  final String? url;
  final UserPreferences prefs;
  final Alignment alignment;
  final Duration duration;
  final bool crossfade;
  final bool blur;
  final bool fit;

  @override
  Widget build(BuildContext context) {
    final url = this.url;
    final shown =
        prefs.get(UserPreferences.detailsBackdropEnabled) &&
        url != null &&
        url.isNotEmpty;
    final amount = detailBackdropAmount(prefs);
    final blurred = blur && GlassSettings.blursBackdrop && amount > 0;
    final Widget image;
    if (crossfade) {
      image = FullscreenBackdropSwitcher(
        imageUrl: shown ? url : null,
        duration: duration,
        alignment: alignment,
        imageBuilder: blurred
            ? (imageUrl) => BoundedNetworkImage(
                imageUrl: imageUrl,
                alignment: alignment,
                sourceAspectRatio: 16 / 9,
                maxWidth: ArtworkDecode.maxSourceWidth,
                blurSigma: GlassSettings.capSigma(amount),
                priority: ImageFetchPriority.high,
              )
            : null,
      );
    } else if (shown) {
      image = OfflineAwareImage(
        imageUrl: url,
        fit: BoxFit.cover,
        alignment: alignment,
        fadeInDuration: Duration.zero,
        sourceAspectRatio: 16 / 9,
        maxDecodeWidth: ArtworkDecode.maxSourceWidth,
        priority: ImageFetchPriority.high,
        errorWidget: (context, url, error) => const SizedBox.shrink(),
      );
    } else {
      return const SizedBox.shrink();
    }
    return fit ? DetailBackdropFit(prefs: prefs, child: image) : image;
  }
}
