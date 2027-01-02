import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/idiom/app_ui_idiom.dart';
import '../../util/platform_detection.dart';

class AppTheme {
  const AppTheme._();

  /// The font families pubspec.yaml bundles. A theme naming any other font
  /// gets the app's default, where Flutter would pick the first fallback.
  static const _bundledFonts = {
    'Roboto',
    'ArchivoNarrow',
    'NeonPulseDisplay',
    'NeonPulseBody',
    'EightBitHero',
    'NotoSans',
    'Literata',
    'Jersey10',
  };

  // Roboto stops at about 900 codepoints and the pixel font at fewer, so
  // NotoSans stands behind every theme for the wider Latin, Greek and
  // Cyrillic a title can carry. The emoji fonts come after it, one per
  // platform, since an emoji typed next to text otherwise shows as a box.
  static const _defaultFallback = [
    'NotoSans',
    'Apple Color Emoji',
    'Segoe UI Emoji',
    'Noto Color Emoji',
  ];
  static List<String> _fontFallback = _defaultFallback;

  // Some stripped Android images have no Han glyphs. Reuse the subtitle
  // asset there, leaving regional font selection to the OS everywhere else.
  static Future<void> loadMissingHanFallback() async {
    if (!PlatformDetection.isAndroid) return;
    const channel = MethodChannel('org.moonfin.androidtv/platform');
    const family = 'MoonfinHan';
    if (_fontFallback.contains(family)) return;
    try {
      if (await channel.invokeMethod<bool>('hasHanGlyph') != false) return;
      final loader = FontLoader(family)
        ..addFont(rootBundle.load('assets/fonts/NotoSansCJK-Regular.otf'));
      await loader.load();
      _fontFallback = const [..._defaultFallback, family];
    } catch (error) {
      debugPrint('Could not initialize Han font fallback: $error');
    }
  }

  static String? _font(String? name) =>
      _bundledFonts.contains(name) ? name : null;

  static TextTheme _buildTextTheme(ThemeSpec spec) {
    final c = spec.colors;
    final font = _font(spec.fontFamily);
    final base = ThemeData(
      brightness: Brightness.dark,
      fontFamily: font,
      // Flutter's text styles for Linux name fallback fonts of their own,
      // which would win over the ones buildTheme sets.
      fontFamilyFallback: _fontFallback,
    ).textTheme;
    final titles = spec.accentTitles;
    final glow = spec.textGlow;
    final bodyFont = _font(spec.bodyFontFamily);
    // Orbitron titles and Rajdhani body text are spaced out a little,
    // wherever a theme uses them.
    final cinema = spec.id == ThemeRegistry.cinemaId;
    final displaySpacing = font == 'NeonPulseDisplay' ? 0.4 : 0.0;
    final bodySpacing = (bodyFont ?? font) == 'NeonPulseBody' ? 0.6 : null;

    TextStyle? display(TextStyle? style) {
      if (style == null) return null;
      return style.copyWith(
        color: titles ? c.accent : null,
        shadows: glow.isEmpty ? null : glow,
        height: cinema ? 1.08 : null,
        letterSpacing: cinema
            ? -0.6
            : displaySpacing == 0
            ? null
            : (style.letterSpacing ?? 0) + displaySpacing,
        fontWeight: cinema
            ? FontWeight.w600
            : titles ? FontWeight.bold : null,
      );
    }

    TextStyle? body(TextStyle? style) {
      if (style == null) return null;
      return style.copyWith(
        fontFamily: bodyFont,
        color: titles ? c.onSurface : null,
        letterSpacing: bodySpacing,
      );
    }

    return base.copyWith(
      displayLarge: display(base.displayLarge),
      displayMedium: display(base.displayMedium),
      displaySmall: display(base.displaySmall),
      headlineLarge: display(base.headlineLarge),
      headlineMedium: display(base.headlineMedium),
      headlineSmall: display(base.headlineSmall),
      titleLarge: display(base.titleLarge),
      titleMedium: display(base.titleMedium),
      titleSmall: display(base.titleSmall),
      bodyLarge: body(base.bodyLarge),
      bodyMedium: body(base.bodyMedium),
      bodySmall: body(base.bodySmall),
      labelLarge: body(base.labelLarge)?.copyWith(
        color: titles ? c.accent : null,
      ),
      labelMedium: body(base.labelMedium),
      labelSmall: body(base.labelSmall),
    );
  }

