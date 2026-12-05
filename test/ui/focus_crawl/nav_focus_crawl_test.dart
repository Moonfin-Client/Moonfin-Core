import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show NavbarPosition, SidebarStyle, TopNavbarStyle;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../support/focus_crawler.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

/// Stands in for home's rows: three rows of cards under the chrome. Like
/// home, Left off a row's first card goes to the sidebar, which Reel and
/// Mosaic only open that way.
class _Rows extends StatelessWidget {
  const _Rows();

  static KeyEventResult _leftEdge(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.arrowLeft ||
        GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) !=
            NavbarPosition.left) {
      return KeyEventResult.ignored;
    }
    return NavigationLayout.focusNavbar()
        ? KeyEventResult.handled
        : KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        for (var row = 0; row < 3; row++)
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Row(
              children: [
                for (var card = 0; card < 4; card++)
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Focus(
                      debugLabel: 'card $row.$card',
                      autofocus: row == 0 && card == 0,
                      onKeyEvent: card == 0 ? _leftEdge : null,
                      child: const SizedBox(width: 160, height: 90),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

void main() {
  late UserPreferences prefs;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
  });

  tearDown(tearDownBottomNav);

  Future<void> crawlChrome(WidgetTester tester, String themeId) async {
    useTvView(tester);
    ThemeRegistry.setActiveById(themeId);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: tvAppBuilder,
        home: const Scaffold(
          body: NavigationLayout(activeRoute: '/home', child: _Rows()),
        ),
      ),
    );
    // The rail ignores focus for a moment after it mounts.
    await tester.pump(const Duration(seconds: 1));
    await settleFocus(tester);

    final problems = await crawlFocus(
      tester,
      screen: find.byType(NavigationLayout),
      // Mosaic's closed menu button is for a pointer. A remote opens the
      // panel straight onto Home with Left from the content.
      isTarget: (node) => node.debugLabel != 'MosaicMenuButton',
    );
    expect(problems, isEmpty, reason: problems.join('\n'));
  }

  // A slow TV can draw the opening rail's first frame after the labels' delay
  // has run out. The labels still wait until the rail has room for them.
  testWidgets('the classic sidebar opening on a late frame fits its rows', (
    tester,
  ) async {
    await prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
    await prefs.set(UserPreferences.sidebarStyle, SidebarStyle.classic);
    useTvView(tester);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: tvAppBuilder,
        home: const Scaffold(
          body: NavigationLayout(activeRoute: '/home', child: _Rows()),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    expect(NavigationLayout.focusNavbar(), isTrue);
    await tester.pump(const Duration(milliseconds: 400));
    for (var frame = 0; frame < 30; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
    }

    expect(find.text('Home'), findsOneWidget);
  });

  for (final themeId in ThemeRegistry.builtInIds) {
    for (final style in TopNavbarStyle.values) {
      testWidgets('the ${style.name} top bar under $themeId', (tester) async {
        await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        await prefs.set(UserPreferences.topNavbarStyle, style);
        await crawlChrome(tester, themeId);
      });
    }

    for (final style in SidebarStyle.values) {
      testWidgets('the ${style.name} sidebar under $themeId', (tester) async {
        await prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
        await prefs.set(UserPreferences.sidebarStyle, style);
        await crawlChrome(tester, themeId);
      });
    }
  }
}
