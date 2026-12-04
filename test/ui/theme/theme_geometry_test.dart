import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show NavbarPosition, SidebarStyle, TopNavbarStyle;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/theme/focus_foreground.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_theme.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/overlay_color_palette.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../support/focus_crawler.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

/// What each built-in drew before card.*, navSurface and scrims were read
/// from the theme.
class _Before {
  /// The top pill and back buttons had no fill.
  final bool clearBars;

  /// The bars drew Glass's own glass surfaces.
  final bool glassLook;

  /// The accent edge on the pill, rail and bottom nav.
  final bool edge;

  /// The RGB the detail scrims take now. Only Moonfin's is the old black.
  final int scrimRgb;

  const _Before({
    this.clearBars = false,
    this.glassLook = false,
    this.edge = false,
    required this.scrimRgb,
  });
}

const _before = {
  ThemeRegistry.moonfinId: _Before(scrimRgb: 0x000000),
  ThemeRegistry.neonPulseId: _Before(
    clearBars: true,
    edge: true,
    scrimRgb: 0x0B0420,
  ),
  ThemeRegistry.glassId: _Before(
    clearBars: true,
    glassLook: true,
    scrimRgb: 0x060810,
  ),
  ThemeRegistry.eightbitHeroId: _Before(scrimRgb: 0x1A1C2C),
};

/// A copy of built-in [base] as a store theme, changed by [edit].
ThemeSpec _variant(
  String base,
  String id,
  void Function(Map<String, dynamic> json) edit,
) {
  final json =
      jsonDecode(jsonEncode(ThemeRegistry.resolveById(base).toJson()))
          as Map<String, dynamic>;
  json['id'] = id;
  json['displayName'] = id;
  edit(json);
  return ThemeSpec.fromJson(json);
}

void _use(ThemeSpec spec) {
  ThemeRegistry.registerCustom(spec);
  ThemeRegistry.setActiveById(spec.id);
}

ThemeSpec _withNavSurface(String surface) =>
    _variant(ThemeRegistry.moonfinId, 'nav_$surface', (json) {
      json['navSurface'] = surface;
    });

const _purple = Color(0xFF9B5CFF);

/// Neon Pulse but purple, on glass bars with glowing cards.
ThemeSpec _purpleNeon() =>
    _variant(ThemeRegistry.neonPulseId, 'neon_purple', (json) {
      const hex = '#FF9B5CFF';
      (json['colors'] as Map)['accent'] = hex;
      ((json['borders'] as Map)['focusBorder'] as Map)['color'] = hex;
      json.remove('transparentNavbarSurface');
      json['navSurface'] = 'glass';
      json['card'] = {'focusEffect': 'glow'};
    });

Color _solid(UserPreferences prefs) => OverlayColorPalette.resolveColor(
  prefs.get(UserPreferences.navbarColor),
).withValues(alpha: prefs.get(UserPreferences.navbarOpacity) / 100.0);

/// The bottom nav's fill as it was worked out before navSurface.
Color _bottomSurfaceBefore(UserPreferences prefs) {
  if (ThemeRegistry.active.transparentNavbarSurface) {
    return Color.alphaBlend(
      AppColorScheme.background.withValues(alpha: 0.82),
      AppColorScheme.surface,
    );
  }
  final opacity = prefs.get(UserPreferences.navbarOpacity) / 100.0;
  return Color.alphaBlend(
    OverlayColorPalette.resolveColor(
      prefs.get(UserPreferences.navbarColor),
    ).withValues(alpha: 0.78 + 0.19 * opacity),
    AppColorScheme.surface,
  );
}

Border _accentEdge(double width) => Border.fromBorderSide(
  ThemeRegistry.active.borders.chipBorder.copyWith(
    color: AppColorScheme.accent,
    width: width,
  ),
);

