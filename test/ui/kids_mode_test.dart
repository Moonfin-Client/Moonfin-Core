import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/synced_fields.dart';
import 'package:moonfin/data/services/kids_ask.dart';
import 'package:moonfin/data/utils/kids_shows.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/detail_buttons.dart';
import 'package:moonfin/ui/widgets/kids_ask_dialog.dart';
import 'package:moonfin/util/live_tv_library.dart';
import 'package:moonfin/util/pin_code_util.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<UserPreferences> _prefs() async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'pref_last_server_id': 'srv1',
    'pref_last_user_id': 'usr1',
  });
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

/// The rows Kids Mode is meant to leave standing, spelled out here so the
/// tests fail if the allow list quietly grows.
bool _kidsModeKeeps(HomeSectionType type) =>
    type == HomeSectionType.latestMedia ||
    type == HomeSectionType.resume ||
    type == HomeSectionType.nextUp;

Future<PreferenceStore> _store() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final store = PreferenceStore();
  await store.init();
  return store;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the preference', () {
    test('is off unless it is turned on', () async {
      final prefs = await _prefs();
      expect(prefs.get(UserPreferences.kidsModeEnabled), isFalse);
    });

    test('is stored per server and user', () async {
      final prefs = await _prefs();
      final effective = prefs.getEffectivePreference(
        UserPreferences.kidsModeEnabled,
      );
      // Scoped means the same account on a second device stays normal.
      expect(effective.key, isNot(UserPreferences.kidsModeEnabled.key));
    });

    test('isn\'t synced to the server', () async {
      // Syncing it would put the parent's phone in Kids Mode too.
      expect(
        syncedFields.any((f) => f.pref == UserPreferences.kidsModeEnabled),
        isFalse,
      );
    });
  });

  group('My Shows', () {
    AggregatedItem show(String id) =>
        AggregatedItem(id: id, serverId: 's', rawData: {'Id': id, 'Name': id});
    Map<String, dynamic> played(String seriesId, [int count = 1]) => {
      'SeriesId': seriesId,
      'UserData': {'PlayCount': count},
    };
    List<String> ids(List<AggregatedItem> items) =>
        [for (final item in items) item.id];

    test('puts the shows watched most first', () {
      final ranked = mostWatchedFirst(
        [show('a'), show('b'), show('c')],
        [played('c'), played('c'), played('b')],
      );
      expect(ids(ranked), ['c', 'b', 'a']);
    });

    test('counts an episode watched again for every time', () {
      final ranked = mostWatchedFirst(
        [show('a'), show('b')],
        [played('a'), played('a'), played('b', 3)],
      );
      expect(ids(ranked), ['b', 'a']);
    });

    test('leaves shows nobody watched in the order they came', () {
      final ranked = mostWatchedFirst(
        [show('d'), show('a'), show('c'), show('b')],
        [played('b'), played('other')],
      );
      expect(ids(ranked), ['b', 'd', 'a', 'c']);
    });

    test('the letter pad matches the start of any word, in wall order', () {
      final wall = [
        for (final name in [
          'Bluey',
          'PAW Patrol',
          "Blue's Clues",
          'Clifford the Big Red Dog',
          'Spider-Man',
          'Pokémon',
          'SpongeBob SquarePants',
        ])
          AggregatedItem(id: name, serverId: 's', rawData: {'Name': name}),
      ];
      List<String> spell(String letters) =>
          ids(kidsSpellMatches(wall, letters));

      expect(spell(''), ids(wall));
      expect(spell('B'), ['Bluey', "Blue's Clues", 'Clifford the Big Red Dog']);
      expect(spell('BLUES'), ["Blue's Clues"]);
      expect(spell('PAW P'), ['PAW Patrol']);
      expect(spell('PAW '), ['PAW Patrol']);
      expect(spell('SPIDERMAN'), ['Spider-Man']);
      expect(spell('POKE'), ['Pokémon']);
      expect(spell('SQUARE'), ['SpongeBob SquarePants']);
      expect(spell('XQ'), isEmpty);
    });
  });

  group('My Movies', () {
    AggregatedItem movie(String id, [int? plays]) => AggregatedItem(
      id: id,
      serverId: 's',
      rawData: {
        'Id': id,
        'Name': id,
        if (plays != null) 'UserData': {'PlayCount': plays},
      },
    );

    test('puts the movies played most first, the rest as they came', () {
      final ranked = mostPlayedFirst([
        movie('a'),
        movie('b', 1),
        movie('c'),
        movie('d', 4),
      ]);
      expect([for (final m in ranked) m.id], ['d', 'b', 'a', 'c']);
    });

    test('asks for a long pick in batches and keeps it in name order', () async {
      final items = _FakeItems();
      final picked = [for (var i = 249; i >= 0; i--) 'm${'$i'.padLeft(3, '0')}'];
      final movies = await loadKidsMovies(_FakeClient(items), picked);

      expect(items.batches.map((b) => b.length), [100, 100, 50]);
      expect(movies.map((m) => m.id), [...picked.reversed]);
    });
  });

  group('Kids Home', () {
    AggregatedItem watched(String id, String lastPlayed) => AggregatedItem(
      id: id,
      serverId: 's',
      rawData: {
        'Id': id,
        'UserData': {'LastPlayedDate': lastPlayed},
      },
    );

    test('keeps watching whatever was played last, started or up next', () {
      final resume = [
        watched('older', '2026-12-01T10:00:00.0000000Z'),
        watched('started', '2026-12-03T10:00:00.0000000Z'),
      ];
      expect(
        kidsKeepWatching(resume, [
          watched('next', '2026-12-02T10:00:00.0000000Z'),
        ])?.id,
        'started',
      );
      expect(
        kidsKeepWatching(resume, [
          watched('next', '2026-12-05T10:00:00.0000000Z'),
        ])?.id,
        'next',
      );
      expect(kidsKeepWatching(const [], const []), isNull);
    });

    test('the new movies are the newest of every batch of picks', () async {
      final picked = [for (var i = 0; i < 250; i++) 'm${'$i'.padLeft(3, '0')}']
        ..shuffle();
      final movies = await loadKidsNewMovies(
        _FakeClient(_FakeItems()),
        picked,
        count: 2,
      );
      expect(movies.map((m) => m.id), ['m249', 'm248']);
    });
  });

  group('My Games', () {
    GameSummary game(String id, String title) =>
        GameSummary(id: id, title: title, system: 'nes', core: '', fileName: '');
    final games = _FakeGames({
      'lib1': [game('g1', 'Tetris'), game('g2', 'Duck Hunt')],
      'lib2': [game('g3', 'asteroids')],
    });
    List<String> ids(List<KidsGame> list) => [for (final g in list) g.game.id];

    test('with none picked, every game the account can open, by title', () async {
      final list = await loadKidsGames(games, const []);
      expect(ids(list), ['g3', 'g2', 'g1']);
      expect(list.first.libraryId, 'lib2');
    });

    test('with some picked, only those', () async {
      expect(ids(await loadKidsGames(games, const ['g1', 'g3'])), ['g3', 'g1']);
    });

    test('a library that fails leaves the others standing', () async {
      final broken = _FakeGames({
        'lib1': [game('g1', 'Tetris')],
        'bad': null,
      });
      expect(ids(await loadKidsGames(broken, const [])), ['g1']);
    });

    test('no game library means no games', () async {
      expect(await loadKidsGames(_FakeGames({}), const []), isEmpty);
    });

    test('each cover keeps its box art shape when the server knows it', () async {
      final withArt = _FakeGames(
        {
          'lib1': [game('g1', 'Tetris'), game('g2', 'Duck Hunt')],
        },
        manifests: {
          'nes': const GameArtworkManifest(
            generation: '1',
            entries: [
              GameArtworkManifestEntry(
                gameId: 'g1',
                artwork: {
                  'boxart': GameArtworkDescriptor(
                    state: 'thumbnailReady',
                    width: 400,
                    height: 300,
                  ),
                },
              ),
            ],
          ),
        },
      );
      final list = await loadKidsGames(withArt, const []);
      expect({for (final g in list) g.game.id: g.boxartAspect}, {
        'g1': 400 / 300,
        'g2': null,
      });
      expect((await loadKidsGames(games, const [])).first.boxartAspect, isNull);
    });
  });

  group('home sections', () {
    Future<UserPreferences> withSections(
      List<HomeSectionConfig> configs, {
      required bool kidsMode,
    }) async {
      final prefs = await _prefs();
      await prefs.setHomeSectionsConfig(configs);
      await prefs.set(UserPreferences.kidsModeEnabled, kidsMode);
      return prefs;
    }

    test('keeps requests and live tv rows when the mode is off', () async {
      final prefs = await withSections(const [
        HomeSectionConfig(
          type: HomeSectionType.libraryTilesSmall,
          enabled: true,
          order: 0,
        ),
        HomeSectionConfig(
          type: HomeSectionType.liveTv,
          enabled: true,
          order: 1,
        ),
        HomeSectionConfig(
          type: HomeSectionType.seerrTrending,
          enabled: true,
          order: 2,
        ),
      ], kidsMode: false);

      final types = prefs.activeHomeSectionConfigs.map((c) => c.type);
      expect(types, contains(HomeSectionType.liveTv));
      expect(types, contains(HomeSectionType.seerrTrending));
    });

    test('drops requests and live tv rows when the mode is on', () async {
      final prefs = await withSections(const [
        HomeSectionConfig(
          type: HomeSectionType.libraryTilesSmall,
          enabled: true,
          order: 0,
        ),
        HomeSectionConfig(
          type: HomeSectionType.liveTv,
          enabled: true,
          order: 1,
        ),
        HomeSectionConfig(
          type: HomeSectionType.seerrTrending,
          enabled: true,
          order: 2,
        ),
        HomeSectionConfig(
          type: HomeSectionType.activeRecordings,
          enabled: true,
          order: 3,
        ),
      ], kidsMode: true);

      final types = prefs.activeHomeSectionConfigs.map((c) => c.type);
      expect(types, isNot(contains(HomeSectionType.liveTv)));
      expect(types, isNot(contains(HomeSectionType.seerrTrending)));
      expect(types, isNot(contains(HomeSectionType.activeRecordings)));
    });

    test('keeps what is part way through being watched', () async {
      final prefs = await withSections(const [
        HomeSectionConfig(
          type: HomeSectionType.libraryTilesSmall,
          enabled: true,
          order: 0,
        ),
        HomeSectionConfig(
          type: HomeSectionType.resume,
          enabled: true,
          order: 1,
        ),
        HomeSectionConfig(
          type: HomeSectionType.nextUp,
          enabled: true,
          order: 2,
        ),
      ], kidsMode: true);

      final types = prefs.activeHomeSectionConfigs.map((c) => c.type);
      expect(types, contains(HomeSectionType.resume));
      expect(types, contains(HomeSectionType.nextUp));
    });

    test('shows the two as one row whatever the account chose', () async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.mergeContinueWatchingNextUp, false);

      await prefs.set(UserPreferences.kidsModeEnabled, false);
      expect(prefs.effectiveMergeContinueWatchingNextUp, isFalse);

      await prefs.set(UserPreferences.kidsModeEnabled, true);
      expect(prefs.effectiveMergeContinueWatchingNextUp, isTrue);
    });

    test('leaves the ratings off the screen it lands on', () async {
      final prefs = await _prefs();

      await prefs.set(UserPreferences.kidsModeEnabled, false);
      expect(prefs.effectiveShowDetailRatings, isTrue);

      await prefs.set(UserPreferences.kidsModeEnabled, true);
      expect(prefs.effectiveShowDetailRatings, isFalse);
    });

    test('keeps the latest and the unfinished', () async {
      // One row of every family the home screen can show.
      final prefs = await withSections(const [
        HomeSectionConfig(
          type: HomeSectionType.libraryTilesSmall,
          enabled: true,
          order: 0,
        ),
        HomeSectionConfig(
          type: HomeSectionType.latestMedia,
          enabled: true,
          order: 1,
        ),
        HomeSectionConfig(
          type: HomeSectionType.mediaBar,
          enabled: true,
          order: 2,
        ),
        HomeSectionConfig(type: HomeSectionType.resume, enabled: true, order: 3),
        HomeSectionConfig(type: HomeSectionType.nextUp, enabled: true, order: 4),
        HomeSectionConfig(
          type: HomeSectionType.rewatch,
          enabled: true,
          order: 5,
        ),
        HomeSectionConfig(
          type: HomeSectionType.sinceYouWatched1,
          enabled: true,
          order: 6,
        ),
        HomeSectionConfig(
          type: HomeSectionType.seerrShortcuts,
          enabled: true,
          order: 7,
        ),
        HomeSectionConfig(
          type: HomeSectionType.seerrTrending,
          enabled: true,
          order: 8,
        ),
        HomeSectionConfig(
          type: HomeSectionType.imdbTop250Movies,
          enabled: true,
          order: 9,
        ),
        HomeSectionConfig(
          type: HomeSectionType.tmdbTrendingAllWeekly,
          enabled: true,
          order: 10,
        ),
        HomeSectionConfig(
          type: HomeSectionType.radarrCalendar,
          enabled: true,
          order: 11,
        ),
        HomeSectionConfig(
          type: HomeSectionType.sonarrCalendar,
          enabled: true,
          order: 12,
        ),
        HomeSectionConfig(
          type: HomeSectionType.liveTv,
          enabled: true,
          order: 13,
        ),
        HomeSectionConfig(
          type: HomeSectionType.collections,
          enabled: true,
          order: 14,
        ),
        HomeSectionConfig(
          type: HomeSectionType.genres,
          enabled: true,
          order: 15,
        ),
      ], kidsMode: true);

      expect(prefs.activeHomeSectionConfigs.map((c) => c.type), [
        HomeSectionType.latestMedia,
        HomeSectionType.resume,
        HomeSectionType.nextUp,
      ]);
    });

    test('hides a row type nobody thought about', () async {
      // The point of an allow list: whatever gets added to the enum next is
      // hidden here until someone decides a child should see it.
      final unlisted = HomeSectionType.values.where(
        (t) => t != HomeSectionType.none && !_kidsModeKeeps(t),
      );

      final prefs = await withSections([
        for (final (i, type) in unlisted.indexed)
          HomeSectionConfig(type: type, enabled: true, order: i),
      ], kidsMode: true);

      // Saved rows are merged with the defaults, so the allowed rows can come
      // back on their own. What must not survive is anything else.
      expect(
        prefs.activeHomeSectionConfigs.map((c) => c.type),
        everyElement(predicate<HomeSectionType>(_kidsModeKeeps)),
      );
    });

    test('doesn\'t rewrite the saved config', () async {
      final prefs = await withSections(const [
        HomeSectionConfig(
          type: HomeSectionType.liveTv,
          enabled: true,
          order: 0,
        ),
      ], kidsMode: true);

      // Filtered on read, so turning the mode off gives the layout back.
      expect(
        prefs.homeSectionsConfig.map((c) => c.type),
        contains(HomeSectionType.liveTv),
      );
      await prefs.set(UserPreferences.kidsModeEnabled, false);
      expect(
        prefs.activeHomeSectionConfigs.map((c) => c.type),
        contains(HomeSectionType.liveTv),
      );
    });
  });

  group('the PIN', () {
    test('is a different code from the sign in PIN', () async {
      final store = await _store();
      await PinCodeUtil(store, 'usr1').setPin('1111');
      await PinCodeUtil.kidsMode(store, 'usr1').setPin('2222');

      expect(PinCodeUtil(store, 'usr1').verifyPin('1111'), isTrue);
      expect(PinCodeUtil.kidsMode(store, 'usr1').verifyPin('1111'), isFalse);
      expect(PinCodeUtil.kidsMode(store, 'usr1').verifyPin('2222'), isTrue);
    });

    test('lets a few wrong guesses through without a wait', () async {
      final pin = PinCodeUtil.kidsMode(await _store(), 'usr1');
      await pin.setPin('2222');
      for (var i = 0; i < 5; i++) {
        expect(await pin.registerFailedAttempt(), Duration.zero);
      }
      expect(pin.isLockedOut, isFalse);
    });

    test('makes the wait grow once the free guesses run out', () async {
      final pin = PinCodeUtil.kidsMode(await _store(), 'usr1');
      await pin.setPin('2222');
      for (var i = 0; i < 5; i++) {
        await pin.registerFailedAttempt();
      }
      final first = await pin.registerFailedAttempt();
      expect(first, greaterThan(Duration.zero));
      expect(await pin.registerFailedAttempt(), greaterThan(first));
      expect(pin.isLockedOut, isTrue);
    });

    test('caps the wait so a parent is never locked out for long', () async {
      final pin = PinCodeUtil.kidsMode(await _store(), 'usr1');
      await pin.setPin('2222');
      Duration last = Duration.zero;
      for (var i = 0; i < 80; i++) {
        last = await pin.registerFailedAttempt();
      }
      expect(last, const Duration(minutes: 15));
    });

    test('refuses the right PIN while locked out', () async {
      final pin = PinCodeUtil.kidsMode(await _store(), 'usr1');
      await pin.setPin('2222');
      for (var i = 0; i < 6; i++) {
        await pin.registerFailedAttempt();
      }
      expect(pin.verifyPin('2222'), isFalse);

      await pin.clearFailedAttempts();
      expect(pin.verifyPin('2222'), isTrue);
    });

    test('is gone once the mode is exited, so the next one gets chosen', () async {
      // Nothing else in the app can change this PIN, so a leftover would leave
      // the mode locked behind a code the next parent never picked.
      final store = await _store();
      final pin = PinCodeUtil.kidsMode(store, 'usr1');
      await pin.setPin('2222');
      expect(pin.isPinEnabled, isTrue);

      await pin.removePin();

      expect(pin.isPinEnabled, isFalse);
      expect(pin.verifyPin('2222'), isFalse);
    });

    test('clearing it leaves the sign in PIN alone', () async {
      final store = await _store();
      final signIn = PinCodeUtil(store, 'usr1');
      await signIn.setPin('1111');
      await PinCodeUtil.kidsMode(store, 'usr1').setPin('2222');

      await PinCodeUtil.kidsMode(store, 'usr1').removePin();

      expect(signIn.isPinEnabled, isTrue);
      expect(signIn.verifyPin('1111'), isTrue);
    });

    test('clearing it drops a lockout that was running', () async {
      final store = await _store();
      final pin = PinCodeUtil.kidsMode(store, 'usr1');
      await pin.setPin('2222');
      for (var i = 0; i < 8; i++) {
        await pin.registerFailedAttempt();
      }
      expect(pin.isLockedOut, isTrue);

      await pin.removePin();
      await pin.setPin('3333');

      expect(pin.isLockedOut, isFalse);
      expect(pin.verifyPin('3333'), isTrue);
    });

    test('forgets past guesses when the PIN is set again', () async {
      final pin = PinCodeUtil.kidsMode(await _store(), 'usr1');
      await pin.setPin('2222');
      for (var i = 0; i < 6; i++) {
        await pin.registerFailedAttempt();
      }
      expect(pin.isLockedOut, isTrue);
      await pin.setPin('3333');
      expect(pin.isLockedOut, isFalse);
    });
  });

  group('the Live TV nav entry', () {
    AggregatedLibrary lib(String id, String type) => AggregatedLibrary(
      id: id,
      name: id,
      collectionType: type,
      serverId: 'srv1',
    );

    final libraries = [
      lib('movies', 'movies'),
      lib('guide', 'livetv'),
      lib('shows', 'tvshows'),
    ];

    List<String> idsOf(List<AggregatedLibrary> libs) =>
        libs.map((l) => l.id).toList();

    test('keeps the library when the guide button is not standing in for it', () {
      expect(
        idsOf(librariesForNav(libraries, false)),
        ['movies', 'guide', 'shows'],
      );
    });

    test('drops the library when the guide button covers it', () {
      expect(idsOf(librariesForNav(libraries, true)), ['movies', 'shows']);
    });

    test('drops the library in Kids Mode even with no button to replace it', () {
      // The button being hidden is what makes this matter: without the flag
      // the tile would quietly become the only way into the guide.
      expect(
        idsOf(librariesForNav(libraries, false, hideLiveTv: true)),
        ['movies', 'shows'],
      );
    });

    test('drops the library in Kids Mode however the server spells the type', () {
      final shouty = [lib('movies', 'movies'), lib('guide', 'LiveTV')];
      expect(
        idsOf(librariesForNav(shouty, false, hideLiveTv: true)),
        ['movies'],
      );
    });

    test('leaves a server with no Live TV library alone', () {
      final none = [lib('movies', 'movies'), lib('shows', 'tvshows')];
      expect(
        idsOf(librariesForNav(none, false, hideLiveTv: true)),
        ['movies', 'shows'],
      );
    });
  });

  test('the media bar is off in Kids Mode and comes back after', () async {
    final prefs = await _prefs();
    await prefs.set(
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarModeMakd,
    );

    await prefs.set(UserPreferences.kidsModeEnabled, true);
    expect(prefs.effectiveMediaBarMode, UserPreferences.mediaBarModeOff);
    expect(
      prefs.get(UserPreferences.mediaBarMode),
      UserPreferences.mediaBarModeMakd,
    );

    await prefs.set(UserPreferences.kidsModeEnabled, false);
    expect(prefs.effectiveMediaBarMode, UserPreferences.mediaBarModeMakd);
  });

  group('the details screen style', () {
    Future<UserPreferences> withKidsMode(bool on) async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.kidsModeEnabled, on);
      return prefs;
    }

    test('is Minimalist whatever style the user stored', () async {
      for (final stored in DetailScreenStyle.values) {
        final prefs = await withKidsMode(true);
        await prefs.set(UserPreferences.detailScreenStyle, stored);
        expect(
          prefs.effectiveDetailScreenStyle,
          DetailScreenStyle.minimalist,
          reason: stored.name,
        );
      }
    });

    test('leaves the stored style alone', () async {
      // The profile push reads the raw preference, so a forced value written
      // into the store would follow the account to the parent's own devices.
      final prefs = await withKidsMode(true);
      await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.nouveau);

      expect(
        prefs.get(UserPreferences.detailScreenStyle),
        DetailScreenStyle.nouveau,
      );

      await prefs.set(UserPreferences.kidsModeEnabled, false);
      expect(prefs.effectiveDetailScreenStyle, DetailScreenStyle.nouveau);
    });

    test('every style is still reachable with the mode off', () async {
      final prefs = await withKidsMode(false);
      for (final style in DetailScreenStyle.values) {
        await prefs.set(UserPreferences.detailScreenStyle, style);
        expect(prefs.effectiveDetailScreenStyle, style, reason: style.name);
      }
    });

    test('the toggles go to their minimal state', () async {
      final prefs = await withKidsMode(true);
      // Set each one to the opposite of what Kids Mode should report.
      await prefs.set(UserPreferences.detailExpandedTabs, true);
      await prefs.set(UserPreferences.detailShowTechnicalDetails, true);
      await prefs.set(UserPreferences.detailTrailersExternal, true);
      await prefs.set(UserPreferences.detailUseSeriesThumbnails, true);
      await prefs.set(
        UserPreferences.recommendationSystemSource,
        RecommendationSystemSource.server,
      );
      await prefs.set(
        UserPreferences.recommendationsApplyParentalRatingCap,
        false,
      );

      expect(prefs.effectiveDetailExpandedTabs, isFalse, reason: 'expandedTabs');
      expect(
        prefs.effectiveDetailShowTechnicalDetails,
        isFalse,
        reason: 'technicalDetails',
      );
      expect(
        prefs.effectiveDetailTrailersExternal,
        isFalse,
        reason: 'trailersExternal',
      );
      expect(
        prefs.effectiveDetailUseSeriesThumbnails,
        isFalse,
        reason: 'seriesThumbnails',
      );
      expect(
        prefs.effectiveRecommendationSystemSource,
        RecommendationSystemSource.local,
        reason: 'recommendationSource',
      );
      expect(
        prefs.effectiveRecommendationsApplyParentalRatingCap,
        isTrue,
        reason: 'ratingCap',
      );
    });

    test('hiding the description means forcing its flag on, not off', () async {
      // The preference is named for hiding, so its off state shows the
      // description. Minimal means true here, and this is the one that reads
      // backwards to anyone skimming.
      final prefs = await withKidsMode(true);
      await prefs.set(UserPreferences.hideDetailsMediaDescription, false);

      expect(prefs.get(UserPreferences.hideDetailsMediaDescription), isFalse);
      expect(prefs.effectiveHideDetailsMediaDescription, isTrue);
    });

    test('the toggles come back when the mode goes off', () async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.classic);
      await prefs.set(UserPreferences.detailExpandedTabs, true);
      await prefs.set(UserPreferences.detailShowTechnicalDetails, true);
      await prefs.set(UserPreferences.detailTrailersExternal, true);
      await prefs.set(UserPreferences.hideDetailsMediaDescription, false);
      await prefs.set(UserPreferences.detailUseSeriesThumbnails, true);

      await prefs.set(UserPreferences.kidsModeEnabled, true);
      await prefs.set(UserPreferences.kidsModeEnabled, false);

      expect(prefs.effectiveDetailScreenStyle, DetailScreenStyle.classic);
      expect(prefs.effectiveDetailExpandedTabs, isTrue);
      expect(prefs.effectiveDetailShowTechnicalDetails, isTrue);
      expect(prefs.effectiveDetailTrailersExternal, isTrue);
      expect(prefs.effectiveHideDetailsMediaDescription, isFalse);
      expect(prefs.effectiveDetailUseSeriesThumbnails, isTrue);
    });

    test('the style still syncs as the user picked it', () async {
      // syncedFields encodes through the raw getter, so Kids Mode must not be
      // able to reach the outgoing profile.
      final prefs = await withKidsMode(true);
      await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.spotlight);

      final field = syncedFields.firstWhere(
        (f) => f.pref == UserPreferences.detailScreenStyle,
      );
      expect(prefs.get(field.pref), DetailScreenStyle.spotlight);
    });
  });

  group('the details screen buttons', () {
    /// [DetailButton.isOffered] reads the preferences straight out of GetIt,
    /// so Kids Mode only exists for it once they are registered there.
    Future<void> withKidsMode({required bool on}) async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.kidsModeEnabled, on);
      await GetIt.instance.reset();
      GetIt.instance.registerSingleton<UserPreferences>(prefs);
    }

    tearDown(() => GetIt.instance.reset());

    test('Kids Mode offers only the few a child needs', () async {
      await withKidsMode(on: true);

      for (final button in const [
        DetailButton.restart,
        DetailButton.shuffle,
        DetailButton.favorite,
      ]) {
        expect(button.isOffered, isTrue, reason: button.id);
      }
    });

    test('every other button is gone, not just the risky ones', () async {
      // A block list kept the dangerous buttons out but never kept the row
      // short, and the leftovers piled into an overflow menu that handed the
      // whole set back.
      await withKidsMode(on: true);

      const allowed = {
        DetailButton.restart,
        DetailButton.shuffle,
        DetailButton.favorite,
      };
      for (final button in DetailButton.values) {
        if (allowed.contains(button)) continue;
        expect(button.isOffered, isFalse, reason: button.id);
      }
    });

    test('the mode being on is what takes them away, not the device', () async {
      await withKidsMode(on: false);
      expect(DetailButton.admin.isOffered, isTrue);
    });

    test('the row is Restart, Shuffle, Favourite, in that order', () async {
      // The saved arrangement belongs to the parent, so the mode lays its own
      // row out rather than reading theirs.
      expect(DetailButton.kidsModeOrder, const [
        DetailButton.restart,
        DetailButton.shuffle,
        DetailButton.favorite,
      ]);
    });

    test('a button nobody thought about stays out', () async {
      // The point of the allow list: whatever gets added to the enum next is
      // out of Kids Mode until someone decides a child should have it.
      await withKidsMode(on: true);
      expect(DetailButton.watched.isOffered, isFalse);
      expect(DetailButton.audio.isOffered, isFalse);
      expect(DetailButton.version.isOffered, isFalse);
    });

    test('shrugs off preferences it cannot reach rather than hiding everything',
        () async {
      // Widgets can build before the preferences are registered, and a button
      // that vanishes in that window would be worse than one that stays.
      await GetIt.instance.reset();
      expect(DetailButton.admin.isOffered, isTrue);
    });
  });

  group('asking a grown-up', () {
    test('the grown-ups stay on this server and user', () async {
      final prefs = await _prefs();
      final effective = prefs.getEffectivePreference(
        UserPreferences.kidsModeGrownUps,
      );
      expect(effective.key, isNot(UserPreferences.kidsModeGrownUps.key));
    });

    test('the titles come from the synced list in the admin order', () {
      const stored =
          '[{"userId":"a","title":"Mom"},{"userId":"b","title":" Tio "},'
          '{"userId":"c","title":""}]';
      expect(kidsGrownUpTitles(stored), ['Mom', 'Tio']);
      expect(kidsGrownUpTitles(''), isEmpty);
      expect(kidsGrownUpTitles('not json'), isEmpty);
    });

    test('the titles read like a child would say them', () {
      final l10n = AppLocalizationsEn();
      expect(kidsGrownUpNames(['Mom'], l10n), 'Mom');
      expect(kidsGrownUpNames(['Mom', 'Dad'], l10n), 'Mom or Dad');
      expect(kidsGrownUpNames(['Mom', 'Dad', 'Tio'], l10n), 'Mom, Dad or Tio');
    });

    test('only kids asks take the kids path', () {
      expect(isKidsAskId('kids:abc'), isTrue);
      expect(isKidsAskId('42'), isFalse);
      expect(isKidsAskId(null), isFalse);
      expect(KidsAskState.fromJson(null).hasEnded, isTrue);
      final denied = KidsAskState.fromJson({
        'id': 'abc',
        'status': 'denied',
        'kidName': 'Mia',
        'answeredBy': 'Dad',
      });
      expect(denied.denied, isTrue);
      expect(denied.answeredBy, 'Dad');
    });
  });
}

