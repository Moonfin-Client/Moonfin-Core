import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late UserPreferences prefs;
  late QueueService queue;

  setUp(() async {
    PlatformDetection.setTvMode(true);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    queue = QueueService();
  });
  tearDown(() {
    queue.dispose();
    PlatformDetection.setTvMode(false);
  });

  AggregatedItem movie(String id, {String? playlistItemId}) => AggregatedItem(
    id: id,
    serverId: 's',
    rawData: {'Id': id, 'Type': 'Movie', 'PlaylistItemId': ?playlistItemId},
  );

  test('a playlist queue shows the button', () {
    queue.setQueue([movie('a', playlistItemId: '1'), movie('b')]);
    expect(isQueueButtonVisible(prefs, queue), isTrue);
  });

  test('a queue from anywhere else hides it', () {
    queue.setQueue([movie('a'), movie('b')]);
    expect(isQueueButtonVisible(prefs, queue), isFalse);
  });

  test('playlist entries sent as raw maps count too', () {
    queue.setQueue([
      {'Id': 'a', 'PlaylistItemId': '1'},
    ]);
    expect(isQueueButtonVisible(prefs, queue), isTrue);
  });

  test('switching it off in Player Buttons hides it', () async {
    queue.setQueue([movie('a', playlistItemId: '1')]);
    await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'queue');
    expect(isQueueButtonVisible(prefs, queue), isFalse);
  });

  test('offline playback and an empty queue hide it', () {
    queue.setQueue([movie('a', playlistItemId: '1')]);
    expect(isQueueButtonVisible(prefs, queue, offline: true), isFalse);
    queue.clear();
    expect(isQueueButtonVisible(prefs, queue), isFalse);
  });
}
