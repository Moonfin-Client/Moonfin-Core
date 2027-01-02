import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/idiom/app_ui_idiom.dart';

const String kCleanSettingsFontFamily = 'NotoSans';

Widget withCleanSettingsTypography(BuildContext context, Widget child) {
  final theme = Theme.of(context);
  final cinema = ThemeRegistry.cinemaPresentation;
  final settingsFont = cinema
      ? theme.textTheme.bodyLarge?.fontFamily
      : kCleanSettingsFontFamily;
  final apple = AppUiIdiomResolver.isApple;
  final cleanTextTheme = cinema
      ? theme.textTheme
      : theme.textTheme.apply(fontFamily: settingsFont);
  final cleanPrimaryTextTheme = cinema
      ? theme.primaryTextTheme
      : theme.primaryTextTheme.apply(fontFamily: settingsFont);

  TextStyle? cleanStyle(TextStyle? style, TextStyle? fallback) {
    final base = style ?? fallback;
    if (base == null) return null;
    return base.copyWith(fontFamily: settingsFont);
  }

  return Theme(
    data: theme.copyWith(
      scaffoldBackgroundColor: apple && !cinema
          ? Color.alphaBlend(
              Colors.white.withValues(alpha: 0.05),
              theme.scaffoldBackgroundColor,
            )
          : null,
      textTheme: cleanTextTheme,
      primaryTextTheme: cleanPrimaryTextTheme,
      listTileTheme: theme.listTileTheme.copyWith(
        titleTextStyle: cleanStyle(
          theme.listTileTheme.titleTextStyle,
          cleanTextTheme.bodyLarge,
        ),
        subtitleTextStyle: cleanStyle(
          theme.listTileTheme.subtitleTextStyle,
          cleanTextTheme.bodyMedium,
        ),
      ),
      dialogTheme: theme.dialogTheme.copyWith(
        titleTextStyle: cleanStyle(
          theme.dialogTheme.titleTextStyle,
          cleanTextTheme.titleLarge,
        ),
        contentTextStyle: cleanStyle(
          theme.dialogTheme.contentTextStyle,
          cleanTextTheme.bodyMedium,
        ),
      ),
    ),
    // Outside Cinema, NotoSans replaces the theme's font, so the pixel
    // font's shrink is undone. The wrapper is always present so a theme change
    // never rebuilds the screen below it.
    child: MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(
          MediaQuery.textScalerOf(context).scale(1) /
              (cinema ? 1 : ThemeRegistry.active.textScale),
        ),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(fontFamily: settingsFont),
        child: child,
      ),
    ),
  );
}