Future<void> _pumpTvChrome(
  WidgetTester tester,
  UserPreferences prefs,
  NavbarPosition position,
) async {
  useTvView(tester);
  await prefs.set(UserPreferences.navbarPosition, position);
  await prefs.set(UserPreferences.topNavbarStyle, TopNavbarStyle.classic);
  await prefs.set(UserPreferences.sidebarStyle, SidebarStyle.classic);
  // A fresh layout, as after leaving Settings, rather than one switching
  // its bar mid-test.
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: tvAppBuilder,
      home: const Scaffold(
        body: NavigationLayout(
          activeRoute: '/home',
          child: SizedBox.expand(),
        ),
      ),
    ),
  );
  // The rail ignores focus for a moment after it mounts.
  await tester.pump(const Duration(seconds: 1));
  if (position == NavbarPosition.left) {
    NavigationLayout.focusNavbar();
    await tester.pump(const Duration(seconds: 1));
  }
}

Future<void> _pumpPhoneBackButton(
  WidgetTester tester,
  UserPreferences prefs,
) async {
  usePhoneView(tester);
  PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
  await prefs.set(UserPreferences.navbarPosition, NavbarPosition.bottom);
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: NavigationLayout(
          activeRoute: '/home',
          showBackButton: true,
          child: SizedBox.expand(),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<BottomNavTheme> _bottomTheme(WidgetTester tester) async {
  late BottomNavTheme theme;
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) {
          theme = BottomNavTheme.resolve(context);
          return const SizedBox();
        },
      ),
    ),
  );
  return theme;
}

Finder _in(Type chrome, Finder matching) =>
    find.descendant(of: find.byType(chrome), matching: matching);

/// The classic pill: the toolbar's clip around a zero-padded container.
BoxDecoration _pill(WidgetTester tester) {
  final clip = tester.widget<ClipRRect>(
    _in(
      TopToolbar,
      find.byWidgetPredicate(
        (w) =>
            w is ClipRRect &&
            w.child is Container &&
            (w.child as Container).padding == EdgeInsets.zero,
      ),
    ),
  );
  return (clip.child as Container).decoration as BoxDecoration;
}

/// The classic TV rail's backdrop while the rail is open.
BoxDecoration _rail(WidgetTester tester) =>
    tester
            .widget<Container>(
              _in(
                LeftSidebar,
                find.byWidgetPredicate(
                  (w) =>
                      w is Container &&
                      w.constraints ==
                          const BoxConstraints.tightFor(width: 264) &&
                      w.decoration is BoxDecoration,
                ),
              ),
            )
            .decoration
        as BoxDecoration;

BoxDecoration _backButton(WidgetTester tester) =>
    tester
            .widget<Container>(
              find
                  .ancestor(
                    of: find.byIcon(Icons.arrow_back),
                    matching: find.byType(Container),
                  )
                  .first,
            )
            .decoration
        as BoxDecoration;

Finder get _glassHairline => find.byWidgetPredicate(
  (w) => w is CustomPaint && w.painter is GlassHairlinePainter,
);

/// The floating back button's own glass, a 40 px circle.
Finder get _backButtonGlass => find.byWidgetPredicate((w) {
  final painter = w is CustomPaint ? w.painter : null;
  return painter is GlassHairlinePainter && painter.radius == 20;
});

Finder get _cardGlow => find.byWidgetPredicate((w) {
  final glow = ThemeRegistry.active.borders.focusGlow;
  final decoration = w is Container ? w.decoration : null;
  return glow.isNotEmpty &&
      decoration is BoxDecoration &&
      listEquals(decoration.boxShadow, glow);
});