/// Hands back each requested id as an item named after it.
class _FakeItems implements ItemsApi {
  final batches = <List<String>>[];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #getItems) return super.noSuchMethod(invocation);
    final ids = invocation.namedArguments[#ids] as List<String>;
    batches.add(ids);
    return Future.value({
      'Items': [
        for (final id in ids) {'Id': id, 'Name': id, 'DateCreated': id},
      ],
    });
  }
}

class _FakeClient implements MediaServerClient {
  _FakeClient(this.itemsApi);

  @override
  final ItemsApi itemsApi;

  @override
  String get baseUrl => 'http://server';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Game libraries by id. A null list is a library whose games fail to load.
class _FakeGames implements GamesApi {
  _FakeGames(this.libraries, {this.manifests = const {}});

  final Map<String, List<GameSummary>?> libraries;

  /// Artwork manifests by system. Any other system has none, like an older
  /// server.
  final Map<String, GameArtworkManifest> manifests;

  @override
  Future<GameArtworkManifest?> getArtworkManifest(
    String libraryId, {
    required String systemId,
    String? knownGeneration,
    Object? cancellationOwner,
  }) async => manifests[systemId] ?? (throw StateError('no manifest'));

  @override
  Future<List<GameLibrary>> getLibraries() async => [
    for (final id in libraries.keys) GameLibrary(id: id, name: id),
  ];

  @override
  Future<List<GameSummary>> getGames(String libraryId, {String? system}) async =>
      libraries[libraryId] ?? (throw StateError('no games'));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
