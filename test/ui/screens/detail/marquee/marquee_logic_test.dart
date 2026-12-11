import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/detail_metadata_layout.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_collection.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_info_line.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_hero.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_layout.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_loaders.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_media_line.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_music.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_person.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_series.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_synopsis.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_tabs.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_ticket.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_types.dart';
import 'package:moonfin/util/platform_detection.dart';

AggregatedItem _item(Map<String, dynamic> raw) =>
    AggregatedItem(id: 'x', serverId: 's', rawData: raw);

void main() {
  group('layout', () {
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    Future<MarqueeLayout> pick(
      WidgetTester tester,
      InterfaceLayout ui,
      Size size,
    ) async {
      PlatformDetection.setInterfaceLayout(ui);
      late MarqueeLayout picked;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(size: size),
          child: Builder(
            builder: (context) {
              picked = marqueeLayoutOf(context);
              return const SizedBox();
            },
          ),
        ),
      );
      return picked;
    }

    testWidgets('each screen gets the layout its mockups were drawn at', (
      tester,
    ) async {
      expect(
        await pick(tester, InterfaceLayout.tv, const Size(960, 540)),
        MarqueeLayout.tv,
      );
      expect(
        await pick(tester, InterfaceLayout.desktop, const Size(1440, 900)),
        MarqueeLayout.desktop,
      );
      expect(
        await pick(tester, InterfaceLayout.desktop, const Size(560, 800)),
        MarqueeLayout.phone,
      );
      expect(
        await pick(tester, InterfaceLayout.phone, const Size(820, 1180)),
        MarqueeLayout.phone,
      );
      expect(
        await pick(tester, InterfaceLayout.phone, const Size(844, 390)),
        MarqueeLayout.desktop,
      );
      expect(
        await pick(tester, InterfaceLayout.phone, const Size(400, 870)),
        MarqueeLayout.phone,
      );
    });
  });

  test('the phone tab bar keeps to one line, the last tab opening the rest', () {
    expect(marqueePhoneTabs(2, 4), 2);
    expect(marqueePhoneTabs(4, 4), 4);
    expect(marqueePhoneTabs(6, 4), 3);
    expect(marqueePhoneTabs(6, 6), 6);
    expect(marqueePhoneTabs(7, 6), 5);
  });

  test('the info line puts text first and pills after, each in the '
      "user's order", () {
    final groups = marqueeInfoGroups([
      DetailMetadataItem.upcomingEpisodeDate,
      DetailMetadataItem.genres,
      DetailMetadataItem.status,
      DetailMetadataItem.year,
      DetailMetadataItem.runtimeAndSeasons,
    ]);
    expect(groups.text, [
      DetailMetadataItem.genres,
      DetailMetadataItem.year,
      DetailMetadataItem.runtimeAndSeasons,
    ]);
    expect(groups.pills, [
      DetailMetadataItem.upcomingEpisodeDate,
      DetailMetadataItem.status,
    ]);
  });

  test('the stub says what the ticket plays', () {
    final l10n = AppLocalizationsEn();
    const twoHours = 116 * 60 * 10000000;
    expect(
      marqueeStub(_item({'Type': 'Movie', 'RunTimeTicks': twoHours}), l10n),
      '1h 56m',
    );
    expect(marqueeStub(_item({'Type': 'Movie'}), l10n), isNull);
    expect(
      marqueeStub(
        _item({'Type': 'Series'}),
        l10n,
        next: _item({'ParentIndexNumber': 2, 'IndexNumber': 3}),
      ),
      'S2 · E3',
    );
    expect(marqueeStub(_item({'Type': 'Series'}), l10n), isNull);
    expect(
      marqueeStub(
        _item({
          'Type': 'Book',
          'UserData': {'PlayedPercentage': 46.2},
        }),
        l10n,
      ),
      '46%',
    );
    // Still in progress: never 0% or 100%.
    for (final (percent, shown) in [(0.4, '1%'), (99.6, '99%')]) {
      expect(
        marqueeStub(
          _item({
            'Type': 'Book',
            'UserData': {'PlayedPercentage': percent},
          }),
          l10n,
        ),
        shown,
      );
    }
    expect(marqueeStub(_item({'Type': 'Book'}), l10n), isNull);
    expect(
      marqueeStub(
        _item({'Type': 'Episode', 'ParentIndexNumber': 2, 'IndexNumber': 3}),
        l10n,
      ),
      'S2 · E3',
    );
  });

  group('tabs', () {
    const all = [
      MarqueeTab.main,
      MarqueeTab.extras,
      MarqueeTab.similar,
      MarqueeTab.details,
    ];

    test('a collection keeps its Cast & Crew tab, its films on the first', () {
      expect(marqueeTabsFor('BoxSet'), [
        MarqueeTab.main,
        MarqueeTab.people,
        MarqueeTab.details,
      ]);
    });

    test('a book or an audiobook keeps its series and chapters on its '
        'first tab', () {
      const tabs = [MarqueeTab.main, MarqueeTab.similar, MarqueeTab.details];
      expect(marqueeTabsFor('AudioBook'), tabs);
      expect(marqueeTabsFor('Book'), tabs);
    });

    test('an album has an Artist tab; an artist keeps its albums on its '
        'first tab; a playlist has only Details beside it', () {
      expect(marqueeTabsFor('MusicAlbum'), [
        MarqueeTab.main,
        MarqueeTab.artist,
        MarqueeTab.details,
      ]);
      expect(marqueeTabsFor('MusicArtist'), [
        MarqueeTab.main,
        MarqueeTab.similar,
        MarqueeTab.details,
      ]);
      expect(marqueeTabsFor('Playlist'), [MarqueeTab.main, MarqueeTab.details]);
    });

    test('a movie has no Cast & Crew tab, a Seerr title no Extras', () {
      expect(marqueeTabsFor('Movie'), all);
      expect(marqueeTabsFor('Season'), all);
      expect(marqueeTabsFor('Episode'), all);
      expect(marqueeTabsFor('Movie', seerrOnly: true), [
        MarqueeTab.main,
        MarqueeTab.similar,
        MarqueeTab.details,
      ]);
    });

    test('a tab shows once it has content and stays after it goes', () {
      final seen = <MarqueeTab>{};
      final empty = {
        MarqueeTab.extras: [(on: true, has: false)],
        MarqueeTab.similar: [(on: true, has: false)],
      };
      expect(marqueeVisibleTabs(all, empty, seen), [MarqueeTab.main]);
      final loaded = {
        MarqueeTab.extras: [(on: true, has: true)],
        MarqueeTab.similar: [(on: true, has: false)],
      };
      expect(marqueeVisibleTabs(all, loaded, seen), [
        MarqueeTab.main,
        MarqueeTab.extras,
      ]);
      expect(marqueeVisibleTabs(all, empty, seen), [
        MarqueeTab.main,
        MarqueeTab.extras,
      ]);
    });

    test('a tab goes when every part of it is switched off', () {
      final seen = {MarqueeTab.similar};
      expect(
        marqueeVisibleTabs(all, {
          MarqueeTab.similar: [(on: false, has: true), (on: false, has: true)],
        }, seen),
        [MarqueeTab.main],
      );
      expect(
        marqueeVisibleTabs(all, {
          MarqueeTab.similar: [(on: false, has: true), (on: true, has: false)],
        }, seen),
        [MarqueeTab.main, MarqueeTab.similar],
      );
    });
  });

  test("the HDR label names the format, Emby's included", () {
    expect(
      marqueeVideoRange({'VideoRangeType': 'DOVIWithHDR10'}),
      'Dolby Vision',
    );
    expect(marqueeVideoRange({'ExtendedVideoType': 'Hdr10Plus'}), 'HDR10+');
    expect(marqueeVideoRange({'VideoRangeType': 'SDR'}), isNull);
    expect(marqueeVideoRange(const {}), isNull);
  });

  group('series', () {
    AggregatedItem ep(
      String id,
      String season,
      int number, {
      bool played = false,
      int ticks = 0,
    }) => AggregatedItem(
      id: id,
      serverId: 's',
      rawData: {
        'Type': 'Episode',
        'SeasonId': season,
        'IndexNumber': number,
        'UserData': {'Played': played, 'PlaybackPositionTicks': ticks},
      },
    );

    test('a season the server says is empty gets no tab', () {
      final seasons = [
        _item({'ChildCount': 3}),
        _item({'ChildCount': 0}),
        _item({}),
      ];
      expect(marqueeSeasonTabs(seasons), [seasons[0], seasons[2]]);
    });

    test("a season's episodes, by season id or number", () {
      final season = AggregatedItem(
        id: 'S2',
        serverId: 's',
        rawData: {'IndexNumber': 2},
      );
      final mine = ep('a', 'S2', 1);
      final other = ep('b', 'S1', 1);
      const loose = AggregatedItem(
        id: 'c',
        serverId: 's',
        rawData: {'ParentIndexNumber': 2, 'IndexNumber': 2},
      );
      expect(marqueeSeasonEpisodes([mine, other, loose], season), [
        mine,
        loose,
      ]);
    });

    test('an empty season id counts as none, and an episode with neither '
        'goes in no season', () {
      const specials = AggregatedItem(
        id: 'S0',
        serverId: 's',
        rawData: {'IndexNumber': 0},
      );
      const unnumbered = AggregatedItem(id: 'SX', serverId: 's', rawData: {});
      const special = AggregatedItem(
        id: 'a',
        serverId: 's',
        rawData: {'SeasonId': '', 'ParentIndexNumber': 0},
      );
      const stray = AggregatedItem(id: 'b', serverId: 's', rawData: {});
      expect(marqueeSeasonEpisodes([special, stray], specials), [special]);
      expect(marqueeSeasonEpisodes([special, stray], unnumbered), isEmpty);
    });

    test('a season opens where it was left: the episode stopped part way, '
        'else the first not watched, else the first', () {
      final one = ep('1', 'S', 1, played: true);
      final two = ep('2', 'S', 2);
      final three = ep('3', 'S', 3, ticks: 600000000);
      expect(marqueeDefaultPick([one, two, three]), three);
      expect(marqueeDefaultPick([one, two]), two);
      expect(marqueeDefaultPick([two, ep('4', 'S', 4)]), two);
      expect(marqueeDefaultPick([one, ep('5', 'S', 5, played: true)]), one);
      expect(marqueeDefaultPick([]), isNull);
    });

    test('the season to open is handed over once, to its own show', () {
      MarqueeOpenOn.set(seriesId: 'show', seasonId: 'S2', episodeId: 'e');
      expect(MarqueeOpenOn.take('other'), isNull);
      expect(MarqueeOpenOn.take('show'), (seasonId: 'S2', episodeId: 'e'));
      expect(MarqueeOpenOn.take('show'), isNull);
    });
  });

  group('collection', () {
    AggregatedItem film(
      String id,
      int year, {
      bool played = false,
      int ticks = 0,
      String server = 's',
    }) => AggregatedItem(
      id: id,
      serverId: server,
      rawData: {
        'Id': id,
        'Name': id,
        'Type': 'Movie',
        'ProductionYear': year,
        'UserData': {'Played': played, 'PlaybackPositionTicks': ticks},
      },
    );
    final one = film('one', 2001);
    final two = film('two', 2002);
    final three = film('three', 2003);

    test('the films follow the ids Play sorts its queue by, for any sort', () {
      for (final sort in CollectionSortOption.values) {
        expect(
          marqueeCollectionFilms(
            owned: [one, two, three],
            missing: const [],
            followPlayOrder: true,
            sort: sort,
            playOrder: ['three', 'one', 'two'],
          ),
          [three, one, two],
          reason: sort.name,
        );
      }
      // Play order off: the library's own order.
      expect(
        marqueeCollectionFilms(
          owned: [one, two, three],
          missing: const [],
          followPlayOrder: false,
          sort: CollectionSortOption.alphabetical,
          playOrder: ['three', 'one', 'two'],
        ),
        [one, two, three],
      );
    });

    test('a show in a collection takes its first episode\'s place', () {
      final show = AggregatedItem(
        id: 'show',
        serverId: 's',
        rawData: {'Id': 'show', 'Name': 'show', 'Type': 'Series'},
      );
      final episode = AggregatedItem(
        id: 'e1',
        serverId: 's',
        rawData: {'Id': 'e1', 'Type': 'Episode', 'SeriesId': 'show'},
      );
      expect(
        marqueeCollectionFilms(
          owned: [one, show],
          missing: const [],
          followPlayOrder: true,
          sort: CollectionSortOption.custom,
          playOrder: ['e1', 'one'],
          playItems: [episode, one],
        ),
        [show, one],
      );
    });

    test("a show takes its earliest episode's place, whatever order the "
        'episodes come in', () {
      final show = AggregatedItem(
        id: 'show',
        serverId: 's',
        rawData: {'Id': 'show', 'Name': 'show', 'Type': 'Series'},
      );
      AggregatedItem episode(String id) => AggregatedItem(
        id: id,
        serverId: 's',
        rawData: {'Id': id, 'Type': 'Episode', 'SeriesId': 'show'},
      );
      expect(
        marqueeCollectionFilms(
          owned: [one, show],
          missing: const [],
          followPlayOrder: true,
          sort: CollectionSortOption.custom,
          playOrder: ['e1', 'one', 'e2'],
          playItems: [episode('e2'), one, episode('e1')],
        ),
        [show, one],
      );
    });

    test('films the library lacks slot in by date, or go last', () {
      final missing = film('gap', 2002, server: 'seerr');
      List<AggregatedItem> films(CollectionSortOption sort) =>
          marqueeCollectionFilms(
            owned: [one, three],
            missing: [missing],
            followPlayOrder: true,
            sort: sort,
            playOrder: ['one', 'three'],
          );
      expect(films(CollectionSortOption.releaseAscending), [
        one,
        missing,
        three,
      ]);
      expect(films(CollectionSortOption.alphabetical), [one, three, missing]);
    });

    test('Play starts where it stopped, else the first unwatched', () {
      final started = film('two', 2002, ticks: 600000000);
      expect(marqueeCollectionNext([film('a', 1, played: true), started, three]),
          started);
      expect(
        marqueeCollectionNext([film('a', 1, played: true), two, three]),
        two,
      );
      expect(marqueeCollectionNext(const []), isNull);
      // "Resume" only part way through the set.
      expect(marqueeCollectionResumes([one, two]), isFalse);
      expect(marqueeCollectionResumes([film('a', 1, played: true), two]), isTrue);
    });

    test('the year span of the titles', () {
      expect(marqueeYearSpan([three, one, two]), '2001–2003');
      expect(marqueeYearSpan([one]), '2001');
      expect(marqueeYearSpan(const []), isNull);
    });
  });

  group('books and audiobooks', () {
    const minute = 60 * 10000000;

    test('a single-file audiobook\'s chapters run marker to marker', () {
      final book = AggregatedItem(
        id: 'b',
        serverId: 's',
        rawData: {
          'Type': 'AudioBook',
          'RunTimeTicks': 30 * minute,
          'UserData': {'Played': false, 'PlaybackPositionTicks': 14 * minute},
          'Chapters': [
            {'Name': 'Opening', 'StartPositionTicks': 0},
            {'Name': '', 'StartPositionTicks': 10 * minute},
            {'Name': 'End', 'StartPositionTicks': 20 * minute},
          ],
        },
      );
      final chapters = marqueeMarkerChapters(book);
      expect([for (final c in chapters) c.name], ['Opening', '2', 'End']);
      expect([for (final c in chapters) c.length?.inMinutes], [10, 10, 10]);
      expect(chapters[0].played, isTrue);
      // Stopped four minutes into the second: six left of it.
      expect(chapters[1].left, const Duration(minutes: 6));
      expect(marqueeCurrentChapter(chapters), 1);
      expect([for (final c in chapters) c.progress], [1, 0.4, 0]);
      // Six minutes of the second, then all of the third.
      expect(marqueeBookLeft(chapters), const Duration(minutes: 16));
    });

    test('a folder audiobook\'s current chapter is its file part way, else '
        'the next one', () {
      AggregatedItem file(String id, {bool played = false, int ticks = 0}) =>
          AggregatedItem(
            id: id,
            serverId: 's',
            rawData: {
              'Id': id,
              'Name': id,
              'RunTimeTicks': 10 * minute,
              'UserData': {'Played': played, 'PlaybackPositionTicks': ticks},
            },
          );
      expect(
        marqueeCurrentChapter(
          marqueeFileChapters([file('a', played: true), file('b'), file('c')]),
        ),
        1,
      );
      expect(
        marqueeCurrentChapter(
          marqueeFileChapters([file('a'), file('b', ticks: minute), file('c')]),
        ),
        1,
      );
      // Nothing started: Play starts at the top, no chapter is current.
      expect(
        marqueeCurrentChapter(marqueeFileChapters([file('a'), file('b')])),
        isNull,
      );
    });

    test('a book\'s byline: its author, its series and number', () {
      final l10n = AppLocalizationsEn();
      AggregatedItem book(Map<String, dynamic> raw) =>
          AggregatedItem(id: 'b', serverId: 's', rawData: {'Type': 'Book', ...raw});
      expect(
        marqueeByline(
          book({
            'Author': 'Frank Herbert',
            'SeriesName': 'Dune Chronicles',
            'IndexNumber': 2,
          }),
          l10n,
        ),
        'Frank Herbert · Dune Chronicles, book 2',
      );
      expect(
        marqueeByline(
          book({
            'People': [
              {'Name': 'Ursula K. Le Guin', 'Type': 'Author'},
            ],
          }),
          l10n,
        ),
        'Ursula K. Le Guin',
      );
      expect(marqueeByline(book(const {}), l10n), isNull);
    });
  });

  group('music and playlists', () {
    final l10n = AppLocalizationsEn();
    const minute = 60 * 10000000;
    AggregatedItem track(String name, {Map<String, dynamic>? user}) =>
        _item({
          'Name': name,
          'Type': 'Audio',
          'RunTimeTicks': 4 * minute,
          'UserData': ?user,
        });

    test('an album resumes on the first track started and not finished', () {
      final tracks = [
        track('One', user: {'Played': true}),
        track('Two', user: {'Played': false}),
        track('Three', user: {'Played': false, 'PlaybackPositionTicks': minute}),
      ];
      expect(marqueeAlbumResumeIndex(tracks), 2);
      expect(marqueeAlbumResumeIndex(tracks.take(2).toList()), isNull);
    });

    test('the stub: the track an album resumes on, else how many tracks; '
        'an artist\'s albums; a playlist\'s items', () {
      final tracks = [
        track('One', user: {'Played': true}),
        track('Two', user: {'Played': false, 'PlaybackPositionTicks': minute}),
      ];
      final started = _item({
        'Type': 'MusicAlbum',
        'UserData': {'Played': false, 'PlayedPercentage': 40.0},
      });
      final fresh = _item({'Type': 'MusicAlbum'});
      String? stub(AggregatedItem item, {List<AggregatedItem>? albums}) =>
          marqueeMusicStub(
            item,
            l10n,
            tracks: tracks,
            albums: albums ?? const [],
          );
      expect(stub(started), 'Track 2');
      // Play starts over on an album with nothing in progress.
      expect(stub(fresh), '2 tracks');
      expect(
        stub(_item({'Type': 'MusicArtist'}), albums: [fresh, fresh, fresh]),
        '3 albums',
      );
      expect(stub(_item({'Type': 'Playlist'})), '2 items');
      expect(
        marqueeMusicStub(
          fresh,
          l10n,
          tracks: const [],
          albums: const [],
        ),
        isNull,
      );
    });

    test('a playlist counts its films, episodes and tracks', () {
      final items = [
        _item({'Type': 'Movie'}),
        _item({'Type': 'Episode'}),
        _item({'Type': 'Episode'}),
        track('One'),
      ];
      expect(marqueePlaylistKinds(items, l10n), [
        '1 film',
        '2 episodes',
        '1 track',
      ]);
    });

    test('a playlist entry says its year, its show and number, or its '
        'artist and album', () {
      expect(
        marqueeEntryLine(
          _item({'Type': 'Movie', 'ProductionYear': 2016}),
          l10n,
        ),
        'Movie · 2016',
      );
      expect(
        marqueeEntryLine(
          _item({
            'Type': 'Episode',
            'SeriesName': 'Breaking Bad',
            'ParentIndexNumber': 2,
            'IndexNumber': 3,
          }),
          l10n,
        ),
        'Breaking Bad · S2 · E3',
      );
      expect(
        marqueeEntryLine(
          _item({
            'Type': 'Audio',
            'Album': 'Random Access Memories',
            'AlbumArtists': [
              {'Id': 'dp', 'Name': 'Daft Punk'},
            ],
          }),
          l10n,
        ),
        'Daft Punk · Random Access Memories',
      );
    });

    test('an album\'s artist and an artist\'s line', () {
      expect(
        marqueeAlbumArtist(
          _item({
            'AlbumArtists': [
              {'Id': 'dp', 'Name': 'Daft Punk'},
            ],
          }),
        ),
        (id: 'dp', name: 'Daft Punk'),
      );
      expect(
        marqueeAlbumArtist(_item({'AlbumArtist': 'Daft Punk'})),
        (id: null, name: 'Daft Punk'),
      );
      expect(marqueeAlbumArtist(_item(const {})), isNull);
      expect(
        marqueeArtistLine(
          _item({
            'ProductionLocations': ['Paris, France'],
            'PremiereDate': '1993-01-01T00:00:00Z',
            'EndDate': '2021-02-22T00:00:00Z',
          }),
        ),
        'Paris, France · 1993–2021',
      );
      expect(marqueeArtistLine(_item(const {})), isNull);
    });

    test('music and playlists get the cover hero, with their own line '
        'under the title', () {
      for (final type in ['MusicAlbum', 'MusicArtist', 'Playlist']) {
        expect(marqueeHasCoverHero(type), isTrue, reason: type);
      }
      expect(
        marqueeByline(
          _item({
            'Type': 'MusicAlbum',
            'AlbumArtists': [
              {'Id': 'dp', 'Name': 'Daft Punk'},
            ],
          }),
          l10n,
        ),
        'Daft Punk',
      );
      expect(marqueeByline(_item({'Type': 'Playlist'}), l10n), 'Playlist');
    });
  });

  group('people', () {
    final l10n = AppLocalizationsEn();

    test('a person: Person, Movies, Series, Crew, Music videos, Details', () {
      expect(marqueeTabsFor('Person'), [
        MarqueeTab.main,
        MarqueeTab.movies,
        MarqueeTab.shows,
        MarqueeTab.crew,
        MarqueeTab.musicVideos,
        MarqueeTab.details,
      ]);
      expect(marqueeHasCoverHero('Person'), isTrue);
    });

    test('guest appearances are the episodes of shows not credited whole', () {
      AggregatedItem it(String id, String type, [String? show]) =>
          AggregatedItem(
            id: id,
            serverId: 's',
            rawData: {'Type': type, 'SeriesId': ?show},
          );
      final film = [
        it('bb', 'Series'),
        it('bb-1', 'Episode', 'bb'),
        it('office-4', 'Episode', 'office'),
        it('drive', 'Movie'),
      ];
      expect([for (final e in marqueeGuestEpisodes(film)) e.id], ['office-4']);
    });

    test('Seerr credits keep the titles the library lacks, of one kind', () {
      SeerrDiscoverItem credit(int id, String type, int? status) =>
          SeerrDiscoverItem(
            id: id,
            mediaType: type,
            mediaInfo: status == null ? null : SeerrMediaInfo(status: status),
          );
      final credits = [
        credit(1, 'movie', null),
        credit(2, 'movie', SeerrMediaStatus.available),
        credit(3, 'movie', SeerrMediaStatus.pending),
        credit(4, 'tv', null),
      ];
      expect(
        [for (final c in marqueeSeerrCredits(credits, mediaType: 'movie')) c.id],
        [1, 3],
      );
      expect(
        [for (final c in marqueeSeerrCredits(credits, mediaType: 'tv')) c.id],
        [4],
      );
    });

    test('a person\'s line: born, age, birthplace; or born and died', () {
      final living = _item({
        'PremiereDate': '1956-03-07T00:00:00Z',
        'ProductionLocations': ['Hollywood, California'],
      });
      expect(
        marqueePersonLine(
          living,
          l10n,
          locale: 'en',
          birthplace: true,
          now: DateTime(2026, 12, 4),
        ),
        'Born Mar 7, 1956 · Age 70 · Hollywood, California',
      );
      expect(
        marqueePersonLine(
          living,
          l10n,
          locale: 'en',
          birthplace: false,
          now: DateTime(2026, 3, 6),
        ),
        'Born Mar 7, 1956 · Age 69',
      );
      final gone = _item({
        'PremiereDate': '1924-04-03T00:00:00Z',
        'EndDate': '2004-07-01T00:00:00Z',
      });
      expect(
        marqueePersonLine(gone, l10n, locale: 'en', birthplace: true),
        'Born Apr 3, 1924 · Died Jul 1, 2004',
      );
      expect(
        marqueePersonLine(_item(const {}), l10n, locale: 'en', birthplace: true),
        isNull,
      );
    });

    test('a title on a person\'s page says their role and its year', () {
      expect(
        marqueeRoleLine(
          _item({'__moonfinPersonRole': 'Walter White', 'ProductionYear': 2008}),
        ),
        'Walter White · 2008',
      );
      expect(marqueeRoleLine(_item({'ProductionYear': 2011})), '2011');
      expect(marqueeRoleLine(_item(const {})), isNull);
    });
  });

  group('Seerr-only titles', () {
    final l10n = AppLocalizationsEn();
    SeerrMediaDetailState state({List<SeerrRequest> requests = const []}) =>
        SeerrMediaDetailState(
          movie: SeerrMovieDetails(
            id: 1,
            title: 'Interstellar',
            mediaInfo: SeerrMediaInfo(
              status: requests.isEmpty
                  ? SeerrMediaStatus.unknown
                  : SeerrMediaStatus.pending,
              requests: requests,
            ),
          ),
        );
    final pending = SeerrRequest(
      id: 1,
      status: SeerrRequest.statusPending,
      createdAt: '2026-11-28T12:00:00Z',
      type: 'movie',
    );

    test('the status line: not in the library, when it was asked, where '
        'it stands', () {
      expect(
        marqueeSeerrStatusParts(state(requests: [pending]), l10n, locale: 'en'),
        ['Not in your library', 'Requested Nov 28', 'Pending'],
      );
      // Not requested says nothing the Request button doesn't.
      expect(marqueeSeerrStatusParts(state(), l10n, locale: 'en'), [
        'Not in your library',
      ]);
    });

    test('with the pills beside it, the line keeps only the date', () {
      expect(
        marqueeSeerrStatusParts(
          state(requests: [pending]),
          l10n,
          locale: 'en',
          pills: true,
        ),
        ['Requested Nov 28'],
      );
      expect(
        marqueeSeerrStatusParts(state(), l10n, locale: 'en', pills: true),
        isEmpty,
      );
    });

    test('the stub is the quality asked for, else nothing', () {
      expect(marqueeSeerrStub(state(requests: [pending]), l10n), 'HD');
      expect(marqueeSeerrStub(state(), l10n), isNull);
      expect(marqueeSeerrStub(null, l10n), isNull);
    });

    test('a title not out yet is coming soon', () {
      final now = DateTime(2026, 12, 4);
      expect(
        marqueeComingSoon(
          _item({'PremiereDate': '2027-05-01T00:00:00Z'}),
          now: now,
        ),
        isTrue,
      );
      expect(
        marqueeComingSoon(
          _item({'PremiereDate': '2014-11-07T00:00:00Z'}),
          now: now,
        ),
        isFalse,
      );
      expect(marqueeComingSoon(_item(const {}), now: now), isFalse);
    });
  });

  testWidgets('a two-line synopsis ends its second line on More', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Material(
          child: Align(
            alignment: Alignment.topLeft,
            // The app's font comes through the default text style: wider
            // letters here stand in for a font wider than the test one.
            child: DefaultTextStyle.merge(
              style: const TextStyle(letterSpacing: 4),
              child: Builder(
              builder: (context) => MarqueeSynopsis(
                text: List.filled(60, 'word').join(' '),
                metrics: MarqueeMetrics.of(context),
                node: node,
                onUp: () {},
                onDown: () {},
                lines: 2,
              ),
            ),
            ),
          ),
        ),
      ),
    );
    final text = find.byType(RichText).first;
    final shown = tester.widget<RichText>(text).text.toPlainText();
    expect(shown, endsWith('… More'));
    final line = tester.getSize(text).height;
    final style = tester.widget<RichText>(text).text.style!;
    expect(line, closeTo(style.fontSize! * style.height! * 2, 1));

    await tester.tap(text);
    await tester.pump(const Duration(milliseconds: 200));
    expect(
      tester.widget<RichText>(find.byType(RichText).first).text.toPlainText(),
      endsWith('word Less'),
    );
  });
}
