import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _ImageApi extends Mock implements ImageApi {}

class _UserViewsApi extends Mock implements UserViewsApi {}

class _Library {
  final fields = <String>[];

  Future<Map<String, dynamic>> answer(Invocation invocation) async {
    fields.add(invocation.namedArguments[#fields] as String);
    return {
      'Items': [
        for (var i = 0; i < 8; i++)
          {'Id': 'old$i', 'Name': 'Old', 'Type': 'Movie',
            'BackdropImageTags': ['b'], 'DateCreated': '2020-01-01'},
        {'Id': 'resume', 'Name': 'Resume', 'Type': 'Movie',
          'BackdropImageTags': ['b'], 'ImageTags': {'Logo': 'l'},
          'RunTimeTicks': 60000000000,
          'UserData': {'PlaybackPositionTicks': 15000000000}},
        {'Id': 'recent', 'Name': 'Recent', 'Type': 'Movie',
          'BackdropImageTags': ['b'], 'DateCreated': DateTime.now().toIso8601String()},
        // High priority cannot bypass the artwork and genre restrictions.
        {'Id': 'no-art', 'Type': 'Movie',
          'UserData': {'PlaybackPositionTicks': 100}},
        {'Id': 'excluded', 'Type': 'Movie', 'Genres': ['Horror'],
          'BackdropImageTags': ['b'],
          'UserData': {'PlaybackPositionTicks': 100}},
      ],
    };
  }
}

void main() {
  tearDown(() async {
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    await GetIt.instance.reset();
  });

  Future<List<MediaBarSlideItem>> load(_Library library, {required bool cinema}) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.pluginSyncEnabled, false);
    await prefs.set(UserPreferences.mediaBarItemCount, '2');
    await prefs.set(UserPreferences.mediaBarExcludedGenres, 'Horror');
    ThemeRegistry.setActiveById(cinema ? ThemeRegistry.cinemaId : ThemeRegistry.moonfinId);
    await prefs.set(
      UserPreferences.mediaBarSourceType,
      UserPreferences.mediaBarSourceRandom,
    );

    final views = _UserViewsApi();
    when(() => views.getUserViews()).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'lib', 'Name': 'Movies', 'CollectionType': 'movies'},
        ],
      },
    );
    final items = _ItemsApi();
    when(
      () => items.getItems(
        includeItemTypes: any(named: 'includeItemTypes'),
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
      ),
    ).thenAnswer(library.answer);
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
    when(() => images.getLogoImageUrl(any(), tag: any(named: 'tag'),
        maxWidth: any(named: 'maxWidth'))).thenReturn('logo');
    final client = _Client();
    when(() => client.userViewsApi).thenReturn(views);
    when(() => client.itemsApi).thenReturn(items);
    when(() => client.imageApi).thenReturn(images);

    final repo = MediaBarRepository(client, prefs);
    await GetIt.instance.reset();
    GetIt.instance.registerSingleton<MediaBarRepository>(repo);
    final state = await repo.loadItems();
    return (state as MediaBarReady).items;
  }

  test('Cinema selects resume and recent candidates before truncating', () async {
    final library = _Library();
    final slides = await load(library, cinema: true);
    expect(slides.map((s) => s.itemId), containsAll(['resume', 'recent']));
    expect(slides, hasLength(2));
    final resume = slides.singleWhere((s) => s.itemId == 'resume');
    expect(resume.playbackPosition, const Duration(minutes: 25));
    expect(resume.playbackProgress, .25);
    expect(resume.logoUrl, 'logo');
    expect(library.fields, everyElement(contains('UserData')));
  });

  test('other themes keep their original request fields', () async {
    final library = _Library();
    await load(library, cinema: false);
    expect(library.fields, everyElement(isNot(contains('UserData'))));
  });

  test('history weights reject finished positions and future dates', () {
    final now = DateTime.utc(2027, 1, 2);
    expect(cinemaHeroWeight({
      'UserData': {'PlaybackPositionTicks': 20}, 'RunTimeTicks': 100,
    }, now: now), 3);
    expect(cinemaHeroWeight({
      'UserData': {'PlaybackPositionTicks': 100}, 'RunTimeTicks': 100,
    }, now: now), 0);
    expect(cinemaHeroWeight({
      'UserData': {'PlaybackPositionTicks': 20, 'Played': true},
    }, now: now), 0);
    expect(cinemaHeroWeight({'DateCreated': '2027-01-03'}, now: now), 0);
    expect(cinemaHeroWeight({'DateCreated': '2027-01-01'}, now: now), 1);
    expect(cinemaHeroWeight({'DateCreated': 'invalid'}, now: now), 0);
  });
}
