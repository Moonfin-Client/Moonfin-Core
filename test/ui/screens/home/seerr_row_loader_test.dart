import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/seerr_row_loader.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_shortcuts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Seerr extends Mock implements SeerrRepository {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

SeerrDiscoverItem _item(int id, {int? status, String? title}) =>
    SeerrDiscoverItem(
      id: id,
      mediaType: 'movie',
      title: title ?? 'Title $id',
      // Already complete, so nothing asks Seerr for details.
      backdropPath: '/b$id.jpg',
      voteAverage: 7,
      releaseDate: '2024-01-01',
      mediaInfo: status == null ? null : SeerrMediaInfo(status: status),
    );

SeerrRequest _request(int id, int tmdbId, {int? status}) => SeerrRequest(
  id: id,
  status: 1,
  type: 'movie',
  media: SeerrMedia(id: tmdbId, tmdbId: tmdbId, status: status),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Seerr seerr;
  late _SeerrPrefs seerrPrefs;
  late SeerrRowLoader loader;

  void signedInAs(int permissions) {
    when(() => seerr.getCurrentUser())
        .thenAnswer((_) async => SeerrUser(id: 7, permissions: permissions));
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();

    seerr = _Seerr();
    when(() => seerr.ensureInitialized()).thenAnswer((_) async {});
    when(() => seerr.isAvailable).thenReturn(true);
    when(() => seerr.getMovieDetails(any())).thenThrow(Exception('offline'));
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );

    seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.blockNsfw).thenReturn(true);
    when(() => seerrPrefs.fetchLimit).thenReturn(SeerrFetchLimit.small);
    when(() => seerrPrefs.brand(any())).thenAnswer(
      (i) => i.positionalArguments.first as String,
    );
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    loader = SeerrRowLoader(UserPreferences(store));
  });

  tearDown(() => GetIt.instance.reset());

  test('discovery rows hide what the library has and adult titles', () async {
    when(() => seerr.getTrending(limit: 25, offset: 0)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [
          _item(1),
          _item(2, status: SeerrMediaStatus.available),
          _item(3, status: SeerrMediaStatus.blocklisted),
          _item(4, status: SeerrMediaStatus.pending),
          _item(5, title: 'An erotic thriller'),
        ],
        totalPages: 1,
      ),
    );

    final rows = await loader.loadRow(SeerrRowType.trending, 'Trending');

    expect(rows.single.id, 'seerr_trending');
    expect(rows.single.items.map((i) => i.id), ['1', '4']);
    expect(rows.single.hasMore, isFalse);
  });

  test('requests keep titles the library has, and scope to the user', () async {
    signedInAs(SeerrPermission.request);
    when(() => seerr.getRequests(requestedBy: 7, limit: 25)).thenAnswer(
      (_) async => SeerrRequestListResponse(
        results: [
          _request(10, 100, status: SeerrMediaStatus.available),
          _request(11, 101),
        ],
      ),
    );

    final rows = await loader.loadRow(
      SeerrRowType.recentRequests,
      'Recent Requests',
    );

    expect(rows.single.items.map((i) => i.id), ['100', '101']);
  });

  test('users who can see every request get everyone\'s', () async {
    signedInAs(SeerrPermission.manageRequests);
    when(() => seerr.getRequests(requestedBy: null, limit: 25)).thenAnswer(
      (_) async => SeerrRequestListResponse(results: [_request(10, 100)]),
    );

    final rows = await loader.loadRow(
      SeerrRowType.recentRequests,
      'Recent Requests',
    );

    expect(rows.single.items, hasLength(1));
    verify(() => seerr.getRequests(requestedBy: null, limit: 25)).called(1);
  });

  test('Recently Added needs Seerr\'s Recently Added permission', () async {
    when(() => seerr.getRecentlyAdded(limit: 25)).thenAnswer(
      (_) async => [
        const SeerrMedia(
          id: 1,
          tmdbId: 100,
          mediaType: 'movie',
          status: SeerrMediaStatus.available,
        ),
      ],
    );

    signedInAs(SeerrPermission.request);
    expect(
      await loader.loadRow(SeerrRowType.recentlyAdded, 'Recently Added'),
      isEmpty,
    );
    verifyNever(() => seerr.getRecentlyAdded(limit: 25));

    signedInAs(SeerrPermission.recentView);
    final rows = await loader.loadRow(
      SeerrRowType.recentlyAdded,
      'Recently Added',
    );
    expect(rows.single.items.map((i) => i.id), ['100']);
  });

  test('Recently Added loads more while Seerr sends full pages', () async {
    signedInAs(SeerrPermission.recentView);
    List<SeerrMedia> added(int from, int count) => [
      for (var id = from; id < from + count; id++)
        SeerrMedia(
          id: id,
          tmdbId: id,
          mediaType: 'movie',
          status: SeerrMediaStatus.available,
          backdropPath: '/b$id.jpg',
          releaseDate: '2024-01-01',
        ),
    ];
    when(() => seerr.getRecentlyAdded(limit: 25)).thenAnswer(
      (_) async => added(1, 25),
    );
    when(() => seerr.getRecentlyAdded(limit: 25, offset: 25)).thenAnswer(
      (_) async => added(26, 3),
    );

    final first = (await loader.loadRow(
      SeerrRowType.recentlyAdded,
      'Recently Added',
    )).single;
    expect(first.items, hasLength(25));
    expect(first.hasMore, isTrue);

    final paged = await loader.loadMore(first);
    expect(paged!.items, hasLength(28));
    expect(paged.hasMore, isFalse);
  });

  test('a later page joins the row without repeating cards', () async {
    when(() => seerr.getTrending(limit: 25, offset: 0)).thenAnswer(
      (_) async =>
          SeerrDiscoverPage(results: [_item(1), _item(2)], totalPages: 2),
    );
    when(() => seerr.getTrending(limit: 25, offset: 25)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [
          _item(2),
          _item(3),
          _item(4, status: SeerrMediaStatus.available),
        ],
        page: 2,
        totalPages: 2,
      ),
    );

    final first = (await loader.loadRow(SeerrRowType.trending, 'T')).single;
    expect(first.hasMore, isTrue);
    expect(loader.pages(first), isTrue);

    final paged = await loader.loadMore(first);

    expect(paged!.items.map((i) => i.id), ['1', '2', '3']);
    expect(paged.hasMore, isFalse);
  });

  test("a row stops at Home's 100 cards", () async {
    when(
      () => seerr.getTrending(limit: 25, offset: any(named: 'offset')),
    ).thenAnswer((i) async {
      final offset = i.namedArguments[#offset] as int;
      return SeerrDiscoverPage(
        results: [for (var id = offset + 1; id <= offset + 30; id++) _item(id)],
        totalPages: 10,
      );
    });

    var row = (await loader.loadRow(SeerrRowType.trending, 'T')).single;
    for (var i = 0; i < 10 && row.hasMore; i++) {
      row = (await loader.loadMore(row))!;
    }

    expect(row.items, hasLength(SeerrRowLoader.maxItems));
    expect(row.hasMore, isFalse);
  });

  test('a title requested twice keeps a card for each request', () async {
    signedInAs(SeerrPermission.request);
    const twoPages = SeerrPageInfo(
      pages: 2,
      pageSize: 25,
      results: 3,
      page: 1,
    );
    when(() => seerr.getRequests(requestedBy: 7, limit: 25)).thenAnswer(
      (_) async => SeerrRequestListResponse(
        pageInfo: twoPages,
        results: [_request(10, 100), _request(11, 100)],
      ),
    );
    when(
      () => seerr.getRequests(requestedBy: 7, limit: 25, offset: 25),
    ).thenAnswer(
      (_) async => SeerrRequestListResponse(
        pageInfo: twoPages,
        results: [_request(11, 100), _request(12, 100)],
      ),
    );

    final first = (await loader.loadRow(
      SeerrRowType.recentRequests,
      'Recent Requests',
    )).single;
    final paged = await loader.loadMore(first);

    expect(
      paged!.items.map((i) => i.rawData['SeerrRequestId']),
      [10, 11, 12],
    );
    expect(paged.items.map((i) => i.id).toSet(), {'100'});
  });

  test('a title nobody has voted on shows no rating', () async {
    when(() => seerr.getTrending(limit: 25, offset: 0)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [
          _item(1),
          const SeerrDiscoverItem(
            id: 2,
            mediaType: 'movie',
            title: 'Unrated',
            backdropPath: '/b2.jpg',
            voteAverage: 0,
            releaseDate: '2026-01-01',
          ),
        ],
        totalPages: 1,
      ),
    );

    final items = (await loader.loadRow(SeerrRowType.trending, 'T')).single.items;

    expect(items.map((i) => i.rawData['CommunityRating']), [7, null]);
  });

  test('studio and network tiles use the tinted TMDB logos', () async {
    final networks = (await loader.loadRow(SeerrRowType.networks, 'N')).single;
    final studios = (await loader.loadRow(SeerrRowType.studios, 'S')).single;

    for (final tile in [...networks.items, ...studios.items]) {
      expect(
        tile.rawData['PosterPath'],
        matches(r'^https://image\.tmdb\.org/t/p/w780_filter\(duotone,ffffff,bababa\)/\w+\.png$'),
      );
    }
  });

  test('a watchlist title saved empty takes the title from Seerr', () async {
    when(() => seerr.getWatchlist(page: 1)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [SeerrDiscoverItem(id: 11, mediaType: 'movie', title: '')],
        totalPages: 1,
      ),
    );
    when(() => seerr.getMovieDetails(11)).thenAnswer(
      (_) async => const SeerrMovieDetails(id: 11, title: 'Heat'),
    );

    final rows = await loader.loadRow(SeerrRowType.yourWatchlist, 'Watchlist');

    expect(rows.single.items.single.name, 'Heat');
  });

  test('rows showing the same title ask Seerr for its details once', () async {
    signedInAs(SeerrPermission.request);
    when(() => seerr.getRequests(requestedBy: 7, limit: 25)).thenAnswer(
      (_) async => SeerrRequestListResponse(results: [_request(10, 11)]),
    );
    when(() => seerr.getWatchlist(page: 1)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [SeerrDiscoverItem(id: 11, mediaType: 'movie', title: '')],
        totalPages: 1,
      ),
    );
    when(() => seerr.getMovieDetails(11)).thenAnswer(
      (_) async => const SeerrMovieDetails(id: 11, title: 'Heat'),
    );

    await loader.loadRow(SeerrRowType.recentRequests, 'Recent Requests');
    final rows = await loader.loadRow(SeerrRowType.yourWatchlist, 'Watchlist');

    expect(rows.single.items.single.name, 'Heat');
    verify(() => seerr.getMovieDetails(11)).called(1);
  });

  test('details that failed to load are asked for again', () async {
    when(() => seerr.getWatchlist(page: 1)).thenAnswer(
      (_) async => SeerrDiscoverPage(
        results: [SeerrDiscoverItem(id: 11, mediaType: 'movie', title: '')],
        totalPages: 1,
      ),
    );
    when(() => seerr.getMovieDetails(11))
        .thenAnswer((_) async => throw Exception('offline'));
    await loader.loadRow(SeerrRowType.yourWatchlist, 'Watchlist');

    when(() => seerr.getMovieDetails(11)).thenAnswer(
      (_) async => const SeerrMovieDetails(id: 11, title: 'Heat'),
    );
    final rows = await loader.loadRow(SeerrRowType.yourWatchlist, 'Watchlist');

    expect(rows.single.items.single.name, 'Heat');
  });

  test('Discover\'s shortcut row leaves out its own tile', () {
    final l10n = AppLocalizationsEn();
    final home = loader.shortcutsRow(l10n);
    final discover = loader.shortcutsRow(
      l10n,
      shortcuts: SeerrShortcut.withoutDiscover,
    );

    expect(home.items, hasLength(SeerrShortcut.values.length));
    expect(
      discover.items.map((i) => i.rawData['SeerrShortcut']),
      isNot(contains(SeerrShortcut.discover.name)),
    );
    expect(discover.items, hasLength(SeerrShortcut.values.length - 1));
  });
}
