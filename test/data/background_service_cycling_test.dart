import 'dart:math';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _Factory extends Mock implements MediaServerClientFactory {}

class _ImageApi extends Fake implements ImageApi {
  @override
  String getBackdropImageUrl(
    String itemId, {
    int? maxWidth,
    int? index,
    String? tag,
  }) => 'backdrop/$itemId/$index';
}

void main() {
  late UserPreferences prefs;

  const tags = ['a', 'b', 'c', 'd'];
  final urls = [for (var i = 0; i < tags.length; i++) 'backdrop/m1/$i'];
  final movie = AggregatedItem(
    id: 'm1',
    serverId: 'server',
    rawData: const {'Id': 'm1', 'BackdropImageTags': tags},
  );

  AggregatedItem episode(String id) => AggregatedItem(
    id: id,
    serverId: 'server',
    rawData: {
      'Id': id,
      'Type': 'Episode',
      'ParentBackdropItemId': 's1',
      'ParentBackdropImageTags': tags,
    },
  );

  setUp(() async {
    await GetIt.instance.reset();
    final client = _Client();
    when(() => client.imageApi).thenReturn(_ImageApi());
    final factory = _Factory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);

    SharedPreferences.setMockInitialValues(<String, Object>{
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'usr1',
    });
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
  });

  tearDown(() => GetIt.instance.reset());

  List<String?> shown(
    AggregatedItem item, {
    BlurContext context = BlurContext.details,
    Duration slide = const Duration(seconds: 15),
    int ticks = 0,
    int seed = 1,
  }) {
    final seen = <String?>[];
    fakeAsync((async) {
      final service = BackgroundService(random: Random(seed));
      final sub = service.backgroundStream.listen(seen.add);
      service.setBackground(item, context: context);
      for (var i = 0; i < ticks; i++) {
        async.elapse(slide);
      }
      sub.cancel();
      service.dispose();
    });
    return seen;
  }

  test('shuffles every backdrop once per pass with no repeat at the seams', () {
    final seen = shown(movie, ticks: 11, seed: 42);

    expect(seen, hasLength(12));
    for (var pass = 0; pass < 3; pass++) {
      expect(seen.sublist(pass * 4, pass * 4 + 4).toSet(), urls.toSet());
    }
    for (var i = 1; i < seen.length; i++) {
      expect(seen[i], isNot(seen[i - 1]));
    }
  });

  test('cycles in server order with shuffle off', () async {
    await prefs.set(UserPreferences.detailsBackdropShuffle, false);
    await prefs.set(UserPreferences.detailsBackdropIntervalMs, 5000);

    expect(shown(movie, slide: const Duration(seconds: 5), ticks: 5), [
      ...urls,
      urls[0],
      urls[1],
    ]);
  });

  for (final ms in [5000, 10000, 15000, 30000]) {
    test('shows each backdrop for the saved $ms ms', () async {
      await prefs.set(UserPreferences.detailsBackdropShuffle, false);
      await prefs.set(UserPreferences.detailsBackdropIntervalMs, ms);

      expect(shown(movie, slide: Duration(milliseconds: ms - 1), ticks: 1), [
        urls[0],
      ]);
      expect(shown(movie, slide: Duration(milliseconds: ms), ticks: 1), [
        urls[0],
        urls[1],
      ]);
    });
  }

  test('falls back to 15 seconds for an unknown saved duration', () async {
    await prefs.set(UserPreferences.detailsBackdropShuffle, false);
    await prefs.set(UserPreferences.detailsBackdropIntervalMs, 9999);

    expect(shown(movie, slide: const Duration(seconds: 14), ticks: 1), [urls[0]]);
    expect(shown(movie, ticks: 1), [urls[0], urls[1]]);
  });

  test('browsing keeps 30 second server order whatever details uses', () async {
    await prefs.set(UserPreferences.detailsBackdropIntervalMs, 5000);

    expect(
      shown(
        movie,
        context: BlurContext.browsing,
        slide: const Duration(seconds: 29),
        ticks: 1,
      ),
      [urls[0]],
    );
    expect(
      shown(
        movie,
        context: BlurContext.browsing,
        slide: const Duration(seconds: 30),
        ticks: 1,
      ),
      [urls[0], urls[1]],
    );
  });

  test('a single backdrop never cycles', () {
    final single = AggregatedItem(
      id: 'm1',
      serverId: 'server',
      rawData: const {
        'Id': 'm1',
        'BackdropImageTags': ['a'],
      },
    );
    expect(shown(single, ticks: 8), [urls[0]]);
  });

  test('moving to an episode with the same series backdrops keeps the one on screen', () {
    for (var seed = 0; seed < 20; seed++) {
      final service = BackgroundService(random: Random(seed));
      service.setBackground(episode('e1'), context: BlurContext.details);
      final onScreen = service.currentUrl;
      service.setBackground(episode('e2'), context: BlurContext.details);
      expect(service.currentUrl, onScreen, reason: 'seed $seed');
      service.dispose();
    }
  });
}
