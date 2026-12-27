import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/home_row_cache_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _DataSource extends Mock implements RowDataSource {}

class _MediaBar extends Mock implements MediaBarViewModel {}

class _MultiServer extends Mock implements MultiServerRepository {}

class _PluginSync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _Seerr extends Mock implements SeerrRepository {}

class _Cache extends Fake implements HomeRowCacheStore {}

const _poster = [
  {'coverType': 'poster', 'remoteUrl': 'https://art/poster.jpg'},
];

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    final pluginSync = _PluginSync();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
    GetIt.instance.registerSingleton<SeerrPreferences>(_SeerrPrefs());
  });

  tearDown(() => GetIt.instance.reset());

  HomeViewModel viewModel(RowDataSource source) {
    final client = _Client();
    when(() => client.userId).thenReturn('user');
    when(() => client.baseUrl).thenReturn('http://server');
    final vm = HomeViewModel(
      dataSource: source,
      prefs: prefs,
      client: client,
      mediaBarViewModel: _MediaBar(),
      multiServerRepo: _MultiServer(),
      cacheStore: _Cache(),
    );
    addTearDown(vm.dispose);
    return vm;
  }

  test('a section loads with the sort passed in, not the saved one', () async {
    await prefs.set(UserPreferences.enableMultiServerLibraries, false);
    await prefs.set(UserPreferences.playlistsRowSortBy, LibrarySortBy.name);

    final source = _DataSource();
    when(
      () => source.loadPlaylists(
        any(),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
      ),
    ).thenAnswer(
      (_) async => const HomeRow(
        id: 'playlists',
        title: 'Playlists',
        rowType: HomeRowType.playlists,
        items: [],
      ),
    );

    await viewModel(source).loadSectionSorted(
      HomeSectionType.playlists,
      sortBy: LibrarySortBy.dateAdded,
      sortOrder: SortDirection.descending,
    );

    verify(
      () => source.loadPlaylists(
        any(),
        sortBy: LibrarySortBy.dateAdded.apiValue,
        sortOrder: SortDirection.descending.apiValue,
      ),
    ).called(1);
    expect(prefs.get(UserPreferences.playlistsRowSortBy), LibrarySortBy.name);
  });

  test('the Upcoming cards carry the copy the plugin found', () async {
    await prefs.set(UserPreferences.mergeRadarrSonarrCalendars, false);

    final soon = DateTime.now().toUtc().add(const Duration(days: 3));
    Map<String, dynamic> episode(int number, String? libraryId) => {
      'series': {'tvdbId': 7, 'tmdbId': 70, 'title': 'Show', 'images': _poster},
      'airDateUtc': soon.add(Duration(days: number)).toIso8601String(),
      'seasonNumber': 1,
      'episodeNumber': number,
      'moonfinItemId': libraryId,
    };
    final seerr = _Seerr();
    when(
      () => seerr.getRadarrCalendar(
        start: any(named: 'start'),
        end: any(named: 'end'),
      ),
    ).thenAnswer(
      (_) async => [
        {
          'tmdbId': 1,
          'title': 'Film',
          'inCinemas': soon.toIso8601String(),
          'images': _poster,
          'moonfinItemId': 'film-copy',
        },
      ],
    );
    when(
      () => seerr.getSonarrCalendar(
        start: any(named: 'start'),
        end: any(named: 'end'),
      ),
    ).thenAnswer((_) async => [episode(1, null), episode(2, 'show-copy')]);
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );

    final vm = viewModel(_DataSource());
    Future<Object?> libraryId(HomeSectionType section) async {
      final rows = await vm.loadSectionSorted(
        section,
        sortBy: LibrarySortBy.name,
        sortOrder: SortDirection.ascending,
      );
      return rows.single.items.single.rawData['LibraryItemId'];
    }

    expect(await libraryId(HomeSectionType.radarrCalendar), 'film-copy');
    expect(await libraryId(HomeSectionType.sonarrCalendar), 'show-copy');
  });
}
