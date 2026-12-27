import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// Text and icon colour that stays readable on top of a solid focus fill.
///
/// Read off the fill rather than taking a theme's own onButtonFocused, which
/// is picked to sit on the surface and not on this highlight. Moonfin pairs a
/// white fill with the accent and Neon Pulse pairs cyan with white, either of
/// which leaves the label barely there once the fill is behind it.
Color readableOnFocusFill(Color fill) =>
    ThemeData.estimateBrightnessForColor(fill) == Brightness.dark
    ? AppColorScheme.onSurface
    : AppColors.black;

/// WCAG contrast ratio between two opaque colors, from 1 to 21.
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// Ink for labels and icons on a selected tab, chip or toggle filled with
/// buttonActive: onAccent where it reads at 3:1 or better, otherwise black or
/// white, whichever reads better. Built-in themes keep [builtIn], the ink the
/// site always drew, since Moonfin's own white on its cyan is only 2.86:1.
Color inkOnButtonActive({Color? builtIn}) {
  final ink = AppColorScheme.onAccent;
  if (ThemeRegistry.builtInIds.contains(ThemeRegistry.active.id)) {
    return builtIn ?? ink;
  }
  final page = Color.alphaBlend(AppColorScheme.background, AppColors.black);
  final fill = Color.alphaBlend(AppColorScheme.buttonActive, page);
  if (contrastRatio(ink, fill) >= 3) return ink;
  final white = contrastRatio(AppColors.white, fill);
  return white >= contrastRatio(AppColors.black, fill)
      ? AppColors.white
      : AppColors.black;
}
