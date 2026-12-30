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
import 'package:moonfin/preference/preference_constants.dart';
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
      final id = type.name;
      await auth.putServer(Server(
        id: id, name: id, address: 'https://$id.test',
        version: '1', serverType: type, dateAdded: now,
      ));
      await auth.putUser(PrivateUser(
        id: 'viewer', name: 'Viewer', serverId: id, accessToken: 'testing', lastUsed: now,
      ));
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
    when(() => sync.notificationsOffered).thenReturn(false);
    when(() => sync.calendarAvailable).thenReturn(false);
    when(() => sync.calendarRemindersAvailable).thenReturn(false);
    const device = DeviceInfo(id: 'test', name: 'test', appName: 'Moonfin', appVersion: '1');
    GetIt.instance
      ..registerSingleton(auth)
      ..registerSingleton(prefs)
      ..registerSingleton<PluginSyncService>(sync)
      ..registerSingleton<AchievementsService>(achievements)
      ..registerSingleton<SessionRepository>(session)
      ..registerSingleton<MediaServerClient>(active)
      ..registerSingleton(MediaServerClientFactory(deviceInfo: device));
    addTearDown(GetIt.instance.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));

    final l10n = lookupAppLocalizations(const Locale('en'));
    const settings = ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: SettingsSidePanel(),
      ),
    );
    final displayKey = find.byKey(const ValueKey('appearance.live_tv_category_display'));
    for (final type in serverTypes) {
      when(() => active.serverType).thenReturn(type);
      final preferences = UserPreferences(prefs);
      GetIt.instance.registerSingleton(preferences);
      await tester.pumpWidget(settings);
      await tester.pumpAndSettle();

      final expected = type == ServerType.silo ? findsNothing : findsOneWidget;
      for (final item in [find.text(l10n.general).first, find.text(l10n.appearance)]) {
        await tester.tap(item);
        await tester.pumpAndSettle();
      }
      expect(find.text(l10n.liveTvCategoryDisplay), expected);

      if (type == ServerType.jellyfin) {
        final setting = UserPreferences.liveTvCategoryDisplay;
        final display = find.widgetWithText(ListTile, l10n.liveTvCategoryDisplay);
        expect(find.descendant(of: display, matching: find.text(l10n.settingsBoth)), findsOneWidget);

        await preferences.set(setting, LiveTvCategoryDisplay.groups);
        await tester.pumpAndSettle();
        expect(find.descendant(of: display, matching: find.text(l10n.liveTvChannelGroups)), findsOneWidget);

        tester.widget<ListTile>(display).onTap!();
        await tester.pumpAndSettle();
        await tester.tap(find.descendant(
          of: find.byType(SimpleDialog),
          matching: find.text(l10n.settingsBoth),
        ));
        await tester.pumpAndSettle();
        expect(preferences.get(setting), LiveTvCategoryDisplay.both);
      }

      const query = 'guide filters';
      await tester.tap(find.byTooltip(l10n.settingsSearchHint));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, query);
      await tester.pumpAndSettle();
      expect(displayKey, expected);
      if (type == ServerType.silo) {
        expect(find.text(l10n.noResultsForQuery(query)), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await GetIt.instance.unregister<UserPreferences>();
    }
  });
}
