import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/seerr_discover_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Seerr extends Mock implements SeerrRepository {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

SeerrDiscoverPage _page(int id) => SeerrDiscoverPage(
  results: [
    SeerrDiscoverItem(
      id: id,
      mediaType: 'movie',
      title: 'Title $id',
      backdropPath: '/b$id.jpg',
      voteAverage: 7,
      releaseDate: '2024-01-01',
    ),
  ],
  totalPages: 1,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Seerr seerr;
  late _SeerrPrefs seerrPrefs;
  late SeerrDiscoverViewModel vm;
  var active = <SeerrRowType>[];

  List<String> ids() => vm.rows.map((r) => r.id).toList();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final userPrefs = UserPreferences(store);

    seerr = _Seerr();
    when(() => seerr.ensureInitialized(force: any(named: 'force')))
        .thenAnswer((_) async {});
    when(() => seerr.ensureInitialized()).thenAnswer((_) async {});
    when(() => seerr.isAvailable).thenReturn(true);
    when(() => seerr.getDiscoverSliders(force: any(named: 'force')))
        .thenAnswer((_) async => const []);
    when(() => seerr.getTrending(limit: 25, offset: 0))
        .thenAnswer((_) async => _page(1));
    when(() => seerr.getTrendingMovies(limit: 25, offset: 0))
        .thenAnswer((_) async => _page(2));
    when(() => seerr.getTrendingTv(limit: 25, offset: 0))
        .thenAnswer((_) async => _page(3));
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );

    seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.blockNsfw).thenReturn(true);
    when(() => seerrPrefs.fetchLimit).thenReturn(SeerrFetchLimit.small);
    when(() => seerrPrefs.brand(any())).thenAnswer(
      (i) => i.positionalArguments.first as String,
    );
    when(() => seerrPrefs.activeRows).thenAnswer((_) => active);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    active = [
      SeerrRowType.trending,
      SeerrRowType.popularMovies,
      SeerrRowType.popularSeries,
    ];
    vm = SeerrDiscoverViewModel(seerr, seerrPrefs, userPrefs);
    await vm.load();
  });

  tearDown(() => GetIt.instance.reset());

  test('a reorder or a removal moves the loaded rows without a reload', () async {
    expect(ids(), ['seerr_trending', 'seerr_popular_movies', 'seerr_popular_series']);

    active = [SeerrRowType.popularSeries, SeerrRowType.trending];
    await vm.applyRowConfig();

    expect(ids(), ['seerr_popular_series', 'seerr_trending']);
    verify(() => seerr.getTrending(limit: 25, offset: 0)).called(1);
  });

  test('a row turned on loads it', () async {
    active = [SeerrRowType.trending];
    await vm.applyRowConfig();
    active = [SeerrRowType.popularMovies, SeerrRowType.trending];
    await vm.applyRowConfig();

    expect(ids(), ['seerr_popular_movies', 'seerr_trending']);
  });

  test('rows come back after every row was turned off', () async {
    active = [];
    await vm.applyRowConfig();
    expect(vm.rows, isEmpty);

    active = [SeerrRowType.trending];
    await vm.applyRowConfig();

    expect(ids(), ['seerr_trending']);
  });
}
