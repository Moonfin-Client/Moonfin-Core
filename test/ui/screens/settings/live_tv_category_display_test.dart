import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/achievements_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/settings_side_panel.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _Plugin extends Mock implements PluginSyncService {}

class _Items extends Mock implements ItemsApi {}

class _Session extends Mock implements SessionRepository {}

class _Achievements extends Mock implements AchievementsService {}

void main() {
  testWidgets('guide filter settings follow the active server', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PreferenceStore();
    await prefs.init();
    final auth = AuthenticationStore();
    await auth.init();
    final now = DateTime(2026);
    const serverTypes = [ServerType.silo, ServerType.jellyfin, ServerType.emby];
    for (final type in serverTypes) {
      await auth.putServer(
        Server(
          id: type.name,
          name: type.name,
          address: 'https://${type.name}.test',
          version: '1',
          serverType: type,
          dateAdded: now,
        ),
      );
      await auth.putUser(
        PrivateUser(
          id: 'viewer',
          name: 'Viewer',
          serverId: type.name,
          accessToken: 'testing',
          lastUsed: now,
        ),
      );
    }
    final active = _Client();
    when(() => active.itemsApi).thenReturn(_Items());
    final sync = _Plugin();
    final session = _Session();
    final achievements = _Achievements();
    when(() => session.activeUserIsAutoLoginTarget).thenReturn(true);
    when(() => achievements.socialAvailable).thenReturn(false);
    when(() => sync.seerrAvailable).thenReturn(false);
    when(() => sync.tmdbAvailable).thenReturn(false);
    when(() => sync.pluginAvailable).thenReturn(false);
    when(() => sync.calendarAvailable).thenReturn(false);
    when(() => sync.calendarRemindersAvailable).thenReturn(false);
    GetIt.instance
      ..registerSingleton(auth)
      ..registerSingleton(prefs)
      ..registerSingleton<PluginSyncService>(sync)
      ..registerSingleton<AchievementsService>(achievements)
      ..registerSingleton<SessionRepository>(session)
      ..registerSingleton<MediaServerClient>(active)
      ..registerSingleton(
        MediaServerClientFactory(
          deviceInfo: const DeviceInfo(
            id: 'test',
            name: 'test',
            appName: 'Moonfin',
            appVersion: '1',
          ),
        ),
      );
    addTearDown(GetIt.instance.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    final l10n = lookupAppLocalizations(const Locale('en'));
    for (final type in serverTypes) {
      when(() => active.features).thenReturn(type.features);
      when(() => active.serverType).thenReturn(type);
      GetIt.instance.registerSingleton(UserPreferences(prefs));
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: SettingsSidePanel(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final expected = type == ServerType.silo ? findsNothing : findsOneWidget;
      await tester.tap(find.text(l10n.general).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.appearance));
      await tester.pumpAndSettle();
      expect(find.text(l10n.liveTvCategoryDisplay), expected);

      final search = find.byType(TextField).first;
      const query = 'guide filters';
      await tester.enterText(search, query);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('appearance.live_tv_category_display')),
        expected,
      );
      if (type == ServerType.silo) {
        expect(find.text(l10n.noResultsForQuery(query)), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await GetIt.instance.unregister<UserPreferences>();
    }
  });
}