Future<void> _pumpFocusedCard(
  WidgetTester tester, {
  bool suppressFocusGlow = false,
  bool cardFocusExpansion = true,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Center(
          child: MediaCard(
            title: 'A Movie',
            width: 150,
            aspectRatio: 2 / 3,
            itemType: 'Movie',
            externalIsFocused: true,
            suppressFocusGlow: suppressFocusGlow,
            cardFocusExpansion: cardFocusExpansion,
            onTap: () {},
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
}

double _cardScale(WidgetTester tester) => tester
    .widget<AnimatedScale>(_in(MediaCard, find.byType(AnimatedScale)).first)
    .scale;

void main() {
  late UserPreferences prefs;
  late GlassTier tier;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    tier = GlassSettings.tier;
  });

  tearDown(() async {
    GlassSettings.tier = tier;
    ThemeRegistry.replaceCustomThemes(const []);
    await tearDownBottomNav();
  });

  group('built-ins keep their look', () {
    for (final MapEntry(key: id, value: before) in _before.entries) {
      testWidgets('$id cards', (tester) async {
        ThemeRegistry.setActiveById(id);
        expect(MediaCard.focusScale, 1.05);
        PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
        expect(MediaCard.focusScale, 1.12);
        PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
        expect(
          math.max(3.0, ThemeRegistry.active.borders.focusBorder.width),
          3.0,
        );
        expect(AppColorScheme.cardFocusGlow, isFalse);

        // Rows suppress the glow and the rest draw what the theme has.
        await _pumpFocusedCard(tester, suppressFocusGlow: true);
        expect(_cardGlow, findsNothing);
        await _pumpFocusedCard(tester);
        expect(
          _cardGlow,
          ThemeRegistry.active.borders.focusGlow.isEmpty
              ? findsNothing
              : findsOneWidget,
        );
      });

      testWidgets('$id top bar', (tester) async {
        ThemeRegistry.setActiveById(id);
        await _pumpTvChrome(tester, prefs, NavbarPosition.top);
        if (before.glassLook) {
          expect(_in(TopToolbar, find.byType(GlassSurface)), findsWidgets);
          return;
        }
        final pill = _pill(tester);
        expect(pill.color, before.clearBars ? Colors.transparent : _solid(prefs));
        expect(pill.border, before.edge ? _accentEdge(1.0) : isNull);
      });

      testWidgets('$id sidebar', (tester) async {
        ThemeRegistry.setActiveById(id);
        await _pumpTvChrome(tester, prefs, NavbarPosition.left);
        if (before.glassLook) {
          expect(_in(LeftSidebar, find.byType(GlassSurface)), findsWidgets);
          return;
        }
        final rail = _rail(tester);
        // Sidebars ignored the transparent flag, so every built-in fills.
        expect(rail.color, _solid(prefs));
        expect(
          rail.border,
          before.edge
              ? Border(
                  right: ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: AppColorScheme.accent,
                    width: 1.2,
                  ),
                )
              : isNull,
        );
      });

      testWidgets('$id back button and bottom nav', (tester) async {
        ThemeRegistry.setActiveById(id);
        await _pumpPhoneBackButton(tester, prefs);
        final back = _backButton(tester);
        expect(back.color, before.clearBars ? Colors.transparent : _solid(prefs));
        expect(back.border, isNull);

        final bottom = await _bottomTheme(tester);
        expect(bottom.surface, _bottomSurfaceBefore(prefs));
        expect(bottom.edgeGlow, before.edge ? AppColorScheme.accent : isNull);
        expect(bottom.glass, before.glassLook);
        expect(bottom.hairline.color, isNot(Colors.transparent));
        if (AppColorScheme.navBorder != null) {
          expect(bottom.hairline, AppColorScheme.navBorder);
        }
      });

      test('$id scrims and selected labels', () {
        ThemeRegistry.setActiveById(id);
        final scrim = AppColorScheme.scrim;
        expect(scrim.toARGB32() & 0xFFFFFF, before.scrimRgb);
        if (before.scrimRgb == 0) {
          expect(scrim.withAlpha(0xCC), const Color(0xCC000000));
          expect(
            scrim.withValues(alpha: 0.55),
            Colors.black.withValues(alpha: 0.55),
          );
        }
        expect(inkOnButtonActive(), AppColorScheme.onAccent);
        expect(inkOnButtonActive(builtIn: Colors.white), Colors.white);
      });
    }
  });

  group('a store theme gets what SCHEMA says', () {
    testWidgets('card.focusScale replaces the default while cards grow', (
      tester,
    ) async {
      _use(
        _variant(ThemeRegistry.moonfinId, 'scale', (json) {
          json['card'] = {'focusScale': 1.1};
        }),
      );
      expect(MediaCard.focusScale, 1.1);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      expect(MediaCard.focusScale, 1.1);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);

      await _pumpFocusedCard(tester);
      expect(_cardScale(tester), 1.1);
      await _pumpFocusedCard(tester, cardFocusExpansion: false);
      expect(_cardScale(tester), 1.0);
    });

    testWidgets('card.focusEffect glow draws the glow even in rows', (
      tester,
    ) async {
      _use(
        _variant(ThemeRegistry.moonfinId, 'glow', (json) {
          (json['borders'] as Map)['focusGlow'] = [
            {'color': '#99FF0000', 'blurRadius': 8},
          ];
          json['card'] = {'focusEffect': 'glow'};
        }),
      );
      expect(AppColorScheme.cardFocusGlow, isTrue);
      await _pumpFocusedCard(tester, suppressFocusGlow: true);
      expect(_cardGlow, findsOneWidget);
    });

    for (final (surface, pillFill, railFill) in [
      ('solid', 1.0, 1.0),
      ('translucent', 0.7, 0.7),
      ('transparent', 0.0, 1.0),
      ('glass', 0.0, null),
    ]) {
      testWidgets('navSurface $surface', (tester) async {
        GlassSettings.tier = GlassTier.sheen;
        _use(_withNavSurface(surface));
        final solid = _solid(prefs);
        Color at(double share) => solid.withValues(alpha: solid.a * share);

        await _pumpTvChrome(tester, prefs, NavbarPosition.top);
        expect(
          _pill(tester).color,
          pillFill == 0 ? Colors.transparent : at(pillFill),
        );
        expect(
          _in(TopToolbar, _glassHairline),
          surface == 'glass' ? findsWidgets : findsNothing,
        );

        await _pumpTvChrome(tester, prefs, NavbarPosition.left);
        if (railFill == null) {
          expect(_in(LeftSidebar, _glassHairline), findsWidgets);
        } else {
          expect(_rail(tester).color, at(railFill));
        }

        await _pumpPhoneBackButton(tester, prefs);
        expect(
          _backButton(tester).color,
          pillFill == 0 ? Colors.transparent : at(pillFill),
        );
        expect(
          _backButtonGlass,
          surface == 'glass' ? findsOneWidget : findsNothing,
        );

        final bottom = await _bottomTheme(tester);
        final flat = _bottomSurfaceBefore(prefs);
        expect(
          bottom.surface,
          surface == 'translucent'
              ? flat.withValues(alpha: flat.a * 0.7)
              : flat,
        );
        expect(bottom.glass, surface == 'glass');
      });
    }

    testWidgets('navBorder edges the pill, the rail and the bottom nav', (
      tester,
    ) async {
      const edge = BorderSide(color: Color(0xFF112233), width: 2);
      _use(
        _variant(ThemeRegistry.moonfinId, 'edged', (json) {
          (json['borders'] as Map)['navBorder'] = {
            'color': '#FF112233',
            'width': 2,
          };
        }),
      );
      await _pumpTvChrome(tester, prefs, NavbarPosition.top);
      expect(_pill(tester).border, const Border.fromBorderSide(edge));
      await _pumpTvChrome(tester, prefs, NavbarPosition.left);
      expect(_rail(tester).border, const Border(right: edge));
      expect((await _bottomTheme(tester)).hairline, edge);
    });

    test('colors.scrim tints the detail scrims', () {
      _use(
        _variant(ThemeRegistry.moonfinId, 'red_scrim', (json) {
          (json['colors'] as Map)['scrim'] = '#80FF0000';
        }),
      );
      expect(
        AppColorScheme.scrim.withValues(alpha: 0.8),
        const Color(0xFFFF0000).withValues(alpha: 0.8),
      );
    });

    test('ArchivoNarrow works as either font, and unknown fonts fall back', () {
      final base = AppTheme.buildTheme(
        ThemeRegistry.resolveById(ThemeRegistry.moonfinId),
      ).textTheme;
      ThemeSpec font(String key, String name) =>
          _variant(ThemeRegistry.moonfinId, 'font', (json) {
            json[key] = name;
          });

      final display = AppTheme.buildTheme(
        font('fontFamily', 'ArchivoNarrow'),
      ).textTheme;
      expect(display.titleLarge!.fontFamily, 'ArchivoNarrow');
      expect(display.bodyMedium!.fontFamily, 'ArchivoNarrow');

      final body = AppTheme.buildTheme(
        font('bodyFontFamily', 'ArchivoNarrow'),
      ).textTheme;
      expect(body.titleLarge!.fontFamily, base.titleLarge!.fontFamily);
      expect(body.bodyMedium!.fontFamily, 'ArchivoNarrow');

      for (final key in ['fontFamily', 'bodyFontFamily']) {
        final unknown = AppTheme.buildTheme(
          font(key, 'Comic Sans MS'),
        ).textTheme;
        expect(unknown.titleLarge!.fontFamily, base.titleLarge!.fontFamily);
        expect(unknown.bodyMedium!.fontFamily, base.bodyMedium!.fontFamily);
      }
    });

    testWidgets('a selected label on buttonActive stays readable', (
      tester,
    ) async {
      final bluesney = ThemeSpec.fromJson(
        jsonDecode(
              File(
                'packages/design/test/fixtures/themes/good/'
                'bluesneyplus.theme.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>,
      );
      _use(bluesney);
      final fill = AppColorScheme.buttonActive;
      expect(contrastRatio(AppColorScheme.onAccent, fill), lessThan(1.01));
      expect(inkOnButtonActive(), Colors.white);
      expect(inkOnButtonActive(builtIn: Colors.white), Colors.white);
      expect(contrastRatio(inkOnButtonActive(), fill), greaterThan(3));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SlidingPillTabs(
              labels: const ['One', 'Two'],
              selectedIndex: 0,
              onChanged: (_) {},
            ),
          ),
        ),
      );
      expect(tester.widget<Text>(find.text('One')).style?.color, Colors.white);

      // onAccent stays where it reads, and a light fill gets black.
      _use(
        _variant(ThemeRegistry.moonfinId, 'readable', (json) {
          (json['colors'] as Map)['buttonActive'] = '#FF0A3D62';
        }),
      );
      expect(inkOnButtonActive(), AppColorScheme.onAccent);
      _use(
        _variant(ThemeRegistry.moonfinId, 'light_fill', (json) {
          (json['colors'] as Map)['buttonActive'] = '#FFFFE082';
        }),
      );
      expect(inkOnButtonActive(), AppColors.black);
    });
  });

  testWidgets('Neon Pulse but purple, with glass bars and glowing cards', (
    tester,
  ) async {
    GlassSettings.tier = GlassTier.sheen;
    _use(_purpleNeon());
    expect(AppColorScheme.accent, _purple);
    expect(AppColorScheme.navSurface, ThemeNavSurface.glass);
    expect(AppColorScheme.cardFocusGlow, isTrue);
    expect(MediaCard.focusScale, 1.05);
    expect(inkOnButtonActive(), Colors.white);

    await _pumpFocusedCard(tester, suppressFocusGlow: true);
    expect(_cardGlow, findsOneWidget);

    await _pumpTvChrome(tester, prefs, NavbarPosition.top);
    final pill = _pill(tester);
    expect(pill.color, Colors.transparent);
    expect(pill.border, _accentEdge(1.0));
    expect(_in(TopToolbar, _glassHairline), findsWidgets);

    await _pumpTvChrome(tester, prefs, NavbarPosition.left);
    expect(_in(LeftSidebar, _glassHairline), findsWidgets);

    await _pumpPhoneBackButton(tester, prefs);
    expect(_backButton(tester).color, Colors.transparent);
    expect(_backButtonGlass, findsOneWidget);

    final bottom = await _bottomTheme(tester);
    expect(bottom.glass, isTrue);
    expect(bottom.edgeGlow, _purple);
  });
}
