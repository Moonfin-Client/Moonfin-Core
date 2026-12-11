import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/live_tv_recording_state.dart';
import 'package:moonfin/data/services/guide_group_cache.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel_overlay.dart';

import 'package:server_core/server_core.dart';
import 'package:server_emby/server_emby.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _GroupedLiveTvApi extends _MockLiveTvApi implements ChannelGroupApi {}

class _MockUserLibraryApi extends Mock implements UserLibraryApi {}

Map<String, dynamic> _channel(String id, {String? number}) => {
  'Id': id,
  'Name': 'Ch $id',
  'ChannelNumber': ?number,
};

Map<String, dynamic> _program(
  String id,
  String channelId, {
  DateTime? start,
  bool isSports = false,
  bool isKids = false,
  bool isPremiere = false,
}) {
  final programStart = start ?? DateTime.parse('2026-09-11T10:00:00Z');
  return {
    'Id': id,
    'ChannelId': channelId,
    'Name': id,
    'StartDate': programStart.toIso8601String(),
    'EndDate': programStart.add(const Duration(minutes: 30)).toIso8601String(),
    'IsSports': isSports,
    'IsKids': isKids,
    'IsPremiere': isPremiere,
  };
}

Map<String, dynamic> _span(
  String id,
  String channelId,
  DateTime start,
  DateTime end,
) => {
  'Id': id,
  'ChannelId': channelId,
  'Name': id,
  'StartDate': start.toIso8601String(),
  'EndDate': end.toIso8601String(),
};

