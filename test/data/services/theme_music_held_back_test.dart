import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../util/media_segment_fakes.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _Items extends Fake implements ItemsApi {
  final asked = <String>[];

  @override
  Future<Map<String, dynamic>> getThemeMedia(
    String itemId, {
    bool inheritFromParent = true,
  }) async {
    asked.add(itemId);
    return const {};
  }
}

class _Client extends Fake implements MediaServerClient {
  @override
  final _Items itemsApi = _Items();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const movie = AggregatedItem(
    id: 'movie',
    serverId: 'server',
    rawData: {'Type': 'Movie'},
  );

  late QueueService queue;
  late _Client client;
  late ThemeMusicService themes;

  setUp(() async {
    queue = QueueService();
    client = _Client();
    final manager = _MockPlaybackManager();
    when(() => manager.queueService).thenReturn(queue);
    when(() => manager.state).thenReturn(PlayerState());
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.themeMusicEnabled, true);
    themes = ThemeMusicService(
      client,
      prefs,
      manager,
      PlaybackArbiter(),
    );
    themes.registerDetailScreen(movie);
  });

  tearDown(() => themes.dispose());

  test('a page that comes back before the video stopped gets its theme', () {
    themes.setExternalAudioActive(true);
    queue.setQueue([movie]);
    themes.playForItem(movie);
    themes.setExternalAudioActive(false);
    expect(client.itemsApi.asked, isEmpty);

    queue.clear();
    themes.playHeldBack();
    expect(client.itemsApi.asked, ['movie']);
    themes.playHeldBack();
    expect(client.itemsApi.asked, ['movie'], reason: 'asked for once');
  });

  test('a page that comes back before the player has closed gets its theme', () {
    themes.setExternalAudioActive(true);
    themes.playForItem(movie);
    expect(client.itemsApi.asked, isEmpty);

    themes.setExternalAudioActive(false);
    expect(client.itemsApi.asked, ['movie']);
  });

  test('a page that is gone by then gets none', () {
    queue.setQueue([movie]);
    themes.playForItem(movie);
    themes.unregisterDetailScreen(movie);
    queue.clear();
    themes.playHeldBack();
    expect(client.itemsApi.asked, isEmpty);
  });
}