  static ThemeData buildTheme(ThemeSpec spec) {
    final c = spec.colors;
    // Pixel themes use blocky zero-radius chrome; other themes stay rounded.
    // Apple idioms get continuous-corner squircles instead of round-rects.
    final pixel = spec.isPixel;
    final cinema = spec.id == ThemeRegistry.cinemaId;
    final apple = AppUiIdiomResolver.current != AppUiIdiom.material;
    final OutlinedBorder buttonShape = pixel
        ? const RoundedRectangleBorder(borderRadius: BorderRadius.zero)
        : apple
            ? AppShapes.squircle(AppShapes.small)
            : JellyfinTokens.shapes.smallShape;
    final inputRadius =
        pixel ? BorderRadius.zero : JellyfinTokens.shapes.smallRadius;
    return ThemeData(
      useMaterial3: true,
      platform: switch (AppUiIdiomResolver.current) {
        AppUiIdiom.iosMobile => TargetPlatform.iOS,
        AppUiIdiom.macDesktop => TargetPlatform.macOS,
        AppUiIdiom.material => TargetPlatform.android,
        AppUiIdiom.tvosLeanback => null,
      },
      brightness: Brightness.dark,
      fontFamily: _font(spec.fontFamily),
      fontFamilyFallback: _fontFallback,
      colorScheme: ColorScheme.dark(
        primary: c.accent,
        secondary: cinema ? c.accentSecondary : JellyfinTokens.colors.secondary,
        surface: c.surface,
        surfaceContainerHighest: c.surfaceVariant,
        error: c.error ?? JellyfinTokens.colors.error,
        errorContainer: (c.error ?? JellyfinTokens.colors.error).withValues(alpha: 0.2),
        onErrorContainer: c.error ?? JellyfinTokens.colors.error,
        onPrimary: c.onAccent,
        onSurface: c.onSurface,
        scrim: c.scrim,
      ),
      scaffoldBackgroundColor: c.background,
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: c.accent.withValues(alpha: 0.40),
        selectionHandleColor: c.accent,
        cursorColor: c.accent,
      ),
      cardTheme: CardThemeData(
        // Blended from the spec, so OLED Mode reaches it and a see-through
        // Glass color can't show the page behind a dialog or sheet.
        color: Color.alphaBlend(c.surfaceVariant, c.background),
        shape: cinema
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: c.onSurface.withValues(alpha: 0.10)),
              )
            : buttonShape,
      ),
      listTileTheme: cinema
          ? ListTileThemeData(
              tileColor: c.surface,
              iconColor: c.accent,
              textColor: c.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            )
          : null,
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        elevation: 0,
      ),
      pageTransitionsTheme: spec.id == ThemeRegistry.cinemaId
          ? _cinemaTransitions
          : AppUiIdiomResolver.current == AppUiIdiom.iosMobile
          ? _cupertinoTransitions
          : _fadeScaleTransitions,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: c.surface,
        selectedItemColor: c.accent,
        unselectedItemColor: JellyfinTokens.colors.textSecondary,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.buttonNormal,
          foregroundColor: c.onButtonNormal,
          disabledBackgroundColor: c.buttonDisabled,
          disabledForegroundColor: c.onButtonDisabled,
          shape: buttonShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.onSurface,
          side: BorderSide(color: c.inputBorder),
          shape: buttonShape,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? c.inputFocused
              : c.inputBackground,
        ),
        border: OutlineInputBorder(
          borderRadius: inputRadius,
          borderSide: BorderSide(color: c.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: inputRadius,
          borderSide: BorderSide(color: c.inputBorderFocused, width: 2),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.rangeProgress,
        inactiveTrackColor: c.rangeTrack,
        thumbColor: c.rangeThumb,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.rangeProgress,
        linearTrackColor: c.rangeTrack,
      ),
      textTheme: _buildTextTheme(spec),
      chipTheme: ChipThemeData(
        backgroundColor: c.buttonNormal,
        shape: pixel ? buttonShape : JellyfinTokens.shapes.extraLargeShape,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: spec.isGlass ? const Color(0xD90E1117) : c.surface,
        surfaceTintColor: spec.isGlass ? Colors.transparent : null,
        shape: spec.isGlass
            ? RoundedRectangleBorder(
                borderRadius: AppRadius.circular(20),
                side: const BorderSide(color: Color(0x33FFFFFF), width: 1),
              )
            : pixel
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                    side: BorderSide(color: c.surfaceVariant, width: 2),
                  )
                : JellyfinTokens.shapes.largeShape,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return c.onAccent;
          }
          return null;
        }),
      ),
    );
  }

  static final darkTheme = buildTheme(ThemeRegistry.resolveById(ThemeRegistry.moonfinId));

  static const _fadeScaleTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.fuchsia: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.linux: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.macOS: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.windows: _FadeScalePageTransitionsBuilder(),
      TargetPlatform.iOS: _FadeScalePageTransitionsBuilder(),
    },
  );

  static const _cinemaTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: _FadeScalePageTransitionsBuilder(cinema: true),
      TargetPlatform.fuchsia: _FadeScalePageTransitionsBuilder(cinema: true),
      TargetPlatform.linux: _FadeScalePageTransitionsBuilder(cinema: true),
      TargetPlatform.macOS: _FadeScalePageTransitionsBuilder(cinema: true),
      TargetPlatform.windows: _FadeScalePageTransitionsBuilder(cinema: true),
      TargetPlatform.iOS: _FadeScalePageTransitionsBuilder(cinema: true),
    },
  );

  static const _cupertinoTransitions = PageTransitionsTheme(
    builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.fuchsia: CupertinoPageTransitionsBuilder(),
      TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    },
  );
}

