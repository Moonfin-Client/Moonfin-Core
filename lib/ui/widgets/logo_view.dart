import 'dart:ui' as ui;

import 'offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../util/image_fetch_priority.dart';

/// A logo display widget with a drop shadow that follows the image shape.
class LogoView extends StatelessWidget {
  final String? imageUrl;
  final ImageProvider? imageProvider;
  final double maxHeight;
  final double maxWidth;

  /// Drawn, free of the logo's size limits, when there's no logo or it fails.
  /// A screen reader speaks its text for the logo.
  /// Null only when the same title already shows as text next to the logo.
  final Text? title;

  /// Fades the logo in, unless it was already in memory.
  final Duration fadeInDuration;

  const LogoView({
    super.key,
    this.imageUrl,
    this.imageProvider,
    this.maxHeight = 80,
    this.maxWidth = 200,
    required this.title,
    this.fadeInDuration = Duration.zero,
  });

  ImageProvider? get _effectiveProvider {
    if (imageProvider != null) return imageProvider;
    final url = imageUrl;
    if (url != null && url.isNotEmpty) {
      // A logo sets where the text around it sits, so it skips the queue.
      return offlineAwareImageProvider(
        url,
        headers: artworkFetchHeaders(url, ImageFetchPriority.high),
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final provider = _effectiveProvider;
    final fallback = title ?? const SizedBox.shrink();
    if (provider == null) return fallback;
    assert(title == null || title.data != null, 'A logo needs a plain title');
    final label = title?.semanticsLabel ?? title?.data ?? '';

    // An image that fails skips its frameBuilder, so only the logo is limited.
    Widget limited(BuildContext _, Widget child, int? frame, bool inMemory) {
      final logo = ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: maxHeight,
          maxWidth: maxWidth,
        ),
        child: child,
      );
      if (inMemory || fadeInDuration == Duration.zero) return logo;
      return AnimatedOpacity(
        opacity: frame == null ? 0 : 1,
        duration: fadeInDuration,
        alwaysIncludeSemantics: true,
        child: logo,
      );
    }

    return Stack(
      // An image keeps its last error until the next one loads.
      key: ValueKey(provider),
      alignment: Alignment.center,
      children: [
        ImageFiltered(
          imageFilter: ui.ImageFilter.blur(
            sigmaX: 3,
            sigmaY: 3,
            tileMode: TileMode.decal,
          ),
          child: Image(
            image: provider,
            fit: BoxFit.contain,
            color: AppColorScheme.scrim.withValues(alpha: 0.6),
            colorBlendMode: BlendMode.srcATop,
            excludeFromSemantics: true,
            frameBuilder: limited,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
        Image(
          image: provider,
          fit: BoxFit.contain,
          semanticLabel: label,
          excludeFromSemantics: label.isEmpty,
          frameBuilder: limited,
          errorBuilder: (_, _, _) => fallback,
        ),
      ],
    );
  }
}
