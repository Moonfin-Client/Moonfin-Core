import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/detail_metadata_layout.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_collection.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_detail_content.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_info_line.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_layout.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_series.dart';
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

  test('the phone tab bar keeps to one line, then splits into two', () {
    expect(marqueeTabLines(2, 4), [2]);
    expect(marqueeTabLines(4, 4), [4]);
    expect(marqueeTabLines(5, 4), [3, 2]);
    expect(marqueeTabLines(6, 4), [3, 3]);
    expect(marqueeTabLines(12, 4), [6, 6]);
    expect(marqueeTabLines(6, 6), [6]);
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
    const twoHours = 116 * 60 * 10000000;
    expect(
      marqueeStub(_item({'Type': 'Movie', 'RunTimeTicks': twoHours})),
      '1h 56m',
    );
    expect(marqueeStub(_item({'Type': 'Movie'})), isNull);
    expect(
      marqueeStub(
        _item({'Type': 'Series'}),
        next: _item({'ParentIndexNumber': 2, 'IndexNumber': 3}),
      ),
      'S2 · E3',
    );
    expect(marqueeStub(_item({'Type': 'Series'})), isNull);
    expect(
      marqueeStub(
        _item({
          'Type': 'Book',
          'UserData': {'PlayedPercentage': 46.2},
        }),
      ),
      '46%',
    );
    expect(marqueeStub(_item({'Type': 'Book'})), isNull);
    expect(
      marqueeStub(
        _item({'Type': 'Episode', 'ParentIndexNumber': 2, 'IndexNumber': 3}),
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

    test('a movie has no Cast & Crew tab, a Seerr title no Extras', () {
      expect(marqueeTabsFor('Movie'), all);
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

  test('chapter starts read like a clock', () {
    expect(marqueeTimecode(Duration.zero), '0:00');
    expect(marqueeTimecode(const Duration(minutes: 9, seconds: 42)), '9:42');
    expect(
      marqueeTimecode(const Duration(hours: 1, minutes: 2, seconds: 5)),
      '1:02:05',
    );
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
}