class _FadeScalePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeScalePageTransitionsBuilder({this.cinema = false});

  final bool cinema;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final speed = cinema && MediaQuery.disableAnimationsOf(context)
        ? PageTransitionSpeed.off
        : GetIt.I.isRegistered<UserPreferences>()
        ? GetIt.I<UserPreferences>().get(UserPreferences.pageTransitionSpeed)
        : PageTransitionSpeed.medium;

    // The route owns this controller and there is no public way to retime it,
    // so without this a speed change would only take hold on the next route.
    // No Fade comes through here too. Handing back the child early would skip
    // the fade but leave the route running for Flutter's 450ms default.
    // ignore: invalid_use_of_protected_member
    final controller = route.controller;
    if (controller != null && controller.duration != speed.duration) {
      controller.duration = speed.duration;
      controller.reverseDuration = speed.duration;
      if (controller.isAnimating) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (controller.isAnimating) {
            final remaining = (1.0 - controller.value).clamp(0.0, 1.0);
            if (animation.status == AnimationStatus.forward) {
              controller.animateTo(
                1.0,
                duration: speed.duration * remaining,
                curve: Curves.linear,
              );
            } else if (animation.status == AnimationStatus.reverse) {
              controller.animateBack(
                0.0,
                duration: speed.duration * controller.value,
                curve: Curves.linear,
              );
            }
          }
        });
      }
    }

    final Animation<double> curved;
    final Tween<double> scaleTween;

    switch (speed) {
      case PageTransitionSpeed.off:
        return child;
      case PageTransitionSpeed.fast:
        // Snappy fade (150ms feel) with subtle scale
        curved = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.0, 0.7, curve: Curves.easeOutQuad),
          reverseCurve: const Interval(0.3, 1.0, curve: Curves.easeInQuad),
        );
        scaleTween = Tween<double>(begin: 0.97, end: 1.0);
      case PageTransitionSpeed.medium:
        // Balanced fade (300ms) with moderate scale
        curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        scaleTween = Tween<double>(begin: 0.94, end: 1.0);
      case PageTransitionSpeed.slow:
        // Deliberate cinematic long fade (450ms) with more depth
        curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutSine,
          reverseCurve: Curves.easeInOutSine,
        );
        scaleTween = Tween<double>(begin: 0.90, end: 1.0);
    }

    if (cinema) {
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.018), end: Offset.zero)
              .animate(curved),
          child: PlatformDetection.isTV
              ? _ClosingPicture(animation: animation, child: child)
              : child,
        ),
      );
    }
    return FadeTransition(
      opacity: curved,
      child: ScaleTransition(
        scale: scaleTween.animate(curved),
        child: PlatformDetection.isTV
            ? _ClosingPicture(animation: animation, child: child)
            : child,
      ),
    );
  }
}

/// Fades a closing page out as one picture of its last frame. A TV's GPU can't
/// blend a page full of artwork fast enough for every frame of the fade.
class _ClosingPicture extends SingleChildRenderObjectWidget {
  const _ClosingPicture({required this.animation, super.child});

  final Animation<double> animation;

  @override
  _RenderClosingPicture createRenderObject(BuildContext context) =>
      _RenderClosingPicture(
        animation,
        MediaQuery.devicePixelRatioOf(context),
      );

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderClosingPicture renderObject,
  ) => renderObject
    ..animation = animation
    ..pixelRatio = MediaQuery.devicePixelRatioOf(context);
}

class _RenderClosingPicture extends RenderRepaintBoundary {
  _RenderClosingPicture(this._animation, this.pixelRatio);

  double pixelRatio;
  ui.Image? _picture;

  Animation<double> _animation;
  set animation(Animation<double> value) {
    if (value == _animation) return;
    if (attached) {
      _animation.removeStatusListener(_onStatus);
      value.addStatusListener(_onStatus);
    }
    _animation = value;
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _animation.addStatusListener(_onStatus);
  }

  @override
  void detach() {
    _animation.removeStatusListener(_onStatus);
    _drop();
    super.detach();
  }

  void _drop() {
    _picture?.dispose();
    _picture = null;
  }

  // Runs as the page is popped, before focus leaves it. Painting it again
  // later would catch its buttons halfway through losing their highlight.
  void _onStatus(AnimationStatus status) {
    _drop();
    final last = layer as OffsetLayer?;
    // A platform view can't be part of a picture.
    if (status == AnimationStatus.reverse &&
        last != null &&
        last.supportsRasterization()) {
      _picture = last.toImageSync(Offset.zero & size, pixelRatio: pixelRatio);
    }
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final picture = _picture;
    if (picture == null) return super.paint(context, offset);
    paintImage(
      canvas: context.canvas,
      rect: offset & size,
      image: picture,
      fit: BoxFit.fill,
    );
  }
}
