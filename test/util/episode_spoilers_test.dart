import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_row_card_image.dart';
import 'package:moonfin/ui/screens/playback/episode_browser.dart';
import 'package:moonfin/util/episode_spoilers.dart';
import 'package:moonfin/util/overview_text.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Fake implements ImageApi {
  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => '$itemId w=$maxWidth h=$maxHeight';
}

AggregatedItem _item({String type = 'Episode', bool played = false}) =>
    AggregatedItem(
      id: 'e1',
      serverId: 's',
      rawData: {
        'Type': type,
        'Overview': 'The butler did it.',
        'SeriesId': 'show',
        'SeriesPrimaryImageTag': 'st',
        'ImageTags': const {'Primary': 't'},
        'UserData': {'Played': played},
      },
    );

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> hide() =>
      prefs.set(UserPreferences.hideUnwatchedEpisodeSpoilers, true);

  test('nothing is hidden until asked for', () {
    expect(hidesEpisodeSpoilers(_item()), isFalse);
    expect(detailOverview(_item(), prefs), 'The butler did it.');
    expect(stillSize(_item(), 360), 360);
  });

  test('only an unwatched episode is hidden', () async {
    await hide();
    expect(hidesEpisodeSpoilers(_item()), isTrue);
    expect(hidesEpisodeSpoilers(_item(played: true)), isFalse);
    expect(hidesEpisodeSpoilers(_item(type: 'Movie')), isFalse);

    expect(detailOverview(_item(), prefs), isNull);
    expect(detailOverview(_item(played: true), prefs), 'The butler did it.');
  });

  test("an episode's own page shows it", () async {
    await hide();
    expect(
      detailOverview(_item(), prefs, opened: true),
      'The butler did it.',
    );
    // The switch for every episode still has the last word.
    await prefs.set(UserPreferences.hideDetailsMediaDescriptionEpisode, true);
    expect(detailOverview(_item(), prefs, opened: true), isNull);
  });

  test('Kids Mode keeps to its own rules', () async {
    await hide();
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    expect(hidesEpisodeSpoilers(_item()), isFalse);
  });

  test('a hidden still is asked for at a size that reads as a blur', () async {
    await hide();
    final api = _ImageApi();
    expect(episodeStillUrl(api, _item(), maxWidth: 360), 'e1 w=24 h=null');
    expect(
      episodeStillUrl(api, _item(played: true), maxWidth: 360),
      'e1 w=360 h=null',
    );
    expect(
      resolvePrimaryImageUrl(_item(), api, maxHeight: 300, maxWidth: 500),
      'e1 w=24 h=24',
    );
  });

  test('the show poster a home card stands in with stays sharp', () async {
    await hide();
    final url = resolveRowImageUrl(
      _item(),
      _ImageApi(),
      200,
      ImageType.poster,
      true,
      1,
    );
    expect(url, startsWith('show '));
    expect(url, isNot(contains('24')));
  });
}
