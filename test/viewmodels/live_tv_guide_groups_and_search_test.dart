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
}
