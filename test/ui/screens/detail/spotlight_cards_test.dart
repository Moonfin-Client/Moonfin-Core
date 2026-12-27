// The Spotlight summary cards are a pure mapping from view-model state:
// which cards an item type gets, which sections each card's modal holds, and
// the counts on the card subtitles. Cards whose every section would be empty
// are omitted.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/spotlight/spotlight_cards.dart';
import 'package:moonfin/ui/screens/detail/spotlight/widgets/spotlight_modal_grids.dart';
import 'package:moonfin/ui/screens/detail/spotlight/widgets/spotlight_section_modal.dart';
import 'package:moonfin/ui/widgets/detail_reviews.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_collection_banner.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Context extends Mock implements BuildContext {}

class _Vm extends Mock implements ItemDetailViewModel {}

class _SeerrVm extends Mock implements SeerrMediaDetailViewModel {}

class _ImageApi extends Mock implements ImageApi {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

final _l10n = AppLocalizationsEn();

AggregatedItem _item(String type, [Map<String, dynamic> extra = const {}]) =>
    AggregatedItem(
      id: 'item-1',
      serverId: 'server-1',
      rawData: {'Id': 'item-1', 'Type': type, 'Name': 'Thing', ...extra},
    );

AggregatedItem _child(String id, String type) => AggregatedItem(
  id: id,
  serverId: 'server-1',
  rawData: {'Id': id, 'Type': type, 'Name': id},
);

/// Shaped like the view model's real missing items: a bare TMDB id with the
/// Seerr media type, the way every other Seerr item in the app is built.
AggregatedItem _seerrMissing(String tmdbId, String name) => AggregatedItem(
  id: tmdbId,
  serverId: 'seerr',
  rawData: {
    'Id': tmdbId,
    'Name': name,
    'Type': 'Movie',
    'SeerrMediaType': 'movie',
    'ProviderIds': {'Tmdb': tmdbId},
  },
);

const TmdbReview _review = (
  author: 'Critic',
  rating: 8.0,
  content: 'Loved it.',
  createdAt: null,
  avatarUrl: null,
  url: null,
);

SpotlightCardActions _actions({
  FocusNode Function(String trackId)? trackFocusNode,
  FocusNode? collectionSortFocusNode,
}) => SpotlightCardActions(
  openItem: (_) {},
  openSeerrItem: (_) {},
  openSeerrBrowse: (_, _, _, _) {},
  openSeerrCollection: (_) {},
  openPerson: (_) {},
  openStudio: (_) {},
  playFromChapter: (_) {},
  playExtra: (_) {},
  playTrack: (_, {fromStart = false}) {},
  playPlaylistTrack: (_, {fromStart = false}) {},
  trackFocusNode: trackFocusNode ?? (_) => FocusNode(),
  collectionSortFocusNode: collectionSortFocusNode,
);

class _FakeContext extends Fake implements BuildContext {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Vm vm;
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    // The seasons card reads Seerr's per-season status, and the app always has
    // these preferences registered.
    final seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.brand(any())).thenAnswer(
      (i) => i.positionalArguments.first as String,
    );
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    final imageApi = _ImageApi();
    when(
      () => imageApi.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://img/primary');
    when(
      () => imageApi.getChapterImageUrl(
        any(),
        index: any(named: 'index'),
        maxWidth: any(named: 'maxWidth'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://img/chapter');
    when(
      () => imageApi.getBackdropImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        index: any(named: 'index'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://img/backdrop');
    when(
      () => imageApi.getThumbImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://img/thumb');

    vm = _Vm();
    when(() => vm.imageApi).thenReturn(imageApi);
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.actors).thenReturn(const []);
    when(() => vm.directors).thenReturn(const []);
    when(() => vm.writers).thenReturn(const []);
    when(() => vm.features).thenReturn(const []);
    when(() => vm.extras).thenReturn(const []);
    when(() => vm.similar).thenReturn(const []);
    when(() => vm.reviews).thenReturn(const []);
    when(() => vm.similarSource).thenReturn(SimilarSource.jellyfin);
    when(() => vm.seasons).thenReturn(const []);
    when(() => vm.episodes).thenReturn(const []);
    when(() => vm.seriesEpisodes).thenReturn(const []);
    when(() => vm.seriesEpisodesLoaded).thenReturn(true);
    when(() => vm.loadAllSeriesEpisodes()).thenAnswer((_) async {});
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.tracks).thenReturn(const []);
    when(() => vm.albums).thenReturn(const []);
    when(() => vm.filmography).thenReturn(const []);
    when(() => vm.filmographyMovies).thenReturn(const []);
    when(() => vm.filmographySeries).thenReturn(const []);
    when(() => vm.collectionItems).thenReturn(const []);
    when(() => vm.collectionPlaylistItems).thenReturn(const []);
    when(() => vm.missingCollectionItems).thenReturn(const []);
    when(() => vm.showsMissingCollectionItems(prefs)).thenAnswer(
      (_) =>
          vm.isSeerrOnly ||
          prefs.get(UserPreferences.seerrShowMissingCollectionItems),
    );
    when(() => vm.playlistItems).thenReturn(const []);
    when(() => vm.parentCollections).thenReturn(const []);
    when(() => vm.canManagePlaylistTracks).thenReturn(false);
    when(() => vm.seerr).thenReturn(null);
  });

  tearDown(() => GetIt.instance.reset());

  List<SpotlightCardSpec> cardsFor(
    AggregatedItem item, {
    List<SeerrDiscoverItem> seerrAppearances = const [],
    List<SeerrDiscoverItem> seerrCrewCredits = const [],
    String? mainBackdropKey,
    bool seerrAvailable = false,
    String? selectedMediaSourceId,
  }) => spotlightCardsFor(
    vm: vm,
    item: item,
    prefs: prefs,
    l10n: _l10n,
    tmdbStudios: const [],
    actions: _actions(),
    seerrAppearances: seerrAppearances,
    seerrCrewCredits: seerrCrewCredits,
    mainBackdropKey: mainBackdropKey,
    seerrAvailable: seerrAvailable,
    selectedMediaSourceId: selectedMediaSourceId,
  );

  SpotlightCardSpec? cardFor(String id, AggregatedItem item) =>
      spotlightCardFor(
        id: id,
        vm: vm,
        item: item,
        prefs: prefs,
        l10n: _l10n,
        tmdbStudios: const [],
        actions: _actions(),
      );

  Future<void> hide(String ids) =>
      prefs.set(detailSectionLayout.hiddenPreference, ids);

  /// A Seerr-only movie with three facts, three tags and a collection.
  void seerrOnlyWithDetails() {
    when(() => vm.isSeerrOnly).thenReturn(true);
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(
          id: 42,
          title: 'The Movie',
          status: 'Released',
          releaseDate: '2025-06-18',
          budget: 60000000,
          genres: [
            SeerrGenre(id: 1, name: 'Horror'),
            SeerrGenre(id: 2, name: 'Thriller'),
          ],
          keywords: [SeerrKeyword(id: 3, name: 'zombie')],
          collection: SeerrCollectionRef(id: 9, name: 'The Collection'),
        ),
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);
  }

  test('an item with no loaded content gets no cards', () {
    expect(cardsFor(_item('Movie')), isEmpty);
  });

  test('a movie maps to people, chapters/extras and similar cards', () {
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Actor One', 'PrimaryImageTag': 't1'},
      {'Id': 'p2', 'Name': 'Actor Two'},
    ]);
    when(() => vm.directors).thenReturn([
      {'Id': 'p3', 'Name': 'Director'},
    ]);
    when(() => vm.features).thenReturn([_child('e1', 'Video')]);
    when(() => vm.extras).thenReturn([_child('e1', 'Video')]);
    when(() => vm.similar).thenReturn([
      _child('s1', 'Movie'),
      _child('s2', 'Movie'),
    ]);
    final item = _item('Movie', {
      'Studios': [
        {'Name': 'A24'},
      ],
      'Chapters': [
        {'Name': 'Opening', 'StartPositionTicks': 0},
      ],
    });

    final cards = cardsFor(item);

    expect(cards.map((c) => c.id), ['people', 'chapters_extras', 'similar']);

    final people = cards[0];
    expect(people.title, 'Cast, Crew, and Studios');
    expect(people.subtitle, '3 people · 1 studio');
    expect(people.sections.map((s) => s.title), [
      _l10n.castMembers,
      _l10n.crewSection,
      _l10n.studios,
    ]);
    expect(people.sections.map((s) => s.count), [2, 1, 1]);

    final chapters = cards[1];
    expect(chapters.subtitle, '1 chapter · 1 extra');
    expect(chapters.sections.first.title, _l10n.chapters);

    expect(cards[2].subtitle, '2 titles');
  });

