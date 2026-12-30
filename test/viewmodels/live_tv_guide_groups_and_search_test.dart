import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

void main() {
  late _MockClient client;
  late _MockLiveTvApi liveTv;
  late DateTime clock;

  setUp(() {
    userDataSync.reset();
    clock = DateTime.utc(2026, 9, 11, 12, 0);
    client = _MockClient();
    liveTv = _MockLiveTvApi();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.liveTvApi).thenReturn(liveTv);
    when(() => client.userId).thenReturn('u');
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': '1',
            'Name': 'ESPN HD',
            'ChannelNumber': '101',
            'ChannelGroups': ['US | Sports'],
            'SourceId': 'iptv:p1',
            'SourceName': 'Dispatcharr',
            'UserData': {'IsFavorite': true},
          },
          {
            'Id': '2',
            'Name': 'CNN',
            'ChannelNumber': '102',
            'ChannelGroups': ['US | News'],
            'SourceId': 'iptv:p1',
            'SourceName': 'Dispatcharr',
          },
          {
            'Id': '3',
            'Name': 'Local NBC',
            'ChannelNumber': '5',
            'Tags': ['US ', ' Locals', 'Kids'],
            'SourceId': 'plex:dvr:2',
            'SourceName': 'Plex Tuner',
          },
        ],
      },
    );
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        isMovie: any(named: 'isMovie'),
        isSeries: any(named: 'isSeries'),
        isSports: any(named: 'isSports'),
        isNews: any(named: 'isNews'),
        isKids: any(named: 'isKids'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'prog-live',
            'ChannelId': '1',
            'Name': 'Monday Night Football',
            'StartDate': clock
                .subtract(const Duration(minutes: 15))
                .toIso8601String(),
            'EndDate': clock.add(const Duration(hours: 2)).toIso8601String(),
            'IsSports': true,
          },
          {
            'Id': 'prog-later',
            'ChannelId': '2',
            'Name': 'Football Recap',
            'StartDate': clock.add(const Duration(hours: 1)).toIso8601String(),
            'EndDate': clock.add(const Duration(hours: 2)).toIso8601String(),
            'IsNews': true,
          },
        ],
      },
    );
  });

  test('parseGroupsFromRaw rejoins Jellyfin pipe-split tags and drops synthetic Kids', () {
    expect(
      GuideChannel.parseGroupsFromRaw({
        'Tags': ['US ', ' Sports', 'Kids'],
      }),
      ['US | Sports'],
    );
    expect(
      GuideChannel.parseGroupsFromRaw({
        'Tags': ['Kids'],
      }),
      ['Kids'],
    );
    expect(
      GuideChannel.parseGroupsFromRaw({
        'ChannelGroups': ['Sports', 'US'],
        'Tags': ['sports', 'HD'],
      }),
      ['Sports', 'US', 'HD'],
    );
  });

  test('filters by source, group, and search query', () async {
    final vm = LiveTvGuideViewModel(client, now: () => clock);
    await vm.load(windowStart: clock);

    expect(vm.channelSources.map((s) => (s.id, s.count)), [
      ('plex:dvr:2', 1),
      ('iptv:p1', 2),
    ]);
    expect(vm.channelGroups.map((g) => g.name), [
      'US | Locals',
      'US | Sports',
      'US | News',
    ]);

    vm.setSelectedSource('iptv:p1');
    expect(vm.filteredChannels.map((c) => c.id), ['1', '2']);
    expect(vm.channelGroups.map((g) => g.name), ['US | Sports', 'US | News']);

    vm.setSelectedGroup('US | Sports');
    expect(vm.filteredChannels.map((c) => c.id), ['1']);

    // Switching to a source without that group clears the stale group selection.
    vm.setSelectedSource('plex:dvr:2');
    expect(vm.selectedGroup, isNull);
    expect(vm.filteredChannels.map((c) => c.id), ['3']);

    vm.clearNarrowing();
    expect(vm.filteredChannels, hasLength(3));

    // Search matches channel names, numbers, groups, and EPG programs.
    vm.setSearchQuery('102');
    expect(vm.filteredChannels.map((c) => c.id), ['2']);

    vm.setSearchQuery('football');
    expect(vm.filteredChannels.map((c) => c.id), ['1', '2']);

    vm.clearSearch();
    expect(vm.filteredChannels, hasLength(3));
  });

  test('searchGuide ranks channels and puts live programs first', () async {
    final vm = LiveTvGuideViewModel(client, now: () => clock);
    await vm.load(windowStart: clock);

    final byNumber = vm.searchGuide('101');
    expect(byNumber.channels.map((c) => c.id), ['1']);

    final byProgram = vm.searchGuide('football');
    expect(byProgram.programs.map((h) => h.program.id), [
      'prog-live',
      'prog-later',
    ]);

    final byGroup = vm.searchGuide('news');
    expect(byGroup.channels.map((c) => c.id), ['2']);

    expect(vm.searchGuide('   ').isEmpty, isTrue);
  });

  test('Plex exposes Sports filter when direct IPTV or sports channels exist', () async {
    when(() => client.serverType).thenReturn(ServerType.plex);

    // Pure Plex with only non-sports channels keeps Sports hidden.
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': '3', 'Name': 'Local NBC', 'ChannelNumber': '5'},
        ],
      },
    );
    final purePlexVm = LiveTvGuideViewModel(client, now: () => clock);
    await purePlexVm.load(windowStart: clock);
    expect(purePlexVm.filters, isNot(contains(GuideFilter.sports)));

    // Adding a direct IPTV channel exposes Sports on Plex.
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'iptv:p1:10',
            'Name': 'Plain IPTV',
            'ChannelNumber': '10',
            'ChannelGroups': ['Entertainment'],
          },
        ],
      },
    );
    final iptvVm = LiveTvGuideViewModel(client, now: () => clock);
    await iptvVm.load(windowStart: clock);
    expect(iptvVm.filters, contains(GuideFilter.sports));
  });

  test('Sports filter includes flagged programs, untagged sports channels, and sports channels with no EPG', () async {
    when(() => client.serverType).thenReturn(ServerType.plex);
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'tagged',
            'Name': 'Local NBC',
            'ChannelNumber': '5',
          },
          {
            'Id': 'iptv:p1:1',
            'Name': 'Studio Channel',
            'ChannelNumber': '101',
            'ChannelGroups': ['US | Sports'],
          },
          {
            'Id': 'iptv:p1:2',
            'Name': 'NFL RedZone',
            'ChannelNumber': '102',
            'ChannelGroups': ['Live Events'],
          },
          {
            'Id': 'iptv:p1:3',
            'Name': 'CNN',
            'ChannelNumber': '103',
            'ChannelGroups': ['US | News'],
          },
        ],
      },
    );
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        isMovie: any(named: 'isMovie'),
        isSeries: any(named: 'isSeries'),
        isSports: any(named: 'isSports'),
        isNews: any(named: 'isNews'),
        isKids: any(named: 'isKids'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'p-tagged',
            'ChannelId': 'tagged',
            'Name': 'Sunday Night Football',
            'StartDate': clock.toIso8601String(),
            'EndDate': clock.add(const Duration(hours: 2)).toIso8601String(),
            'IsSports': true,
          },
          {
            'Id': 'p-untagged-sports',
            'ChannelId': 'iptv:p1:1',
            'Name': 'Morning Talk',
            'StartDate': clock.toIso8601String(),
            'EndDate': clock.add(const Duration(hours: 1)).toIso8601String(),
          },
          {
            'Id': 'p-news',
            'ChannelId': 'iptv:p1:3',
            'Name': 'Evening News',
            'StartDate': clock.toIso8601String(),
            'EndDate': clock.add(const Duration(hours: 1)).toIso8601String(),
            'IsNews': true,
          },
        ],
      },
    );

    final vm = LiveTvGuideViewModel(client, now: () => clock);
    await vm.load(windowStart: clock);
    expect(vm.filters, contains(GuideFilter.sports));

    vm.setFilter(GuideFilter.sports);
    await Future<void>.delayed(Duration.zero);

    expect(vm.state, GuideState.ready);
    expect(vm.filteredChannels.map((c) => c.id), [
      'tagged',
      'iptv:p1:1',
      'iptv:p1:2',
    ]);
    expect(vm.hasProgramsFor('iptv:p1:2'), isTrue);
    expect(vm.programsForChannel('iptv:p1:1').map((p) => p.id), [
      'p-untagged-sports',
    ]);
    expect(vm.programsForChannel('iptv:p1:2'), isEmpty);
  });

  test('scoped counts and category walk respect active source and group filters', () async {
    final vm = LiveTvGuideViewModel(client, now: () => clock);
    await vm.load(windowStart: clock);

    expect(vm.scopedChannelCount, 3);
    expect(vm.scopedFavoriteChannelCount, 1);

    vm.setSelectedSource('iptv:p1');
    expect(vm.scopedChannelCount, 2);
    expect(vm.scopedFavoriteChannelCount, 1);

    vm.setSelectedSource('plex:dvr:2');
    expect(vm.scopedChannelCount, 1);
    expect(vm.scopedFavoriteChannelCount, 0);

    // Combine group narrowing with category filter when matching channel sits past the first batch.
    final manyChannels = [
      for (var i = 0; i < 210; i++)
        {
          'Id': 'ch$i',
          'Name': 'Channel $i',
          'ChannelNumber': '${i + 1}',
          'ChannelGroups': i == 205 ? ['VIP Sports'] : ['General'],
          'SourceId': 'iptv:p1',
          'SourceName': 'Dispatcharr',
        },
    ];
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer((_) async => {'Items': manyChannels});
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        isMovie: any(named: 'isMovie'),
        isSeries: any(named: 'isSeries'),
        isSports: any(named: 'isSports'),
        isNews: any(named: 'isNews'),
        isKids: any(named: 'isKids'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer(
      (inv) async {
        final ids = inv.namedArguments[#channelIds] as List<String>;
        return {
          'Items': [
            for (final id in ids)
              if (id == 'ch0' || id == 'ch205')
                {
                  'Id': 'p-$id',
                  'ChannelId': id,
                  'Name': 'Live Match',
                  'StartDate': clock.toIso8601String(),
                  'EndDate': clock.add(const Duration(hours: 2)).toIso8601String(),
                  'IsSports': true,
                },
          ],
        };
      },
    );

    final bigVm = LiveTvGuideViewModel(client, now: () => clock);
    await bigVm.load(windowStart: clock);
    bigVm.setSelectedGroup('VIP Sports');
    bigVm.setFilter(GuideFilter.sports);
    await Future<void>.delayed(Duration.zero);

    expect(bigVm.state, GuideState.ready);
    expect(bigVm.filteredChannels.map((c) => c.id), ['ch205']);
  });
}
