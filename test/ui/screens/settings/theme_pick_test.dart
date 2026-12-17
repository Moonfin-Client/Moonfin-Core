import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/appearance_theme_screen.dart';
import 'package:moonfin/ui/screens/settings/theme_pick.dart';
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Session extends Mock implements SessionRepository {}

ThemeSpec _theme(
  String id, {
  Map<String, dynamic>? layout,
  Map<String, dynamic>? screens,
}) {
  final json = ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
    ..['id'] = id
    ..['displayName'] = id;
  json['colors'] = Map<String, dynamic>.from(json['colors'] as Map)
    ..['accent'] = '#FFAA0000';
  if (layout != null) json['layout'] = layout;
  if (screens != null) json['screens'] = screens;
  return ThemeSpec.fromJson(json);
}

String _drawn() => jsonEncode(ThemeRegistry.active.toStoredJson());

void main() {
  late UserPreferences prefs;
  late PluginSyncService sync;
  late AppThemeController controller;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'user1',
    });
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    sync = PluginSyncService(prefs, store, dio: Dio());
    final session = _Session();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<PluginSyncService>(sync)
      ..registerSingleton<SeerrPreferences>(SeerrPreferences(store, session));
    controller = AppThemeController.fromPreferences(prefs);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    ThemeRegistry.replaceCustomThemes(const []);
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    await GetIt.instance.reset();
  });

  /// A pushed screen whose one button runs [action], over a home route, so a
  /// stray pop would show.
  Future<void> pumpScreen(
    WidgetTester tester,
    Future<void> Function(BuildContext context) action,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      AppThemeScope(
        controller: controller,
        child: MaterialApp(
          navigatorKey: navigatorKey,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: Text('home')),
        ),
      ),
    );
    navigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => action(context),
              child: const Text('go'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
  }

  group('the layout prompt', () {
    setUp(() {
      ThemeRegistry.registerCustom(
        _theme(
          'laid_out',
          layout: {
            'global': {'posterSize': 'small', 'libraryStyle': 'docked'},
            'mobile': {'libraryStyle': 'modern'},
          },
        ),
      );
    });

    testWidgets('names the theme and what it changes, with Use its layout '
        'focused', (tester) async {
      await pumpScreen(tester, (context) => pickTheme(context, 'laid_out'));

      expect(prefs.get(UserPreferences.customThemeId), 'laid_out');
      expect(find.text('laid_out has its own layout'), findsOneWidget);
      expect(
        find.text(
          'Use its layout on this device too? It changes: '
          'Card Size, Video Library Style.',
        ),
        findsOneWidget,
      );
      expect(
        FocusManager.instance.primaryFocus?.debugLabel,
        'theme_choice_confirm',
      );

      await tester.tap(find.text('Use its layout'));
      await tester.pumpAndSettle();

      expect(prefs.get(UserPreferences.posterSize), PosterSize.small);
      expect(prefs.get(UserPreferences.libraryStyle), LibraryStyle.docked);
      expect(sync.hasThemeLayoutSnapshot, isTrue);
    });

    testWidgets('Back keeps mine and stays on the screen', (tester) async {
      await pumpScreen(tester, (context) => pickTheme(context, 'laid_out'));

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      expect(find.text('laid_out has its own layout'), findsNothing);
      expect(find.text('go'), findsOneWidget);
      expect(prefs.get(UserPreferences.customThemeId), 'laid_out');
      expect(prefs.get(UserPreferences.posterSize), PosterSize.medium);
      expect(sync.hasThemeLayoutSnapshot, isFalse);
    });

    testWidgets('lists each screen the theme lays out', (tester) async {
      ThemeRegistry.registerCustom(
        _theme(
          'own_screens',
          screens: {
            'details': {
              'global': {
                'type': 'column',
                'children': ['actions'],
              },
            },
            'mediaBar': {
              'tv': {
                'type': 'overlay',
                'children': ['logo'],
              },
            },
          },
        ),
      );
      await pumpScreen(tester, (context) => pickTheme(context, 'own_screens'));

      expect(
        find.text(
          'Use its layout on this device too? It changes: '
          'Details Page Layout, Media Bar Layout.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Use its layout'));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isTrue);
      expect(prefs.get(UserPreferences.themeMediaBarLayout), isTrue);
    });

    testWidgets('is skipped when the layout changes nothing here', (
      tester,
    ) async {
      await prefs.set(UserPreferences.posterSize, PosterSize.small);
      await prefs.set(UserPreferences.libraryStyle, LibraryStyle.docked);

      await pumpScreen(tester, (context) => pickTheme(context, 'laid_out'));

      expect(prefs.get(UserPreferences.customThemeId), 'laid_out');
      expect(find.byType(AlertDialog), findsNothing);
    });
  });

  group('the layout prompt with a switch already on', () {
    // Theme A with a details tree, taken so the screens switch is on.
    Future<void> takeTreeLayout(String id) async {
      ThemeRegistry.registerCustom(
        _theme(
          id,
          screens: {
            'details': {
              'global': {
                'type': 'column',
                'children': ['actions', 'overview'],
              },
            },
          },
        ),
      );
      await controller.applyThemeById(prefs, id);
      await sync.applyThemeLayout({}, screens: true);
    }

    final otherTree = _theme(
      'tree_b',
      screens: {
        'details': {
          'global': {'type': 'column', 'children': ['actions', 'facts']},
        },
      },
    );

    testWidgets('asks when the picked theme brings a different tree', (
      tester,
    ) async {
      await takeTreeLayout('tree_a');
      ThemeRegistry.registerCustom(otherTree);
      expect(prefs.get(UserPreferences.themeScreenLayouts), isTrue);

      await pumpScreen(tester, (context) => pickTheme(context, 'tree_b'));

      expect(find.text('tree_b has its own layout'), findsOneWidget);
      expect(
        find.text(
          'Use its layout on this device too? It changes: Details Page Layout.',
        ),
        findsOneWidget,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);
      // Restore goes back to before tree_a's layout, not to tree_a's.
      await sync.restoreThemeLayout();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);
    });

    testWidgets('Keep compares the preview to the previously picked tree', (
      tester,
    ) async {
      await takeTreeLayout('tree_a');
      ThemeRegistry.registerCustom(otherTree);
      await pumpScreen(
        tester,
        (context) => previewTheme(
          context,
          otherTree,
          () => pickTheme(context, otherTree.id),
        ),
      );
      await tester.tap(find.text('Keep'));
      await tester.pumpAndSettle();
      expect(find.text('tree_b has its own layout'), findsOneWidget);
      await tester.tap(find.text('Use its layout'));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isTrue);
    });

    testWidgets('stays quiet when the picked theme brings the same tree', (
      tester,
    ) async {
      await takeTreeLayout('tree_a');
      ThemeRegistry.registerCustom(
        _theme(
          'tree_c',
          screens: {
            'details': {
              'mobile': {'type': 'column', 'children': ['actions', 'facts']},
              'global': {
                'type': 'column',
                'children': ['actions', 'overview'],
              },
            },
          },
        ),
      );

      await pumpScreen(tester, (context) => pickTheme(context, 'tree_c'));

      expect(find.byType(AlertDialog), findsNothing);
      expect(prefs.get(UserPreferences.customThemeId), 'tree_c');
    });

    testWidgets('Keep mine turns the tree switch off and snapshots it', (
      tester,
    ) async {
      await takeTreeLayout('tree_a');
      ThemeRegistry.registerCustom(otherTree);

      await pumpScreen(tester, (context) => pickTheme(context, 'tree_b'));
      await tester.tap(find.text('Keep mine'));
      await tester.pumpAndSettle();

      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);
      expect(sync.hasThemeLayoutSnapshot, isTrue);
    });

    testWidgets('Keep mine leaves a saved layout for Restore alone', (
      tester,
    ) async {
      ThemeRegistry.registerCustom(
        _theme(
          'laid_out',
          layout: {
            'global': {'posterSize': 'small'},
          },
          screens: {
            'details': {
              'global': {
                'type': 'column',
                'children': ['actions', 'overview'],
              },
            },
          },
        ),
      );
      ThemeRegistry.registerCustom(otherTree);
      final before = prefs.get(UserPreferences.posterSize);

      await pumpScreen(tester, (context) => pickTheme(context, 'laid_out'));
      await tester.tap(find.text('Use its layout'));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.posterSize), isNot(before));

      await pumpScreen(tester, (context) => pickTheme(context, 'tree_b'));
      await tester.tap(find.text('Keep mine'));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);

      await sync.restoreThemeLayout();
      expect(prefs.get(UserPreferences.posterSize), before);
      expect(prefs.get(UserPreferences.themeScreenLayouts), isFalse);
    });
  });

  group('the App Theme screen with a remote', () {
    setUp(() {
      ThemeRegistry.registerCustom(
        _theme(
          'laid_out',
          layout: {
            'global': {'posterSize': 'small'},
          },
        ),
      );
    });

    Future<void> pumpThemes(
      WidgetTester tester, {
      Size size = const Size(1280, 6000),
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        AppThemeScope(
          controller: controller,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const AppearanceThemeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('refreshes the open list without changing the picked theme', (
      tester,
    ) async {
      await pumpThemes(tester);
      expect(find.text('laid_out'), findsOneWidget);
      ThemeRegistry.replaceCustomThemes([_theme('just_added')]);
      await tester.pumpAndSettle();
      expect(find.text('just_added'), findsOneWidget);
      expect(find.text('laid_out'), findsNothing);
    });

    Future<void> press(WidgetTester tester, String label) async {
      Focus.of(tester.element(find.text(label))).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
    }

    String? focusedTitle() {
      final node = FocusManager.instance.primaryFocus;
      if (node == null || node is FocusScopeNode) return null;
      return find
          .descendant(
            of: find.byElementPredicate((e) => identical(e, node.context)),
            matching: find.byType(Text),
          )
          .evaluate()
          .map((e) => (e.widget as Text).data)
          .firstOrNull;
    }

    testWidgets('keeps focus on the picked card, in view, when the restore '
        'tile appears above it', (tester) async {
      await pumpThemes(tester, size: const Size(1280, 800));
      await tester.scrollUntilVisible(
        find.text('laid_out'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );

      await press(tester, 'laid_out');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(sync.hasThemeLayoutSnapshot, isTrue);
      expect(focusedTitle(), 'laid_out');
      final rect = FocusManager.instance.primaryFocus!.rect;
      expect(rect.bottom, lessThanOrEqualTo(800));
      expect(rect.top, greaterThanOrEqualTo(0));
    });

    testWidgets('keeps a tapped card in view when the restore tile appears '
        'above it', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await pumpThemes(tester, size: const Size(800, 700));
      final list = tester
          .state<ScrollableState>(
            find
                .descendant(
                  of: find.byType(ListView),
                  matching: find.byType(Scrollable),
                )
                .first,
          )
          .position;
      list.jumpTo(list.maxScrollExtent);
      await tester.pumpAndSettle();
      final card = find.text('laid_out');

      await tester.tap(card);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Use its layout'));
      await tester.pumpAndSettle();

      expect(sync.hasThemeLayoutSnapshot, isTrue);
      final rect = tester.getRect(find.byKey(const ValueKey('laid_out')));
      expect(rect.bottom, lessThanOrEqualTo(700));
      expect(rect.top, greaterThanOrEqualTo(0));
    });

    testWidgets('Restore hands focus on before its tile goes', (tester) async {
      await sync.applyThemeLayout(
        sync.themeLayoutChanges(
          ThemeRegistry.availableThemes['laid_out']!.layout,
        ),
      );
      expect(prefs.get(UserPreferences.posterSize), PosterSize.small);
      await pumpThemes(tester);
      expect(focusedTitle(), 'Restore my previous layout');

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(find.text('Restore my previous layout'), findsNothing);
      expect(prefs.get(UserPreferences.posterSize), PosterSize.medium);
      expect(focusedTitle(), isNotNull);
    });
  });

  group('a preview', () {
    final previewed = _theme('previewed');

    testWidgets('draws the theme without saving it, and Back reverts once', (
      tester,
    ) async {
      final before = _drawn();
      var kept = 0;
      await pumpScreen(
        tester,
        (context) => previewTheme(context, previewed, () async => kept++),
      );

      expect(ThemeRegistry.active.id, 'previewed');
      expect(prefs.get(UserPreferences.customThemeId), '');
      expect(find.text('Keep'), findsOneWidget);
      expect(
        FocusManager.instance.primaryFocus?.debugLabel,
        'theme_choice_confirm',
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      expect(_drawn(), before);
      expect(find.text('go'), findsOneWidget);
      expect(kept, 0);
    });

    testWidgets('Revert draws exactly what was there before', (tester) async {
      await controller.applyThemeById(prefs, ThemeRegistry.neonPulseId);
      final before = _drawn();
      await pumpScreen(
        tester,
        (context) => previewTheme(context, previewed, () async {}),
      );

      await tester.tap(find.text('Revert'));
      await tester.pumpAndSettle();

      expect(_drawn(), before);
      expect(controller.activeSpec.id, ThemeRegistry.neonPulseId);
    });

    testWidgets('Keep runs the normal pick', (tester) async {
      ThemeRegistry.registerCustom(previewed);
      await pumpScreen(
        tester,
        (context) => previewTheme(
          context,
          previewed,
          () => pickTheme(context, previewed.id),
        ),
      );

      await tester.tap(find.text('Keep'));
      await tester.pumpAndSettle();

      expect(prefs.get(UserPreferences.customThemeId), 'previewed');
      expect(ThemeRegistry.active.id, 'previewed');
    });

    testWidgets('never outlives its bar', (tester) async {
      final before = _drawn();
      final observer = _LastPushed();
      final navigatorKey = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        AppThemeScope(
          controller: controller,
          child: MaterialApp(
            navigatorKey: navigatorKey,
            navigatorObservers: [observer],
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => previewTheme(context, previewed, () async {}),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      expect(ThemeRegistry.active.id, 'previewed');

      navigatorKey.currentState!.removeRoute(observer.last!);
      await tester.pumpAndSettle();

      expect(_drawn(), before);
    });
  });
}

class _LastPushed extends NavigatorObserver {
  Route<dynamic>? last;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    last = route;
  }
}
