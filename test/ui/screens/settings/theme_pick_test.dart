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
import 'package:moonfin/ui/screens/settings/theme_pick.dart';
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Session extends Mock implements SessionRepository {}

ThemeSpec _theme(String id, {Map<String, dynamic>? layout}) {
  final json = ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
    ..['id'] = id
    ..['displayName'] = id;
  json['colors'] = Map<String, dynamic>.from(json['colors'] as Map)
    ..['accent'] = '#FFAA0000';
  if (layout != null) json['layout'] = layout;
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
