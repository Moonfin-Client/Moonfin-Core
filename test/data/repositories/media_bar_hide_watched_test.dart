import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _ImageApi extends Mock implements ImageApi {}

class _UserViewsApi extends Mock implements UserViewsApi {}

Map<String, dynamic> _episode({
  required String id,
  required String seriesId,
  required int season,
  required int number,
  required DateTime aired,
  required bool played,
}) => {
  'Id': id,
  'Type': 'Episode',
  'SeriesId': seriesId,
  'SeasonId': '$seriesId-s$season',
  'ParentIndexNumber': season,
  'IndexNumber': number,
  'PremiereDate': aired.toUtc().toIso8601String(),
  'LocationType': 'FileSystem',
  'UserData': {'Played': played},
};

Map<String, dynamic> _series(
  String id, {
  required bool played,
  required int unplayedCount,
  int totalEpisodes = 10,
  int seasons = 1,
}) => {
  'Id': id,
  'Name': id,
  'Type': 'Series',
  'BackdropImageTags': ['b'],
  'ChildCount': seasons,
  'RecursiveItemCount': totalEpisodes,
  'UserData': {'Played': played, 'UnplayedItemCount': unplayedCount},
};

void main() {
  tearDown(() => GetIt.instance.reset());

  Future<MediaBarRepository> buildRepo({
    required bool hideWatched,
    required List<Map<String, dynamic>> episodes,
    required Map<String, Map<String, dynamic>> seriesById,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.pluginSyncEnabled, false);
    await prefs.set(UserPreferences.mediaBarContentType, 'tvshows');
    await prefs.set(
      UserPreferences.mediaBarSourceType,
      UserPreferences.mediaBarSourceNewReleases,
    );
    await prefs.set(UserPreferences.mediaBarHideWatched, hideWatched);
    await prefs.set(UserPreferences.mediaBarLibraryIds, 'tv-lib');

    final views = _UserViewsApi();
    when(() => views.getUserViews()).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'tv-lib', 'Name': 'Shows', 'CollectionType': 'tvshows'},
        ],
      },
    );

    final items = _ItemsApi();
    when(
      () => items.getItems(
        includeItemTypes: any(named: 'includeItemTypes'),
        ids: any(named: 'ids'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        recursive: any(named: 'recursive'),
        collapseBoxSetItems: any(named: 'collapseBoxSetItems'),
        parentId: any(named: 'parentId'),
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImageTypes: any(named: 'enableImageTypes'),
        minPremiereDate: any(named: 'minPremiereDate'),
        filters: any(named: 'filters'),
      ),
    ).thenAnswer((invocation) async {
      final args = invocation.namedArguments;
      final ids = args[#ids] as List<String>?;
      if (ids != null) {
        return {
          'Items': [for (final id in ids) ?seriesById[id]],
        };
      }
      final types = args[#includeItemTypes] as List<String>?;
      final parentId = args[#parentId] as String?;
      final filters = args[#filters] as List<String>?;
      final unplayedOnly = filters?.contains('IsUnplayed') ?? false;
      if (types != null && types.contains('Episode')) {
        final matched = episodes.where((ep) {
          if (parentId != null &&
              parentId != 'tv-lib' &&
              ep['SeriesId'] != parentId) {
            return false;
          }
          if (unplayedOnly && (ep['UserData'] as Map)['Played'] == true) {
            return false;
          }
          return true;
        }).toList();
        return {'Items': matched};
      }
      return {'Items': const <Map<String, dynamic>>[]};
    });

    final images = _ImageApi();
    when(
      () => images.getBackdropImageUrl(
        any(),
        tag: any(named: 'tag'),
        maxWidth: any(named: 'maxWidth'),
      ),
    ).thenReturn('backdrop');
    when(
      () => images.getPrimaryImageUrl(
        any(),
        tag: any(named: 'tag'),
        maxWidth: any(named: 'maxWidth'),
      ),
    ).thenReturn('primary');

    final client = _Client();
    when(() => client.userViewsApi).thenReturn(views);
    when(() => client.itemsApi).thenReturn(items);
    when(() => client.imageApi).thenReturn(images);

    final repo = MediaBarRepository(client, prefs);
    GetIt.instance.registerSingleton<MediaBarRepository>(repo);
    return repo;
  }

  test('hides fully watched series in New Releases and labels only unwatched episodes', () async {
    final now = DateTime.now();
    final episodes = [
      // Yellowjackets: S4E2 watched, S4E3 unwatched
      _episode(
        id: 'yj-s4e3',
        seriesId: 'yellowjackets',
        season: 4,
        number: 3,
        aired: now.subtract(const Duration(days: 1)),
        played: false,
      ),
      _episode(
        id: 'yj-s4e2',
        seriesId: 'yellowjackets',
        season: 4,
        number: 2,
        aired: now.subtract(const Duration(days: 8)),
        played: true,
      ),
      // Sweetpea: fully watched
      _episode(
        id: 'sp-s2e6',
        seriesId: 'sweetpea',
        season: 2,
        number: 6,
        aired: now.subtract(const Duration(days: 3)),
        played: true,
      ),
    ];
    final seriesById = {
      'yellowjackets': _series('yellowjackets', played: false, unplayedCount: 1),
      'sweetpea': _series('sweetpea', played: true, unplayedCount: 0),
    };

    final repo = await buildRepo(
      hideWatched: true,
      episodes: episodes,
      seriesById: seriesById,
    );
    final state = await repo.loadItems();
    final slides = (state as MediaBarReady).items;

    expect(slides.map((s) => s.itemId).toList(), ['yellowjackets']);

    final releases = await repo.loadNewReleases([
      ...slides,
      const MediaBarSlideItem(
        itemId: 'sweetpea',
        serverId: 's',
        title: 'Sweetpea',
        itemType: 'Series',
      ),
    ]);
    expect(releases['yellowjackets']?.kind, MediaBarNewRelease.newEpisodes);
    expect(releases['yellowjackets']?.season, 4);
    expect(releases['yellowjackets']?.episode, 3);
    expect(releases.containsKey('sweetpea'), isFalse);
  });

  test('includes watched series in New Releases when hide watched is off', () async {
    final now = DateTime.now();
    final episodes = [
      _episode(
        id: 'sp-s2e6',
        seriesId: 'sweetpea',
        season: 2,
        number: 6,
        aired: now.subtract(const Duration(days: 3)),
        played: true,
      ),
    ];
    final seriesById = {
      'sweetpea': _series('sweetpea', played: true, unplayedCount: 0),
    };

    final repo = await buildRepo(
      hideWatched: false,
      episodes: episodes,
      seriesById: seriesById,
    );
    final state = await repo.loadItems();
    final slides = (state as MediaBarReady).items;

    expect(slides.map((s) => s.itemId).toList(), ['sweetpea']);

    final releases = await repo.loadNewReleases(slides);
    expect(releases['sweetpea']?.kind, MediaBarNewRelease.newEpisodes);
    expect(releases['sweetpea']?.season, 2);
    expect(releases['sweetpea']?.episode, 6);
  });
}
