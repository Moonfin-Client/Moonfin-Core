import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../util/idiom/glass_capability.dart';

/// The theme's part of the Next Up card for the native Apple players, so it
/// comes out the way [NextUpOverlay] draws it. Lengths are logical pixels.
Map<String, Object?> nativeNextUpLook(
  BuildContext context, {
  required bool centered,
}) {
  final theme = Theme.of(context);
  final body = theme.textTheme.bodyMedium;
  final borders = ThemeRegistry.active.borders;
  final tier = GlassCapability.glassLookActive
      ? GlassSettings.tier
      : GlassTier.solid;
  final solid = AppColorScheme.surface.withValues(alpha: 0.55);
  return {
    // A television lays out on a canvas that gets scaled up to the panel.
    'scale':
        MediaQuery.devicePixelRatioOf(context) /
        View.of(context).devicePixelRatio,
    'centered': centered,
    'textScale': MediaQuery.textScalerOf(context).scale(1),
    // Material's name for the iPhone's text font isn't one the engine knows, so
    // what Flutter draws is the first fallback.
    'font': body?.fontFamily == 'CupertinoSystemText'
        ? body?.fontFamilyFallback?.firstOrNull
        : body?.fontFamily,
    'spacing': body?.letterSpacing ?? 0,
    'buttonSpacing': theme.textTheme.labelLarge?.letterSpacing ?? 0,
    'density': theme.visualDensity.baseSizeAdjustment.dy,
    'padsTargets':
        theme.materialTapTargetSize == MaterialTapTargetSize.padded,
    'square': AppColorScheme.isPixel,
    'accent': AppColorScheme.accent.toARGB32(),
    'surfaceVariant': AppColorScheme.surfaceVariant.toARGB32(),
    'blurs': tier == GlassTier.frost || tier == GlassTier.liquid,
    'rim': tier != GlassTier.solid,
    'fill': (tier == GlassTier.solid
            ? solid
            : Color.alphaBlend(
                AppColorScheme.surface.withValues(alpha: 0.22),
                tier == GlassTier.sheen
                    ? GlassRecipe.sheenFill(solid)
                    : GlassRecipe.veil,
              ))
        .toARGB32(),
    'cardBorder': _border(borders.cardBorder),
    'chipBorder': _border(borders.chipBorder),
    'focusBorder': _border(borders.focusBorder),
  };
}

Map<String, Object>? _border(BorderSide side) => side.style == BorderStyle.none
    ? null
    : {'color': side.color.toARGB32(), 'width': side.width};
