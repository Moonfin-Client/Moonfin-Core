import 'package:flutter/material.dart';

import 'oled_tuning.dart';
import 'theme_spec.dart';

/// Mixes [c] with opaque black by [t] the way the two would blend on screen.
/// A plain [Color.lerp] fades a translucent white toward an opaque grey, which
/// reads lighter over a dark backdrop. Opaque colors come out the same either way.
Color _towardBlack(Color c, double t) {
  final alpha = c.a + (1 - c.a) * t;
  if (alpha == 0) return c;
  final keep = c.a * (1 - t) / alpha;
  return Color.from(
    alpha: alpha,
    red: c.r * keep,
    green: c.g * keep,
    blue: c.b * keep,
  );
}

/// Dividers and outlines are lerped toward this instead of toward black.
/// Hairlines that read fine over a dark grey vanish over pure black, so the
/// crush lifts them rather than pushing them down with everything else.
const Color _liftedBorder = Color(0xFF6A6A6A);

/// Returns [base] with its chrome pushed toward pure black by [t], or the
/// identical instance when [t] is [OledTuning.off].
ThemeSpec applyOled(ThemeSpec base, OledTuning t) {
  if (t.isOff) return base;

  // Liquid Glass is translucent panes over a drifting backdrop. Crushing the
  // panes to opaque black erases the effect, so glass themes get a darker
  // backdrop and keep their surfaces.
  final crush = base.isGlass ? t.surfaceCrush * 0.5 : t.surfaceCrush;
  Color k(Color c) => _towardBlack(c, crush);

  final c = base.colors;
  return base.withColors(
    c.copyWith(
      // The background ignores the glass carve-out. Switching those pixels off
      // is the whole point of the mode.
      background: _towardBlack(c.background, t.surfaceCrush),
      surface: base.isGlass ? c.surface : k(c.surface),
      surfaceVariant: k(c.surfaceVariant),
      card: k(c.card),
      inputBackground: k(c.inputBackground),
      inputFocused: k(c.inputFocused),
      buttonNormal: k(c.buttonNormal),
      buttonDisabled: k(c.buttonDisabled),
      inputBorder: Color.lerp(c.inputBorder, _liftedBorder, crush * 0.5)!,
    ),
  );
}