List<String> _requestedIds(Invocation inv) =>
    (inv.namedArguments[#channelIds] as List<String>?) ?? const [];

Future<Map<String, dynamic>> Function(Invocation) _serverFiltered(
  bool Function(String id) isSports,
) =>
    (inv) async => {
      'Items': [
        for (final id in _requestedIds(inv))
          if (isSports(id)) _program('p-$id', id, isSports: true),
      ],
    };

Future<Map<String, dynamic>> _guide(
  LiveTvApi api, {
  GuideFilter? category,
  bool captureChannelIds = false,
  DateTime? start,
  DateTime? end,
}) {
  bool? flag(GuideFilter f, String name) =>
      category == null ? any(named: name) : (category == f ? true : null);
  return api.getGuide(
    startDate: start ?? any(named: 'startDate'),
    endDate: end ?? any(named: 'endDate'),
    channelIds: captureChannelIds
        ? captureAny(named: 'channelIds')
        : any(named: 'channelIds'),
    isMovie: flag(GuideFilter.movies, 'isMovie'),
    isSeries: flag(GuideFilter.series, 'isSeries'),
    isSports: flag(GuideFilter.sports, 'isSports'),
    isNews: flag(GuideFilter.news, 'isNews'),
    isKids: flag(GuideFilter.kids, 'isKids'),
    fields: any(named: 'fields'),
    enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
    enableImages: any(named: 'enableImages'),
    enableUserData: any(named: 'enableUserData'),
    userId: any(named: 'userId'),
  );
}

Future<Map<String, dynamic>> _channelsRequest(LiveTvApi api) => api.getChannels(
  sortBy: any(named: 'sortBy'),
  sortOrder: any(named: 'sortOrder'),
  fields: any(named: 'fields'),
  enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
  userId: any(named: 'userId'),
);

void _stubChannels(LiveTvApi api, List<Map<String, dynamic>> channels) {
  when(() => _channelsRequest(api))
      .thenAnswer((_) async => {'Items': channels});
}

void main() {
  late _MockClient client;
  late _MockLiveTvApi liveTv;

  setUp(() {
    userDataSync.reset();
    client = _MockClient();
    when(() => client.baseUrl).thenReturn('https://guide.test');
    liveTv = _MockLiveTvApi();
    when(() => client.liveTvApi).thenReturn(liveTv);
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.userId).thenReturn('user');
    when(() => _guide(liveTv)).thenAnswer((_) async => {'Items': <dynamic>[]});
  });

  void stubNumberedChannels(int count) =>
      _stubChannels(liveTv, [for (var i = 0; i < count; i++) _channel('c$i', number: '$i')]);

  Future<LiveTvGuideViewModel> loadFilter(GuideFilter filter, {DateTime? start}) async {
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load(windowStart: start);
    vm.setFilter(filter);
    await pumpEventQueue();
    return vm;
  }

  test('Plex leaves out the genre filters its programs never carry', () {
    when(() => client.serverType).thenReturn(ServerType.plex);
    expect(
      LiveTvGuideViewModel(client).filters,
      isNot(
        anyOf(
          contains(GuideFilter.sports),
          contains(GuideFilter.news),
          contains(GuideFilter.kids),
        ),
      ),
    );

    for (final type in [ServerType.jellyfin, ServerType.emby]) {
      when(() => client.serverType).thenReturn(type);
      expect(LiveTvGuideViewModel(client).filters, GuideFilter.values);
    }
  });

  test('an incomplete Emby lineup keeps the selected group until a complete reply', () async {
    when(() => client.serverType).thenReturn(ServerType.emby);
    final news = {..._channel('news'), 'Tags': ['Local']};
    final sports = {..._channel('sports'), 'Tags': ['Sports']};
    var items = [news, sports];
    final dio = Dio(BaseOptions(baseUrl: 'https://guide.test'))..interceptors.add(
      InterceptorsWrapper(onRequest: (request, handler) {
        handler.resolve(Response(
          requestOptions: request,
          data: {'Items': request.path == '/LiveTv/Channels' ? items : []},
        ));
      }),
    );
    addTearDown(dio.close);
    when(() => client.liveTvApi).thenReturn(EmbyLiveTvApi(dio));
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    vm.setGroup('Sports');
    await pumpEventQueue();
    expect(vm.filteredChannels.single.id, 'sports');

    items = [{...news, 'Tags': []}, {...sports, 'Name': 42}];
    await vm.load();
    expect(vm.selectedGroup, 'Sports');
    expect(vm.filteredChannels, isEmpty);
    expect(vm.groupsForChannel('news'), isEmpty);

    items = [news];
    await vm.load();
    expect(vm.selectedGroup, isNull);
    expect(vm.filteredChannels.single.id, 'news');
  });

  group('group membership on guide reload', () {
    late _GroupedLiveTvApi api;
    late GuideGroupCache cache;
    setUp(() {
      cache = GuideGroupCache(directory: () async => throw UnsupportedError('no storage'));
      api = _GroupedLiveTvApi();
      when(() => client.liveTvApi).thenReturn(api);
      when(() => client.baseUrl).thenReturn('fixture');
      when(() => _guide(api)).thenAnswer((_) async => {'Items': []});
    });

    void stubGroups(ChannelGroupLineup lineup) =>
        when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => lineup);

    LiveTvGuideViewModel openGuide({
      String? group,
      List<String> initialGroupChannelIds = const [],
    }) {
      final vm = LiveTvGuideViewModel(
        client,
        groupCache: cache,
        initialFilter: (GuideFilter.all, group),
        initialGroupChannelIds: initialGroupChannelIds,
      );
      addTearDown(vm.dispose);
      return vm;
    }

    testWidgets('a slow combined reply supplies both channels and groups', (tester) async {
      final reply = Completer<ChannelGroupLineup>();
      when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) => reply.future);
      final channels = [_channel('one'), _channel('two')];
      _stubChannels(api, channels);
      final vm = openGuide();
      final loading = vm.load();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(vm.state, GuideState.loading);
      verifyNever(() => _channelsRequest(api));

      reply.complete(ChannelGroupLineup({
        'one': {'Local'},
        'private': {'Unavailable'},
      }, channels: channels));
      await loading;
      expect(vm.state, GuideState.ready);
      expect(vm.availableGroups, ['Local']);
      expect(vm.playbackChannels, hasLength(2));
      verifyNever(() => _channelsRequest(api));
      verify(() => api.getChannelGroups(userId: 'user')).called(1);
    });

    test('a stalled group cache does not block the native guide', () async {
      final disk = Completer<Directory>();
      cache = GuideGroupCache(directory: () => disk.future);
      when(() => api.getChannelGroups(userId: 'user')).thenThrow(
        TimeoutException('offline'),
      );
      _stubChannels(api, [_channel('one')]);
      final vm = openGuide();
      addTearDown(() => disk.completeError(UnsupportedError('no storage')));

      await vm.load().timeout(const Duration(seconds: 2));
      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.single.id, 'one');
      expect(vm.availableGroups, isEmpty);

      verify(() => _channelsRequest(api)).called(1);
    });

    test('player group survives a timeout with an empty cache', () async {
      final channels = [_channel('one'), _channel('two')];
      when(() => api.getChannelGroups(userId: 'user')).thenThrow(
        TimeoutException('offline'),
      );
      _stubChannels(api, channels);
      final vm = openGuide(
        group: 'Local',
        initialGroupChannelIds: const ['one', 'private'],
      );
      await vm.load();
      expect(vm.selectedGroup, 'Local');
      expect(vm.filteredChannels.single.id, 'one');
      expect(vm.groupsForChannel('private'), isEmpty);
      verify(() => _channelsRequest(api)).called(1);

      stubGroups(ChannelGroupLineup({'two': {'Local'}}, channels: channels));
      await vm.load();
      expect(vm.selectedGroup, 'Local');
      expect(vm.filteredChannels.single.id, 'two');
      expect(vm.hasProgramsFor('two'), isTrue);
    });

    test('player group restores uncached stations until their memberships are resolved', () async {
      final channels = [_channel('one'), _channel('two')];
      stubGroups(ChannelGroupLineup(
        {'one': {'Local'}},
        channels: channels,
        partial: true,
        unresolvedChannelIds: {'two'},
      ));
      await cache.write(('fixture', 'user'), {'one': {'Local'}}, revision: 0);
      final vm = openGuide(
        group: 'Local',
        initialGroupChannelIds: const ['one', 'two', 'private'],
      );
      await vm.load();
      expect(vm.filteredChannels.map((channel) => channel.id), ['one', 'two']);
      expect(vm.groupsForChannel('private'), isEmpty);

      stubGroups(ChannelGroupLineup({'one': {'Local'}}, channels: channels));
      await vm.load();
      expect(vm.filteredChannels.single.id, 'one');
    });

    test('a timeout preserves known groups and the next Guide open retries Moonbase', () async {
      stubGroups(ChannelGroupLineup({
        'one': {'Local'},
        'removed': {'Removed'},
      }, channels: [_channel('one'), _channel('removed')]));
      await openGuide().load();
      verifyNever(() => _channelsRequest(api));

      final channels = [_channel('one'), _channel('two')];
      _stubChannels(api, channels);
      when(() => api.getChannelGroups(userId: 'user')).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/Moonfin/LiveTv/ChannelGroups'),
          type: DioExceptionType.receiveTimeout,
        ),
      );
      final reopened = openGuide(group: 'Local');
      await reopened.load();
      expect(reopened.availableGroups, ['Local']);
      expect(reopened.filteredChannels.single.id, 'one');

      stubGroups(ChannelGroupLineup({'two': {'Local'}}, channels: channels));
      final refreshed = openGuide(group: 'Local');
      await refreshed.load();
      expect(refreshed.selectedGroup, 'Local');
      expect(refreshed.filteredChannels.single.id, 'two');
      expect(refreshed.hasProgramsFor('two'), isTrue);
      verify(() => api.getChannelGroups(userId: 'user')).called(3);
      verify(() => _channelsRequest(api)).called(1);
    });

    test('a superseded reply cannot restore groups after the endpoint disappears', () async {
      _stubChannels(api, [_channel('one')]);
      final old = Completer<ChannelGroupLineup>();
      when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) => old.future);
      await cache.write(('fixture', 'user'), {'one': {'Old'}}, revision: 0);
      final vm = openGuide(group: 'Old');
      final superseded = vm.load();
      await pumpEventQueue();
      stubGroups(ChannelGroupLineup.unavailable);
      await vm.load();
      old.complete(ChannelGroupLineup(
        {'one': {'Late'}},
        channels: [_channel('one')],
      ));
      await superseded;
      expect(vm.availableGroups, isEmpty);
      expect(vm.selectedGroup, isNull);
      expect(await cache.read(('fixture', 'user')), isEmpty);
    });

    test('a stalled cache does not drop an unresolved group member on reload', () async {
      Completer<Directory>? disk;
      var stallCache = false;
      cache = GuideGroupCache(directory: () async {
        if (stallCache) return (disk ??= Completer<Directory>()).future;
        throw UnsupportedError('no storage');
      });
      addTearDown(() => disk?.completeError(UnsupportedError('no storage')));
      final channels = [_channel('one'), _channel('two')];
      _stubChannels(api, channels);
      when(() => api.getChannelGroups(userId: 'user')).thenThrow(TimeoutException('offline'));
      final vm = openGuide(
        group: 'Local',
        initialGroupChannelIds: const ['one'],
      );
      await vm.load();
      expect(vm.filteredChannels.single.id, 'one');

      stallCache = true;
      stubGroups(ChannelGroupLineup(
        {'two': {'Local'}},
        channels: channels,
        partial: true,
        unresolvedChannelIds: {'one'},
      ));
      await vm.load();
      expect(vm.filteredChannels.map((channel) => channel.id), ['one', 'two']);

      stubGroups(ChannelGroupLineup({'two': {'Local'}}, channels: channels));
      await vm.load();
      expect(vm.filteredChannels.single.id, 'two');
    });

    test('partial replies reuse only unresolved memberships for the same viewer', () async {
      _stubChannels(api, [_channel('one'), _channel('two')]);
      await cache.write(('fixture', 'user'), {'one': {'Local'}, 'two': {'Old'}}, revision: 0);
      stubGroups(const ChannelGroupLineup({}, partial: true, unresolvedChannelIds: {'one'}));
      final vm = openGuide();
      await vm.load();
      expect(vm.availableGroups, ['Local']);
      when(() => client.userId).thenReturn('other');
      when(() => api.getChannelGroups(userId: 'other')).thenThrow(TimeoutException('offline'));
      await vm.load();
      expect(vm.availableGroups, isEmpty);
    });

    test('missing group metadata restores program categories', () async {
      final vm = LiveTvGuideViewModel(client);
      addTearDown(vm.dispose);
      _stubChannels(api, [_channel('one')]);
      when(() => api.getChannelGroups(userId: 'user')).thenAnswer(
        (_) async => const ChannelGroupLineup({}, programmeCategories: {}),
      );
      await vm.load();
      expect(vm.availableProgrammeCategories, isNot(contains(GuideFilter.sports)));

      when(() => api.getChannelGroups(userId: 'user')).thenThrow(
        TimeoutException('group metadata unavailable'),
      );
      await vm.load();
      expect(vm.availableProgrammeCategories, contains(GuideFilter.sports));
      expect(vm.playbackChannels.single.id, 'one');
    });

  });

  test('channel groups page by channel and keep every programme', () async {
    final grouped = _GroupedLiveTvApi();
    when(() => client.liveTvApi).thenReturn(grouped);
    when(() => client.baseUrl).thenReturn('fixture');
    final channels = [
      for (var i = 0; i < 200; i++) _channel('c$i', number: '$i'),
    ];
    _stubChannels(grouped, channels);
    when(() => grouped.getChannelGroups(userId: 'user')).thenAnswer(
      (_) async => ChannelGroupLineup({
        for (var i = 100; i < 162; i++) 'c$i': {'US| SPORTS', 'Kids'},
        'invisible': {'private group'},
      }),
    );
    final pages = <List<String>>[];
    when(() => _guide(grouped)).thenAnswer((inv) async {
      final ids = _requestedIds(inv);
      pages.add(ids);
      return {
        'Items': [
          for (final id in ids) ...[
            _program('news-$id', id),
            _program('sport-$id', id, isSports: true),
          ],
        ],
      };
    });
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    expect(vm.availableGroups, ['Kids', 'US| SPORTS']);
    vm.setGroup('US| SPORTS');
    await Future<void>.delayed(Duration.zero);
    expect(
      vm.filteredChannels.map((c) => c.id),
      channels.skip(100).take(62).map((c) => c['Id']),
    );
    expect(vm.programsForChannel('c100').map((p) => p.name), [
      'news-c100',
      'sport-c100',
    ]);
    expect(vm.programsHighWater, 50);
    await vm.loadMorePrograms();
    expect(vm.hasMorePrograms, false);
    expect(pages.map((p) => p.length), [50, 50, 12]);
    expect(pages.last.first, 'c150');
    verify(() => _guide(grouped, category: GuideFilter.all)).called(pages.length);
    for (final channel in vm.filteredChannels) {
      expect(vm.programsForChannel(channel.id).map((p) => p.name),
          ['news-${channel.id}', 'sport-${channel.id}']);
    }
  });
  test('load() fetches only the first batch; loadMorePrograms() paginates the rest', () async {
    // 120 channels → batches of 50 (never one giant all-channels request).
    final channels = List.generate(120, (i) => _channel('c$i'));
    _stubChannels(liveTv, channels);

    final vm = LiveTvGuideViewModel(client);
    await vm.load();

    // Initial load requested exactly one batch of 50 channels, not all 120.
    final captured = verify(() => _guide(liveTv, captureChannelIds: true)).captured;
    expect(captured.length, 1);
    expect((captured.single as List).length, 50);
    expect(vm.programsHighWater, 50);
    expect(vm.hasMorePrograms, isTrue);

    await vm.loadMorePrograms();
    expect(vm.programsHighWater, 100);
    expect(vm.hasMorePrograms, isTrue);

    await vm.loadMorePrograms();
    expect(vm.programsHighWater, 120);
    expect(vm.hasMorePrograms, isFalse);

    // Further calls are no-ops once every channel has been requested.
    await vm.loadMorePrograms();
    expect(vm.programsHighWater, 120);
  });

  test('a stale response for a superseded window is discarded', () async {
    final vm = LiveTvGuideViewModel(client);
    final early = DateTime(2026, 9, 9, 20);
    final later = early.add(const Duration(hours: 3));
    _stubChannels(liveTv, List.generate(51, (i) => _channel('c$i')));
    await vm.load(windowStart: early);
    await vm.loadMorePrograms();
    clearInteractions(liveTv);

    final oldBatch = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv)).thenAnswer((_) => oldBatch.future);
    final superseded = vm.recordingChanged();
    await pumpEventQueue();
    final oldRequests =
        verify(() => _guide(liveTv, captureChannelIds: true)).captured;
    expect(oldRequests, hasLength(1));
    expect(oldRequests.single as List<String>, containsAll(['c0', 'c49']));
    when(() => _guide(liveTv)).thenAnswer((inv) async => {
      'Items': [if (_requestedIds(inv).contains('c1')) _program('current', 'c1', start: later)],
    });
    expect(await vm.setWindowStart(later, paging: true), isTrue);
    clearInteractions(liveTv);
    // The first window's reply lands last and must not overwrite the second.
    oldBatch.complete({
      'Items': [_program('stale', 'c1', start: early)],
    });
    await superseded;
    verifyNever(() => _guide(liveTv));

    expect(vm.windowStart, later);
    expect(vm.programsForChannel('c1').single.id, 'current');
  });

  test('failed recording refresh does not cancel a time move during resize', () async {
    final early = DateTime(2026, 9, 11, 10);
    final later = early.add(const Duration(hours: 3));
    const wider = Duration(hours: 5);
    final vm = LiveTvGuideViewModel(
      client,
      initialFilter: (GuideFilter.sports, null),
      now: () => early,
    );
    addTearDown(vm.dispose);
    _stubChannels(liveTv, [_channel('c0')]);
    when(() => _guide(liveTv, category: GuideFilter.sports, start: early))
        .thenAnswer((_) async => {'Items': [_program('early', 'c0', start: early, isSports: true)]});
    await vm.load(windowStart: early);
    expect(vm.filteredChannels.single.id, 'c0');

    final moveReply = Completer<Map<String, dynamic>>();
    var moveReads = 0;
    final laterListings = {'Items': [_program('later', 'c0', start: later, isSports: true)]};
    when(() => _guide(liveTv, category: GuideFilter.sports, start: later))
        .thenAnswer((_) => ++moveReads == 1 ? moveReply.future : Future.value(laterListings));
    final move = vm.setWindowStart(later, paging: true);
    var recordingReads = 0;
    when(() => _guide(liveTv, category: GuideFilter.sports, start: early))
        .thenAnswer((_) async => ++recordingReads == 1
            ? {'Items': 'invalid'}
            : {'Items': [_program('early', 'c0', start: early, isSports: true)]});

    final refresh = vm.recordingChanged();
    final resize = vm.setWindow(wider);
    await refresh;
    expect(recordingReads, 1);
    moveReply.complete(laterListings);
    expect(await move, isTrue);
    await resize;
    expect(vm.windowStart, later);
    expect(vm.guideWindow, wider);
    expect(vm.programsForChannel('c0').single.id, 'later');
  });

  test('changing sort during recording recovery keeps the loaded depth', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client, initialSortBy: ChannelSortBy.number);
    addTearDown(vm.dispose);
    await vm.load();
    await vm.loadMorePrograms();
    expect(vm.programsHighWater, 100);

    final recoveryStarted = Completer<void>();
    final oldPage = Completer<Map<String, dynamic>>();
    final request = RequestOptions(path: '/LiveTv/Programs');
    var requests = 0;
    when(() => _guide(liveTv)).thenAnswer((_) async {
      requests++;
      if (requests == 1) {
        throw DioException.badResponse(
          requestOptions: request,
          statusCode: 400,
          response: Response(requestOptions: request, statusCode: 400),
        );
      }
      if (requests == 2) {
        recoveryStarted.complete();
        return oldPage.future;
      }
      return {'Items': []};
    });
    final recording = vm.recordingChanged();
    await recoveryStarted.future.timeout(const Duration(seconds: 2));
    expect(vm.state, GuideState.loading);

    vm.setSortBy(ChannelSortBy.name);
    oldPage.complete({'Items': []});
    await recording;
    await pumpEventQueue();

    expect(vm.state, GuideState.ready);
    expect(vm.programsHighWater, 100);
    expect(vm.filteredChannels.take(100).every((channel) => vm.hasProgramsFor(channel.id)), isTrue);
    expect(vm.hasProgramsFor(vm.filteredChannels[100].id), isFalse);
    expect(vm.filteredChannels.take(3).map((channel) => channel.id), ['c0', 'c1', 'c10']);
  });

  test('paging during an outage keeps the old window until at least one batch recovers', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    final start = DateTime.utc(2026, 9, 11, 10);
    final visited = <String>{};
    when(() => _guide(liveTv)).thenAnswer((inv) async {
      final ids = _requestedIds(inv);
      visited.addAll(ids);
      return {
        'Items': [
          if (ids.contains('c0')) _program('old', 'c0', start: start),
          if (ids.contains('c100')) _program('old-last-page', 'c100', start: start),
        ],
        if (ids.contains('c50')) 'FailedChannelIds': ids,
      };
    });
    await vm.load(windowStart: start);
    while (vm.hasMorePrograms) {
      final count = visited.length;
      await vm.loadMorePrograms();
      expect(visited.length, greaterThan(count));
      expect(visited.length, lessThanOrEqualTo(120));
    }
    expect(visited, {for (var i = 0; i < 120; i++) 'c$i'});
    expect(vm.loadStateFor('c50'), GuideChannelLoadState.failed);
    expect(vm.programsForChannel('c100').single.id, 'old-last-page');
    final next = vm.windowEnd;
    final end = next.add(vm.guideWindow);
    var offline = true;
    when(() => _guide(liveTv)).thenAnswer((inv) async {
      expect(inv.namedArguments[#startDate], next);
      expect(inv.namedArguments[#endDate], end);
      final ids = _requestedIds(inv);
      if (offline || ids.contains('c50')) throw TimeoutException('tuner offline');
      return {'Items': [for (final id in ids) _program('next-$id', id, start: next)]};
    });
    final revision = vm.failedWindowMoveRevision;
    expect(await vm.setWindowStart(next), isFalse);
    expect(vm.windowStart, start);
    expect(vm.failedWindowMoveRevision, revision + 1);
    expect(vm.programsForChannel('c0').single.id, 'old');
    offline = false;
    expect(await vm.setWindowStart(next), isTrue);
    expect(vm.windowStart, next);
    expect(vm.programsForChannel('c0').single.id, 'next-c0');
    expect(vm.hasProgramsFor('c50'), isFalse);
    expect(vm.programsForChannel('c100').single.id, 'next-c100');
  });

  test('a malformed window move settles both callers and leaves the old listings', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    final start = DateTime.utc(2026, 9, 11, 10);
    when(() => _guide(liveTv)).thenAnswer((_) async => {
      'Items': [_program('old', 'c0', start: start)],
    });
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load(windowStart: start);
    final revision = vm.failedWindowMoveRevision;

    final reply = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv)).thenAnswer((_) => reply.future);
    final moving = vm.setWindowStart(vm.windowEnd);
    final waiting = vm.pendingWindowResult!;
    reply.complete({'Items': 'malformed listings'});

    expect(await moving, isFalse);
    expect(await waiting, isFalse);
    expect(vm.failedWindowMoveRevision, revision + 1);
    expect(vm.windowStart, start);
    expect(vm.programsForChannel('c0').single.id, 'old');
  });

  test('a stale lazy batch cannot merge into a reloaded window', () async {
    _stubChannels(liveTv, [_channel('c1')]);
    final pending = <Completer<Map<String, dynamic>>>[];
    when(() => _guide(liveTv, category: GuideFilter.all)).thenAnswer((_) {
      final completer = Completer<Map<String, dynamic>>();
      pending.add(completer);
      return completer.future;
    });

    final vm = LiveTvGuideViewModel(client);
    final early = DateTime(2026, 9, 9, 20);
    final later = early.add(const Duration(hours: 3));
    final superseded = vm.load(windowStart: early);
    await pumpEventQueue();
    final current = vm.load(windowStart: later);
    await pumpEventQueue();

    expect(pending, hasLength(2));
    pending[1].complete({
      'Items': [_program('current', 'c1', start: later)],
    });
    await current;
    pending[0].complete({
      'Items': [_program('stale', 'c1', start: early)],
    });
    await superseded;

    expect(vm.programsForChannel('c1').map((p) => p.id), ['current']);
    expect(vm.programsHighWater, 1);
  });

  test('targeted replacement leaves unrelated channels untouched', () async {
    _stubChannels(liveTv, [_channel('c0'), _channel('c1')]);

    final start = DateTime(2026, 9, 9, 20);
    void stubGuide(String prefix) {
      when(() => _guide(liveTv, category: GuideFilter.all)).thenAnswer((invocation) async {
        final ids = invocation.namedArguments[#channelIds] as List<String>;
        return {
          'Items': [
            for (final id in ids) _program('$prefix-$id', id, start: start),
          ],
        };
      });
    }

    stubGuide('old');
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    expect(vm.programsForChannel('c0').single.id, 'old-c0');

    stubGuide('new');
    await vm.replacePrograms(
      channelIds: const ['c1'],
      from: start,
      to: start.add(const Duration(hours: 3)),
    );

    expect(vm.programsForChannel('c0').single.id, 'old-c0');
    expect(vm.programsForChannel('c1').single.id, 'new-c1');
    expect(vm.state, GuideState.ready);
  });

  test('a targeted initial load requests only the named channels', () async {
    final channels = List.generate(120, (i) => _channel('c$i'));
    _stubChannels(liveTv, channels);

    final vm = LiveTvGuideViewModel(client);
    await vm.load(initialChannelIds: const ['c7', 'c9']);

    final captured = verify(() => _guide(liveTv, captureChannelIds: true)).captured;
    expect(captured.length, 1);
    expect(captured.single, ['c7', 'c9']);
    // The ordered scroll prefix is untouched by a targeted open.
    expect(vm.programsHighWater, 0);
  });

  test(
    'moving the window replaces loaded rows without a loading state',
    () async {
      _stubChannels(liveTv, [_channel('c0')]);

      final firstStart = DateTime(2026, 9, 9, 20);
      final secondStart = firstStart.add(const Duration(minutes: 30));
      final replacement = Completer<Map<String, dynamic>>();
      var call = 0;
      when(() => _guide(liveTv, category: GuideFilter.all)).thenAnswer((_) {
        call++;
        if (call == 1) {
          return Future.value({
            'Items': [_program('old', 'c0', start: firstStart)],
          });
        }
        return replacement.future;
      });

      final vm = LiveTvGuideViewModel(client);
      await vm.load(windowStart: firstStart);
      final moving = vm.setWindowStart(secondStart);
      await pumpEventQueue();

      expect(vm.state, GuideState.ready);
      expect(vm.windowStart, firstStart);
      expect(vm.programsForChannel('c0').single.id, 'old');

      replacement.complete({
        'Items': [_program('new', 'c0', start: secondStart)],
      });
      expect(await moving, isTrue);
      expect(vm.windowStart, secondStart);
      expect(vm.programsForChannel('c0').single.id, 'new');

      when(() => _guide(liveTv)).thenThrow(Exception('offline'));
      await expectLater(vm.setWindowStart(firstStart), throwsException);
      expect(vm.windowStart, secondStart);
      expect(vm.programsForChannel('c0').single.id, 'new');
    },
  );

  group('program-end boundary refresh', () {
    final base = DateTime(2026, 9, 11, 12);
    late DateTime clock;
    late LiveTvGuideViewModel vm;
    late List<Map<String, dynamic>> items;
    late List<DateTime> requestedFrom;
    late List<DateTime> requestedTo;
    late List<List<String>> requestedChannelIds;
    late bool guideThrows;

    DateTime at(int minutes) => base.add(Duration(minutes: minutes));

    setUp(() {
      clock = base;
      vm = LiveTvGuideViewModel(client, now: () => clock);
      guideThrows = false;
      items = <Map<String, dynamic>>[];
      requestedFrom = <DateTime>[];
      requestedTo = <DateTime>[];
      requestedChannelIds = <List<String>>[];

      _stubChannels(liveTv, [_channel('c0')]);

      when(() => _guide(liveTv, category: GuideFilter.all)).thenAnswer((invocation) async {
        requestedFrom.add(invocation.namedArguments[#startDate] as DateTime);
        requestedTo.add(invocation.namedArguments[#endDate] as DateTime);
        requestedChannelIds.add(_requestedIds(invocation));
        if (guideThrows) throw StateError('guide unavailable');
        return {'Items': List<Map<String, dynamic>>.from(items)};
      });
    });

    tearDown(() => vm.dispose());

    // A retained ended program plus one airing program. The schedule stops at
    // at(30), so a refresh past that boundary genuinely needs extending.
    void seedLapsingSchedule() {
      items = [
        _span('ended', 'c0', at(-90), at(-60)),
        _span('airing', 'c0', at(-60), at(30)),
      ];
    }

    test('the boundary is the next future end, not the retained minimum', () async {
      seedLapsingSchedule();
      await vm.load();
      vm.scheduleBoundaryRefresh();
      // The retained program ended at -60 and must never be selected.
      expect(vm.boundaryDueAt, at(30));
    });

    test(
      'a cached future start promotes without a future-guide reload',
      () async {
        items = [_span('upcoming', 'c0', at(30), at(60))];
        await vm.load(windowStart: at(90), livePosition: false);

        vm.scheduleBoundaryRefresh();
        expect(vm.boundaryDueAt, at(30));

        clock = at(31);
        await vm.handleBoundaryElapsed();

        expect(requestedFrom, hasLength(1));
        expect(vm.boundaryDueAt, at(60));
      },
    );

    test('an elapsed boundary refreshes exactly once, not in a loop', () async {
      seedLapsingSchedule();
      await vm.load();
      vm.scheduleBoundaryRefresh();
      expect(requestedFrom, hasLength(1));

      clock = at(31);
      await vm.handleBoundaryElapsed();
      await pumpEventQueue();

      // The server returns the same retained programs. One request, no storm.
      expect(requestedFrom, hasLength(2));
      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      // Both past boundaries are processed, so neither can be selected again.
      expect(vm.nextBoundaryAt, isNull);
    });

    test('no newer coverage arms the retry delay', () async {
      seedLapsingSchedule();
      await vm.load();
      vm.scheduleBoundaryRefresh();

      clock = at(31);
      await vm.handleBoundaryElapsed();

      expect(
        vm.boundaryDueAt,
        at(31).add(LiveTvGuideViewModel.noNewCoverageRetry),
      );
    });

    test('a cached next program promotes with no request', () async {
      items = [
        _span('ended', 'c0', at(-90), at(-60)),
        _span('airing', 'c0', at(-60), at(30)),
        _span('next', 'c0', at(30), at(90)),
      ];

      await vm.load();
      vm.scheduleBoundaryRefresh();
      expect(requestedFrom, hasLength(1));

      String? lastNotifiedProgram;
      vm.addListener(() => lastNotifiedProgram = vm.nowNextForChannel('c0').now?.id);
      clock = at(31);
      await vm.handleBoundaryElapsed();

      expect(lastNotifiedProgram, 'next');
      expect(requestedFrom, hasLength(1));
      expect(vm.boundaryDueAt, at(90));
    });

    test(
      'boundary refresh preserves the viewport and covers live horizon',
      () async {
        seedLapsingSchedule();

        await vm.load(windowStart: at(-360));
        vm.scheduleBoundaryRefresh();

        clock = at(31);
        items = [...items, _span('next', 'c0', at(30), at(200))];
        await vm.handleBoundaryElapsed();

        expect(requestedFrom.last, vm.windowStart);
        expect(
          requestedTo.last,
          at(31).add(LiveTvGuideViewModel.rollingRefreshHorizon),
        );
        expect(vm.boundaryDueAt, at(200));
      },
    );

    test(
      'rolling refresh reanchors beyond cached coverage in one bounded window',
      () async {
        _stubChannels(liveTv, [_channel('c0'), _channel('c1')]);
        items = [
          _span('old-0', 'c0', at(-60), at(30)),
          _span('old-1', 'c1', at(-60), at(30)),
        ];

        await vm.load();

        // The cache ends before the current clock. Staleness is coverage-based.
        clock = at(45);
        items = [
          _span('new-0', 'c0', at(35), at(90)),
          _span('new-1', 'c1', at(35), at(90)),
        ];
        await vm.refreshCarouselPrograms();

        expect(requestedFrom, hasLength(2));
        expect(requestedChannelIds.last, containsAll(<String>['c0', 'c1']));
        expect(
          requestedFrom.last,
          at(45).subtract(LiveTvGuideViewModel.rollingRefreshLookback),
        );
        expect(
          requestedTo.last,
          at(45).add(LiveTvGuideViewModel.rollingRefreshHorizon),
        );
        expect(vm.programsForChannel('c0').single.id, 'new-0');
        expect(vm.programsForChannel('c1').single.id, 'new-1');
      },
    );

    test('carousel boundary refresh stays bounded after hours of playback', () async {
      vm.usePlaybackLineup([GuideChannel.fromRawItem(_channel('c0'))]);
      seedLapsingSchedule();
      await vm.load(windowStart: at(-30));
      clock = at(600);
      items = [_span('evening', 'c0', at(590), at(630))];
      await vm.refreshCarouselPrograms();

      clock = at(631);
      items = [_span('next', 'c0', at(630), at(700))];
      await vm.handleBoundaryElapsed();

      expect(requestedFrom.last, clock.subtract(LiveTvGuideViewModel.rollingRefreshLookback));
      expect(requestedTo.last, clock.add(LiveTvGuideViewModel.rollingRefreshHorizon));
      expect(vm.nowNextForChannel('c0').now?.id, 'next');
      expect(vm.windowStart, at(-30));
    });

    test('overlapping rolling refresh calls share one request', () async {
      seedLapsingSchedule();
      await vm.load();

      final reply = Completer<Map<String, dynamic>>();
      when(() => _guide(liveTv)).thenAnswer((_) => reply.future);

      final first = vm.refreshCarouselPrograms();
      await pumpEventQueue();
      final second = vm.refreshCarouselPrograms();

      expect(second, same(first));
      verify(() => _guide(liveTv)).called(2);
      reply.complete({
        'Items': [_span('new', 'c0', at(-10), at(90))],
      });
      await Future.wait([first, second]);

      expect(vm.programsForChannel('c0').single.id, 'new');
    });

    test('a superseding replacement rejects a stale rolling reply', () async {
      seedLapsingSchedule();
      await vm.load();

      final pending = <Completer<Map<String, dynamic>>>[];
      when(() => _guide(liveTv)).thenAnswer((_) {
        final reply = Completer<Map<String, dynamic>>();
        pending.add(reply);
        return reply.future;
      });

      vm.scheduleBoundaryRefresh();
      final rolling = vm.refreshCarouselPrograms();
      await pumpEventQueue();
      final replacement = vm.replacePrograms(
        channelIds: const ['c0'],
        from: at(0),
        to: at(90),
      );
      await pumpEventQueue();

      expect(pending, hasLength(2));
      pending[1].complete({
        'Items': [_span('current', 'c0', at(-10), at(90))],
      });
      await replacement;
      pending[0].complete({
        'Items': [_span('stale', 'c0', at(-10), at(60))],
      });
      await rolling;

      expect(vm.programsForChannel('c0').single.id, 'current');
      expect(vm.boundaryDueAt, at(90));
    });

    test('a failed rolling refresh preserves the existing cache', () async {
      seedLapsingSchedule();
      await vm.load();

      guideThrows = true;
      await vm.refreshCarouselPrograms();

      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      expect(vm.boundaryDueAt, clock.add(LiveTvGuideViewModel.failureBackoff));
    });

    test('a malformed rolling refresh retries inside the rolling range', () async {
      seedLapsingSchedule();
      await vm.load();
      final from = clock.subtract(LiveTvGuideViewModel.rollingRefreshLookback);
      final to = clock.add(LiveTvGuideViewModel.rollingRefreshHorizon);
      when(() => _guide(liveTv, start: from, end: to)).thenAnswer((_) async => {
        'Items': 'malformed listings',
      });

      await vm.refreshCarouselPrograms();
      expect(vm.nowNextForChannel('c0').now?.id, 'airing');
      expect(vm.boundaryDueAt, clock.add(LiveTvGuideViewModel.failureBackoff));
      clock = vm.boundaryDueAt!;
      items = [_span('updated', 'c0', at(-60), at(90))];
      await vm.handleBoundaryElapsed();

      expect(requestedFrom.last, clock.subtract(LiveTvGuideViewModel.rollingRefreshLookback));
      expect(requestedTo.last, clock.add(LiveTvGuideViewModel.rollingRefreshHorizon));
      expect(vm.nowNextForChannel('c0').now?.id, 'updated');
    });

    test('a disposed view model ignores a rolling refresh request', () async {
      seedLapsingSchedule();
      final guide = LiveTvGuideViewModel(client, now: () => clock);
      await guide.load();
      clearInteractions(liveTv);

      guide.dispose();
      await guide.refreshCarouselPrograms();

      verifyNever(() => _guide(liveTv));
    });

    test('a failed refresh backs off and keeps the data', () async {
      seedLapsingSchedule();
      await vm.load();
      vm.scheduleBoundaryRefresh();

      clock = at(31);
      guideThrows = true;
      await vm.handleBoundaryElapsed();

      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      expect(vm.boundaryDueAt, at(31).add(LiveTvGuideViewModel.failureBackoff));
    });

    test('a boundary passed while suspended refreshes on resume', () async {
      seedLapsingSchedule();
      await vm.load();
      vm.scheduleBoundaryRefresh();

      // The timer couldn't fire while the app was suspended.
      clock = at(45);
      vm.scheduleBoundaryRefresh();
      await pumpEventQueue();

      expect(requestedFrom, hasLength(2));
    });

    test('an empty schedule arms no timer', () async {
      items = <Map<String, dynamic>>[];

      await vm.load();
      vm.scheduleBoundaryRefresh();

      expect(vm.boundaryDueAt, isNull);
      expect(requestedFrom, hasLength(1));
    });

    test('an all-expired schedule refreshes immediately once', () async {
      items = [_span('expired', 'c0', at(-90), at(-30))];

      await vm.load();

      vm.scheduleBoundaryRefresh();
      await pumpEventQueue();

      expect(requestedFrom, hasLength(2));
      expect(
        vm.boundaryDueAt,
        clock.add(LiveTvGuideViewModel.noNewCoverageRetry),
      );
    });
  });

  group('re-entry and exit', () {
    setUp(() {
      _stubChannels(liveTv, [_channel('c0')]);
    });

    test(
      're-entry with a window over 30 minutes stale forces a reload',
      () async {
        var clock = DateTime(2026, 9, 9, 20);
        final vm = LiveTvGuideViewModel(client, now: () => clock);
        await vm.load();
        clearInteractions(liveTv);

        clock = clock.add(const Duration(minutes: 31));
        await vm.reloadIfStale();

        verify(() => _guide(liveTv, category: GuideFilter.all)).called(1);
        // A forced reload recomputes the window from the current clock.
        expect(vm.windowStart, DateTime(2026, 9, 9, 20));
      },
    );

    test('re-entry within 30 minutes does not reload', () async {
      var clock = DateTime(2026, 9, 9, 20);
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      clearInteractions(liveTv);

      clock = clock.add(const Duration(minutes: 29));
      await vm.reloadIfStale();

      verifyZeroInteractions(liveTv);
    });

    test('exiting a paged-ahead session resets the window to now', () async {
      var clock = DateTime(2026, 9, 9, 20);
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();

      await vm.shiftWindow(const Duration(hours: 6));
      expect(vm.windowStart, DateTime(2026, 9, 9, 26));

      clock = clock.add(const Duration(hours: 2));
      vm.resetWindowOnExit();

      expect(vm.windowStart, DateTime(2026, 9, 9, 22));
      expect(vm.windowEnd, DateTime(2026, 9, 10, 0, 30));
      expect(vm.guideDate, clock);
    });

    test('a reset window is reloaded on the next entry', () async {
      var clock = DateTime(2026, 9, 9, 20);
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      await vm.shiftWindow(const Duration(hours: 3));

      final liveStart = DateTime(2026, 9, 9, 21, 45);
      clock = DateTime(2026, 9, 9, 22);
      vm.resetWindowOnExit(windowStart: liveStart);
      clearInteractions(liveTv);

      await vm.reloadIfStale(windowStart: liveStart);

      verify(() => _guide(liveTv, category: GuideFilter.all, start: liveStart)).called(1);
    });
  });

  group('recording defaults carry the program id', () {
    setUp(() {
      _stubChannels(liveTv, [_channel('c0')]);
      when(() => liveTv.createTimer(any())).thenAnswer((_) async {});
    });

    test(
      'toggleProgramRecording creates a timer for the program\'s own id',
      () async {
        final vm = LiveTvGuideViewModel(client);
        await vm.load();

        final program = GuideProgram(
          id: 'program-42',
          channelId: 'c0',
          name: 'Test',
          startDate: DateTime(2026, 9, 9, 20),
          endDate: DateTime(2026, 9, 9, 21),
          rawData: const {},
        );
        await vm.toggleProgramRecording(program);

        verify(() => liveTv.createTimer('program-42')).called(1);
      },
    );
  });

  test(
    'favoriting re-sorts only when the sort reads the favorite flag',
    () async {
      final channels = [
        {'Id': 'c1', 'Name': 'Ch 1', 'ChannelNumber': '1'},
        {'Id': 'c2', 'Name': 'Ch 2', 'ChannelNumber': '2'},
        {'Id': 'c3', 'Name': 'Ch 3', 'ChannelNumber': '3'},
      ];
      _stubChannels(liveTv, channels);
      final userLibrary = _MockUserLibraryApi();
      when(() => client.userLibraryApi).thenReturn(userLibrary);
      when(() => userLibrary.markFavorite(any())).thenAnswer((_) async {});

      final byNumber = LiveTvGuideViewModel(
        client,
        initialSortBy: ChannelSortBy.number,
      );
      await byNumber.load();
      await byNumber.toggleChannelFavorite('c3');
      expect(byNumber.filteredChannels.map((c) => c.id), ['c1', 'c2', 'c3']);

      userDataSync.reset();
      final favoritesFirst = LiveTvGuideViewModel(
        client,
        initialSortBy: ChannelSortBy.favoritesFirst,
      );
      await favoritesFirst.load();
      await favoritesFirst.toggleChannelFavorite('c3');
      expect(favoritesFirst.filteredChannels.map((c) => c.id), [
        'c3',
        'c1',
        'c2',
      ]);
    },
  );

  test('a channel number search keeps the All Channels or Favorites surfing lineup', () async {
    _stubChannels(liveTv, [
      for (final id in ['1', '2', '3'])
        {..._channel(id, number: '10$id'), 'UserData': {'IsFavorite': id != '2'}},
    ]);
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    vm.setChannelQuery('103');
    expect(vm.filteredChannels.single.id, '3');
    expect(vm.surfingChannels.map((c) => c.id), ['1', '2', '3']);
    vm.setFilter(GuideFilter.favorites);
    expect(vm.filteredChannels.single.id, '3');
    expect(vm.surfingChannels.map((c) => c.id), ['1', '3']);
  });

  test('channel favorites follow user-data updates and the favorites filter', () async {
    _stubChannels(liveTv, [_channel('c1'), _channel('c2')]);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    expect(vm.filteredChannels, isEmpty);

    userDataSync.publish(serverChannelKey(client.baseUrl, 'c2'), {'IsFavorite': true});
    vm.syncChannelUserData();
    expect(vm.filteredChannels.map((channel) => channel.id), ['c2']);
    userDataSync.publish(serverChannelKey(client.baseUrl, 'c2'), {'IsFavorite': false});
    vm.syncChannelUserData();
    expect(vm.filteredChannels, isEmpty);
    vm.dispose();
  });


  test('a favorite added during a time move gets the new listings', () async {
    final early = DateTime(2026, 9, 11, 10);
    final later = early.add(const Duration(minutes: 30));
    _stubChannels(liveTv, List.generate(51, (i) => _channel('c$i', number: '$i')));
    final vm = LiveTvGuideViewModel(client, initialSortBy: ChannelSortBy.number);
    addTearDown(vm.dispose);
    await vm.load(windowStart: early);
    vm.setFilter(GuideFilter.favorites);
    userDataSync.publish(serverChannelKey(client.baseUrl, 'c0'), {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();
    expect(vm.hasProgramsFor('c0'), isTrue);
    expect(vm.hasProgramsFor('c50'), isFalse);

    final reply = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv)).thenAnswer((invocation) async {
      final ids = _requestedIds(invocation);
      final start = invocation.namedArguments[#startDate] as DateTime;
      if (ids.contains('c0')) return reply.future;
      return {'Items': [_program('new-favorite', 'c50', start: start)]};
    });

    final move = vm.setWindowStart(later);
    await pumpEventQueue();
    userDataSync.publish(serverChannelKey(client.baseUrl, 'c50'), {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();
    reply.complete({'Items': [_program('new-time', 'c0', start: later)]});
    await move;
    await pumpEventQueue();

    expect(vm.windowStart, later);
    expect(vm.filteredChannels.map((channel) => channel.id), ['c0', 'c50']);
    final programs = vm.programsForChannel('c50');
    expect(programs.map((program) => program.id), ['new-favorite']);
    expect(programs.single.startDate, later);
  });

  test('a channel favorited under the favorites filter gets its programs', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    expect(vm.hasProgramsFor('c110'), isFalse);
    when(() => _guide(liveTv)).thenAnswer((call) async => {
      'Items': [
        if (_requestedIds(call).contains('c110')) _program('favorite-listing', 'c110'),
      ],
    });
    clearInteractions(liveTv);

    userDataSync.publish(serverChannelKey(client.baseUrl, 'c110'), {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();
    expect(verify(() => _guide(liveTv, captureChannelIds: true)).captured, [['c110']]);
    expect(vm.programsForChannel('c110').single.id, 'favorite-listing');
  });

  testWidgets('recording refresh waits for the automatic carousel retry', (tester) async {
    final now = DateTime(2026, 9, 11, 10);
    final lineup = List.generate(20, (i) => GuideChannel.fromRawItem(_channel('c$i')));
    final vm = LiveTvGuideViewModel(client, now: () => now);
    final prewarm = ChannelCarouselPrewarm(client, now: () => now, viewModelFactory: (_) => vm);
    final retry = Completer<Map<String, dynamic>>();
    final recording = Completer<Map<String, dynamic>>();
    var stationReads = 0;
    var recordingReads = 0;
    List<String>? recordingTargets;
    var recordingChanged = false;
    when(() => _guide(liveTv)).thenAnswer((invocation) async {
      final ids = _requestedIds(invocation);
      if (recordingChanged && ids.contains('c0')) {
        recordingTargets = ids;
        recordingReads++;
        return recording.future;
      }
      if (ids.contains('c10')) {
        if (++stationReads == 1) return {'Items': [], 'FailedChannelIds': ['c10']};
        return retry.future;
      }
      return {'Items': [_program('warm', 'c0', start: now)]};
    });

    try {
      prewarm.tuned(lineup, 'c0');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump();
      await prewarm.ensureVisibleChannels(['c10']);
      expect(vm.loadStateFor('c10'), GuideChannelLoadState.failed);

      await tester.pump(ChannelCarouselPrewarm.failedListingsRetryDelay);
      await tester.pump();
      expect(stationReads, 2);
      recordingChanged = true;
      notifyLiveTvRecordingsChanged();
      await tester.pump();
      expect(recordingReads, 0);

      final recovered = _program('recovered', 'c10', start: now);
      retry.complete({'Items': [recovered]});
      await tester.pump();
      expect(vm.programsForChannel('c10').single.id, 'recovered');
      expect(recordingReads, 1);
      expect(recordingTargets, contains('c10'));

      recording.complete({'Items': [{...recovered, 'TimerId': 'recording'}]});
      await tester.pump();
      expect(stationReads, 2);
      expect(vm.programsForChannel('c10').single.hasTimer, isTrue);
    } finally {
      prewarm.dispose();
    }
  });
  test('overlapping program requests fetch a channel once', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    final reply = Completer<Map<String, dynamic>>();
    final requested = <String>[];
    when(() => _guide(liveTv)).thenAnswer((inv) {
      requested.addAll(_requestedIds(inv));
      return reply.future;
    });

    final first = vm.ensureProgramsForChannels(['c110']);
    final second = vm.ensureProgramsForChannels(['c110']);
    reply.complete({
      'Items': [_program('p', 'c110')],
    });
    await Future.wait([first, second]);

    expect(requested, ['c110']);
    expect(vm.programsForChannel('c110').map((p) => p.id), ['p']);
    vm.dispose();
  });

  test('a failed favorite program request is asked again later', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    when(() => _guide(liveTv)).thenThrow(Exception('offline'));

    clearInteractions(liveTv);
    userDataSync.publish(serverChannelKey(client.baseUrl, 'c110'), {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();
    expect(verify(() => _guide(liveTv, captureChannelIds: true)).captured, [['c110']]);
    expect(vm.hasProgramsFor('c110'), isFalse);

    clearInteractions(liveTv);
    when(() => _guide(liveTv)).thenAnswer((_) async => {
      'Items': [_program('recovered-c110', 'c110')],
    });
    await vm.ensureProgramsForChannels(['c110']);
    expect(verify(() => _guide(liveTv, captureChannelIds: true)).captured, [['c110']]);
    expect(vm.programsForChannel('c110').single.id, 'recovered-c110');
    vm.dispose();
  });

  test('a replacement playback lineup starts paging at the first missing channel', () async {
    _stubChannels(liveTv, [_channel('kept'), _channel('old')]);
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    expect(vm.programsHighWater, 2);

    vm.usePlaybackLineup([
      GuideChannel.fromRawItem(_channel('new')),
      vm.playbackChannels.firstWhere((c) => c.id == 'kept'),
    ]);
    expect(vm.programsHighWater, 0);
    clearInteractions(liveTv);
    when(() => _guide(liveTv)).thenAnswer((call) async => {
      'Items': [
        if (_requestedIds(call).contains('new')) _program('new-show', 'new'),
      ],
    });
    await vm.loadMorePrograms();
    expect(verify(() => _guide(liveTv, captureChannelIds: true)).captured, [['new']]);
    expect(vm.programsForChannel('new').single.id, 'new-show');
    expect(vm.programsHighWater, 2);
  });

  test('a favorite-only reorder keeps listings access denied', () async {
    stubNumberedChannels(2);
    final request = RequestOptions(path: '/LiveTv/Programs');
    when(() => _guide(liveTv)).thenThrow(DioException.badResponse(
      requestOptions: request,
      statusCode: 403,
      response: Response(requestOptions: request, statusCode: 403),
    ));
    final vm = LiveTvGuideViewModel(client, initialSortBy: ChannelSortBy.favoritesFirst);
    addTearDown(vm.dispose);
    await vm.load();
    expect(vm.listingsAccessDenied, isTrue);
    clearInteractions(liveTv);

    userDataSync.publish(serverChannelKey(client.baseUrl, 'c1'), {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();

    expect(vm.filteredChannels.map((channel) => channel.id), ['c1', 'c0']);
    expect(vm.listingsAccessDenied, isTrue);
    expect(vm.state, GuideState.error);
    verifyNever(() => _guide(liveTv));
  });

  test('a stale carousel retry cannot deny listings on a newer page', () async {
    final vm = LiveTvGuideViewModel(
      client,
      initialSortBy: ChannelSortBy.favoritesFirst,
    );
    addTearDown(vm.dispose);
    vm.usePlaybackLineup([
      for (final id in ['c0', 'c1'])
        GuideChannel.fromRawItem(withServerChannelKey(client, _channel(id))),
    ]);
    await vm.load(initialChannelIds: ['c0']);
    expect(vm.state, GuideState.ready);

    final firstAttempt = Completer<void>();
    final request = RequestOptions(path: '/LiveTv/Programs');
    var requests = 0;
    when(() => _guide(liveTv)).thenAnswer((_) async {
      requests++;
      if (requests == 1) {
        firstAttempt.complete();
        throw DioException(
          requestOptions: request,
          type: DioExceptionType.connectionTimeout,
        );
      }
      if (requests == 2) {
        throw DioException.badResponse(
          requestOptions: request,
          statusCode: 403,
          response: Response(requestOptions: request, statusCode: 403),
        );
      }
      return {'Items': [_program('current-listing', 'c1')]};
    });

    final staleRead = expectLater(
      vm.ensureProgramsForChannels(['c1']),
      throwsA(isA<DioException>()),
    );
    await firstAttempt.future;
    userDataSync.publish(serverChannelKey(client.baseUrl, 'c0'), {'IsFavorite': true});
    vm.syncChannelUserData();
    expect(vm.channelForId('c0')?.isFavorite, isTrue);
    await staleRead;

    expect(requests, 2);
    expect(vm.listingsAccessDenied, isFalse);
    expect(vm.state, GuideState.ready);
    await vm.ensureProgramsForChannels(['c1']);
    expect(vm.programsForChannel('c1').single.id, 'current-listing');
  });

  testWidgets('the same station tune retries an initial listings denial', (tester) async {
    final now = DateTime(2026, 9, 11, 10);
    final station = _channel('c0');
    final channels = [GuideChannel.fromRawItem(station)];
    final vm = LiveTvGuideViewModel(client, now: () => now);
    final prewarm = ChannelCarouselPrewarm(client, now: () => now, viewModelFactory: (_) => vm);
    final request = RequestOptions();
    var denied = true;
    var reads = 0;
    when(() => _guide(liveTv)).thenAnswer((_) async {
      reads++;
      if (denied) {
        throw DioException.badResponse(
          requestOptions: request,
          statusCode: 403,
          response: Response(requestOptions: request, statusCode: 403),
        );
      }
      return {'Items': [_program('listing', 'c0', start: now)]};
    });
    try {
      prewarm.tuned(channels, 'c0');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump();
      expect(reads, 1);
      expect(vm.state, GuideState.error);
      denied = false;
      prewarm.tuned(channels, 'c0', tuneSucceeded: false);
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump();
      expect(reads, 1);
      prewarm.tuned(channels, 'c0');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump();
      expect(reads, 2);
      expect(vm.programsForChannel('c0').single.id, 'listing');
    } finally {
      prewarm.dispose();
    }
  });


  test('an hourly carousel refresh waits for a new tune after listings are denied', () async {
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    vm.usePlaybackLineup([
      for (final id in ['c0', 'c1']) GuideChannel.fromRawItem(_channel(id)),
    ]);
    await vm.load(initialChannelIds: ['c0']);

    final request = RequestOptions(path: '/LiveTv/Programs');
    when(() => _guide(liveTv)).thenThrow(DioException.badResponse(
      requestOptions: request,
      statusCode: 403,
      response: Response(requestOptions: request, statusCode: 403),
    ));
    await expectLater(vm.ensureProgramsForChannels(['c1']), throwsA(isA<DioException>()));
    expect(vm.listingsAccessDenied, isTrue);
    expect(vm.hasProgramsFor('c0'), isTrue);

    clearInteractions(liveTv);
    await vm.refreshCarouselPrograms();
    verifyNever(() => _guide(liveTv));
    expect(vm.hasProgramsFor('c0'), isTrue);

    when(() => _guide(liveTv)).thenAnswer((_) async => {'Items': [_program('new-tune', 'c1')]});
    await vm.load(initialChannelIds: ['c1']);
    expect(vm.listingsAccessDenied, isFalse);
    expect(vm.programsForChannel('c1').single.id, 'new-tune');
  });

  test('a later ordinary guide page with a malformed title can be retried', () async {
    stubNumberedChannels(51);
    final now = DateTime(2026, 9, 11, 10);
    var malformed = true;
    when(() => _guide(liveTv)).thenAnswer((call) async => {
      'Items': [
        for (final id in _requestedIds(call))
          {
            ..._program('p-$id', id, start: now),
            if (malformed && id == 'c50') 'Name': 42,
          },
      ],
    });
    final vm = LiveTvGuideViewModel(client, now: () => now);
    addTearDown(vm.dispose);
    await vm.load(windowStart: now);
    expect(vm.programsHighWater, 50);
    expect(vm.programsForChannel('c0').single.id, 'p-c0');

    await vm.loadMorePrograms();

    expect(vm.state, GuideState.ready);
    expect(vm.loadStateFor('c50'), GuideChannelLoadState.failed);
    expect(vm.programsForChannel('c0').single.id, 'p-c0');

    malformed = false;
    await vm.retryFailedPrograms();

    expect(vm.loadStateFor('c50'), GuideChannelLoadState.loaded);
    expect(vm.programsForChannel('c50').single.id, 'p-c50');
  });

  test('a lazy batch waits on a request already out and retries it', () async {
    stubNumberedChannels(120);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    expect(vm.programsHighWater, 50);

    final calls =
        <({List<String> ids, Completer<Map<String, dynamic>> reply})>[];
    when(() => _guide(liveTv)).thenAnswer((inv) {
      final reply = Completer<Map<String, dynamic>>();
      calls.add((ids: _requestedIds(inv), reply: reply));
      return reply.future;
    });
    final favorite = vm.ensureProgramsForChannels(['c60']);
    final lazy = vm.loadMorePrograms();
    await pumpEventQueue();
    expect(calls, hasLength(2));
    expect(calls[1].ids, isNot(contains('c60')));

    calls[1].reply.complete({'Items': <dynamic>[]});
    calls[0].reply.completeError(Exception('offline'));
    await expectLater(favorite, throwsException);
    await lazy;
    expect(vm.hasProgramsFor('c60'), isFalse);
    expect(vm.programsHighWater, 50);

    final retry = vm.loadMorePrograms();
    await pumpEventQueue();
    expect(calls.last.ids, ['c60']);
    calls.last.reply.complete({'Items': <dynamic>[]});
    await retry;
    expect(vm.hasProgramsFor('c60'), isTrue);
    expect(vm.programsHighWater, 100);
    vm.dispose();
  });

  test('a joined listings batch cannot start its next chunk after a user switch', () async {
    stubNumberedChannels(101);
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    clearInteractions(liveTv);
    final reply = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv)).thenAnswer((_) => reply.future);
    final firstChunk = [for (var i = 50; i < 100; i++) 'c$i'];
    final pending = vm.ensureProgramsForChannels(firstChunk);
    final joining = vm.ensureProgramsForChannels([...firstChunk, 'c100']);
    await pumpEventQueue();
    expect(verify(() => _guide(liveTv, captureChannelIds: true)).captured, [firstChunk]);
    clearInteractions(liveTv);

    userDataSync.reset();
    reply.complete({'Items': []});
    await Future.wait([pending, joining]);

    verifyNever(() => _guide(liveTv));
    expect(vm.hasProgramsFor('c100'), isFalse);
  });

  test('switching users during the first category read drops the previous grid', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    when(() => _guide(liveTv, category: GuideFilter.all)).thenAnswer((_) async => {
      'Items': [_program('old', 'c0')],
    });
    final categoryReply = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer((_) => categoryReply.future);
    final vm = LiveTvGuideViewModel(client, initialFilter: (GuideFilter.sports, null));
    addTearDown(vm.dispose);
    final loading = vm.load();
    await pumpEventQueue();
    expect(vm.unfilteredProgramsForChannel('c0').single.id, 'old');

    userDataSync.reset();
    categoryReply.complete({'Items': [_program('old-sports', 'c0', isSports: true)]});
    await loading;

    expect(vm.filter, GuideFilter.all);
    expect(vm.playbackChannels, isEmpty);
    expect(vm.unfilteredProgramsForChannel('c0'), isEmpty);
  });

  test('a full listings recovery cannot publish after a user switch', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    when(() => _guide(liveTv)).thenThrow(StateError('invalid listings'));
    final vm = LiveTvGuideViewModel(client);
    addTearDown(vm.dispose);
    await vm.load();
    expect(vm.state, GuideState.error);
    expect(vm.playbackChannels.single.id, 'c0');

    final reply = Completer<Map<String, dynamic>>();
    when(() => _guide(liveTv)).thenAnswer((_) => reply.future);
    final recovering = vm.recordingChanged();
    await pumpEventQueue();
    expect(vm.state, GuideState.loading);
    userDataSync.reset();
    reply.complete({'Items': [_program('previous-account', 'c0')]});
    await recovering;

    expect(vm.playbackChannels, isEmpty);
    expect(vm.unfilteredProgramsForChannel('c0'), isEmpty);
    expect(vm.state, GuideState.ready);
  });

  test('a lineup from before a user switch is dropped and reloaded on entry', () async {
    final reply = Completer<Map<String, dynamic>>();
    when(() => _channelsRequest(liveTv)).thenAnswer((_) => reply.future);
    final vm = LiveTvGuideViewModel(client, now: () => DateTime(2026, 9, 11, 10, 10));
    final loading = vm.load();
    await pumpEventQueue();

    userDataSync.reset();
    reply.complete({
      'Items': [
        {
          ..._channel('c1'),
          'UserData': {'IsFavorite': true},
        },
      ],
    });
    await loading;

    expect(userDataSync.favoriteFor(serverChannelKey(client.baseUrl, 'c1')), isNull);
    expect(userDataSync.favoriteFor('c1'), isNull);
    expect(vm.state, GuideState.ready);
    expect(vm.playbackChannels, isEmpty);
    _stubChannels(liveTv, [_channel('new')]);
    await vm.reloadIfStale();
    expect(vm.filteredChannels.map((channel) => channel.id), ['new']);
    vm.dispose();
  });

  group('category filters', () {

    test('Sports Retry waits for the new window and reads only its missing row', () async {
      const sports = GuideFilter.sports;
      stubNumberedChannels(2);
      when(() => _guide(liveTv, category: sports)).thenAnswer((_) async => {
        'Items': [_program('old-window', 'c0', isSports: true)],
        'FailedChannelIds': ['c1'],
      });
      final vm = await loadFilter(sports);
      expect(vm.hasFailedCategoryListings, isTrue);
      final start = vm.windowStart;
      final next = vm.windowEnd;
      final target = Completer<Map<String, dynamic>>();
      final reads = <List<String>>[];
      when(() => _guide(liveTv, category: sports, start: next))
          .thenAnswer((call) async {
        reads.add(_requestedIds(call));
        if (reads.length == 1) return target.future;
        return {
          'Items': [_program('recovered', 'c0', start: next, isSports: true)],
          if (reads.last.contains('c1')) 'FailedChannelIds': ['c1'],
        };
      });
      clearInteractions(liveTv);

      final move = vm.setWindowStart(next);
      await pumpEventQueue();
      expect(reads, [['c0', 'c1']]);
      final retry = vm.retryFailedCategoryListings();
      await pumpEventQueue();
      verifyNever(() => _guide(liveTv, category: sports, start: start));
      target.complete({
        'Items': [_program('new-window', 'c1', start: next, isSports: true)],
        'FailedChannelIds': ['c0'],
      });
      expect(await move, isTrue);
      await retry;
      expect(reads, [['c0', 'c1'], ['c0']]);
      expect(vm.programsForChannel('c0').single.id, 'recovered');
      expect(vm.programsForChannel('c1').single.id, 'new-window');
      expect(vm.hasFailedCategoryListings, isFalse);
    });

    test('Sports time paging refreshes the surfing lineup while a search narrows the display', () async {
      const sports = GuideFilter.sports;
      final start = DateTime.utc(2026, 9, 11, 10);
      _stubChannels(liveTv, [
        {..._channel('fox', number: '1'), 'Name': 'FOX'},
        {..._channel('espn', number: '2'), 'Name': 'ESPN'},
      ]);
      when(() => _guide(liveTv, category: sports)).thenAnswer((call) async => {
        'Items': [
          if (_requestedIds(call).contains('fox')) _program('early-fox', 'fox', start: start, isSports: true),
        ],
      });
      final vm = await loadFilter(sports, start: start);
      vm.setChannelQuery('FOX');
      await pumpEventQueue();
      expect(vm.surfingChannels.map((channel) => channel.id), ['fox']);

      final target = vm.windowEnd;
      var foxFailed = true;
      final requests = <List<String>>[];
      when(() => _guide(liveTv, category: sports, start: target)).thenAnswer((call) async {
        final ids = _requestedIds(call);
        requests.add(ids);
        if (foxFailed && ids.contains('fox')) {
          return {'Items': [], 'FailedChannelIds': ['fox']};
        }
        return {
          'Items': [
            for (final id in ids) _program('late-$id', id, start: target, isSports: true),
          ],
        };
      });
      expect(await vm.setWindowStart(target), isFalse);
      expect(vm.windowStart, start);
      expect(vm.programsForChannel('fox').single.id, 'early-fox');
      expect(requests, [['fox'], ['espn']]);

      foxFailed = false;
      requests.clear();
      expect(await vm.setWindowStart(target), isTrue);

      expect(vm.filteredChannels.map((channel) => channel.id), ['fox']);
      expect(vm.surfingChannels.map((channel) => channel.id), ['fox', 'espn']);
      expect(requests, [['fox'], ['espn']]);
    });

    test('a category chip walks the lineup in flagged batches', () async {
      stubNumberedChannels(120);
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer(
        (inv) async => {
          'Items': [
            for (final id in _requestedIds(inv))
              if (const {'c110', 'c7', 'c60'}.contains(id))
                _program('p-$id', id, isSports: true),
            _program('p4', 'c8', isKids: true),
          ],
        },
      );

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      expect(vm.programsHighWater, 50);

      vm.setFilter(GuideFilter.sports);
      expect(vm.state, GuideState.loading);
      await Future<void>.delayed(Duration.zero);
      expect(vm.state, GuideState.ready);

      final captured = verify(
        () => _guide(
          liveTv,
          category: GuideFilter.sports,
          captureChannelIds: true,
        ),
      ).captured;
      expect((captured.single as List).length, 120);
      expect(vm.filteredChannels.map((c) => c.id), ['c7', 'c60', 'c110']);
      expect(vm.hasProgramsFor('c110'), isTrue);
      expect(vm.programsForChannel('c110').single.id, 'p-c110');
      expect(vm.programsHighWater, 3);
      expect(vm.hasMorePrograms, isFalse);
    });

    test('scrolling a category pulls the next batch of channels', () async {
      stubNumberedChannels(500);
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer(
        _serverFiltered((id) => int.parse(id.substring(1)) % 10 == 0),
      );

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.sports);
      await Future<void>.delayed(Duration.zero);

      expect(vm.filteredChannels.length, 40);
      expect(vm.filteredChannels.first.id, 'c0');
      expect(vm.filteredChannels.last.id, 'c390');
      expect(vm.programsHighWater, 40);
      expect(vm.hasMorePrograms, isTrue);

      await vm.loadMorePrograms();
      expect(vm.filteredChannels.length, 50);
      expect(vm.filteredChannels.last.id, 'c490');
      expect(vm.hasMorePrograms, isFalse);
      await vm.loadMorePrograms();
      expect(vm.filteredChannels.length, 50);
      verify(() => _guide(liveTv, category: GuideFilter.sports)).called(3);
    });

    test(
      're-sorting keeps category rows and requests only unseen channels',
      () async {
        stubNumberedChannels(500);
        when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer(
          _serverFiltered((id) => int.parse(id.substring(1)) % 10 == 0),
        );

        final vm = LiveTvGuideViewModel(client);
        await vm.load();
        vm.setFilter(GuideFilter.sports);
        await Future<void>.delayed(Duration.zero);
        expect(vm.filteredChannels.length, 40);
        clearInteractions(liveTv);

        vm.setSortBy(ChannelSortBy.name);
        await Future<void>.delayed(Duration.zero);

        expect(vm.filteredChannels.length, 50);
        expect(vm.filteredChannels.first.name, 'Ch c0');
        expect(vm.hasMorePrograms, isFalse);
        final captured = verify(
          () => _guide(
            liveTv,
            category: GuideFilter.sports,
            captureChannelIds: true,
          ),
        ).captured;
        final requested = captured.expand((ids) => ids as List<String>).toSet();
        expect(requested.length, 100);
        expect(
          requested.every((id) => int.parse(id.substring(1)) >= 400),
          isTrue,
        );
      },
    );

    test('recording recovery refetches a category station loaded outside the scroll page', () async {
      stubNumberedChannels(401);
      var listing = 'before';
      var malformedRefresh = false;
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer((call) async {
        final matches = _requestedIds(call).where((id) =>
            int.parse(id.substring(1)) < 24 || id == 'c400');
        if (malformedRefresh) {
          malformedRefresh = false;
          return {'Items': [{..._program('malformed', 'c0', isSports: true), 'Name': 5}]};
        }
        return {'Items': [for (final id in matches) _program('$listing-$id', id, isSports: true)]};
      });
      final vm = LiveTvGuideViewModel(client);
      addTearDown(vm.dispose);
      await vm.load();
      vm.setFilter(GuideFilter.sports);
      await pumpEventQueue();
      expect(vm.filteredChannels.last.id, 'c23');
      expect(await vm.ensureCategoryChannel('c400'), isTrue);
      expect(vm.programsForChannel('c400').single.id, 'before-c400');

      malformedRefresh = true;
      listing = 'recovered';
      await vm.recordingChanged();
      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel('c400').single.id, 'recovered-c400');
    });

    test('a stale category lookup denial preserves a newer confirmed match', () async {
      stubNumberedChannels(450);
      when(() => _guide(liveTv, category: GuideFilter.sports))
          .thenAnswer(_serverFiltered((_) => true));
      final vm = LiveTvGuideViewModel(client, initialFilter: (GuideFilter.sports, null));
      addTearDown(vm.dispose);
      await vm.load();
      expect(vm.programsForChannel('c400'), isEmpty);

      final denied = Completer<Map<String, dynamic>>();
      var reads = 0;
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer((invocation) async {
        expect(_requestedIds(invocation), ['c400']);
        return ++reads == 1
            ? denied.future
            : {'Items': [_program('confirmed', 'c400', isSports: true)]};
      });
      final older = vm.ensureCategoryChannel('c400');
      final olderResult = expectLater(older, completion(isTrue));
      expect(await vm.ensureCategoryChannel('c400'), isTrue);

      final request = RequestOptions(path: '/LiveTv/Programs');
      final denial = DioException.badResponse(
        requestOptions: request,
        statusCode: 403,
        response: Response(requestOptions: request, statusCode: 403),
      );
      denied.completeError(denial);
      await olderResult;
      expect(vm.listingsAccessDenied, isFalse);
      expect(vm.programsForChannel('c400').single.id, 'confirmed');
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenThrow(denial);
      await expectLater(vm.ensureCategoryChannel('c401'), throwsA(same(denial)));
      expect(vm.listingsAccessDenied, isTrue);
    });
    test('category Retry revisits failed rows before unread stations after paging', () async {
      stubNumberedChannels(601);
      final early = DateTime(2026, 9, 11, 10);
      final later = early.add(const Duration(minutes: 30));
      final requested = <List<String>>[];
      var retrying = false;
      when(() => _guide(liveTv, category: GuideFilter.sports, start: later)).thenAnswer((call) async {
        final ids = _requestedIds(call);
        requested.add(ids);
        if (!retrying && ids.any((id) => int.parse(id.substring(1)) >= 200)) {
          throw TimeoutException('listings timed out');
        }
        return {'Items': [
          if (retrying && ids.contains('c200'))
            _program('recovered', 'c200', start: later, isSports: true),
        ]};
      });

      final vm = LiveTvGuideViewModel(client, initialFilter: (GuideFilter.sports, null));
      addTearDown(vm.dispose);
      await vm.load(windowStart: early);
      expect(await vm.setWindowStart(later), isTrue);
      expect(vm.filteredChannels, isEmpty);
      expect(vm.hasMorePrograms, isTrue);
      expect(vm.hasFailedCategoryListings, isTrue);
      expect(requested.expand((ids) => ids), isNot(contains('c600')));

      retrying = true;
      requested.clear();
      vm.setFilter(GuideFilter.sports);
      await pumpEventQueue();
      expect(requested.first, contains('c200'));
      expect(vm.programsForChannel('c200').single.id, 'recovered');
    });
    test('category Retry can reach unchecked stations beyond two failed batches', () async {
      stubNumberedChannels(450);
      final requested = <List<String>>[];
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer((call) async {
        final ids = _requestedIds(call);
        requested.add(ids);
        if (ids.any((id) => int.parse(id.substring(1)) < 400)) {
          throw TimeoutException('listings timed out');
        }
        return {'Items': [for (final id in ids) _program('show-$id', id, isSports: true)]};
      });
      final vm = LiveTvGuideViewModel(client, initialFilter: (GuideFilter.sports, null));
      addTearDown(vm.dispose);
      await vm.load();
      expect(vm.hasFailedCategoryListings, isTrue);
      expect(vm.filteredChannels, isEmpty);

      requested.clear();
      vm.setFilter(GuideFilter.sports);
      await pumpEventQueue();
      expect(vm.filteredChannels, isEmpty);
      expect(requested.any((ids) => ids.contains('c200')), isTrue);

      requested.clear();
      vm.setFilter(GuideFilter.sports);
      await pumpEventQueue();
      expect(requested, [[for (var i = 400; i < 450; i++) 'c$i']]);
      expect(vm.filteredChannels.first.id, 'c400');
      expect(vm.hasFailedCategoryListings, isTrue);
    });

    test('a partial category retry timeout stops the walk', () async {
      stubNumberedChannels(450);
      final requested = <List<String>>[];
      when(() => _guide(liveTv, category: GuideFilter.sports)).thenAnswer((call) async {
        final ids = _requestedIds(call);
        requested.add(ids);
        if (requested.length == 1) {
          return {'Items': [_program('first', 'c0', isSports: true)], 'FailedChannelIds': ['c1']};
        }
        if (requested.length == 2) throw TimeoutException('retry timed out');
        return {'Items': [for (final id in ids) _program('show-$id', id, isSports: true)]};
      });
      final vm = LiveTvGuideViewModel(client, initialFilter: (GuideFilter.sports, null));
      addTearDown(vm.dispose);
      await vm.load();
      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.single.id, 'c0');
      expect(requested, [[for (var i = 0; i < 200; i++) 'c$i'], ['c1']]);
      expect(vm.hasFailedCategoryListings, isTrue);
      expect(vm.hasMorePrograms, isTrue);

      await vm.retryFailedCategoryListings();
      expect(vm.programsForChannel('c1').single.id, 'show-c1');
      expect(vm.hasFailedCategoryListings, isFalse);
    });

    test('a sparse category keeps walking until it finds rows', () async {
      stubNumberedChannels(1000);
      when(() => _guide(liveTv, category: GuideFilter.sports))
          .thenAnswer(_serverFiltered((id) => id == 'c999'));

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.sports);
      await Future<void>.delayed(Duration.zero);

      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.map((c) => c.id), ['c999']);
      expect(vm.hasMorePrograms, isFalse);
      verify(() => _guide(liveTv, category: GuideFilter.sports)).called(5);
    });

    test('premiere has no server flag, so it matches client-side', () async {
      stubNumberedChannels(120);
      when(() => _guide(liveTv, category: GuideFilter.premiere)).thenAnswer(
        (inv) async => {
          'Items': [
            for (final id in _requestedIds(inv))
              _program('p-$id', id, isPremiere: id == 'c100'),
          ],
        },
      );

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.premiere);
      await Future<void>.delayed(Duration.zero);

      expect(vm.filteredChannels.map((c) => c.id), ['c100']);
      expect(vm.programsForChannel('c100').single.id, 'p-c100');
      expect(vm.hasMorePrograms, isFalse);
    });

    test('switching chips drops a stale in-flight category response', () async {
      _stubChannels(liveTv, List.generate(10, (i) => _channel('c$i')));
      final sports = Completer<Map<String, dynamic>>();
      when(() => _guide(liveTv, category: GuideFilter.sports))
          .thenAnswer((_) => sports.future);
      when(() => _guide(liveTv, category: GuideFilter.kids)).thenAnswer(
        (_) async => {
          'Items': [_program('k1', 'c3', isKids: true)],
        },
      );

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.sports);
      vm.setFilter(GuideFilter.kids);
      await Future<void>.delayed(Duration.zero);
      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.map((c) => c.id), ['c3']);

      sports.complete({
        'Items': [_program('s1', 'c1', isSports: true)],
      });
      await Future<void>.delayed(Duration.zero);
      expect(vm.filter, GuideFilter.kids);
      expect(vm.filteredChannels.map((c) => c.id), ['c3']);
    });

    test('backing out of a pending category returns to All', () async {
      _stubChannels(liveTv, List.generate(10, (i) => _channel('c$i')));
      final sports = Completer<Map<String, dynamic>>();
      when(() => _guide(liveTv, category: GuideFilter.sports))
          .thenAnswer((_) => sports.future);

      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.sports);
      expect(vm.state, GuideState.loading);
      vm.setFilter(GuideFilter.all);
      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.length, 10);

      sports.complete({'Items': <dynamic>[]});
      await Future<void>.delayed(Duration.zero);
      expect(vm.state, GuideState.ready);
      expect(vm.filteredChannels.length, 10);
    });

    test('shifting the window re-fetches the active category', () async {
      _stubChannels(liveTv, List.generate(10, (i) => _channel('c$i')));
      when(() => _guide(liveTv, category: GuideFilter.kids)).thenAnswer(
        (_) async => {
          'Items': [_program('k1', 'c5', isKids: true)],
        },
      );

      final vm = LiveTvGuideViewModel(client);
      addTearDown(vm.dispose);
      await vm.load();
      vm.setFilter(GuideFilter.kids);
      await Future<void>.delayed(Duration.zero);
      expect(vm.programsForChannel('c5').single.id, 'k1');
      const shift = Duration(hours: 3);
      final expectedStart = vm.windowStart.add(shift);
      when(() => _guide(liveTv, category: GuideFilter.kids, start: expectedStart))
          .thenAnswer((_) async => {'Items': [_program('k2', 'c5', start: expectedStart, isKids: true)]});
      expect(await vm.shiftWindow(shift), isTrue);

      verify(() => _guide(liveTv, category: GuideFilter.kids)).called(2);
      final secondListing = vm.programsForChannel('c5').single;
      expect(secondListing.id, 'k2');
      expect(secondListing.startDate, expectedStart);
      expect(vm.filteredChannels.map((c) => c.id), ['c5']);
    });
  });

  group('recording changes refresh the loaded rows in place', () {
    Map<String, dynamic> recorded(Map<String, dynamic> program) => {
      ...program,
      'TimerId': 'timer-1',
    };

    for (final external in [false, true]) {
      test('a recording made ${external ? 'elsewhere' : 'in the guide'} updates its badge without hiding listings', () async {
        stubNumberedChannels(1);
        final program = _program('p0', 'c0');
        var scheduled = false;
        when(() => _guide(liveTv)).thenAnswer((_) async => {'Items': [scheduled ? recorded(program) : program]});
        final vm = await loadFilter(GuideFilter.all);
        expect(vm.programsForChannel('c0').single.hasTimer, isFalse);
        clearInteractions(liveTv);
        await vm.reloadIfRecordingsChanged();
        verifyNever(() => _guide(liveTv));

        final states = <GuideState>[];
        vm.addListener(() => states.add(vm.state));
        final revision = liveTvRecordingRevision.value;
        scheduled = true;
        if (external) {
          notifyLiveTvRecordingsChanged();
          await vm.reloadIfRecordingsChanged();
        } else {
          await vm.recordingChanged();
        }
        expect(liveTvRecordingRevision.value, revision + 1);
        expect(vm.programsForChannel('c0').single.hasTimer, isTrue);
        expect(states, isNot(contains(GuideState.loading)));
        clearInteractions(liveTv);
        await vm.reloadIfRecordingsChanged();
        verifyNever(() => _guide(liveTv));
      });
    }

    test('a category filter refreshes its own rows too', () async {
      _stubChannels(liveTv, List.generate(10, (i) => _channel('c$i')));
      when(() => _guide(liveTv, category: GuideFilter.kids)).thenAnswer(
        (_) async => {
          'Items': [_program('k1', 'c5', isKids: true)],
        },
      );
      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      vm.setFilter(GuideFilter.kids);
      await Future<void>.delayed(Duration.zero);
      expect(vm.programsForChannel('c5').single.hasTimer, isFalse);

      when(() => _guide(liveTv, category: GuideFilter.kids)).thenAnswer(
        (_) async => {
          'Items': [recorded(_program('k1', 'c5', isKids: true))],
        },
      );
      final states = <GuideState>[];
      vm.addListener(() => states.add(vm.state));
      await vm.recordingChanged();

      expect(states, isNot(contains(GuideState.loading)));
      expect(vm.filteredChannels.map((c) => c.id), ['c5']);
      expect(vm.programsForChannel('c5').single.hasTimer, isTrue);
    });

    test(
      're-entry after a recording change refreshes the rows in place',
      () async {
        _stubChannels(liveTv, [_channel('c0')]);
        when(() => _guide(liveTv)).thenAnswer(
          (_) async => {
            'Items': [_program('p0', 'c0')],
          },
        );
        final clock = DateTime(2026, 9, 9, 20);
        final vm = LiveTvGuideViewModel(client, now: () => clock);
        await vm.load();
        clearInteractions(liveTv);

        when(() => _guide(liveTv)).thenAnswer(
          (_) async => {
            'Items': [recorded(_program('p0', 'c0'))],
          },
        );
        final states = <GuideState>[];
        vm.addListener(() => states.add(vm.state));
        notifyLiveTvRecordingsChanged();
        await vm.reloadIfStale();

        // A full reload would tear the grid down and lose the row the viewer
        // is coming back to.
        expect(states, isNot(contains(GuideState.loading)));
        expect(vm.programsForChannel('c0').single.hasTimer, isTrue);

        clearInteractions(liveTv);
        await vm.reloadIfStale();
        verifyNever(() => _guide(liveTv));
      },
    );
  });

  test(
    'artworkSourceFor evicts only the oldest entry past the cache cap',
    () async {
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer(
        (inv) async => _program(inv.positionalArguments[0] as String, 'c0'),
      );

      final vm = LiveTvGuideViewModel(client);
      GuideProgram program(String id) => GuideProgram(
        id: id,
        channelId: 'c0',
        name: id,
        startDate: DateTime.parse('2026-09-11T10:00:00Z'),
        endDate: DateTime.parse('2026-09-11T10:30:00Z'),
        rawData: const {},
      );

      // One past the cap: a clear-everything eviction would leave only the
      // last entry cached, where the single-entry eviction this guards
      // leaves every entry but the oldest.
      final cap = LiveTvGuideViewModel.artworkCacheCap;
      for (var i = 0; i <= cap; i++) {
        await vm.artworkSourceFor(program('p$i'));
      }

      expect(vm.hasArtworkResult('p0'), isFalse);
      expect(vm.hasArtworkResult('p1'), isTrue);
      expect(vm.hasArtworkResult('p$cap'), isTrue);
    },
  );

  test(
    'a failed artwork lookup does not poison the cache and a later call retries',
    () async {
      var callCount = 0;
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) async {
        callCount++;
        if (callCount == 1) throw Exception('transient failure');
        return _program(inv.positionalArguments[0] as String, 'c0');
      });

      final vm = LiveTvGuideViewModel(client);
      final program = GuideProgram(
        id: 'p1',
        channelId: 'c0',
        name: 'p1',
        startDate: DateTime.parse('2026-09-11T10:00:00Z'),
        endDate: DateTime.parse('2026-09-11T10:30:00Z'),
        rawData: const {},
      );

      final first = await vm.artworkSourceFor(program);
      expect(first, isNull);
      expect(
        vm.hasArtworkResult('p1'),
        isFalse,
        reason:
            'a transient lookup failure must not be cached as a permanent '
            'negative',
      );

      await vm.artworkSourceFor(program);
      expect(
        callCount,
        2,
        reason: 'the retry must issue a fresh request, not reuse a cached '
            'null from the failed attempt',
      );
      expect(
        vm.hasArtworkResult('p1'),
        isTrue,
        reason: 'a genuine (non-error) result is still cached',
      );
    },
  );

  test(
    'same-named programs without an episode title do not share artwork '
    'across channels',
    () async {
      var callCount = 0;
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) async {
        callCount++;
        final id = inv.positionalArguments[0] as String;
        return {
          'Id': id,
          'ChannelId': id == 'p1' ? 'c0' : 'c1',
          'Name': 'Paid Programming',
          'StartDate': '2026-09-11T10:00:00Z',
          'EndDate': '2026-09-11T10:30:00Z',
          'ImageTags': {'Primary': 'tag-$id'},
        };
      });

      final vm = LiveTvGuideViewModel(client);
      GuideProgram filler(String id, String channelId) => GuideProgram(
        id: id,
        channelId: channelId,
        name: 'Paid Programming',
        startDate: DateTime.parse('2026-09-11T10:00:00Z'),
        endDate: DateTime.parse('2026-09-11T10:30:00Z'),
        rawData: const {},
      );

      final first = await vm.artworkSourceFor(filler('p1', 'c0'));
      final second = await vm.artworkSourceFor(filler('p2', 'c1'));

      expect(first?.tag, 'tag-p1');
      expect(
        second?.tag,
        'tag-p2',
        reason: 'a generic name with no episode title recurs across unrelated '
            'channels, so it must not inherit artwork from another channel',
      );
      expect(
        callCount,
        2,
        reason: 'the second channel must resolve its own artwork rather than '
            'reusing the content-key entry of the first',
      );
    },
  );

  test(
    'an empty replacing submission clears the pending prefetch queue',
    () async {
      final completers = <String, Completer<Map<String, dynamic>>>{};
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) {
        final id = inv.positionalArguments[0] as String;
        return completers
            .putIfAbsent(id, () => Completer<Map<String, dynamic>>())
            .future;
      });

      final vm = LiveTvGuideViewModel(client);
      GuideProgram program(String id) => GuideProgram(
        id: id,
        channelId: 'c0',
        name: id,
        startDate: DateTime.parse('2026-09-11T10:00:00Z'),
        endDate: DateTime.parse('2026-09-11T10:30:00Z'),
        rawData: const {},
      );

      // Concurrency is 3, so p0-p2 start and p3/p4 sit queued behind them.
      vm.queueArtworkPrefetch([
        program('p0'),
        program('p1'),
        program('p2'),
        program('p3'),
        program('p4'),
      ]);

      // The guide screen relies on this to drop work for a lineup that a
      // filter has emptied.
      vm.queueArtworkPrefetch(const [], replace: true);

      completers['p0']!.complete(_program('p0', 'c0'));
      await Future<void>.delayed(Duration.zero);
      completers['p1']!.complete(_program('p1', 'c0'));
      await Future<void>.delayed(Duration.zero);
      completers['p2']!.complete(_program('p2', 'c0'));
      await Future<void>.delayed(Duration.zero);

      expect(
        completers.containsKey('p3'),
        isFalse,
        reason: 'an emptied lineup must not keep fetching its old programs',
      );
      expect(completers.containsKey('p4'), isFalse);
    },
  );

  test(
    'replacing the prefetch queue drops previously queued, now-obsolete '
    'programs',
    () async {
      final completers = <String, Completer<Map<String, dynamic>>>{};
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) {
        final id = inv.positionalArguments[0] as String;
        return completers
            .putIfAbsent(id, () => Completer<Map<String, dynamic>>())
            .future;
      });

      final vm = LiveTvGuideViewModel(client);
      GuideProgram program(String id) => GuideProgram(
        id: id,
        channelId: 'c0',
        name: id,
        startDate: DateTime.parse('2026-09-11T10:00:00Z'),
        endDate: DateTime.parse('2026-09-11T10:30:00Z'),
        rawData: const {},
      );

      // Concurrency is 3: p0-p2 start fetching immediately (blocked on
      // their completers) and p3/p4 sit queued behind them, never dequeued.
      vm.queueArtworkPrefetch([
        program('p0'),
        program('p1'),
        program('p2'),
        program('p3'),
        program('p4'),
      ]);

      // Replace the queue with an unrelated program before any of the
      // active three complete.
      vm.queueArtworkPrefetch([program('q0')], replace: true);

      completers['p0']!.complete(_program('p0', 'c0'));
      await Future<void>.delayed(Duration.zero);
      completers['p1']!.complete(_program('p1', 'c0'));
      await Future<void>.delayed(Duration.zero);
      completers['p2']!.complete(_program('p2', 'c0'));
      await Future<void>.delayed(Duration.zero);

      expect(
        completers.containsKey('p3'),
        isFalse,
        reason: 'p3 was only queued, not in flight, and the replace should '
            'have dropped it',
      );
      expect(
        completers.containsKey('p4'),
        isFalse,
        reason: 'p4 was only queued, not in flight, and the replace should '
            'have dropped it',
      );
      expect(
        completers.containsKey('q0'),
        isTrue,
        reason: 'the replacement program should start once a concurrency '
            'slot frees up',
      );
    },
  );

  group("artwork prefetch doesn't run away", () {
    List<GuideProgram> makePrograms(int n) => [
      for (var i = 0; i < n; i++)
        GuideProgram(
          id: 'p$i',
          // Distinct channels, so the content-key cache can't absorb these
          // and hide the behaviour under test.
          channelId: 'c$i',
          name: 'Show $i',
          startDate: DateTime.now().add(const Duration(minutes: 5)),
          endDate: DateTime.now().add(const Duration(minutes: 35)),
          rawData: const {},
        ),
    ];

    test('resubmitting a resolved lineup fetches nothing', () async {
      var fetches = 0;
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) async {
        fetches++;
        final id = inv.positionalArguments[0] as String;
        return _program(id, 'c${id.substring(1)}');
      });

      final vm = LiveTvGuideViewModel(client);
      final programs = makePrograms(600);

      vm.queueArtworkPrefetch(programs, replace: true);
      await pumpEventQueue(times: 5000);
      final settled = fetches;
      expect(settled, programs.length);

      // The screen resubmits the current window on every notification, and
      // every resolved fetch notifies. A submission bigger than the cache
      // used to evict entries that the next pass then re-fetched, so this
      // fed itself instead of settling.
      for (var i = 0; i < 3; i++) {
        vm.queueArtworkPrefetch(programs, replace: true);
        await pumpEventQueue(times: 200);
      }

      expect(fetches, settled);
    });

    test("a server that can't answer getProgram is asked a bounded number "
        'of times', () async {
      var fetches = 0;
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((_) async {
        fetches++;
        throw StateError('no such route');
      });

      final vm = LiveTvGuideViewModel(client);
      final programs = makePrograms(600);

      vm.queueArtworkPrefetch(programs, replace: true);
      await pumpEventQueue(times: 5000);
      // A later resubmission must not restart the storm.
      vm.queueArtworkPrefetch(programs, replace: true);
      await pumpEventQueue(times: 5000);

      expect(vm.artworkLookupsDisabled, isTrue);
      expect(
        fetches,
        lessThan(20),
        reason: "failures aren't cached per program, so without the breaker "
            'every program in the lineup was retried on every resubmission',
      );
    });

    test('a program that already carries its art is never fetched', () async {
      var fetches = 0;
      when(
        () => liveTv.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer((inv) async {
        fetches++;
        return _program(inv.positionalArguments[0] as String, 'c0');
      });

      final vm = LiveTvGuideViewModel(client);
      final carriesOwnArt = GuideProgram(
        id: 'p1',
        channelId: 'c1',
        name: 'Show',
        startDate: DateTime.now(),
        endDate: DateTime.now(),
        rawData: const {
          'ImageTags': {'Primary': 'tag1'},
        },
      );

      final source = await vm.artworkSourceFor(carriesOwnArt);

      expect(source?.itemId, 'p1');
      expect(fetches, 0, reason: 'its art came with the program already');
    });
  });

  group('episodeLine', () {
    GuideProgram program({String? episodeTitle, int? season, int? episode}) =>
        GuideProgram(
          id: 'p1',
          channelId: 'c1',
          name: 'Show',
          startDate: DateTime.now(),
          endDate: DateTime.now(),
          episodeTitle: episodeTitle,
          rawData: <String, dynamic>{
            'ParentIndexNumber': ?season,
            'IndexNumber': ?episode,
          },
        );

    test('carries the title and the numbering together', () {
      final line = program(
        episodeTitle: 'The Reckoning',
        season: 1,
        episode: 5,
      ).episodeLine;

      expect(line, 'The Reckoning (S1:E5)');
    });

    // Listings often name an episode without numbering it.
    test('keeps the title when there is no numbering', () {
      expect(
        program(episodeTitle: 'The Reckoning').episodeLine,
        'The Reckoning',
      );
    });

    test('keeps the numbering when there is no title', () {
      expect(program(season: 2, episode: 9).episodeLine, '(S2:E9)');
    });

    test('is empty when the program carries neither', () {
      expect(program().episodeLine, isEmpty);
      expect(program(episodeTitle: '   ').episodeLine, isEmpty);
    });

    test('never renders a null into the line', () {
      for (final line in [
        program(episodeTitle: 'Name').episodeLine,
        program(season: 3, episode: 1).episodeLine,
        program().episodeLine,
      ]) {
        expect(line, isNot(contains('null')));
      }
    });
  });

  group('artwork source picks the right image endpoint', () {
    GuideProgram withRaw(Map<String, dynamic> raw) => GuideProgram(
      id: 'p1',
      channelId: 'c1',
      name: 'Show',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      rawData: raw,
    );

    test('a parent thumb is flagged so callers use the Thumb endpoint', () {
      final source = withRaw(const {
        'ParentThumbItemId': 'parent1',
        'ParentThumbImageTag': 'thumbtag',
      }).artworkSource;

      expect(source?.itemId, 'parent1');
      expect(source?.tag, 'thumbtag');
      expect(
        source?.isThumb,
        isTrue,
        reason: 'ParentThumbImageTag tags the parent Thumb image, so asking '
            'for its Primary with that tag serves the wrong image or nothing',
      );
    });

    test('a series poster stays on the Primary endpoint', () {
      final source = withRaw(const {
        'SeriesId': 's1',
        'SeriesPrimaryImageTag': 'ptag',
      }).artworkSource;

      expect(source?.itemId, 's1');
      expect(source?.isThumb, isFalse);
    });

    test("the program's own art wins over every fallback", () {
      final source = withRaw(const {
        'ImageTags': {'Primary': 'own'},
        'SeriesId': 's1',
        'SeriesPrimaryImageTag': 'ptag',
        'ParentThumbItemId': 'parent1',
        'ParentThumbImageTag': 'thumbtag',
      }).artworkSource;

      expect(source?.tag, 'own');
      expect(source?.isThumb, isFalse);
    });
  });
}
