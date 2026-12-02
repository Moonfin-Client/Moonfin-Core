import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late PreferenceStore store;
  late UserPreferences prefs;
  setUp(() async {
    PlatformDetection.setTvMode(true);
    SharedPreferences.setMockInitialValues({});
    store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
  });
  tearDown(() => PlatformDetection.setTvMode(false));

  test('new and upgraded profiles default to playlist-only without changing master/order', () async {
    expect(
      prefs.get(UserPreferences.playerQueueScope),
      PlayerQueueScope.playlistOnly,
    );
    await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'queue,favorite');
    await prefs.set(UserPreferences.osdButtonOrderTv, 'info,queue');
    final restored = UserPreferences(store);
    expect(
      restored.get(UserPreferences.playerQueueScope),
      PlayerQueueScope.playlistOnly,
    );
    expect(restored.get(UserPreferences.hiddenOsdButtonsTv), 'queue,favorite');
    expect(restored.get(UserPreferences.osdButtonOrderTv), 'info,queue');
  });

  for (final scope in PlayerQueueScope.values) {
    for (final playlist in [false, true]) {
      for (final enabled in [false, true]) {
        test(
          '$scope playlist=$playlist master=$enabled uses one visibility contract',
          () async {
            final queue = QueueService();
            addTearDown(queue.dispose);
            queue.setQueue([
              {'Id': 'single', 'Type': 'Movie'},
            ], source: playlist ? const QueueSource.playlist() : null);
            await prefs.set(UserPreferences.playerQueueScope, scope);
            await prefs.set(
              UserPreferences.hiddenOsdButtonsTv,
              enabled ? '' : 'queue',
            );
            expect(
              isQueueButtonVisible(prefs, queue),
              !PlatformDetection.isAppleTV &&
                  enabled &&
                  (playlist || scope == PlayerQueueScope.always),
            );
            expect(isQueueButtonVisible(prefs, queue, offline: true), isFalse);
            queue.clear();
            expect(isQueueButtonVisible(prefs, queue), isFalse);
          },
        );
      }
    }
  }

  test(
    'scope follows server/account switching without changing master choices',
    () async {
      const server = Preference(key: 'pref_last_server_id', defaultValue: '');
      const user = Preference(key: 'pref_last_user_id', defaultValue: '');
      await store.set(server, 'server-a');
      await store.set(user, 'user-a');
      await prefs.set(
        UserPreferences.playerQueueScope,
        PlayerQueueScope.always,
      );
      await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'queue');
      await store.set(user, 'user-b');
      expect(
        prefs.get(UserPreferences.playerQueueScope),
        PlayerQueueScope.playlistOnly,
      );
      await store.set(server, 'server-b');
      expect(
        prefs.get(UserPreferences.playerQueueScope),
        PlayerQueueScope.playlistOnly,
      );
      await store.set(server, 'server-a');
      await store.set(user, 'user-a');
      expect(
        prefs.get(UserPreferences.playerQueueScope),
        PlayerQueueScope.always,
      );
      expect(prefs.get(UserPreferences.hiddenOsdButtonsTv), 'queue');
    },
  );

  test(
    'always persists and unknown stored values fall back to playlist-only',
    () async {
      await prefs.set(
        UserPreferences.playerQueueScope,
        PlayerQueueScope.always,
      );
      final reopened = PreferenceStore();
      await reopened.init();
      expect(
        UserPreferences(reopened).get(UserPreferences.playerQueueScope),
        PlayerQueueScope.always,
      );
      final raw = await SharedPreferences.getInstance();
      await raw.setString(UserPreferences.playerQueueScope.key, 'future-value');
      final futureStore = PreferenceStore();
      await futureStore.init();
      expect(
        UserPreferences(futureStore).get(UserPreferences.playerQueueScope),
        PlayerQueueScope.playlistOnly,
      );
    },
  );
}
