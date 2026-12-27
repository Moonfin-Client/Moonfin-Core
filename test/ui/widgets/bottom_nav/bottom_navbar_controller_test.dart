import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_navbar.dart';
import 'package:moonfin/ui/widgets/bottom_nav/split_bar.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/focus/input_mode_tracker.dart';

import 'bottom_nav_fakes.dart';

const _sampleLibraries = [
  AggregatedLibrary(
    id: 'lib-movies',
    name: 'Movies',
    collectionType: 'movies',
    serverId: 'srv',
  ),
  AggregatedLibrary(
    id: 'lib-shows',
    name: 'TV Shows',
    collectionType: 'tvshows',
    serverId: 'srv',
  ),
];

void main() {
  late UserPreferences prefs;

  setUp(() async {
    final setup = await setUpBottomNav(libraries: _sampleLibraries);
    prefs = setup.prefs;
  });

  tearDown(() async {
    BottomNavbar.isFocusedNotifier.value = false;
    await tearDownBottomNav();
  });

  Widget routedBottomNavApp({
    String initialLocation = '/home',
    FocusNode? contentNode,
    List<String>? navigatedLocations,
  }) {
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/home',
          builder: (_, _) => Scaffold(
            body: NavigationLayout(
              activeRoute: '/home',
              child: Center(
                child: ElevatedButton(
                  focusNode: contentNode,
                  onPressed: () {},
                  child: const Text('Home Content'),
                ),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/search',
          builder: (_, _) {
            navigatedLocations?.add('/search');
            return const Scaffold(
              body: NavigationLayout(
                activeRoute: '/search',
                child: Center(child: Text('Search Page')),
              ),
            );
          },
        ),
        GoRoute(
          path: '/favorites',
          builder: (_, _) {
            navigatedLocations?.add('/favorites');
            return const Scaffold(
              body: NavigationLayout(
                activeRoute: '/favorites',
                child: Center(child: Text('Favorites Page')),
              ),
            );
          },
        ),
        GoRoute(
          path: '/library/:id',
          builder: (_, state) {
            final loc = '/library/${state.pathParameters['id']}';
            navigatedLocations?.add(loc);
            return Scaffold(
              body: Center(child: Text('Library ${state.pathParameters['id']}')),
            );
          },
        ),
      ],
    );
    return InputModeTracker(
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }

  String? focusedDebugLabel() => FocusManager.instance.primaryFocus?.debugLabel;

  testWidgets(
    'focusNavbar and D-pad Left/Right navigate Home, Search, Libraries, Favorites, You and wrap',
    (tester) async {
      usePhoneView(tester);
      final contentNode = FocusNode(debugLabel: 'ContentItem');
      addTearDown(contentNode.dispose);

      await tester.pumpWidget(routedBottomNavApp(contentNode: contentNode));
      await tester.pumpAndSettle();

      contentNode.requestFocus();
      await tester.pump();
      expect(contentNode.hasFocus, isTrue);
      expect(BottomNavbar.isFocusedNotifier.value, isFalse);

      // Jump to bottom navbar.
      expect(NavigationLayout.focusNavbar(), isTrue);
      await tester.pump();
      expect(BottomNavbar.isFocusedNotifier.value, isTrue);
      expect(focusedDebugLabel(), 'BottomNavTab:home');

      // D-pad Right steps through Search -> Libraries -> Favorites -> You -> wraps to Home.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:search');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:libraries');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:favorites');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:you');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:home');

      // D-pad Left wraps straight from Home to You.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:you');

      // D-pad Up returns focus cleanly to the previous content widget.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(contentNode.hasFocus, isTrue);
      expect(BottomNavbar.isFocusedNotifier.value, isFalse);
    },
  );

  testWidgets(
    'stepBottomTab (LB/RB) and toggleNavbarFocus (Select/Start) jump straight to tabs and back',
    (tester) async {
      usePhoneView(tester);
      final contentNode = FocusNode(debugLabel: 'ContentItem');
      addTearDown(contentNode.dispose);

      await tester.pumpWidget(routedBottomNavApp(contentNode: contentNode));
      await tester.pumpAndSettle();

      contentNode.requestFocus();
      await tester.pump();

      // RB from Home content steps straight to Search tab.
      expect(NavigationLayout.stepBottomTab(1), isTrue);
      await tester.pump();
      expect(BottomNavbar.isFocusedNotifier.value, isTrue);
      expect(focusedDebugLabel(), 'BottomNavTab:search');

      // LB steps back to Home, then wraps to You.
      expect(NavigationLayout.stepBottomTab(-1), isTrue);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:home');

      expect(NavigationLayout.stepBottomTab(-1), isTrue);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:you');

      // Toggle returns focus right back to contentNode.
      expect(NavigationLayout.toggleNavbarFocus(), isTrue);
      await tester.pump();
      expect(contentNode.hasFocus, isTrue);
      expect(BottomNavbar.isFocusedNotifier.value, isFalse);

      // Toggle again returns focus to active tab (Home).
      expect(NavigationLayout.toggleNavbarFocus(), isTrue);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:home');
    },
  );

  testWidgets(
    'controller A opens Search, Libraries sheet (with D-pad selection), and You hub',
    (tester) async {
      usePhoneView(tester);
      final navigated = <String>[];

      await tester.pumpWidget(routedBottomNavApp(navigatedLocations: navigated));
      await tester.pumpAndSettle();

      // Focus Libraries tab and press Gamepad A.
      expect(NavigationLayout.focusNavbar(), isTrue);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); // search
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight); // libraries
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:libraries');

      await tester.sendKeyEvent(LogicalKeyboardKey.gameButtonA);
      await tester.pumpAndSettle();

      // Libraries sheet opened with Movies autofocused; Down -> TV Shows, A -> opens it.
      expect(find.text('Movies'), findsOneWidget);
      expect(find.text('TV Shows'), findsOneWidget);
      expect(focusedDebugLabel(), 'LibrariesSheetItem:0');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(focusedDebugLabel(), 'LibrariesSheetItem:1');

      await tester.sendKeyEvent(LogicalKeyboardKey.gameButtonA);
      await tester.pumpAndSettle();
      expect(navigated, contains('/library/lib-shows'));
    },
  );

  testWidgets(
    'controller A opens You hub and autofocuses a navigable control inside it',
    (tester) async {
      usePhoneView(tester);

      await tester.pumpWidget(routedBottomNavApp());
      await tester.pumpAndSettle();

      expect(NavigationLayout.stepBottomTab(-1), isTrue); // wraps to You
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:you');

      await tester.sendKeyEvent(LogicalKeyboardKey.gameButtonA);
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(FocusManager.instance.primaryFocus, isNotNull);
      expect(BottomNavbar.isFocusedNotifier.value, isFalse);
    },
  );

  testWidgets(
    'Split bar expands when focused and includes its dedicated Search button in controller cycling',
    (tester) async {
      usePhoneView(tester);
      await prefs.set(
        UserPreferences.bottomNavbarStyle,
        BottomNavbarStyle.split,
      );
      final minimized = ValueNotifier<bool>(true);
      addTearDown(minimized.dispose);

      await tester.pumpWidget(
        InputModeTracker(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Align(
                alignment: Alignment.bottomCenter,
                child: BottomNavbar(
                  activeRoute: '/home',
                  minimized: minimized,
                  onExpand: () => minimized.value = false,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        tester.widget<SplitBarView>(find.byType(SplitBarView)).minimized,
        isTrue,
      );

      // Stepping into the minimized Split bar expands it and lands on the next tab.
      expect(NavigationLayout.stepBottomTab(1), isTrue);
      await tester.pumpAndSettle();
      expect(minimized.value, isFalse);
      expect(focusedDebugLabel(), 'BottomNavTab:libraries');

      // Stepping backward wraps through Home into Split's dedicated Search button.
      expect(NavigationLayout.stepBottomTab(-1), isTrue);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:home');

      expect(NavigationLayout.stepBottomTab(-1), isTrue);
      await tester.pump();
      expect(focusedDebugLabel(), 'BottomNavTab:__split_search__');
    },
  );
}