  test('a person in both cast and crew is counted once', () {
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Both'},
    ]);
    when(() => vm.writers).thenReturn([
      {'Id': 'p1', 'Name': 'Both'},
    ]);

    final cards = cardsFor(_item('Movie'));
    expect(cards.single.subtitle, '1 person');
  });

  test('a series leads with the seasons card', () {
    when(() => vm.seasons).thenReturn([
      _child('season-1', 'Season'),
      _child('season-2', 'Season'),
    ]);
    final cards = cardsFor(_item('Series', {
      'RecursiveItemCount': 20,
      'Name': 'Deadwood',
    }));

    final seasons = cards.first;
    expect(seasons.id, 'seasons');
    expect(seasons.title, _l10n.seasons);
    expect(seasons.modalTitle, 'Deadwood');
    expect(seasons.effectiveModalTitle, 'Deadwood');
    expect(seasons.subtitle, '2 seasons · 20 episodes');
    expect(seasons.sections.single.title, _l10n.seasons);
  });

  test('a season leads with the episodes card', () {
    when(() => vm.episodes).thenReturn([
      _child('ep-1', 'Episode'),
      _child('ep-2', 'Episode'),
    ]);
    final cards = cardsFor(_item('Season', {
      'SeriesName': 'Deadwood',
      'Name': 'Season 1',
    }));

    final episodes = cards.first;
    expect(episodes.id, 'episodes');
    expect(episodes.title, _l10n.episodes);
    expect(episodes.modalTitle, 'Deadwood - Season 1');
    expect(episodes.effectiveModalTitle, 'Deadwood - Season 1');
    expect(episodes.subtitle, '2 episodes');
    expect(episodes.sections.single.title, _l10n.episodes);
  });

  test('an episode offers the rest of its season', () {
    when(() => vm.episodes).thenReturn([
      _child('ep-1', 'Episode'),
      _child('ep-2', 'Episode'),
      _child('ep-3', 'Episode'),
    ]);
    final cards = cardsFor(_item('Episode', {'ParentIndexNumber': 1}));

    expect(cards.single.id, 'episodes');
    expect(cards.single.title, 'More Episodes');
    expect(cards.single.effectiveModalTitle, 'More Episodes');
    expect(cards.single.subtitle, '3 episodes');
    expect(cards.single.sections.single.title, 'Season 1');
    expect(cards.single.sections.single.collapsible, isTrue);
    expect(cards.single.sections.single.initiallyExpanded, isTrue);
  });

  test('an episode that names no season keeps its place among the rest', () {
    AggregatedItem episode(int n, int? season) => AggregatedItem(
          id: 'ep-$n',
          serverId: 'server-1',
          rawData: {
            'Id': 'ep-$n',
            'Type': 'Episode',
            'Name': 'E$n',
            'ParentIndexNumber': season,
            'IndexNumber': n,
          },
        );
    when(() => vm.episodes).thenReturn([episode(2, 1), episode(1, null)]);
    final cards = cardsFor(_item('Episode', {'ParentIndexNumber': 1}));

    final grid = cards.single.sections.single.builder(_FakeContext(), null)
        as SpotlightMediaGridSection;
    expect([for (final e in grid.items) e.id], ['ep-1', 'ep-2']);
  });

  test('an episode groups multiple seasons with only current season expanded', () {
    when(() => vm.seriesEpisodes).thenReturn([
      AggregatedItem(
        id: 'ep-s1-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'ep-s1-1',
          'Type': 'Episode',
          'Name': 'S1E1',
          'ParentIndexNumber': 1,
          'IndexNumber': 1,
        },
      ),
      AggregatedItem(
        id: 'ep-s2-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'ep-s2-1',
          'Type': 'Episode',
          'Name': 'S2E1',
          'ParentIndexNumber': 2,
          'IndexNumber': 1,
        },
      ),
    ]);
    final cards = cardsFor(_item('Episode', {'ParentIndexNumber': 2}));

    expect(cards.single.id, 'episodes');
    expect(cards.single.title, 'More Episodes');
    expect(cards.single.subtitle, '2 seasons · 2 episodes');
    expect(cards.single.sections.length, 2);
    expect(cards.single.sections[0].title, 'Season 1');
    expect(cards.single.sections[0].collapsible, isTrue);
    expect(cards.single.sections[0].initiallyExpanded, isFalse);
    expect(cards.single.sections[1].title, 'Season 2');
    expect(cards.single.sections[1].collapsible, isTrue);
    expect(cards.single.sections[1].initiallyExpanded, isTrue);
  });

  test('an episode in seriesEpisodes with no season gets its own group, last', () {
    when(() => vm.seriesEpisodes).thenReturn([
      AggregatedItem(
        id: 'ep-s1-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'ep-s1-1',
          'Type': 'Episode',
          'Name': 'S1E1',
          'ParentIndexNumber': 1,
          'IndexNumber': 1,
        },
      ),
      AggregatedItem(
        id: 'ep-spec-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'ep-spec-1',
          'Type': 'Episode',
          'Name': 'Special 1',
          'IndexNumber': 1,
        },
      ),
    ]);
    final cards = cardsFor(_item('Episode', {'ParentIndexNumber': 1}));

    expect(cards.single.sections.length, 2);
    expect(cards.single.sections[0].title, 'Season 1');
    expect(cards.single.sections[1].title, _l10n.other);
    expect(
      [
        for (final section in cards.single.sections)
          [
            for (final e in (section.builder(_FakeContext(), null)
                    as SpotlightMediaGridSection)
                .items)
              e.id,
          ],
      ],
      [
        ['ep-s1-1'],
        ['ep-spec-1'],
      ],
    );
  });

  test("an episode's group is open when only the list knows its season", () {
    when(() => vm.seriesEpisodes).thenReturn([
      AggregatedItem(
        id: 'item-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'item-1',
          'Type': 'Episode',
          'Name': 'Thing',
          'SeasonId': 'lost',
          'SeasonName': 'Season Unknown',
        },
      ),
    ]);
    final section = cardsFor(_item('Episode')).single.sections.single;
    expect(section.title, 'Season Unknown');
    expect(section.initiallyExpanded, isTrue);
  });

  test('a music album gets the track list card', () {
    when(() => vm.tracks).thenReturn([
      AggregatedItem(
        id: 'track-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'track-1',
          'Type': 'Audio',
          'Name': 'Track',
          // 30 minutes in ticks.
          'RunTimeTicks': 18000000000,
        },
      ),
    ]);
    final cards = cardsFor(_item('MusicAlbum'));

    expect(cards.single.id, 'tracks');
    expect(cards.single.subtitle, '1 track · 30m');
  });

  test('a person maps to the filmography card with local items only', () {
    when(() => vm.filmographyMovies).thenReturn([_child('m1', 'Movie')]);
    when(
      () => vm.filmographySeries,
    ).thenReturn([_child('s1', 'Series'), _child('s2', 'Series')]);
    final cards = cardsFor(_item('Person'));

    final filmography = cards.single;
    expect(filmography.id, 'filmography');
    expect(filmography.subtitle, '1 movie · 2 shows');
    expect(filmography.sections.map((s) => s.title), [
      _l10n.movies,
      _l10n.series,
    ]);
  });

  test('a person does not include seerr cards when seerr is disabled', () {
    when(() => vm.filmographyMovies).thenReturn([_child('m1', 'Movie')]);
    final cards = cardsFor(
      _item('Person'),
      seerrAppearances: const [
        SeerrDiscoverItem(id: 101, title: 'Appearance', backdropPath: '/app.jpg'),
      ],
      seerrCrewCredits: const [
        SeerrDiscoverItem(id: 102, title: 'Crew Credit', backdropPath: '/crew.jpg'),
      ],
      seerrAvailable: false,
    );

    expect(cards.map((c) => c.id), ['filmography']);
    expect(cards.single.sections.map((s) => s.title), [_l10n.movies]);
  });

  test('a person splits into filmography, appearances, and crew cards when seerr is enabled', () {
    when(() => vm.filmographyMovies).thenReturn([
      AggregatedItem(
        id: 'm1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'm1',
          'Type': 'Movie',
          'Name': 'Local Movie',
          'BackdropImageTags': ['tag1'],
        },
      ),
    ]);
    final cards = cardsFor(
      _item('Person'),
      seerrAppearances: const [
        SeerrDiscoverItem(id: 101, title: 'Cast Item', backdropPath: '/cast_bg.jpg'),
      ],
      seerrCrewCredits: const [
        SeerrDiscoverItem(id: 102, title: 'Crew Item', backdropPath: '/crew_bg.jpg'),
      ],
      seerrAvailable: true,
    );

    expect(cards.map((c) => c.id), ['filmography', 'appearances', 'crew']);

    final filmography = cards[0];
    expect(filmography.title, _l10n.spotlightFilmography);
    expect(filmography.subtitle, '1 movie');
    expect(filmography.sections.map((s) => s.title), [_l10n.movies]);

    final appearances = cards[1];
    expect(appearances.title, _l10n.appearancesSeerr);
    expect(appearances.subtitle, _l10n.spotlightItemsCount(1));
    expect(appearances.sections.single.title, _l10n.appearancesSeerr);

    final crew = cards[2];
    expect(crew.title, _l10n.crewContributionsSeerr);
    expect(crew.subtitle, _l10n.spotlightItemsCount(1));
    expect(crew.sections.single.title, _l10n.crewContributionsSeerr);
  });

  test('a person filmography card sorts movies and series according to sort preference', () async {
    when(() => vm.filmographyMovies).thenReturn([
      AggregatedItem(
        id: 'm1',
        serverId: 's',
        rawData: const {'Id': 'm1', 'Name': 'Zeta Movie', 'PremiereDate': '2020-01-01T00:00:00.000Z'},
      ),
      AggregatedItem(
        id: 'm2',
        serverId: 's',
        rawData: const {'Id': 'm2', 'Name': 'Alpha Movie', 'PremiereDate': '2024-01-01T00:00:00.000Z'},
      ),
      AggregatedItem(
        id: 'm3',
        serverId: 's',
        rawData: const {'Id': 'm3', 'Name': 'Beta Movie', 'PremiereDate': '2026-01-01T00:00:00.000Z'},
      ),
    ]);
    when(() => vm.filmographySeries).thenReturn([
      AggregatedItem(
        id: 's1',
        serverId: 's',
        rawData: const {'Id': 's1', 'Name': 'Zeta Series', 'PremiereDate': '2015-01-01T00:00:00.000Z'},
      ),
      AggregatedItem(
        id: 's2',
        serverId: 's',
        rawData: const {'Id': 's2', 'Name': 'Beta Series', 'PremiereDate': '2022-01-01T00:00:00.000Z'},
      ),
      AggregatedItem(
        id: 's3',
        serverId: 's',
        rawData: const {'Id': 's3', 'Name': 'Delta Series', 'PremiereDate': '2025-01-01T00:00:00.000Z'},
      ),
    ]);

    final ctx = _Context();

    // Default alphabetical
    var cards = cardsFor(_item('Person'));
    var filmography = cards.first;
    expect(
      (filmography.sections[0].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Alpha Movie', 'Beta Movie', 'Zeta Movie'],
    );
    expect(
      (filmography.sections[1].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Beta Series', 'Delta Series', 'Zeta Series'],
    );

    // Release date descending (newest first)
    await prefs.set(UserPreferences.personPageSortOption, 'releaseDateDesc');
    cards = cardsFor(_item('Person'));
    filmography = cards.first;
    expect(
      (filmography.sections[0].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Beta Movie', 'Alpha Movie', 'Zeta Movie'],
    );
    expect(
      (filmography.sections[1].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Delta Series', 'Beta Series', 'Zeta Series'],
    );

    // Release date ascending (oldest first)
    await prefs.set(UserPreferences.personPageSortOption, 'releaseDateAsc');
    cards = cardsFor(_item('Person'));
    filmography = cards.first;
    expect(
      (filmography.sections[0].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Zeta Movie', 'Alpha Movie', 'Beta Movie'],
    );
    expect(
      (filmography.sections[1].builder(ctx, null) as SpotlightMediaGridSection).items.map((i) => i.name),
      ['Zeta Series', 'Beta Series', 'Delta Series'],
    );
  });

  test('a person Seerr cards sort and group credits according to preferences', () async {
    const rawAppearances = [
      SeerrDiscoverItem(id: 1, mediaType: 'tv', title: 'Zeta Show', releaseDate: '2020-01-01'),
      SeerrDiscoverItem(id: 2, mediaType: 'movie', title: 'Alpha Show', releaseDate: '2024-01-01'),
      SeerrDiscoverItem(id: 1, mediaType: 'movie', title: 'Alpha Movie Same ID', releaseDate: '2024-01-01'),
    ];
    const rawCrew = [
      SeerrDiscoverItem(id: 10, mediaType: 'movie', title: 'Film A', job: 'Director', releaseDate: '2018-01-01'),
      SeerrDiscoverItem(id: 10, mediaType: 'movie', title: 'Film A', job: 'Writer', releaseDate: '2018-01-01'),
      SeerrDiscoverItem(id: 20, mediaType: 'movie', title: 'Film B', job: 'Producer', releaseDate: '2023-01-01'),
    ];

    final ctx = _Context();

    // Default: alphabetical, group=false
    await prefs.set(UserPreferences.personPageSortOption, 'alphabetical');
    await prefs.set(UserPreferences.personPageGroupItems, false);
    var cards = cardsFor(
      _item('Person'),
      seerrAppearances: rawAppearances,
      seerrCrewCredits: rawCrew,
      seerrAvailable: true,
    );
    var appearancesCard = cards.firstWhere((c) => c.id == 'appearances');
    var crewCard = cards.firstWhere((c) => c.id == 'crew');

    expect(
      (appearancesCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items.map((i) => i.title),
      ['Alpha Movie Same ID', 'Alpha Show', 'Zeta Show'],
    );
    // Ungrouped crew: has length 3
    var crewItems = (crewCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items;
    expect(crewItems, hasLength(3));
    expect(crewItems.map((i) => i.title), ['Film A', 'Film A', 'Film B']);

    // Group items enabled: joins roles, keeps movie & tv separate even with same ID
    await prefs.set(UserPreferences.personPageGroupItems, true);
    cards = cardsFor(
      _item('Person'),
      seerrAppearances: rawAppearances,
      seerrCrewCredits: rawCrew,
      seerrAvailable: true,
    );
    appearancesCard = cards.firstWhere((c) => c.id == 'appearances');
    final appearanceItems = (appearancesCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items;
    expect(appearanceItems, hasLength(3)); // id:1 tv and id:1 movie are separate
    expect(appearanceItems.map((i) => i.mediaType), containsAll(['tv', 'movie']));

    crewCard = cards.firstWhere((c) => c.id == 'crew');
    crewItems = (crewCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items;
    expect(crewItems, hasLength(2));
    expect(crewItems.first.job, 'Director, Writer');

    // Release date ascending
    await prefs.set(UserPreferences.personPageSortOption, 'releaseDateAsc');
    cards = cardsFor(
      _item('Person'),
      seerrAppearances: rawAppearances,
      seerrCrewCredits: rawCrew,
      seerrAvailable: true,
    );
    appearancesCard = cards.firstWhere((c) => c.id == 'appearances');
    expect(
      (appearancesCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items.map((i) => i.title),
      ['Zeta Show', 'Alpha Movie Same ID', 'Alpha Show'],
    );

    // Release date descending with tie-break
    await prefs.set(UserPreferences.personPageSortOption, 'releaseDateDesc');
    cards = cardsFor(
      _item('Person'),
      seerrAppearances: rawAppearances,
      seerrCrewCredits: rawCrew,
      seerrAvailable: true,
    );
    appearancesCard = cards.firstWhere((c) => c.id == 'appearances');
    expect(
      (appearancesCard.sections.single.builder(ctx, null) as SpotlightSeerrGridSection).items.map((i) => i.title),
      ['Alpha Show', 'Alpha Movie Same ID', 'Zeta Show'],
    );
  });

  test('a person assigns unique backdrops across main backdrop and cards', () {
    final imageApi = vm.imageApi;
    when(
      () => imageApi.getBackdropImageUrl(
        'm1',
        maxWidth: any(named: 'maxWidth'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://img/local_m1_backdrop');

    when(() => vm.filmographyMovies).thenReturn([
      AggregatedItem(
        id: 'm1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'm1',
          'Type': 'Movie',
          'Name': 'Movie One',
          'BackdropImageTags': ['tag-m1'],
        },
      ),
    ]);

    final cards = cardsFor(
      _item('Person'),
      seerrAppearances: const [
        SeerrDiscoverItem(id: 101, title: 'Cast 1', backdropPath: '/cast1.jpg'),
        SeerrDiscoverItem(id: 102, title: 'Cast 2', backdropPath: '/cast2.jpg'),
      ],
      seerrCrewCredits: const [
        SeerrDiscoverItem(id: 201, title: 'Crew 1', backdropPath: '/crew1.jpg'),
      ],
      mainBackdropKey: 'local:m1:tag-m1',
      seerrAvailable: true,
    );

    expect(cards.map((c) => c.id), ['filmography', 'appearances', 'crew']);
    final filmographyBg = cards[0].imageUrl;
    final appearancesBg = cards[1].imageUrl;
    final crewBg = cards[2].imageUrl;

    expect(filmographyBg, isNotNull);
    expect(appearancesBg, isNotNull);
    expect(crewBg, isNotNull);

    expect(filmographyBg, isNot(equals(appearancesBg)));
    expect(appearancesBg, isNot(equals(crewBg)));
    expect(filmographyBg, isNot(equals(crewBg)));
  });

  test('seerr recommendations join the similar card with a seerr title', () {
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(id: 42, title: 'The Movie'),
        recommendations: const [
          SeerrDiscoverItem(id: 1, title: 'Rec', posterPath: '/rec.jpg'),
        ],
        similar: const [
          SeerrDiscoverItem(id: 2, title: 'Sim', posterPath: '/sim.jpg'),
        ],
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);
    when(() => vm.similarSource).thenReturn(SimilarSource.moonfin);

    final cards = cardsFor(_item('Movie'));

    final similarCard = cards.singleWhere((c) => c.id == 'similar');
    expect(similarCard.title, _l10n.recommendations);
    expect(similarCard.sections.map((s) => s.title), [
      _l10n.recommendationSystemMoonfin,
      _l10n.spotlightRecommendationsSeerr,
      'Similar (Seerr)',
    ]);
  });

  test('seerr genres and stats lead the recommendations card', () {
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(
          id: 42,
          title: 'The Movie',
          status: 'Released',
          genres: [SeerrGenre(id: 1, name: 'Action')],
        ),
        recommendations: const [
          SeerrDiscoverItem(id: 1, title: 'Rec', posterPath: '/rec.jpg'),
        ],
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);

    final card = cardsFor(_item('Movie')).singleWhere((c) => c.id == 'similar');

    // The tags sit under their own heading, as on a Seerr-only title, and the
    // facts stay untitled so they read as context rather than another list.
    expect(card.sections.map((s) => s.title), [
      _l10n.genresAndTags,
      isNull,
      _l10n.spotlightRecommendationsSeerr,
    ]);
    // The counted subtitle still describes only the titles on offer.
    expect(card.subtitle, '1 title');
  });

  test('seerr facts keep their card when every list is hidden', () {
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(
          id: 42,
          title: 'The Movie',
          status: 'Released',
          genres: [SeerrGenre(id: 1, name: 'Action')],
        ),
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);

    final card = cardsFor(_item('Movie')).singleWhere((c) => c.id == 'similar');

    expect(card.title, _l10n.details);
    expect(card.subtitle, '1 fact · 1 tag');
    expect(card.sections.map((s) => s.title), [_l10n.genresAndTags, isNull]);
  });

  test('the library similar list keeps the Similar label when Jellyfin made it', () {
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);
    // The default recommendation source is Moonfin, but the view model fell
    // back to Jellyfin's own similar items, so that is what the section says.
    final cards = cardsFor(_item('Movie'));

    final similarCard = cards.singleWhere((c) => c.id == 'similar');
    expect(similarCard.sections.single.title, _l10n.similar);
  });

  test('reviews get their own card right after the recommendations', () async {
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);
    when(() => vm.reviews).thenReturn(const [_review, _review]);

    final cards = cardsFor(_item('Movie'));

    expect(cards.map((c) => c.id), ['similar', 'reviews']);
    final reviews = cards.last;
    expect(reviews.title, _l10n.reviews);
    expect(reviews.subtitle, '2 reviews');
    expect(reviews.icon, Icons.rate_review_outlined);
    expect(reviews.sections, hasLength(1));

    await hide('reviews');
    expect(cardsFor(_item('Movie')).map((c) => c.id), ['similar']);
  });

  test('no reviews means no reviews card', () {
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);

    expect(cardsFor(_item('Series')).map((c) => c.id), ['similar']);
  });

  test('collections card prepends the collection itself as the first item with artwork', () {
    when(() => vm.parentCollections).thenReturn([
      ParentCollection(
        id: 'box-1',
        name: 'Alien Anthology',
        boxSetItem: _child('box-1', 'BoxSet'),
        items: [_child('m1', 'Movie'), _child('m2', 'Movie')],
      ),
    ]);
    final cards = cardsFor(_item('Movie'));

    final collectionsCard = cards.singleWhere((c) => c.id == 'collections');
    expect(collectionsCard.title, _l10n.spotlightCollectionsCard);
    expect(collectionsCard.subtitle, '1 collection');
    expect(collectionsCard.sections.single.title, 'Alien Anthology');
    expect(collectionsCard.sections.single.count, 3);
  });

  test('collections card slots in the titles the library is missing', () async {
    when(() => vm.parentCollections).thenReturn([
      ParentCollection(
        id: 'box-1',
        name: 'Alien Anthology',
        boxSetItem: _child('box-1', 'BoxSet'),
        items: [_child('m1', 'Movie'), _child('m2', 'Movie')],
        missingItems: [_seerrMissing('999', 'Missing Sequel')],
      ),
    ]);

    var section = cardsFor(_item('Movie'))
        .singleWhere((c) => c.id == 'collections')
        .sections
        .single;
    expect(section.count, 4);

    // The toggle hides them again without a reload.
    await prefs.set(UserPreferences.seerrShowMissingCollectionItems, false);
    section = cardsFor(_item('Movie'))
        .singleWhere((c) => c.id == 'collections')
        .sections
        .single;
    expect(section.count, 3);
  });

  test('boxset items card combines library items and missing seerr items', () {
    when(() => vm.collectionItems).thenReturn([
      _child('m1', 'Movie'),
      _child('m2', 'Movie'),
    ]);
    when(() => vm.missingCollectionItems).thenReturn([
      _seerrMissing('999', 'Missing Sequel'),
    ]);
    final cards = cardsFor(_item('BoxSet'));
    final boxSetCard = cards.singleWhere((c) => c.id == 'boxset_items');
    expect(boxSetCard.title, _l10n.spotlightMoviesAndShows);
    expect(boxSetCard.sections.first.count, 3);
  });

  test('a person separates seerr credits into appearances and crew cards when library has no items', () {
    final cards = spotlightCardsFor(
      vm: vm,
      item: _item('Person'),
      prefs: prefs,
      l10n: _l10n,
      tmdbStudios: const [],
      actions: _actions(),
      seerrAppearances: const [
        SeerrDiscoverItem(id: 1, title: 'Cast In', posterPath: '/a.jpg'),
      ],
      seerrCrewCredits: const [
        SeerrDiscoverItem(id: 2, title: 'Wrote', posterPath: '/b.jpg'),
      ],
      seerrAvailable: true,
    );

    expect(cards.map((c) => c.id), ['appearances', 'crew']);
    expect(cards[0].sections.single.title, _l10n.appearancesSeerr);
    expect(cards[1].sections.single.title, _l10n.crewContributionsSeerr);
  });

  test('a seerr-only title only offers what seerr can fill', () {
    when(() => vm.isSeerrOnly).thenReturn(true);
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Actor', 'ProfilePath': '/x.jpg'},
    ]);
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);
    // Chapters and features never apply to an unlibraried title.
    final cards = cardsFor(_item('Movie'));

    expect(cards.map((c) => c.id), ['people', 'similar']);
  });

  test('a seerr-only collection lists its titles', () {
    when(() => vm.isSeerrOnly).thenReturn(true);
    when(() => vm.missingCollectionItems).thenReturn([
      _seerrMissing('1', 'First'),
      _seerrMissing('2', 'Second'),
    ]);

    final cards = cardsFor(_item('BoxSet'));

    expect(cards.first.id, 'boxset_items');
    expect(cards.first.sections.single.title, _l10n.movies);
  });

  test('a seerr-only title leads with a details card of its seerr facts', () {
    when(() => vm.isSeerrOnly).thenReturn(true);
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(
          id: 42,
          title: 'The Movie',
          status: 'Released',
          releaseDate: '2025-06-18',
          budget: 60000000,
          genres: [
            SeerrGenre(id: 1, name: 'Horror'),
            SeerrGenre(id: 2, name: 'Thriller'),
          ],
          keywords: [SeerrKeyword(id: 3, name: 'zombie')],
          collection: SeerrCollectionRef(id: 9, name: 'The Collection'),
        ),
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);

    final cards = cardsFor(_item('Movie'));

    final details = cards.first;
    expect(details.id, 'seerr_details');
    expect(details.title, _l10n.details);
    // Status, release date and budget make three facts, two genres and a
    // keyword make three tags.
    expect(details.subtitle, '3 facts · 3 tags');
    expect(details.sections.map((s) => s.title), [
      _l10n.genresAndTags,
      isNull,
      isNull,
    ]);
    expect(details.sections.first.count, 3);
  });

  test('a seerr-only title does not repeat its facts on the similar card', () {
    when(() => vm.isSeerrOnly).thenReturn(true);
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(
          id: 42,
          title: 'The Movie',
          status: 'Released',
          genres: [SeerrGenre(id: 1, name: 'Horror')],
        ),
        recommendations: const [
          SeerrDiscoverItem(id: 1, title: 'Rec', posterPath: '/rec.jpg'),
        ],
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);

    final cards = cardsFor(_item('Movie'));

    expect(cards.map((c) => c.id), ['seerr_details', 'similar']);
    final similar = cards.singleWhere((c) => c.id == 'similar');
    expect(similar.sections.map((s) => s.title), [
      _l10n.spotlightRecommendationsSeerr,
    ]);
  });

  test('a seerr-only title with nothing extra gets no details card', () {
    when(() => vm.isSeerrOnly).thenReturn(true);
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(id: 42, title: 'The Movie'),
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);

    expect(
      cardsFor(_item('Movie')).map((c) => c.id),
      isNot(contains('seerr_details')),
    );
  });

  test('hiding every section of a card leaves the card out', () async {
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Actor'},
    ]);
    when(() => vm.directors).thenReturn([
      {'Id': 'p2', 'Name': 'Director'},
    ]);
    when(() => vm.features).thenReturn([_child('e1', 'Video')]);
    when(() => vm.extras).thenReturn([_child('e1', 'Video')]);
    when(() => vm.similar).thenReturn([_child('s1', 'Movie')]);
    when(() => vm.parentCollections).thenReturn([
      ParentCollection(
        id: 'box-1',
        name: 'Alien Anthology',
        boxSetItem: _child('box-1', 'BoxSet'),
        items: [_child('m1', 'Movie')],
      ),
    ]);
    final item = _item('Movie', {
      'Studios': [
        {'Name': 'A24'},
      ],
      'Chapters': [
        {'Name': 'Opening', 'StartPositionTicks': 0},
      ],
    });
    expect(cardsFor(item).map((c) => c.id), [
      'people',
      'chapters_extras',
      'similar',
      'collections',
    ]);

    await hide('cast,crew,studios,collections');
    expect(cardsFor(item).map((c) => c.id), ['chapters_extras', 'similar']);

    await hide('chapters,extras,moreLikeThis');
    expect(cardsFor(item).map((c) => c.id), ['people', 'collections']);
    // The open modal refreshes through the single-card path, which has to
    // agree with the band.
    expect(cardFor('similar', item), isNull);
    expect(cardFor('chapters_extras', item), isNull);
    expect(cardFor('people', item), isNotNull);
  });

  test('counts and subtitles only count what is left on', () async {
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Actor One'},
      {'Id': 'p2', 'Name': 'Actor Two'},
    ]);
    when(() => vm.directors).thenReturn([
      {'Id': 'p3', 'Name': 'Director'},
    ]);
    when(() => vm.features).thenReturn([_child('e1', 'Video')]);
    when(() => vm.extras).thenReturn([_child('e1', 'Video')]);
    when(() => vm.similar).thenReturn([
      _child('s1', 'Movie'),
      _child('s2', 'Movie'),
    ]);
    final seerrVm = _SeerrVm();
    when(() => seerrVm.state).thenReturn(
      SeerrMediaDetailState(
        movie: const SeerrMovieDetails(id: 42, title: 'The Movie'),
        recommendations: const [
          SeerrDiscoverItem(id: 1, title: 'Rec', posterPath: '/rec.jpg'),
        ],
        similar: const [
          SeerrDiscoverItem(id: 2, title: 'Sim', posterPath: '/sim.jpg'),
        ],
      ),
    );
    when(() => vm.seerr).thenReturn(seerrVm);
    final item = _item('Movie', {
      'Studios': [
        {'Name': 'A24'},
      ],
      'Chapters': [
        {'Name': 'Opening', 'StartPositionTicks': 0, 'ImageTag': 'c1'},
      ],
    });

    await hide('cast,chapters,moreLikeThis,seerrRecommendations');
    final cards = cardsFor(item);

    final people = cards.singleWhere((c) => c.id == 'people');
    expect(people.subtitle, '1 person · 1 studio');
    expect(people.sections.map((s) => s.title), [
      _l10n.crewSection,
      _l10n.studios,
    ]);

    final extras = cards.singleWhere((c) => c.id == 'chapters_extras');
    expect(extras.subtitle, '1 extra');
    expect(extras.sections, hasLength(1));
    expect(extras.sections.single.title, isNot(_l10n.chapters));
    // A hidden chapter list doesn't lend the card its artwork either.
    expect(extras.imageUrl, isNot('http://img/chapter'));

    final similar = cards.singleWhere((c) => c.id == 'similar');
    expect(similar.subtitle, '1 title');
    // With the library list gone, Seerr's similar list takes the plain label
    // the same way it does when the library has nothing similar.
    expect(similar.sections.map((s) => s.title), [_l10n.similar]);
  });

  test('a details card left with only its facts is dropped', () async {
    seerrOnlyWithDetails();
    final item = _item('Movie');
    expect(cardFor('seerr_details', item), isNotNull);

    // The facts can't take focus, so a modal of only those would leave the
    // remote with nowhere to land.
    await hide('seerrGenresTags,seerrCollection');

    expect(cardsFor(item).map((c) => c.id), isNot(contains('seerr_details')));
    expect(cardFor('seerr_details', item), isNull);
  });

  test('a details card with its chips hidden keeps the facts and banner', () async {
    seerrOnlyWithDetails();
    await hide('seerrGenresTags');

    final details = cardFor('seerr_details', _item('Movie'))!;

    expect(details.subtitle, '3 facts');
    expect(details.sections.map((s) => s.focusable), [false, true]);
  });

  test('a hidden more episodes card never loads the other seasons', () async {
    when(() => vm.seriesEpisodesLoaded).thenReturn(false);
    when(() => vm.episodes).thenReturn([_child('ep-1', 'Episode')]);
    await hide('moreEpisodes');

    final cards = cardsFor(
      _item('Episode', {'SeriesId': 'series-1', 'ParentIndexNumber': 1}),
    );

    expect(cards, isEmpty);
    verifyNever(() => vm.loadAllSeriesEpisodes());
    // A season's own episodes are what the page is about, so they stay.
    expect(cardsFor(_item('Season')).map((c) => c.id), ['episodes']);
  });

  test('the person Seerr cards follow their own switches', () async {
    await hide('seerrPersonAppearances');

    final cards = cardsFor(
      _item('Person'),
      seerrAppearances: const [
        SeerrDiscoverItem(id: 1, title: 'Cast In', posterPath: '/a.jpg'),
      ],
      seerrCrewCredits: const [
        SeerrDiscoverItem(id: 2, title: 'Wrote', posterPath: '/b.jpg'),
      ],
      seerrAvailable: true,
    );

    expect(cards.map((c) => c.id), ['crew']);
  });

  test('a collection drops its playlist order and the hidden people', () async {
    when(() => vm.collectionItems).thenReturn([
      AggregatedItem(
        id: 'm1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'm1',
          'Type': 'Movie',
          'Name': 'm1',
          'People': [
            {'Id': 'a1', 'Name': 'Actor', 'Type': 'Actor'},
            {'Id': 'd1', 'Name': 'Director', 'Type': 'Director'},
          ],
        },
      ),
    ]);
    when(() => vm.playlistItems).thenReturn([_child('m1', 'Movie')]);
    expect(cardsFor(_item('BoxSet')).map((c) => c.id), [
      'boxset_items',
      'people',
      'playlist_order',
    ]);

    await hide('cast,playlistOrder');
    final cards = cardsFor(_item('BoxSet'));

    expect(cards.map((c) => c.id), ['boxset_items', 'people']);
    expect(cards[1].subtitle, '1 person');
    expect(cards[1].sections.map((s) => s.title), [_l10n.crewSection]);
  });

  testWidgets('with the chips hidden the details modal opens on the banner', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    // The banner reads the focus colour once it holds focus.
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    seerrOnlyWithDetails();
    await hide('seerrGenresTags');
    final details = cardFor('seerr_details', _item('Movie'))!;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => SpotlightSectionModal.show(
                context,
                title: details.effectiveModalTitle,
                sections: details.sections,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final focused = FocusManager.instance.primaryFocus;
    final bannerText = find.descendant(
      of: find.byType(SeerrCollectionBanner),
      matching: find.byType(Text),
    );
    expect(Focus.of(tester.element(bannerText.first)), same(focused));
    // Through the modal's own opening node, rather than the trap scope's
    // fallback walk that happens to find the same banner.
    expect(focused?.debugLabel, 'SpotlightModalFirstCell');
  });

  testWidgets('the reviews modal opens on the first review', (tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    when(() => vm.reviews).thenReturn(const [_review, _review]);
    final reviews = cardFor('reviews', _item('Movie'))!;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => SpotlightSectionModal.show(
                context,
                title: reviews.effectiveModalTitle,
                sections: reviews.sections,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(ReviewCard), findsNWidgets(2));
    final focused = FocusManager.instance.primaryFocus;
    expect(focused?.debugLabel, 'SpotlightModalFirstCell');
    expect(
      focused?.context?.findAncestorWidgetOfExactType<ReviewCard>(),
      isNotNull,
    );
  });

  test('empty sections are dropped from a card', () {
    when(() => vm.actors).thenReturn([
      {'Id': 'p1', 'Name': 'Actor'},
    ]);
    final cards = cardsFor(_item('Movie'));

    // No crew and no studios: the people card holds only the cast section.
    expect(cards.single.sections.map((s) => s.title), [_l10n.castMembers]);
  });

  test('a movie with media sources produces a file details card', () {
    final movie = _item('Movie', {
      'MediaSources': [
        {
          'Id': 'src-1',
          'Container': 'mkv',
          'Size': 5583457484, // ~5.20 GB
        },
      ],
    });
    final cards = cardsFor(movie);
    expect(cards.map((c) => c.id), contains('file_details'));
    final fileDetails = cards.firstWhere((c) => c.id == 'file_details');
    expect(fileDetails.title, _l10n.spotlightFileDetails);
    expect(fileDetails.modalTitle, _l10n.fileInformation);
    expect(fileDetails.subtitle, contains('MKV'));
    expect(fileDetails.subtitle, contains('5.20 GB'));
    expect(fileDetails.sections, hasLength(1));
  });

  test('an episode with media sources produces a file details card', () {
    final ep = _child('ep-1', 'Episode');
    final epWithSource = AggregatedItem(
      id: ep.id,
      serverId: ep.serverId,
      rawData: {
        ...ep.rawData,
        'MediaSources': [
          {
            'Id': 'src-ep',
            'Container': 'mp4',
            'Size': 1073741824, // 1.00 GB
          },
        ],
      },
    );
    final cards = cardsFor(epWithSource);
    expect(cards.map((c) => c.id), contains('file_details'));
    final fileDetails = cards.firstWhere((c) => c.id == 'file_details');
    expect(fileDetails.subtitle, contains('MP4'));
    expect(fileDetails.subtitle, contains('1.00 GB'));
  });

  test('file details card respects selectedMediaSourceId', () {
    final movie = _item('Movie', {
      'MediaSources': [
        {
          'Id': 'src-1',
          'Container': 'mkv',
          'Size': 2147483648, // 2.00 GB
        },
        {
          'Id': 'src-2',
          'Container': 'mp4',
          'Size': 5368709120, // 5.00 GB
        },
      ],
    });
    final cardsDefault = cardsFor(movie);
    expect(
      cardsDefault.firstWhere((c) => c.id == 'file_details').subtitle,
      contains('2.00 GB'),
    );

    final cardsSelected = cardsFor(movie, selectedMediaSourceId: 'src-2');
    expect(
      cardsSelected.firstWhere((c) => c.id == 'file_details').subtitle,
      contains('5.00 GB'),
    );
  });

  test('hiding media info drops the file details card', () async {
    final movie = _item('Movie', {
      'MediaSources': [
        {'Id': 'src-1', 'Container': 'mkv'},
      ],
    });
    expect(cardsFor(movie).map((c) => c.id), contains('file_details'));

    await hide('mediaInfo');
    expect(
      cardsFor(movie).map((c) => c.id),
      isNot(contains('file_details')),
    );
  });

  test('file details card picks distinct backdrop tag when available', () {
    final movie = _item('Movie', {
      'BackdropImageTags': ['tag0', 'tag1', 'tag2'],
      'MediaSources': [
        {'Id': 'src-1', 'Container': 'mkv'},
      ],
    });
    final cards = cardsFor(movie);
    expect(cards.map((c) => c.id), contains('file_details'));
    // Expect tag2 and index 2 to be picked for file details backdrop
    verify(
      () => vm.imageApi.getBackdropImageUrl(
        'item-1',
        maxWidth: any(named: 'maxWidth'),
        index: 2,
        tag: 'tag2',
      ),
    ).called(1);
  });

  testWidgets('the playlist sort button is the only focus stop in its header', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    when(() => vm.playlistItems).thenReturn([_child('m1', 'Movie')]);
    when(() => vm.collectionPlaylistItems).thenReturn([_child('m1', 'Movie')]);
    when(() => vm.collectionSort).thenReturn(CollectionSortOption.server);
    when(() => vm.playlistSortRefreshing).thenReturn(false);
    when(() => vm.playlistIndexBuilding).thenReturn(false);
    final sortNode = FocusNode(debugLabel: 'sort');
    addTearDown(sortNode.dispose);
    final trackNodes = <String, FocusNode>{};
    final card = spotlightCardFor(
      id: 'playlist_order',
      vm: vm,
      item: _item('BoxSet'),
      prefs: prefs,
      l10n: _l10n,
      tmdbStudios: const [],
      actions: _actions(
        trackFocusNode: (id) => trackNodes.putIfAbsent(id, FocusNode.new),
        collectionSortFocusNode: sortNode,
      ),
    )!;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => SpotlightSectionModal.show(
                context,
                title: card.effectiveModalTitle,
                sections: card.sections,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    for (final key in [
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowLeft,
    ]) {
      sortNode.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      // The wrappers around the button sit above it in the focus tree, and
      // landing on one leaves the remote on something with no focus ring.
      expect(sortNode.ancestors, isNot(contains(FocusManager.instance.primaryFocus)));
    }

    sortNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(trackNodes['m1']?.hasPrimaryFocus, isTrue);
  });
}
