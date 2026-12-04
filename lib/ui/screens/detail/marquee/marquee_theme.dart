import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../preference/user_preferences.dart';

/// Every color, corner and flag Marquee reads from the active theme. The rest
/// of Marquee asks this file and never the theme itself, so moving to the
/// themes v2 tokens only touches this file.
abstract final class MarqueeTheme {
  static bool get pixel => AppColorScheme.isPixel;
  static bool get glass => AppColorScheme.isGlass;

  static Color get background => AppColorScheme.background;
  static Color get text => AppColorScheme.onSurface;
  static Color get muted => AppColorScheme.onSurface.withValues(alpha: 0.72);
  static Color get faint => AppColorScheme.onSurface.withValues(alpha: 0.5);
  static Color get accent => AppColorScheme.accent;
  static Color get onAccent => AppColorScheme.onAccent;

  /// The tab bar, the strip and the panels behind the details groups.
  static Color get bar =>
      AppColorScheme.onSurface.withValues(alpha: glass ? 0.12 : 0.08);

  /// The tab bar sits over the art, which can be light, so it is the page
  /// background made mostly opaque, with the strip's light tint on top so
  /// it still shows where there is no art.
  static Color get tabBar => glass
      ? bar
      : Color.alphaBlend(bar, AppColorScheme.background.withValues(alpha: 0.7));
  static Color get barBorder =>
      glass ? Colors.white.withValues(alpha: 0.18) : Colors.transparent;

  /// The ticket: the focused button colors, or the resting ones.
  static Color get ticketFocused => AppColorScheme.buttonFocused;
  static Color get onTicketFocused => AppColorScheme.onButtonFocused;

  /// The ticket at rest on TV: lighter than the other buttons, so it still
  /// leads, but not the focused white, so focus landing on it shows.
  static Color get ticketResting =>
      Color.alphaBlend(ticketFocused.withValues(alpha: 0.3), bar);

  /// A focused tab or pill, the app's focused pill look.
  static Color get pillFocusFill => Colors.white.withValues(alpha: 0.18);
  /// The outline round whatever has focus, everywhere on the page: the
  /// viewer's focus color, the one the cards use. Themes v2 moves it to the
  /// theme's token, so a theme or the theme editor can set it.
  static Color get focusRing => Color(
    GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue,
  );
  static Color get pillHoverFill => Colors.white.withValues(alpha: 0.08);

  static Color get chipBackground =>
      ThemeRegistry.active.borders.chipBackground;
  static BorderSide get chipBorder => ThemeRegistry.active.borders.chipBorder;

  static Color get statusAvailable => AppColorScheme.statusAvailable;
  static Color get statusError => AppColorScheme.statusError;

  /// Corners go square on a pixel theme.
  static double radius(double value) => pixel ? 0 : value;
  static BorderRadius circular(double value) => AppRadius.circular(value);

  static Color get placeholder =>
      AppColorScheme.onSurface.withValues(alpha: 0.1);
}
