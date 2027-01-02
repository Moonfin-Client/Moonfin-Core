import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/live_tv_recording_state.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel_overlay.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _GroupedLiveTvApi extends _MockLiveTvApi implements ChannelGroupApi {}

_GroupedLiveTvApi _useGroupedApi(MediaServerClient client) {
  final api = _GroupedLiveTvApi();
  when(() => client.liveTvApi).thenReturn(api);
  return api;
}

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
  GuideFilter? category,
}) {
  final programStart = start ?? DateTime.parse('2026-09-11T10:00:00Z');
  return {
    'Id': id,
    'ChannelId': channelId,
    'Name': id,
    'StartDate': programStart.toIso8601String(),
    'EndDate': programStart.add(const Duration(minutes: 30)).toIso8601String(),
    'IsMovie': category == GuideFilter.movies,
    'IsSeries': category == GuideFilter.series,
    'IsNews': category == GuideFilter.news,
    'IsSports': isSports || category == GuideFilter.sports,
    'IsKids': isKids || category == GuideFilter.kids,
    'IsPremiere': isPremiere || category == GuideFilter.premiere,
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
}) {
  bool? flag(GuideFilter f, String name) =>
      category == null ? any(named: name) : (category == f ? true : null);
  return api.getGuide(
    startDate: any(named: 'startDate'),
    endDate: any(named: 'endDate'),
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

void _stubChannels(LiveTvApi liveTv, List<Map<String, dynamic>> channels) {
  when(
    () => liveTv.getChannels(
      sortBy: any(named: 'sortBy'),
      sortOrder: any(named: 'sortOrder'),
      fields: any(named: 'fields'),
      enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
      userId: any(named: 'userId'),
      addCurrentProgram: any(named: 'addCurrentProgram'),
    ),
  ).thenAnswer((_) async => {'Items': channels});
}

List<Map<String, dynamic>> _numberedChannels(
  int count, {
  Set<int> favorites = const {},
  bool allFavorites = false,
}) =>
    List.generate(count, (i) {
      final row = _channel('c$i', number: '$i');
      if (allFavorites || favorites.contains(i)) row['UserData'] = {'IsFavorite': true};
      return row;
    });

Map<String, dynamic> _listings(
  Iterable<String> ids, {
  bool sports = false,
  GuideFilter? category,
  DateTime? start,
}) => {
  'Items': [
    for (final id in ids) _program('p-$id', id, start: start, isSports: sports, category: category),
  ],
};

void main() {
  late _MockClient client;
  late _MockLiveTvApi liveTv;

  setUp(() {
    userDataSync.reset();
    client = _MockClient();
    liveTv = _MockLiveTvApi();
    when(() => client.liveTvApi).thenReturn(liveTv);
    when(() => client.userId).thenReturn('user');
    when(() => _guide(liveTv)).thenAnswer((_) async => {'Items': <dynamic>[]});
  });

  const all = (GuideFilter.all, null);
  const local = (GuideFilter.all, 'Local');
  final firstWindow = DateTime.utc(2026, 9, 11, 10);
  final nextWindow = firstWindow.add(const Duration(hours: 1));
  final firstDay = DateTime(2026, 9, 11, 10);
  final nextDay = firstDay.add(const Duration(days: 1));
  const sportsFilter = (GuideFilter.sports, null);
  const favoritesFilter = (GuideFilter.favorites, null);
  const emptyPage = <String, dynamic>{'Items': <dynamic>[]};

  LiveTvGuideViewModel makeGuide({
    GuideFilterChoice filter = all,
    ChannelSortBy? sortBy,
    DateTime Function()? now,
    String? query,
  }) {
    final vm = LiveTvGuideViewModel(
      client,
      includeChannelGroups: client.liveTvApi is ChannelGroupApi,
      initialFilter: filter,
      initialSortBy: sortBy,
      now: now,
    );
    if (query != null) vm.setChannelQuery(query);
    addTearDown(vm.dispose);
    return vm;
  }

  _GroupedLiveTvApi stubGroups(
    List<Map<String, dynamic>> channels, {
    Map<String, Set<String>>? groups,
  }) {
    final api = _useGroupedApi(client);
    final lineup = ChannelGroupLineup(groups ?? {
      for (final row in channels) row['Id'] as String: {'Local'},
    }, channels: channels);
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => lineup);
    return api;
  }

  List<List<String>> stubListings(
    FutureOr<Map<String, dynamic>> Function(List<String> ids, DateTime start) reply, {
    GuideFilter? category,
    List<DateTime>? windows,
  }) {
    final api = client.liveTvApi;
    final pages = <List<String>>[];
    when(() => _guide(api, category: category)).thenAnswer((call) async {
      final ids = _requestedIds(call);
      final start = call.namedArguments[#startDate] as DateTime;
      pages.add(ids);
      windows?.add(start);
      return reply(ids, start);
    });
    return pages;
  }

  // Ordinary listings echo the requested stations. Record each page, including
  // failed attempts, before the test delays or rejects the response.
  List<List<String>> stubPages(
    FutureOr<void> Function(List<String> ids, int page) onRequest, {
    GuideFilter? category,
  }) {
    var page = 0;
    return stubListings((ids, _) async {
      await onRequest(ids, ++page);
      return _listings(ids);
    }, category: category);
  }

  List<List<String>> holdFirstPage(Completer<void> first) =>
      stubPages((_, n) => n == 1 ? first.future : null);

  List<List<String>> failSecondPage({Future<void>? firstPage}) => stubPages((_, page) async {
    if (page == 1 && firstPage != null) await firstPage;
    if (page == 2) throw TimeoutException('second listings page');
  });

  Future<void> selectFilter(LiveTvGuideViewModel vm, GuideFilter filter) {
    vm.setFilter(filter);
    return pumpEventQueue();
  }

  Completer<Map<String, dynamic>> holdListings(GuideFilter category, {DateTime? window}) {
    final page = Completer<Map<String, dynamic>>();
    stubListings((ids, start) {
      if (window == null || window == start) return page.future;
      return _listings(ids, sports: category == GuideFilter.sports);
    }, category: category);
    return page;
  }

  // Let the opening request reach its stub while the test still controls the reply.
  Future<(LiveTvGuideViewModel, Future<void>)> startGuide(
    GuideFilterChoice filter, {
    String? query,
    DateTime? windowStart,
    List<String>? initialChannelIds,
  }) async {
    final vm = makeGuide(filter: filter, query: query);
    final opening = vm.load(windowStart: windowStart, initialChannelIds: initialChannelIds);
    await pumpEventQueue();
    return (vm, opening);
  }

  Future<LiveTvGuideViewModel> loadGuide({
    GuideFilterChoice filter = all,
    ChannelSortBy? sortBy,
    DateTime? windowStart,
    String? query,
    DateTime Function()? now,
  }) async {
    final vm = makeGuide(filter: filter, sortBy: sortBy, query: query, now: now);
    await vm.load(windowStart: windowStart);
    return vm;
  }

  Future<void> searchFor(LiveTvGuideViewModel vm, String query) {
    vm.setChannelQuery(query);
    return pumpEventQueue();
  }

  void stubUnfavorite(String id) {
    final library = _MockUserLibraryApi();
    when(() => client.userLibraryApi).thenReturn(library);
    when(() => library.unmarkFavorite(id)).thenAnswer((_) async {});
  }

  void syncFavorite(LiveTvGuideViewModel vm, String id, bool favorite) {
    userDataSync.publish(id, {'IsFavorite': favorite});
    vm.syncChannelUserData();
  }

  void expectGuide(LiveTvGuideViewModel vm, GuideFilterChoice filter, {
    GuideState state = GuideState.ready,
    List<String>? ids,
  }) {
    expect(vm.state, state);
    expect(vm.filterChoice, filter);
    if (ids != null) expect(vm.filteredChannels.map((c) => c.id), ids);
  }

  void expectStation(LiveTvGuideViewModel vm, String id, {String? programId}) {
    expect(vm.filteredChannels.single.id, id);
    expect(vm.programsForChannel(id).single.id, programId ?? 'p-$id');
  }

  Set<DateTime> shownStarts(LiveTvGuideViewModel vm) => {
    for (final channel in vm.filteredChannels)
      for (final program in vm.programsForChannel(channel.id)) program.startDate.toUtc(),
  };

  test('channel Search folds accents within a group', () async {
    const names = ['Caf\u00e9 One', 'Cafe\u0301 Two', 'Cafe Three', 'Caf\u00e9 Four'];
    stubGroups([
      for (final (i, name) in names.indexed) _channel('c$i', number: '$i')..['Name'] = name,
    ], groups: {
      for (var i = 0; i < names.length; i++) 'c$i': {i == 3 ? 'Other' : 'Local'},
    });
    stubListings((_, _) => emptyPage);
    final vm = await loadGuide(filter: local);
    for (final query in [' CAF\u00c9 ', 'CAFE\u0301', 'cafe']) {
      vm.setChannelQuery(query);
      expect(vm.filteredChannels.map((channel) => channel.name), names.take(3));
      expect(vm.surfingChannels.map((channel) => channel.id), ['c0', 'c1', 'c2']);
    }
  });

  test('a category station lookup rechecks a listing when a recording changes during lookup', () async {
    _stubChannels(liveTv, _numberedChannels(201));
    final beforeRecording = Completer<Map<String, dynamic>>();
    var lookups = 0;
    stubListings((ids, _) {
      if (!ids.contains('c200')) return _listings(ids, sports: true);
      if (++lookups == 1) return beforeRecording.future;
      final recorded = _program('p-c200', 'c200', isSports: true)..['TimerId'] = 'recording';
      return {'Items': [recorded]};
    }, category: GuideFilter.sports);
    final vm = await loadGuide(filter: sportsFilter);
    final lookup = vm.ensureCategoryChannel('c200');
    await pumpEventQueue();
    expect(lookups, 1);

    await vm.recordingChanged();
    beforeRecording.complete(_listings(['c200'], sports: true));
    await lookup;

    expect(lookups, 2);
    expect(vm.programsForChannel('c200').single.hasTimer, isTrue);
  });

  for (final (superseded, cached) in [(false, false), (true, false), (true, true)]) {
    test('an incomplete preview refresh can retry (superseded: $superseded, cached: $cached)', () async {
      _stubChannels(liveTv, _numberedChannels(2));
      final preview = Completer<void>();
      final interruptedCall = cached ? 2 : 1;
      var previewCalls = 0;
      stubListings((ids, start) async {
        if (ids.contains('c1') && ++previewCalls == interruptedCall) {
          if (!superseded) throw TimeoutException('preview listings');
          await preview.future;
        }
        return _listings(ids, start: start);
      });
      stubListings((ids, start) => _listings(['c0'], sports: true, start: start),
          category: GuideFilter.sports);
      final vm = LiveTvGuideViewModel(
        client,
        initialFilter: sportsFilter,
        now: () => firstWindow,
        previewChannelId: 'c1',
      );
      addTearDown(vm.dispose);
      await vm.load(windowStart: firstWindow);
      if (cached) await vm.recordingChanged();
      final states = <GuideState>[];
      vm.addListener(() => states.add(vm.state));

      final refresh = vm.recordingChanged();
      if (superseded) {
        await pumpEventQueue();
        expect(previewCalls, interruptedCall);
        await vm.replacePrograms(channelIds: ['c0'], from: firstWindow, to: nextWindow);
        preview.complete();
      }
      await refresh;
      expect(vm.filteredChannels.single.id, 'c0');
      expect(states, isNot(contains(GuideState.loading)));
      expect(vm.unfilteredProgramsForChannel('c1'), hasLength(cached ? 1 : 0));

      await vm.reloadIfRecordingsChanged();
      expect(previewCalls, interruptedCall + 1);
      expect(vm.unfilteredProgramsForChannel('c1').single.id, 'p-c1');
    });
  }

  for (final filter in [sportsFilter, local, favoritesFilter]) {
    test('recording refresh fetches the playing station outside $filter', () async {
      stubGroups(_numberedChannels(2, favorites: {0}), groups: {'c0': {'Local'}});
      var previewCalls = 0;
      stubListings((ids, start) {
        if (ids.contains('c1') && ++previewCalls == 1) throw TimeoutException('preview');
        return _listings(ids, start: start);
      });
      var reads = 0;
      stubListings((ids, start) {
        if (++reads == 2) throw TimeoutException('category refresh');
        return _listings(['c0'], sports: true, start: start);
      }, category: GuideFilter.sports);
      final vm = await loadGuide(filter: filter, now: () => firstWindow, windowStart: firstWindow);
      vm.updatePlayback('c1');
      await vm.recordingChanged();
      expectGuide(vm, filter, ids: ['c0']);
      expect(previewCalls, 1);
      await vm.reloadIfRecordingsChanged();
      expect(vm.unfilteredProgramsForChannel('c1').single.id, 'p-c1');
      expect(previewCalls, 2);
    });
  }

  test('a recovered Favorites refresh includes live preview listings when browsing tomorrow', () async {
    _stubChannels(liveTv, _numberedChannels(1, favorites: {0}));
    var calls = 0;
    stubListings((ids, start) {
      if (++calls == 2) throw TimeoutException('recording refresh');
      return _listings(ids, start: start);
    });
    final tomorrow = firstWindow.add(const Duration(days: 1));
    final vm = await loadGuide(filter: favoritesFilter, now: () => firstWindow, windowStart: tomorrow);
    vm.updatePlayback('c0');
    await vm.recordingChanged();
    expect(vm.hasUnfilteredListingsFor('c0', at: firstWindow), isTrue);
    expect(vm.hasUnfilteredListingsFor('c0', at: tomorrow), isTrue);
  });

  test('a recovered category refresh includes live preview listings when browsing tomorrow', () async {
    _stubChannels(liveTv, _numberedChannels(2));
    final starts = <DateTime>[];
    stubListings((ids, start) {
      if (ids.contains('c1')) starts.add(start);
      return _listings(ids, start: start);
    });
    var reads = 0;
    stubListings((ids, start) {
      if (++reads == 2) throw TimeoutException('category refresh');
      return _listings(['c0'], sports: true, start: start);
    }, category: GuideFilter.sports);
    final tomorrow = firstWindow.add(const Duration(days: 1));
    final vm = await loadGuide(filter: sportsFilter, now: () => firstWindow, windowStart: tomorrow);
    vm.updatePlayback('c1');
    await vm.recordingChanged();
    expect(starts, [firstWindow]);
    expect(vm.windowStart, tomorrow);
  });

  test('an older recording refresh cannot retire a newer one by loading the preview', () async {
    _stubChannels(liveTv, _numberedChannels(2, favorites: {0}));
    final old = Completer<void>();
    final current = Completer<void>();
    var reads = 0;
    final requests = stubListings((ids, start) async {
      if (ids.contains('c0')) {
        if (++reads == 2) await old.future;
        else if (reads == 3) await current.future;
      }
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(filter: favoritesFilter, now: () => firstWindow, windowStart: firstWindow);
    vm.updatePlayback('c1');
    final first = vm.recordingChanged();
    await pumpEventQueue();
    final second = vm.recordingChanged();
    await pumpEventQueue();
    expect(reads, 3);
    old.complete();
    await first;
    current.complete();
    await second;
    expect(requests, [['c0'], ['c0'], ['c0'], ['c1']]);
    expect(vm.unfilteredProgramsForChannel('c1').single.id, 'p-c1');
  });

  test('a recording refresh can retry when the playing station changes', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    final preview = Completer<void>();
    stubListings((ids, start) async {
      if (ids.contains('c1')) await preview.future;
      return _listings(ids, start: start);
    });
    stubListings((ids, start) => _listings(['c0'], sports: true, start: start),
        category: GuideFilter.sports);
    final vm = LiveTvGuideViewModel(
      client,
      initialFilter: sportsFilter,
      now: () => firstWindow,
      previewChannelId: 'c1',
    );
    addTearDown(vm.dispose);
    await vm.load(windowStart: firstWindow);

    final refresh = vm.recordingChanged();
    await pumpEventQueue();
    vm.updatePlayback('c2');
    preview.complete();
    await refresh;
    await vm.reloadIfRecordingsChanged();

    expect(vm.unfilteredProgramsForChannel('c2').single.id, 'p-c2');
  });

  test('a retired recording refresh skips the uncached mini-player preview', () async {
    const previewId = 'c50';
    _stubChannels(liveTv, _numberedChannels(51));
    final held = Completer<void>();
    var holdRefresh = false;
    final requests = stubListings((ids, start) async {
      if (holdRefresh && start == firstWindow) await held.future;
      return _listings(ids, start: start);
    });
    stubListings(
      (ids, start) => _listings(ids.where((id) => id == 'c0'), sports: true, start: start),
      category: GuideFilter.sports,
    );
    final vm = LiveTvGuideViewModel(
      client,
      initialSortBy: ChannelSortBy.number,
      now: () => firstWindow,
      previewChannelId: previewId,
    );
    addTearDown(vm.dispose);
    await vm.load(windowStart: firstWindow);
    await selectFilter(vm, GuideFilter.sports);
    final firstPage = requests.single;
    expect(firstPage, hasLength(50));
    expect(firstPage, isNot(contains(previewId)));
    requests.clear();

    holdRefresh = true;
    final refresh = vm.recordingChanged();
    await pumpEventQueue();
    expect(requests, [firstPage]);
    await vm.setWindowStart(nextWindow);
    held.complete();
    await refresh;

    expect(requests, [firstPage, firstPage]);
    expect(vm.unfilteredProgramsForChannel(previewId), isEmpty);
    expect(vm.unfilteredProgramsForChannel('c0').single.startDate, nextWindow.toLocal());
  });

  test('group search keeps the surfing lineup and partial replies retain confirmed groups', () async {
    final api = _useGroupedApi(client);
    final channels = [for (final id in ['1', '2', '3']) _channel(id, number: '10$id')];
    final lineup = ChannelGroupLineup(const {
      '1': {'Local'},
      '2': {'Other'},
      '3': {'Local'},
    }, channels: channels);
    final partial = ChannelGroupLineup(
      const {'1': {'Local'}, 'private': {'Hidden'}},
      channels: [channels.first, _channel('private')],
      partial: true,
      unresolvedChannelIds: const {'2', '3'},
    );
    final replies = <ChannelGroupLineup?>[lineup, partial, null, lineup];
    _stubChannels(api, channels);
    stubListings((_, _) => emptyPage);
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async =>
        replies.removeAt(0) ?? (throw TimeoutException('Moonbase')));

    final vm = await loadGuide();
    expect(vm.availableGroups, ['Local', 'Other']);
    expect(vm.channelCountForGroup('Local'), 2);
    vm.setFilter(GuideFilter.all, group: 'Local');
    for (final (query, expected) in [('103', ['3']), ('102', <String>[])]) {
      vm.setChannelQuery(query);
      expect(vm.filteredChannels.map((c) => c.id), expected);
      expect(vm.surfingChannels.map((c) => c.id), ['1', '3']);
    }
    vm.setChannelQuery('');
    await vm.load();
    expectGuide(vm, local, ids: ['1']);
    expect(vm.availableGroups, ['Local']);
    expect(vm.channelCountForGroup('Local'), 1);

    vm.setFilter(GuideFilter.all);
    expect(vm.filteredChannels.map((c) => c.id), ['1', '2', '3']);
    expect(vm.groupsForChannel('2'), isEmpty);
    vm.setFilter(GuideFilter.all, group: 'Local');
    await vm.load();
    expectGuide(vm, all, ids: ['1', '2', '3']);
    expect(vm.availableGroups, isEmpty);
    await vm.load();
    expect(vm.availableGroups, ['Local', 'Other']);
    expectGuide(vm, local, ids: ['1', '3']);
  });

  for (final outcome in ['restored', 'cancelled', 'removed', 'new viewer']) {
    test('group recovery after a partial reply: $outcome', () async {
      final api = _useGroupedApi(client);
      final channels = [_channel('one'), _channel('two')];
      final complete = ChannelGroupLineup(const {
        'one': {'Local'},
        'two': {'Other'},
      }, channels: channels);
      var reply = complete;
      when(() => api.getChannelGroups(userId: any(named: 'userId')))
          .thenAnswer((_) async => reply);
      _stubChannels(api, channels);
      stubPages((_, _) {});

      final vm = await loadGuide(filter: local);
      expectGuide(vm, local, ids: ['one']);
      reply = ChannelGroupLineup(
        const {'two': {'Other'}},
        partial: true,
        unresolvedChannelIds: const {'one'},
      );
      await vm.load();
      expectGuide(vm, all, ids: ['one', 'two']);
      expect(vm.availableGroups, ['Other']);

      switch (outcome) {
        case 'cancelled':
          vm.setFilter(GuideFilter.all);
        case 'removed':
          reply = ChannelGroupLineup(const {}, channels: channels);
          await vm.load();
        case 'new viewer':
          userDataSync.reset();
          when(() => client.userId).thenReturn('next');
      }
      reply = complete;
      await vm.load();
      final restored = outcome == 'restored';
      expectGuide(vm, restored ? local : all, ids: ['one', if (!restored) 'two']);
    });
  }

  for (final filter in [GuideFilter.sports, GuideFilter.favorites]) {
    test('opening $filter requests only the selected filter', () async {
      _stubChannels(liveTv, _numberedChannels(60, favorites: {59}));
      final sports = filter == GuideFilter.sports;
      final requests = stubListings((ids, _) =>
          _listings(ids.where((id) => id == 'c59'), sports: sports), category: filter);
      final vm = await loadGuide(filter: (filter, null));

      expectGuide(vm, (filter, null));
      expectStation(vm, 'c59');
      expect(requests.single, sports ? List.generate(60, (i) => 'c$i') : ['c59']);
      verify(() => _guide(liveTv)).called(1);
    });
  }

  for (final (reloading, favoriting) in [(false, false), (true, false), (true, true)]) {
    test('Favorites follows Search and favorites while loading (reload: $reloading, favorite: $favoriting)', () async {
      final channels = _numberedChannels(61);
      for (final (index, channel) in channels.indexed) {
        channel['Name'] = index == 60 && !favoriting ? 'West' : 'East $index';
        channel['UserData'] = {'IsFavorite': index != 60 || !favoriting};
      }
      _stubChannels(liveTv, channels);
      final pending = Completer<void>();
      var held = false;
      stubListings((ids, window) async {
        if (window == nextWindow && ids.contains('c59')) {
          held = true;
          await pending.future;
        }
        return _listings(ids, start: window);
      });
      final vm = makeGuide(filter: favoritesFilter);
      if (reloading) await vm.load(windowStart: firstWindow);
      await searchFor(vm, 'East');

      final loading = reloading
          ? vm.shiftWindow(const Duration(hours: 1))
          : vm.load(windowStart: nextWindow);
      await pumpEventQueue();
      expect(held, isTrue);
      expect(vm.state, GuideState.loading);
      if (favoriting) {
        syncFavorite(vm, 'c60', true);
      } else {
        vm.setChannelQuery('');
      }
      pending.complete();
      await loading;

      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel('c60').map((listing) => listing.startDate.toUtc()), [nextWindow]);
    });
  }

  test('selecting Sports during opening requests its first page only once', () async {
    _stubChannels(liveTv, _numberedChannels(2));
    final first = holdListings(GuideFilter.all);
    final sports = Completer<Map<String, dynamic>>();
    final pages = stubListings((_, _) => sports.future, category: GuideFilter.sports);

    final (vm, opening) = await startGuide(all);
    await selectFilter(vm, GuideFilter.sports);
    first.complete(emptyPage);
    await pumpEventQueue();
    sports.complete(_listings(['c1'], sports: true));
    await opening;
    await pumpEventQueue();

    expectGuide(vm, sportsFilter, ids: ['c1']);
    expect(pages, [['c0', 'c1']]);
  });

  test('returning to All Channels during opening replaces its failed page', () async {
    _stubChannels(liveTv, _numberedChannels(60, favorites: {59}));
    final first = Completer<void>();
    final favorites = Completer<void>();
    final pages = stubPages((ids, page) async {
      if (page == 1) await first.future;
      if (ids.singleOrNull == 'c59') await favorites.future;
    });

    final (vm, opening) = await startGuide(all);
    final firstPage = pages.single;
    expect(firstPage, hasLength(50));
    vm.setFilter(GuideFilter.favorites);
    first.completeError(TimeoutException('obsolete All Channels page'));
    await pumpEventQueue();
    expect(pages.last, ['c59']);

    vm.setFilter(GuideFilter.all);
    favorites.complete();
    await opening;

    expectGuide(vm, all);
    expect(pages, [firstPage, ['c59'], firstPage]);
    expect(vm.programsForChannel('c0').single.id, 'p-c0');
  });

  test('a full reload fetches the new lineup when Sports disappears', () async {
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final api = stubGroups([_channel('c0')]);
    stubListings((ids, _) => _listings(ids), category: GuideFilter.all);
    stubListings((ids, _) => _listings(ids, sports: true), category: GuideFilter.sports);
    final vm = await loadGuide();
    await selectFilter(vm, GuideFilter.sports);
    expectStation(vm, 'c0');

    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async =>
        ChannelGroupLineup(const {}, channels: [_channel('c1')], programmeCategories: const {}));
    vm.addListener(() {
      if (vm.filter == GuideFilter.sports && !vm.availableProgrammeCategories.contains(vm.filter)) {
        vm.setFilter(GuideFilter.all);
      }
    });
    await vm.load();
    expectGuide(vm, all);
    expectStation(vm, 'c1');
  });

  for (final empty in [false, true]) {
    test(empty
        ? 'reopening Sports restarts its canceled opening page'
        : 'opening Sports can switch to All Channels while listings load', () async {
      _stubChannels(liveTv, [_channel('c0')]);
      final first = Completer<Map<String, dynamic>>();
      var requests = 0;
      stubListings((ids, _) => _listings(ids), category: GuideFilter.all);
      stubListings((ids, _) => ++requests == 1 ? first.future : _listings(ids, sports: true),
          category: GuideFilter.sports);
      final (vm, opening) = await startGuide(sportsFilter);
      expect(requests, 1);
      verifyNever(() => _guide(liveTv, category: GuideFilter.all));
      vm.setFilter(GuideFilter.all);
      await pumpEventQueue();
      expectGuide(vm, all, ids: ['c0']);
      first.complete({'Items': [if (!empty) _program('sports', 'c0', isSports: true)]});
      await opening;
      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel('c0').single.id, 'p-c0');
      verify(() => _guide(liveTv, category: GuideFilter.all)).called(1);

      await selectFilter(vm, GuideFilter.sports);
      expectGuide(vm, sportsFilter, ids: ['c0']);
      expect(requests, 2);
    });
  }

  for (final (filter, reload) in [
    (GuideFilter.sports, false),
    (GuideFilter.favorites, false),
    (GuideFilter.sports, true),
  ]) {
    test(reload
        ? 'the new category owns loading during a date reload'
        : 'changing the filter from $filter during opening keeps Kids loading', () async {
      _stubChannels(liveTv, [_channel('c0')..['UserData'] = {'IsFavorite': true}]);
      final first = reload
          ? holdListings(GuideFilter.sports, window: nextDay)
          : holdListings(filter == GuideFilter.favorites ? GuideFilter.all : filter);
      final kids = holdListings(GuideFilter.kids);
      final vm = makeGuide(filter: (filter, null));
      if (reload) await vm.load(windowStart: firstDay);
      final loading = reload ? vm.setDate(nextDay) : vm.load();
      await pumpEventQueue();
      await selectFilter(vm, GuideFilter.kids);
      first.complete({'Items': [_program('sports', 'c0', isSports: true)]});
      // Reload waits for Kids, whereas opening can finish with Kids still pending.
      if (!reload) await loading;
      await pumpEventQueue();
      expect(vm.state, GuideState.loading);
      kids.complete({'Items': [_program('kids', 'c0', start: reload ? nextDay : null, isKids: true)]});
      await loading;
      await pumpEventQueue();
      expectGuide(vm, (GuideFilter.kids, null));
      expect(vm.programsForChannel('c0').single.id, 'kids');
    });
  }

  for (final viaAllChannels in [false, true]) {
    test('Favorites loads its own listings during opening (via All Channels: $viaAllChannels)', () async {
      _stubChannels(liveTv, _numberedChannels(60, favorites: {59}));
      final sports = holdListings(GuideFilter.sports);
      final allChannels = Completer<void>();
      final requests = stubPages((ids, _) => ids.length > 1 ? allChannels.future : null,
          category: GuideFilter.all);
      final (vm, opening) = await startGuide(sportsFilter);
      if (viaAllChannels) {
        vm.setFilter(GuideFilter.all);
        sports.complete(emptyPage);
        await pumpEventQueue();
        expect(requests.single, hasLength(50));
      }
      vm.setFilter(GuideFilter.favorites);
      if (viaAllChannels) {
        allChannels.complete();
      } else {
        await pumpEventQueue();
        expectGuide(vm, favoritesFilter);
        expect(vm.programsForChannel('c59').single.id, 'p-c59');
        sports.completeError(TimeoutException('obsolete Sports page'));
      }
      await opening;

      expectGuide(vm, favoritesFilter);
      expect(requests, hasLength(viaAllChannels ? 2 : 1));
      expect(requests.last, ['c59']);
      expect(vm.programsForChannel('c59').single.id, 'p-c59');
    });
  }

  for (final (name, openingFilter, target, firstIds, id) in [
    ('a late Favorites opening failure does not block All Channels', favoritesFilter, all, ['c59'], 'c0'),
    ('a late All Channels opening failure does not block Favorites', all, favoritesFilter, ['c0', 'c1'], 'c1'),
    ('an obsolete first-page failure does not hide the active search', all, null, List.generate(50, (i) => 'c$i'), 'c59'),
  ]) {
    test(name, () async {
      final last = target == favoritesFilter ? 1 : 59;
      _stubChannels(liveTv, _numberedChannels(last + 1, favorites: target == null ? {} : {last}));
      final first = Completer<void>();
      final requests = holdFirstPage(first);
      final (vm, opening) = await startGuide(openingFilter);
      expect(requests.single, firstIds);
      if (target == null) {
        vm.setChannelQuery('Ch $id');
      } else {
        vm.setFilter(target.$1);
      }
      first.completeError(TimeoutException('obsolete listings'));
      await opening;
      expect(vm.state, GuideState.ready);
      expect(requests, hasLength(2));
      if (target != all) expect(requests.last, [id]);
      if (target == null) expect(vm.filteredChannels.single.id, id);
      expect(vm.programsForChannel(id).single.id, 'p-$id');
    });
  }

  for (final filter in [GuideFilter.all, GuideFilter.favorites]) {
    test('clearing $filter search can be retried after a listings failure', () async {
      _stubChannels(liveTv, _numberedChannels(120, favorites: {118, 119}));
      final requests = failSecondPage();
      final vm = await loadGuide(filter: (filter, null), query: 'Ch c119');

      final favorites = filter == GuideFilter.favorites;
      final missing = favorites ? 'c118' : 'c0';
      expect(requests, [['c119']]);
      expect(vm.hasProgramsFor(missing), isFalse);
      await searchFor(vm, '');
      expect(requests, hasLength(2));
      expect(requests.last, favorites ? ['c118'] : contains('c0'));
      expect(vm.state, GuideState.error);

      await vm.retry();
      expect(requests, hasLength(3));
      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel(missing).single.id, 'p-$missing');
      if (favorites) expect(requests.last, ['c118', 'c119']);
    });
  }


  test('clearing Search during a pending page keeps Retry for the replacement', () async {
    _stubChannels(liveTv, _numberedChannels(52)..first['Name'] = 'Outside Search');
    final pending = Completer<void>();
    final failure = TimeoutException('unfiltered listings after Search');
    var offline = true;
    stubPages((ids, _) async {
      if (ids.singleOrNull == 'c51') await pending.future;
      if (offline && ids.contains('c0')) throw failure;
    });
    final vm = await loadGuide(query: 'Ch c');
    final page = vm.loadMorePrograms();
    await pumpEventQueue();
    vm.setChannelQuery('');
    pending.complete();
    await page;
    await pumpEventQueue();

    expect(vm.error, same(failure));
    offline = false;
    await vm.retry();
    expect(vm.state, GuideState.ready);
    expect(vm.programsForChannel('c0').single.id, 'p-c0');
  });

  for (final narrowSearch in [false, true]) {
    test('opening Favorites only fetches the current Search (narrow: $narrowSearch)', () async {
      _stubChannels(liveTv, _numberedChannels(60, allFavorites: true));
      final firstPage = Completer<void>();
      final requests = failSecondPage(firstPage: firstPage.future);
      final (vm, opening) = await startGuide(favoritesFilter, query: 'Ch');
      expect(requests.single, hasLength(50));
      if (narrowSearch) vm.setChannelQuery('Ch c0');
      firstPage.complete();
      await opening;

      expect(requests, hasLength(narrowSearch ? 1 : 2));
      expect(vm.state, narrowSearch ? GuideState.ready : GuideState.error);
      if (narrowSearch) {
        expect(vm.filteredChannels.single.id, 'c0');
        expect(vm.hasProgramsFor('c0'), isTrue);
      } else {
        final failed = requests.last;
        await vm.retry();
        expect(requests.skip(2), [failed]);
        expect(vm.state, GuideState.ready);
        expect(vm.hasProgramsFor('c59'), isTrue);
      }
    });
  }

  for (final change in ['window move', 'sort', 'refresh', 'refresh then sort', 'refresh then leave']) {
    test('Favorites Search restoration follows a $change', () async {
      _stubChannels(liveTv, _numberedChannels(120, favorites: {118, 119}));
      final next = firstWindow.add(const Duration(minutes: 30));
      final stale = Completer<void>();
      var restores = 0;
      stubListings((ids, start) async {
        if (start == firstWindow && ids.contains('c118') && ++restores == 1) await stale.future;
        return _listings(ids, start: start);
      });
      void failRestore() => stale.completeError(TimeoutException('old Favorites listings'));
      final vm = await loadGuide(filter: favoritesFilter, sortBy: ChannelSortBy.name, query: 'Ch c119', windowStart: firstWindow);
      await searchFor(vm, '');
      expect(restores, 1);

      if (change == 'sort') {
        vm.setSortBy(ChannelSortBy.number);
      } else if (change == 'window move') {
        await vm.setWindowStart(next, livePosition: true);
      } else {
        await vm.replacePrograms(channelIds: ['c119'], from: firstWindow, to: next);
        if (change == 'refresh then sort') vm.setSortBy(ChannelSortBy.number);
        if (change == 'refresh then leave') vm.setFilter(GuideFilter.all);
        failRestore();
      }
      await pumpEventQueue();
      if (change == 'refresh then leave') {
        expectGuide(vm, all);
        expect(vm.hasProgramsFor('c118'), isFalse);
        return;
      }
      final window = change == 'window move' ? next : firstWindow;
      expect(vm.programsForChannel('c118').single.startDate.toUtc(), window);
      expect(vm.programsForChannel('c119').single.startDate.toUtc(), window);
      if (!stale.isCompleted) {
        failRestore();
        await pumpEventQueue();
      }
      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel('c118').single.startDate.toUtc(), window);
    });
  }

  test('guide opening loads the named group selected during Favorites', () async {
    stubGroups(_numberedChannels(62, favorites: {59}), groups: {'c60': {'Local'}});
    final initial = Completer<void>();
    final favorites = Completer<void>();
    final requests = stubPages((ids, _) async {
      if (ids.contains('c0')) await initial.future;
      if (ids.contains('c59')) await favorites.future;
    });
    final (vm, loading) = await startGuide(all);
    vm.setFilter(GuideFilter.favorites);
    initial.complete();
    await pumpEventQueue();
    expect(requests.last, ['c59']);
    vm.setFilter(GuideFilter.all, group: 'Local');
    favorites.complete();
    await loading;

    expectGuide(vm, local);
    expect(requests.last, ['c60']);
    expect(vm.programsForChannel('c60').single.id, 'p-c60');
  });

  for (final offset in [-8, 8, 0]) {
    final targeted = offset == 0;
    test(targeted
        ? 'a playback-only station loads listings in the current carousel window'
        : 'carousel replaces a loaded Guide window outside now (offset: $offset)', () async {
      var now = firstWindow;
      _stubChannels(liveTv, [_channel('c0')]);
      final windows = <DateTime>[];
      final requests = stubListings((ids, start) => _listings(ids, start: start), windows: windows);
      final vm = makeGuide(now: () => now);
      final start = now.add(Duration(hours: offset));
      await vm.load(windowStart: start, initialChannelIds: targeted ? ['c0', 'cold'] : null);
      expect(windows.single.toUtc(), start);
      if (targeted) {
        expect(requests.single, ['c0', 'cold']);
        expect(vm.unfilteredProgramsForChannel('cold').single.id, 'p-cold');
        now = now.add(const Duration(hours: 8));
      }

      final visible = [if (!targeted) 'c0', 'new'];
      await vm.ensureProgramsForChannels(visible, fromPlaybackLineup: true);
      await vm.ensureProgramsForChannels(visible, fromPlaybackLineup: true);
      final liveStart = now.subtract(LiveTvGuideViewModel.rollingRefreshLookback);
      expect(windows.map((date) => date.toUtc()), [start, liveStart]);
      expect(requests.last, visible);
      for (final id in visible) {
        final program = vm.unfilteredProgramsForChannel(id).single;
        expect(program.id, 'p-$id');
        expect(program.startDate.toUtc(), liveStart);
      }
    });
  }

  test('carousel checks coverage after sharing a Favorites First page', () async {
    var now = firstWindow;
    _stubChannels(liveTv, _numberedChannels(2));
    final pending = Completer<void>();
    final windows = <DateTime>[];
    final requests = stubListings((ids, start) async {
      if (ids.contains('c1') && start == firstWindow) await pending.future;
      return _listings(ids, start: start);
    }, windows: windows);
    final vm = makeGuide(now: () => now, sortBy: ChannelSortBy.favoritesFirst);
    await vm.load(windowStart: firstWindow, initialChannelIds: ['c0']);
    now = vm.windowEnd.add(const Duration(minutes: 1));
    syncFavorite(vm, 'c1', true);
    await pumpEventQueue();
    final visible = vm.ensureProgramsForChannels(['c1'], fromPlaybackLineup: true);
    await pumpEventQueue();
    expect(requests, [['c0'], ['c1']]);
    pending.complete();
    await visible;
    expect(vm.hasUnfilteredListingsFor('c1', at: now), isTrue);
    expect(windows.last, now.subtract(LiveTvGuideViewModel.rollingRefreshLookback));
  });

  test('a refresh retires a carousel batch until the next visible load', () async {
    var now = firstWindow;
    _stubChannels(liveTv, [_channel('c0')]);
    final pending = Completer<Map<String, dynamic>>();
    final requestedStarts = <DateTime>[];
    stubListings((ids, start) {
      if (ids.contains('outside')) {
        requestedStarts.add(start.toUtc());
        if (requestedStarts.length == 1) return pending.future;
      }
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(now: () => now, windowStart: firstWindow);
    final visible = vm.ensureProgramsForChannels(['outside'], fromPlaybackLineup: true);
    await pumpEventQueue();
    now = vm.windowEnd.add(const Duration(minutes: 1));
    await vm.refreshCarouselPrograms();
    pending.complete(_listings(['outside']));
    await visible;

    expect(requestedStarts, [firstWindow]);
    expect(vm.hasUnfilteredListingsFor('outside'), isFalse);
    await vm.ensureProgramsForChannels(['outside'], fromPlaybackLineup: true);
    final liveStart = now.subtract(LiveTvGuideViewModel.rollingRefreshLookback);
    expect(requestedStarts, [firstWindow, liveStart]);
    expect(vm.unfilteredProgramsForChannel('outside').single.startDate.toUtc(), liveStart);
  });

  test('superseded carousel listings are not kept for later refreshes', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    final pending = Completer<Map<String, dynamic>>();
    stubListings((ids, _) => ids.contains('left') ? pending.future : _listings(ids));
    final vm = await loadGuide();
    var current = true;
    final request = vm.ensureProgramsForChannels(
      ['left'],
      isCurrent: () => current,
      fromPlaybackLineup: true,
    );
    await pumpEventQueue();
    current = false;
    pending.complete(_listings(['left']));
    await request;

    expect(vm.hasUnfilteredListingsFor('left'), isFalse);
  });

  test('a superseded targeted open cannot update the current lineup', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    final retired = Completer<void>();
    final requests = holdFirstPage(retired);
    final (vm, first) = await startGuide(all, initialChannelIds: ['retired']);
    await vm.load(initialChannelIds: ['current']);
    retired.complete();
    await first;

    expect(requests, [['retired'], ['current']]);
    expect(vm.hasUnfilteredListingsFor('retired'), isFalse);
    expect(vm.hasUnfilteredListingsFor('current'), isTrue);
  });

  test('cold carousel discovery preserves listings already loaded for a new lineup', () async {
    final api = _useGroupedApi(client);
    liveTv = api;
    final discovery = Completer<ChannelGroupLineup>();
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) => discovery.future);
    final oldListings = Completer<void>();
    final requests = stubListings((ids, start) async {
      if (ids.contains('old')) await oldListings.future;
      return _listings(ids, start: start);
    });
    final (vm, opening) = await startGuide(all, initialChannelIds: ['old']);
    await vm.ensureProgramsForChannels(['new'], fromPlaybackLineup: true);

    discovery.complete(ChannelGroupLineup(const {}, channels: [_channel('old')]));
    await pumpEventQueue();
    final keptNewListings = vm.hasUnfilteredListingsFor('new');
    oldListings.complete();
    await opening;

    expect(requests, [['new'], ['old']]);
    expect(keptNewListings, isTrue);
    expect(vm.hasUnfilteredListingsFor('new'), isTrue);
  });

  for (final (name, choice, clearSearchFrom) in [
    ('shared listings recover in a named group', local, null),
    ('shared listings recover in Favorites Search', favoritesFilter, null),
    ('shared listings recover in All Channels Search', all, null),
    ('clearing Favorites Search recovers a failed shared request', favoritesFilter, favoritesFilter),
    ('Browse to Favorites recovers a failed All Channels Search', favoritesFilter, all),
  ]) {
    for (final retryFails in [false, true]) {
      test('$name (retry fails: $retryFails)', () async {
        final clearFavorites = clearSearchFrom == favoritesFilter;
        final id = clearFavorites ? 'c119' : 'c50';
        if (clearFavorites) {
          _stubChannels(liveTv, _numberedChannels(120, favorites: {118, 119}));
        } else {
          stubGroups(_numberedChannels(51, favorites: {50}), groups: {'c50': {'Local'}});
        }
        final pending = Completer<Map<String, dynamic>>();
        final replacementError = TimeoutException('current listings');
        var requests = 0;
        stubListings((ids, _) {
          if (ids.contains(id)) {
            if (++requests == 1) return pending.future;
            if (retryFails && requests == 2) throw replacementError;
          }
          return _listings(ids);
        });
        late LiveTvGuideViewModel vm;
        if (clearFavorites) {
          vm = await loadGuide(filter: favoritesFilter, query: 'Ch c118');
          await searchFor(vm, 'Ch $id');
          vm.setChannelQuery('');
        } else if (clearSearchFrom == all) {
          vm = await loadGuide(sortBy: ChannelSortBy.number);
          await searchFor(vm, 'Ch $id');
          await searchFor(vm, ''); // Opening Browse clears Search before the selection.
          vm.setFilter(GuideFilter.favorites);
        } else {
          vm = await loadGuide(sortBy: ChannelSortBy.number);
          vm.setFilter(GuideFilter.favorites);
          vm.setFilter(choice.$1, group: choice.$2);
          if (choice.$2 == null) vm.setChannelQuery('Ch $id');
          await pumpEventQueue();
        }
        expect(requests, 1);
        pending.completeError(TimeoutException('old listings'));
        await pumpEventQueue();
        expect(requests, 2);
        final expected = [if (clearFavorites) 'c118', id];
        expect(vm.hasProgramsFor(id), !retryFails);
        if (retryFails) {
          expectGuide(vm, choice, ids: expected, state: GuideState.error);
          expect(vm.error, same(replacementError));
          await vm.retry();
          expect(requests, 3);
        }
        expectGuide(vm, choice, ids: expected);
        expect(vm.programsForChannel(id).single.id, 'p-$id');
      });
    }
  }

  for (final outcome in ['recovers', 'later batch', 'fails again', 'switches group', 'disposed']) {
    testWidgets('carousel retries missing listings once after a group change ($outcome)', (tester) async {
      final rows = _numberedChannels(52);
      _stubChannels(liveTv, rows);
      final channels = rows.map(GuideChannel.fromRawItem).toList();
      var attempts = 0;
      final requests = stubListings((ids, start) {
        if (ids.contains('c51') && (++attempts == 1 || outcome == 'fails again')) {
          throw TimeoutException('group listings');
        }
        return _listings(ids, start: start);
      });
      final warm = ChannelCarouselPrewarm(client);
      final first = [channels.first];
      try {
        warm.tuned(first, 'c0');
        await tester.pump(ChannelCarouselPrewarm.settleDelay);
        warm.tuned(outcome == 'later batch' ? channels.skip(1).toList() : [channels.last], 'c51');
        await tester.pump(ChannelCarouselPrewarm.settleDelay);
        expect(attempts, 1);
        expect(warm.viewModel.hasProgramsFor('c51'), isFalse);
        requests.clear();
        if (outcome == 'switches group') warm.tuned(first, 'c0');
        if (outcome == 'disposed') return;

        await tester.pump(ChannelCarouselPrewarm.settleDelay);
        await tester.pump(const Duration(minutes: 1));
        if (outcome == 'switches group') {
          expect(requests, isEmpty);
        } else {
          expect(requests, [['c51']]);
          expect(warm.viewModel.hasProgramsFor('c51'), outcome != 'fails again');
        }
      } finally {
        warm.dispose();
      }
    });
  }

  testWidgets('carousel retries a warm batch superseded by a programme boundary', (tester) async {
    final rows = _numberedChannels(52);
    _stubChannels(liveTv, rows);
    final channels = rows.map(GuideChannel.fromRawItem).toList();
    var now = firstWindow;
    final boundary = now.add(const Duration(seconds: 3));
    final pending = Completer<Map<String, dynamic>>();
    var lastRequests = 0;
    Map<String, dynamic> schedule(List<String> ids) => {
      'Items': [
        for (final id in ids)
          _span('p-$id', id, firstWindow.subtract(const Duration(minutes: 1)),
              now.isBefore(boundary) ? boundary : boundary.add(const Duration(minutes: 30))),
      ],
    };
    final requests = stubListings((ids, _) {
      if (ids.contains('c51') && ++lastRequests == 1) return pending.future;
      return schedule(ids);
    });
    final warm = ChannelCarouselPrewarm(
      client,
      now: () => now,
      viewModelFactory: (client) => LiveTvGuideViewModel(client, now: () => now),
    );
    Future<void> tick() async {
      now = now.add(ChannelCarouselPrewarm.settleDelay);
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
    }
    try {
      warm.tuned([channels.first], 'c0');
      await tick();
      expect(warm.viewModel.boundaryDueAt?.isAtSameMomentAs(boundary), isTrue);
      warm.tuned(channels.skip(1).toList(), 'c51');
      await tick();
      expect(lastRequests, 1);
      expect(warm.viewModel.hasProgramsFor('c50'), isTrue);
      expect(warm.viewModel.hasProgramsFor('c51'), isFalse);
      // The scheduled boundary refresh retires the outstanding last batch.
      await tick();
      expect(requests.where((ids) => ids.contains('c50')), hasLength(2));
      pending.complete(schedule(['c51']));
      await tester.pump();
      expect(warm.viewModel.hasProgramsFor('c51'), isFalse);
      await tick();
      expect(lastRequests, 2, reason: 'the superseded batch should be retried');
      expect(requests.last, ['c51']);
      expect(warm.viewModel.hasProgramsFor('c51'), isTrue);
    } finally {
      warm.dispose();
    }
  });

  testWidgets('carousel refresh skips the previous group after a tune', (tester) async {
    final rows = _numberedChannels(52);
    _stubChannels(liveTv, rows);
    final requests = stubListings((_, _) => emptyPage);
    final channels = rows.map(GuideChannel.fromRawItem).toList();
    const interval = Duration(seconds: 5);
    final warm = ChannelCarouselPrewarm(client, hourlyRefreshInterval: interval);
    try {
      warm.tuned(channels.take(50).toList(), 'c0');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      warm.tuned(channels.skip(50).toList(), 'c50');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      expect(requests.first, hasLength(50));
      requests.clear();
      await tester.pump(interval);
      notifyLiveTvRecordingsChanged();
      await tester.pump();
      await warm.viewModel.handleBoundaryElapsed(forceRefresh: true);
      const active = ['c50', 'c51'];
      expect(requests, [active, active, active]);

      // Only c0 missed the refresh. Switching back again reuses both cached rows.
      requests.clear();
      warm.tuned([channels.first, channels[50]], 'c0');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      warm.tuned(channels.skip(50).toList(), 'c50');
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      expect(requests, [['c0']]);
    } finally {
      warm.dispose();
    }
  });

  test('All Channels retries only the failed page without dropping earlier listings', () async {
    _stubChannels(liveTv, _numberedChannels(51));
    final requests = failSecondPage();
    final vm = await loadGuide();
    await vm.loadMorePrograms();
    expect(vm.error, isA<TimeoutException>());
    expect(vm.programsForChannel('c0').single.id, 'p-c0');
    expect(vm.programsHighWater, 50);

    await vm.retry();
    expect(requests.skip(1), [['c50'], ['c50']]);
    expectGuide(vm, all);
    expect(vm.programsForChannel('c50').single.id, 'p-c50');
  });

  test('group Retry refreshes the lineup after a viewer session change', () async {
    final api = stubGroups(_numberedChannels(51));
    when(() => api.getChannelGroups(userId: 'next')).thenAnswer((_) async =>
        ChannelGroupLineup(const {'new': {'Local'}}, channels: [_channel('new')]));
    final requests = failSecondPage();
    final vm = await loadGuide(filter: local);
    await vm.loadMorePrograms();
    expect(vm.state, GuideState.error);

    userDataSync.reset();
    when(() => client.userId).thenReturn('next');
    await vm.retry();

    expectGuide(vm, local, ids: ['new']);
    expect(requests.skip(1), [['c50'], ['new']]);
  });

  for (final reload in [false, true]) {
    test('Favorites retries a failed shared request during opening or reload (reload: $reload)', () async {
      _stubChannels(liveTv, _numberedChannels(60, favorites: {59}));
      final vm = reload
          ? await loadGuide(filter: favoritesFilter, sortBy: ChannelSortBy.number)
          : makeGuide(sortBy: ChannelSortBy.number);
      await pumpEventQueue();
      final firstPage = Completer<void>();
      final favorites = Completer<void>();
      final requests = stubPages((ids, page) async {
        if (page == 1) await firstPage.future;
        if (page == 2) {
          await favorites.future;
          throw TimeoutException('shared favorites');
        }
      });
      final loading = reload ? vm.shiftWindow(const Duration(hours: 1)) : vm.load();
      await pumpEventQueue();
      if (!reload) vm.setFilter(GuideFilter.favorites);
      syncFavorite(vm, 'c58', true);
      await pumpEventQueue();
      expect(requests.last, ['c58', 'c59']);
      firstPage.complete();
      await pumpEventQueue();
      favorites.complete();
      await loading;

      expectGuide(vm, favoritesFilter, ids: ['c58', 'c59']);
      expect(requests.skip(1), [['c58', 'c59'], ['c58', 'c59']]);
      expect(vm.hasProgramsFor('c58'), isTrue);
      expect(vm.hasProgramsFor('c59'), isTrue);
    });
  }

  test('a synced favorite clears Retry only after all Favorites have listings', () async {
    stubGroups(_numberedChannels(3, favorites: {1}), groups: {'c0': {'Local'}});
    var attempts = 0;
    stubPages((ids, _) {
      if (ids.contains('c1') && ++attempts < 3) throw TimeoutException('favorite listings');
    });
    final vm = await loadGuide(filter: local, sortBy: ChannelSortBy.number);
    await selectFilter(vm, GuideFilter.favorites);
    expect(vm.state, GuideState.error);
    syncFavorite(vm, 'c2', true);
    await pumpEventQueue();
    expect(vm.hasProgramsFor('c1'), isFalse);
    expect(vm.state, GuideState.error);
    syncFavorite(vm, 'c2', false);
    await pumpEventQueue();
    expect(vm.hasProgramsFor('c1'), isTrue);
    expectGuide(vm, favoritesFilter, ids: ['c1']);
  });

  for (final previous in [local, sportsFilter]) {
    test('Favorites offers Retry from $previous for an uncached station', () async {
      stubGroups(_numberedChannels(2, favorites: {1}), groups: {'c0': {'Local'}});
      var favoriteRequests = 0;
      stubPages((ids, _) {
        if (ids.contains('c1') && ++favoriteRequests == 1) throw TimeoutException('favorite listings');
      });
      stubListings((_, _) => _listings(['c0'], sports: true), category: GuideFilter.sports);
      final vm = await loadGuide(filter: previous);
      expect(favoriteRequests, 0);

      await selectFilter(vm, GuideFilter.favorites);
      expect(vm.state, GuideState.error);
      await vm.retry();
      expectGuide(vm, favoritesFilter);
      expect(vm.programsForChannel('c1').single.id, 'p-c1');
      expect(favoriteRequests, 2);
    });
  }

  for (final choice in [favoritesFilter, local, all]) {
    final favorites = choice == favoritesFilter;
    test(
      favorites
          ? 'opening Favorites follows a live window move during the first request'
          : 'the opening group or Search follows a live window move ($choice)',
      () async {
        final channels = [for (final i in [1, 9]) _channel('c$i')..['Name'] = 'Channel $i'];
        final api = favorites ? null : stubGroups(channels, groups: {'c1': {'Local'}});
        if (favorites) {
          channels.first['UserData'] = {'IsFavorite': true};
          _stubChannels(liveTv, channels);
        }
        final next = firstWindow.add(const Duration(minutes: 30));
        final pending = Completer<void>();
        final windows = <DateTime>[];
        final requests = stubListings((ids, window) async {
          if (window == firstWindow) await pending.future;
          return _listings(ids, start: window);
        }, windows: windows);
        final (vm, opening) = await startGuide(choice,
            query: choice == all ? 'Channel 1' : null, windowStart: firstWindow);
        expect(vm.state, GuideState.loading);
        await vm.setWindowStart(next, livePosition: true);
        pending.complete();
        await opening;

        expectGuide(vm, choice);
        expect(windows, [firstWindow, next]);
        expect(requests, [['c1'], ['c1']]);
        expect(vm.programsForChannel('c1').single.startDate.toUtc(), next);
        if (api case final grouped?) {
          verify(() => grouped.getChannelGroups(userId: 'user')).called(1);
        }
      },
    );
  }

  test('Favorites First does not skip a promoted station in a named group', () async {
    stubGroups(_numberedChannels(120));
    final page = Completer<void>();
    final requests = stubPages((ids, n) => n == 2 && ids.contains('c50') ? page.future : null);
    final vm = await loadGuide(filter: local, sortBy: ChannelSortBy.favoritesFirst);
    final loading = vm.loadMorePrograms();
    await pumpEventQueue();
    expect(requests[1], [for (var i = 50; i < 100; i++) 'c$i']);

    syncFavorite(vm, 'c119', true);
    page.complete();
    await loading;
    await pumpEventQueue();

    expect(vm.filterChoice, local);
    expect(vm.filteredChannels.first.id, 'c119');
    expect(vm.hasProgramsFor('c119'), isTrue);
  });
  for (final failOnOpen in [false, true]) {
    test(
      'Retry keeps the named group after a listings failure (on open: $failOnOpen)',
      () async {
        final api = _useGroupedApi(client);
        final channels = _numberedChannels(120);
        _stubChannels(api, channels);
        var discoveries = 0;
        when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async {
          if (++discoveries > 1) throw TimeoutException('group discovery');
          return ChannelGroupLineup(const {'c110': {'Local'}}, channels: failOnOpen ? channels : null);
        });
        var offline = true;
        stubListings((ids, start) {
          if (offline && ids.contains('c110')) throw TimeoutException('listings');
          return _listings(ids, start: start);
        });
        final vm = await loadGuide(filter: failOnOpen ? local : all);
        if (!failOnOpen) vm.setFilter(GuideFilter.all, group: 'Local');
        await pumpEventQueue();
        expectGuide(vm, local, state: GuideState.error);

        offline = false;
        final next = vm.windowStart.add(Duration(hours: failOnOpen ? 1 : 0));
        await vm.retry(windowStart: next);
        expectGuide(vm, local, ids: ['c110']);
        final listing = vm.programsForChannel('c110').single;
        expect(listing.id, 'p-c110');
        expect(listing.startDate.isAtSameMomentAs(next), isTrue);
        expect(discoveries, 1);
      },
    );
  }

  test('switching from Favorites to All Channels reports a failed first page', () async {
    _stubChannels(liveTv, _numberedChannels(60, favorites: {59}));
    final requests = stubPages((ids, page) {
      if (page == 2) throw TimeoutException('All Channels');
    });
    final vm = await loadGuide(filter: favoritesFilter, sortBy: ChannelSortBy.number);
    expect(requests.single, ['c59']);
    await selectFilter(vm, GuideFilter.all);
    await vm.loadMorePrograms();
    expect(requests.last, hasLength(50));
    expectGuide(vm, all, state: GuideState.error);

    await vm.retry();
    expectGuide(vm, all);
    expect(vm.hasProgramsFor('c0'), isTrue);
  });

  test('leaving a pending Sports page loads All Channels and reports its first failure', () async {
    _stubChannels(liveTv, _numberedChannels(201));
    final sports = Completer<Map<String, dynamic>>();
    stubListings((ids, _) => ids.contains('c200') ? sports.future : _listings(ids.take(24).toList(), sports: true),
        category: GuideFilter.sports);
    final requests = stubListings((ids, _) => throw TimeoutException('All Channels'), category: GuideFilter.all);
    final vm = await loadGuide(filter: sportsFilter);
    final paging = vm.loadMorePrograms();
    await pumpEventQueue();
    vm.setFilter(GuideFilter.all);
    sports.complete(emptyPage);
    await paging;
    await pumpEventQueue();
    expect(requests.single, hasLength(50));
    expectGuide(vm, all, state: GuideState.error);
  });

  test('a pending All Channels error cannot hide a loaded category', () async {
    stubGroups([_channel('c0'), _channel('c1')], groups: {'c0': {'Local'}});
    final allChannels = Completer<Map<String, dynamic>>();
    final requested = stubListings((ids, _) => ids.contains('c1') ? allChannels.future : emptyPage);
    stubListings((ids, _) => _listings(ids, sports: true), category: GuideFilter.sports);
    final vm = await loadGuide(filter: local);
    expect(vm.filteredChannels.single.id, 'c0');

    await selectFilter(vm, GuideFilter.all);
    await selectFilter(vm, GuideFilter.sports);
    expect(vm.state, GuideState.ready);

    expect(requested.expand((ids) => ids), contains('c1'));
    allChannels.completeError(Exception('All Channels offline'));
    await pumpEventQueue();

    expectGuide(vm, sportsFilter, ids: ['c0', 'c1']);
  });

  for (final sync in [false, true]) {
    test('a late failure for a removed favorite leaves the remaining listings usable (sync: $sync)', () async {
      _stubChannels(liveTv, _numberedChannels(111, favorites: {0, 110}));
      stubUnfavorite('c110');
      final pending = Completer<Map<String, dynamic>>();
      final requests = stubListings((ids, _) => ids.contains('c110') ? pending.future : _listings(ids));
      final vm = await loadGuide(sortBy: ChannelSortBy.number);
      await selectFilter(vm, GuideFilter.favorites);
      expect(requests.last, ['c110']);

      if (sync) {
        syncFavorite(vm, 'c110', false);
      } else {
        await vm.toggleChannelFavorite('c110');
      }
      pending.completeError(TimeoutException('removed favorite'));
      await pumpEventQueue();
      expectGuide(vm, favoritesFilter, ids: ['c0']);
      expectStation(vm, 'c0');
      expect(vm.error, isNull);
    });
  }

  test('removing a searched favorite restarts a pending listing page', () async {
    _stubChannels(liveTv, _numberedChannels(120, allFavorites: true));
    stubUnfavorite('c0');
    final pendingPage = Completer<Map<String, dynamic>>();
    stubListings((ids, _) => ids.contains('c51') ? pendingPage.future : emptyPage);
    final vm = await loadGuide();
    await searchFor(vm, 'Ch');
    await selectFilter(vm, GuideFilter.favorites);
    final loading = vm.loadMorePrograms();
    await pumpEventQueue();
    expect(vm.hasProgramsFor('c51'), isFalse);

    await vm.toggleChannelFavorite('c0');
    pendingPage.complete(emptyPage);
    await loading;
    await pumpEventQueue();
    await vm.loadMorePrograms();

    expect(vm.hasProgramsFor('c100'), isTrue);
  });

  for (final sync in [false, true]) {
    test('removing the last Favorites Search match clears Retry (sync: $sync)', () async {
      _stubChannels(liveTv, _numberedChannels(51));
      stubUnfavorite('c50');
      final failure = TimeoutException('missing favorite listings');
      stubListings((ids, _) => ids.contains('c50') ? throw failure : emptyPage);
      final vm = await loadGuide();
      vm.setFilter(GuideFilter.favorites);
      vm.setChannelQuery('Ch c50');
      syncFavorite(vm, 'c50', true);
      await pumpEventQueue();
      expect(vm.error, same(failure));

      if (sync) {
        syncFavorite(vm, 'c50', false);
      } else {
        await vm.toggleChannelFavorite('c50');
      }

      expectGuide(vm, favoritesFilter, ids: []);
      expect(vm.error, isNull);
    });
  }

  for (final oldPageFails in [false, true]) {
    test(
      'a date reload hands off from Sports to a channel group (fails: $oldPageFails)',
      () async {
        final api = stubGroups(_numberedChannels(2), groups: {'c0': {'Other'}, 'c1': {'Local'}});
        stubListings((ids, window) => _listings(ids, start: window));
        final sportsPage = holdListings(GuideFilter.sports, window: nextDay);
        final vm = await loadGuide(filter: sportsFilter, windowStart: firstDay);
        final reload = vm.setDate(nextDay);
        await pumpEventQueue();
        expect(vm.state, GuideState.loading);
        vm.setFilter(GuideFilter.all, group: 'Local', clearSearch: true);
        await pumpEventQueue();
        expect(vm.state, GuideState.ready);
        expect(vm.programsForChannel('c1').single.startDate, nextDay);

        if (oldPageFails) {
          sportsPage.completeError(TimeoutException('former Sports page'));
        } else {
          sportsPage.complete(_listings(['c0'], start: nextDay, sports: true));
        }
        await reload;

        expectGuide(vm, local, ids: ['c1']);
        expect(vm.programsForChannel('c1').single.startDate, nextDay);
        expect(vm.hasProgramsFor('c0'), isFalse);
        verify(() => api.getChannelGroups(userId: 'user')).called(1);
      },
    );
  }

  // Every station has a listing, but only the first two belong to a category.
  Map<String, dynamic> mixedListings(Iterable<String> ids) => {
    'Items': [
      for (final id in ids)
        {
          ..._program('p-$id', id),
          if (id == 'c0' || id == 'c1')
            for (final flag in ['IsMovie', 'IsSeries', 'IsSports', 'IsNews', 'IsKids', 'IsPremiere']) flag: true,
        },
    ],
  };

  for (final category in GuideFilter.values.where((filter) => filter.isProgrammeCategory)) {
    test('typing a channel Search in ${category.name} searches All Channels', () async {
      _stubChannels(liveTv, _numberedChannels(401));
      stubListings((ids, _) => mixedListings(ids));
      final vm = await loadGuide(filter: (category, null), sortBy: ChannelSortBy.number);
      expectGuide(vm, (category, null), ids: ['c0', 'c1']);

      await searchFor(vm, 'Ch c350');
      expectGuide(vm, all, ids: ['c350']);
      expectStation(vm, 'c350');

      await searchFor(vm, '');
      expectGuide(vm, all);
      expect(vm.filteredChannels, hasLength(401));
      expect(vm.programsForChannel('c0').single.id, 'p-c0');
    });
  }

  for (final (opening, fails) in [(true, false), (true, true), (false, false), (false, true)]) {
    test('a Search typed during the first Sports page moves to All Channels '
        '(opening: $opening, page fails: $fails)', () async {
      _stubChannels(liveTv, _numberedChannels(401));
      stubListings((ids, _) => mixedListings(ids));
      final page = holdListings(GuideFilter.sports);
      final (vm, load) = await startGuide(opening ? sportsFilter : all);
      if (!opening) await selectFilter(vm, GuideFilter.sports);
      expectGuide(vm, sportsFilter, state: GuideState.loading);

      await searchFor(vm, 'Ch c350');
      expectGuide(vm, all, ids: ['c350']);
      expectStation(vm, 'c350');
      fails ? page.completeError(TimeoutException('late Sports page')) : page.complete(mixedListings(['c0', 'c1']));
      await load;
      await pumpEventQueue();

      expectGuide(vm, all, ids: ['c350']);
      expectStation(vm, 'c350');
    });
  }

  test('Sports still loads when picked again after a Search interrupted it', () async {
    _stubChannels(liveTv, _numberedChannels(401));
    stubListings((ids, _) => mixedListings(ids));
    final secondPage = Completer<Map<String, dynamic>>();
    var pages = 0;
    stubListings((ids, _) => switch (++pages) {
      1 => emptyPage,
      2 => secondPage.future,
      _ => mixedListings(ids),
    }, category: GuideFilter.sports);
    final vm = await loadGuide();
    await selectFilter(vm, GuideFilter.sports);
    expect(pages, 2);
    expectGuide(vm, sportsFilter, state: GuideState.loading);

    await searchFor(vm, 'Ch c350');
    secondPage.complete(emptyPage);
    await pumpEventQueue();
    await selectFilter(vm, GuideFilter.sports);

    expectGuide(vm, sportsFilter);
    expect(vm.filteredChannels, isNotEmpty);
  });

  for (final oldPageFails in [false, true]) {
    test('a Search does not wait for a Sports page that is still loading (page fails: $oldPageFails)', () async {
      _stubChannels(liveTv, _numberedChannels(401));
      final searches = holdFirstPage(Completer<void>());
      final sportsPage = Completer<Map<String, dynamic>>();
      stubListings(
        (ids, _) => ids.contains('c0') ? _listings(ids, sports: true) : sportsPage.future,
        category: GuideFilter.sports,
      );
      final vm = await loadGuide(filter: sportsFilter);
      unawaited(vm.loadMorePrograms());
      await pumpEventQueue();

      // The old page's reply must not send the Search's request again.
      await searchFor(vm, 'Ch c');
      expect(searches, hasLength(1));
      if (oldPageFails) {
        sportsPage.completeError(TimeoutException('Sports page'));
      } else {
        sportsPage.complete(emptyPage);
      }
      await pumpEventQueue();
      await vm.loadMorePrograms();
      expect(searches, hasLength(1));
      expectGuide(vm, all);
    });
  }

  test('a Search typed after Sports failed replaces the error with All Channels', () async {
    _stubChannels(liveTv, _numberedChannels(401));
    stubListings((ids, _) => mixedListings(ids));
    stubListings((_, _) => throw TimeoutException('Sports page'), category: GuideFilter.sports);
    final vm = await loadGuide(filter: sportsFilter);
    expectGuide(vm, sportsFilter, state: GuideState.error);

    await searchFor(vm, 'Ch c350');
    expectGuide(vm, all, ids: ['c350']);
    expectStation(vm, 'c350');
  });

  test('a Search typed before the lineup arrives opens All Channels instead of Sports', () async {
    final channels = _numberedChannels(401);
    final api = stubGroups(channels);
    final lineup = Completer<ChannelGroupLineup>();
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) => lineup.future);
    stubListings((ids, _) => mixedListings(ids));
    final (vm, opening) = await startGuide(sportsFilter);
    expect(vm.state, GuideState.loading);

    vm.setChannelQuery('Ch c350');
    lineup.complete(ChannelGroupLineup(const {'c0': {'Local'}}, channels: channels));
    await opening;
    await pumpEventQueue();

    expectGuide(vm, all, ids: ['c350']);
    expectStation(vm, 'c350');
  });

  for (final filter in [favoritesFilter, local]) {
    test('typing a channel Search stays in $filter', () async {
      stubGroups(_numberedChannels(3, favorites: {0, 1}), groups: {'c0': {'Local'}, 'c1': {'Local'}});
      stubListings((ids, _) => mixedListings(ids));
      final vm = await loadGuide(filter: filter);
      await searchFor(vm, 'Ch c1');
      expectGuide(vm, filter, ids: ['c1']);
      await searchFor(vm, 'Ch c2');
      expectGuide(vm, filter, ids: []);
      await searchFor(vm, '');
      expectGuide(vm, filter, ids: ['c0', 'c1']);
    });
  }

  for (final (name, select) in <(String, void Function(LiveTvGuideViewModel))>[
    ('the filter menu', (vm) => vm.setFilter(GuideFilter.sports)),
    ('playback', (vm) => vm.updatePlayback(null, filter: sportsFilter)),
  ]) {
    test('selecting Sports from $name clears an active Search', () async {
      _stubChannels(liveTv, _numberedChannels(60));
      stubListings((ids, _) => mixedListings(ids));
      final vm = await loadGuide(query: 'Ch c1');
      select(vm);
      await pumpEventQueue();
      expectGuide(vm, sportsFilter, ids: ['c0', 'c1']);
    });
  }

  for (final initial in [all, sportsFilter]) {
    for (final group in [true, false]) {
      test('a new ${group ? 'group' : 'Search'} recovers after $initial fails', () async {
        stubGroups(_numberedChannels(3), groups: {'c2': {'Local'}});
        for (final filter in [GuideFilter.all, GuideFilter.sports]) {
          stubListings((ids, _) {
            if (ids.length > 1) throw TimeoutException('page');
            return _listings(ids, sports: filter == GuideFilter.sports);
          }, category: filter);
        }
        final vm = await loadGuide(filter: initial);
        expect(vm.state, GuideState.error);

        if (group) {
          vm.setFilter(GuideFilter.all, group: 'Local');
        } else {
          vm.setChannelQuery('Ch c2');
        }
        await pumpEventQueue();
        expectGuide(vm, group ? local : all);
        expectStation(vm, 'c2');
      });
    }
  }

  for (final action in ['automatic', 'manual', 'search', 'remove', 'remove after failure']) {
    test('Favorites time shift: $action', () async {
      _stubChannels(liveTv, _numberedChannels(2, favorites: {0, 1}));
      final pending = Completer<void>();
      var attempts = 0;
      stubListings((ids, start) async {
        if (start == nextWindow && ++attempts <= 2) {
          if (attempts == 2) await pending.future;
          if (action != 'automatic' || attempts == 1) throw TimeoutException('window');
        }
        return _listings(ids, start: start);
      });
      final vm = await loadGuide(filter: favoritesFilter, windowStart: firstWindow);
      final moving = vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      expect(attempts, 2);
      if (action == 'search') await searchFor(vm, 'Ch c1');
      if (action == 'remove') syncFavorite(vm, 'c0', false);
      pending.complete();
      await moving;
      await pumpEventQueue();
      if (action == 'manual' || action == 'remove after failure') {
        expectGuide(vm, favoritesFilter, state: GuideState.error);
        expect(vm.showsError, isTrue);
        if (action == 'remove after failure') {
          syncFavorite(vm, 'c0', false);
          await pumpEventQueue();
        } else {
          await vm.retry();
        }
      }
      final expected = action == 'automatic' || action == 'manual' ? ['c0', 'c1'] : ['c1'];
      expectGuide(vm, favoritesFilter, ids: expected);
      expect(vm.showsError, isFalse);
      expect(shownStarts(vm), {nextWindow});
    });
  }

  for (final restoreFirst in [true, false]) {
    test('Favorites Retry recovers a concurrent restoration (restore first: $restoreFirst)', () async {
      _stubChannels(liveTv, _numberedChannels(2, favorites: {0, 1}));
      final oldRestore = Completer<void>();
      final newRestore = Completer<void>();
      final replacement = Completer<void>();
      var attempts = 0;
      final requests = stubListings((ids, start) async {
        if (ids.contains('c0')) {
          await (start == firstWindow ? oldRestore : newRestore).future;
        } else if (start == nextWindow && ++attempts <= 2) {
          await replacement.future;
          throw TimeoutException('window');
        }
        return _listings(ids, start: start);
      });
      final vm = await loadGuide(filter: favoritesFilter, query: 'Ch c1', windowStart: firstWindow);
      await searchFor(vm, '');
      final moving = vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      expect(requests.take(4), [['c1'], ['c0'], ['c0'], ['c1']]);
      if (restoreFirst) {
        newRestore.complete();
        await pumpEventQueue();
      }
      replacement.complete();
      await moving;
      if (!restoreFirst) newRestore.complete();
      oldRestore.complete();
      await pumpEventQueue();
      expect(vm.showsError, isTrue);
      expectGuide(vm, favoritesFilter, state: GuideState.error);
      requests.clear();
      await vm.retry();
      expectGuide(vm, favoritesFilter, ids: ['c0', 'c1']);
      expect(vm.hasProgramsFor('c0'), isTrue);
      expect(vm.hasProgramsFor('c1'), isTrue);
      expect(shownStarts(vm), {nextWindow});
      expect(requests.expand((ids) => ids), unorderedEquals(['c0', 'c1']));
    });
  }

  test('moving past a failed window refreshes the retained page too', () async {
    _stubChannels(liveTv, _numberedChannels(51));
    final failed = Completer<void>();
    final later = nextWindow.add(const Duration(hours: 1));
    final requests = stubListings((ids, start) async {
      if (start == nextWindow && ids.contains('c0')) {
        await failed.future;
        throw TimeoutException('window');
      }
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(windowStart: firstWindow);
    final moving = vm.setWindowStart(nextWindow);
    await pumpEventQueue();
    await vm.loadMorePrograms();
    failed.complete();
    await moving;
    expect(vm.showsError, isTrue);
    expect(vm.programsForChannel('c50').single.startDate.toUtc(), nextWindow);

    requests.clear();
    await vm.setWindowStart(later);
    expectGuide(vm, all);
    await vm.loadMorePrograms();
    expect(requests.expand((ids) => ids), unorderedEquals([for (var i = 0; i < 51; i++) 'c$i']));
    expect(shownStarts(vm), {later});
  });

  test('concurrent window coverage avoids an empty Retry', () async {
    _stubChannels(liveTv, _numberedChannels(1));
    final newDay = firstWindow.add(const Duration(days: 1));
    var now = firstWindow;
    final failed = Completer<void>();
    var attempts = 0;
    stubListings((ids, start) async {
      if (start == newDay && ++attempts == 1) {
        await failed.future;
        throw TimeoutException('window');
      }
      if (start == newDay && attempts == 3) throw TimeoutException('retry');
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(now: () => now, windowStart: firstWindow);
    now = newDay;
    final moving = vm.setWindowStart(newDay);
    await pumpEventQueue();
    await vm.ensureProgramsForChannels(['c0'], fromPlaybackLineup: true);
    failed.complete();
    await moving;
    expect(attempts, 3);
    expect(vm.showsError, isFalse);
    expect(vm.error, isNull);
    expectGuide(vm, all);
    expect(shownStarts(vm), {newDay});
  });

  test('All Channels resumes paging after a failed window and a visit to Favorites', () async {
    _stubChannels(liveTv, _numberedChannels(2, favorites: {0}));
    var offline = false;
    final requests = stubListings((ids, start) {
      if (offline) throw TimeoutException('window');
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(windowStart: firstWindow);
    offline = true;
    await vm.setWindowStart(nextWindow);
    expectGuide(vm, all, state: GuideState.error);

    offline = false;
    await selectFilter(vm, GuideFilter.favorites);
    expectStation(vm, 'c0');
    await selectFilter(vm, GuideFilter.all);
    expect(vm.hasMorePrograms, isTrue);
    await vm.loadMorePrograms();
    expect(requests.last, ['c1']);
    expect(vm.programsForChannel('c1').single.startDate.toUtc(), nextWindow);
    expectGuide(vm, all);
  });

  for (final search in [false, true]) {
    test('a failed window and a concurrent page respect the active selection (search: $search)', () async {
      _stubChannels(liveTv, _numberedChannels(51));
      final window = Completer<void>();
      var attempts = 0;
      final page = Completer<void>();
      stubListings((ids, start) async {
        if (start == nextWindow) {
          if (ids.contains('c0') && ++attempts <= 2) {
            await window.future;
            throw TimeoutException('window');
          }
          await page.future;
        }
        return _listings(ids, start: start);
      });
      final vm = await loadGuide(windowStart: firstWindow);
      final moving = vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      if (search) {
        vm.setChannelQuery('Ch c50');
        page.complete();
        await pumpEventQueue();
        expectStation(vm, 'c50');
      } else {
        unawaited(vm.loadMorePrograms());
        await pumpEventQueue();
      }
      window.complete();
      await moving;
      if (search) {
        expectGuide(vm, all, ids: ['c50']);
        expectStation(vm, 'c50');
        expect(shownStarts(vm), {nextWindow});
        await searchFor(vm, '');
        expect(shownStarts(vm), {nextWindow});
        expect(vm.programsForChannel('c0').single.startDate.toUtc(), nextWindow);
      } else {
        page.complete();
        await pumpEventQueue();
        expectGuide(vm, all, state: GuideState.error);
        expect(vm.showsError, isTrue);
        expect(vm.programsHighWater, 0);
        await vm.retry();
        expectGuide(vm, all);
        expect(shownStarts(vm), {nextWindow});
      }
    });
  }

  test('returning to a cached window applies updated listings', () async {
    _stubChannels(liveTv, _numberedChannels(1));
    final pending = Completer<void>();
    var reads = 0;
    stubListings((ids, start) async {
      if (start == nextWindow) await pending.future;
      return {'Items': [_program('p${++reads}', 'c0', start: start)]};
    });
    final vm = await loadGuide(windowStart: firstWindow);
    final moving = vm.setWindowStart(nextWindow);
    await pumpEventQueue();
    await vm.setWindowStart(firstWindow);
    pending.complete();
    await moving;
    expectStation(vm, 'c0', programId: 'p2');
  });

  for (final succeeds in [false, true]) {
    test('Search typed during window Retry loads its results (succeeds: $succeeds)', () async {
      _stubChannels(liveTv, _numberedChannels(2));
      final retry = Completer<void>();
      var attempts = 0;
      stubListings((ids, start) async {
        if (start == nextWindow && ids.length > 1) {
          if (++attempts == 3) await retry.future;
          if (attempts < 3 || !succeeds) throw TimeoutException('window');
        }
        return _listings(ids, start: start);
      });
      final vm = await loadGuide(windowStart: firstWindow);
      await vm.setWindowStart(nextWindow);
      expect(vm.showsError, isTrue);
      final pending = vm.retry();
      await pumpEventQueue();
      await searchFor(vm, 'Ch c0');
      retry.complete();
      await pending;
      expectGuide(vm, all, ids: ['c0']);
      expectStation(vm, 'c0');
      expect(shownStarts(vm), {nextWindow});
    });
  }

  test('a failed window batch retries only the missing channels', () async {
    _stubChannels(liveTv, _numberedChannels(51));
    var failures = 0;
    final requests = stubListings((ids, start) {
      if (start == nextWindow && ids.contains('c50') && failures++ == 0) {
        throw TimeoutException('second page');
      }
      return _listings(ids, start: start);
    });
    final vm = await loadGuide(windowStart: firstWindow);
    await vm.loadMorePrograms();
    requests.clear();

    await vm.setWindowStart(nextWindow);
    expectGuide(vm, all);
    expect(requests, hasLength(3));
    expect(requests.first, hasLength(50));
    expect(requests.skip(1), [['c50'], ['c50']]);
    expect(shownStarts(vm), {nextWindow});
  });

  test('changing groups keeps a pending schedule page', () async {
    stubGroups([_channel('c1'), _channel('c2')], groups: {'c1': {'Local'}});
    final page = Completer<Map<String, dynamic>>();
    final windows = <DateTime>[];
    stubListings((_, start) => start == nextWindow
        ? page.future
        : {'Items': [_program('old', 'c1', start: firstWindow)]}, windows: windows);
    final vm = await loadGuide(windowStart: firstWindow);
    expect(vm.programsForChannel('c1').single.id, 'old');

    final move = vm.setWindowStart(nextWindow);
    vm.setFilter(GuideFilter.all, group: 'Local');
    page.complete({'Items': [_program('new', 'c1', start: nextWindow)]});
    await move;
    await pumpEventQueue();

    expectStation(vm, 'c1', programId: 'new');
    expect(windows.where((start) => start == nextWindow), hasLength(1));
  });

  test('a failed search keeps the query for Retry', () async {
    _stubChannels(liveTv, _numberedChannels(400));
    final searchWindows = <DateTime>[];
    var offline = false;
    stubListings((ids, start) {
      if (ids.singleOrNull == 'c350') {
        searchWindows.add(start);
        if (offline) throw TimeoutException('search listings');
      }
      return _listings(ids.take(24));
    });
    final vm = await loadGuide();
    expect(vm.hasProgramsFor('c350'), isFalse);
    offline = true;
    await searchFor(vm, 'Ch c350');
    expect(vm.state, GuideState.error);
    expect(vm.filteredChannels.single.id, 'c350');

    offline = false;
    final window = vm.windowStart;
    await vm.retry();
    expectGuide(vm, all);
    expect(vm.windowStart, window);
    expect(searchWindows, [window, window]);
    expectStation(vm, 'c350');
  });

  for (final filter in [GuideFilter.all, GuideFilter.favorites]) {
    test('Retry fetches only the failed $filter search page', () async {
      _stubChannels(liveTv, _numberedChannels(51, allFavorites: true)..add(_channel('other')));
      final requests = failSecondPage();
      final vm = await loadGuide(query: 'Ch c');
      await selectFilter(vm, filter);
      await vm.loadMorePrograms();
      expect(vm.state, GuideState.error);

      await vm.retry();
      expect(requests.skip(1), [['c50'], ['c50']]);
      expectGuide(vm, (filter, null));
      expect(vm.filteredChannels, hasLength(51));
      expect(vm.programsForChannel('c50').single.id, 'p-c50');
    });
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

  test('an empty lineup opens without a listings request', () async {
    _stubChannels(liveTv, []);
    final vm = await loadGuide();

    expectGuide(vm, all, ids: []);
    verifyNever(() => _guide(liveTv));
  });

  test('load() fetches only the first batch; loadMorePrograms() paginates the rest', () async {
    // 120 channels → batches of 50 (never one giant all-channels request).
    final channels = List.generate(120, (i) => _channel('c$i'));
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer((_) async => {'Items': channels});

    final vm = LiveTvGuideViewModel(client);
    await vm.load();

    // The guide fetches programs itself, so the channel list asks the server to
    // skip the current program of every channel.
    verify(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: false,
      ),
    ).called(1);

    // Initial load requested exactly one batch of 50 channels, not all 120.
    final captured = verify(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: captureAny(named: 'channelIds'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).captured;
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
    final pending = <Completer<Map<String, dynamic>>>[];
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) {
      final completer = Completer<Map<String, dynamic>>();
      pending.add(completer);
      return completer.future;
    });

    final vm = LiveTvGuideViewModel(client);
    final early = DateTime(2026, 9, 9, 20);
    final later = early.add(const Duration(hours: 3));

    final superseded = vm.replacePrograms(
      channelIds: const ['c1'],
      from: early,
      to: later,
    );
    await pumpEventQueue();
    final current = vm.replacePrograms(
      channelIds: const ['c1'],
      from: later,
      to: later.add(const Duration(hours: 3)),
    );
    await pumpEventQueue();

    expect(pending.length, 2);
    pending[1].complete({
      'Items': [_program('current', 'c1', start: later)],
    });
    await current;
    // The first window's reply lands last and must not overwrite the second.
    pending[0].complete({
      'Items': [_program('stale', 'c1', start: early)],
    });
    await superseded;

    expect(vm.programsForChannel('c1').map((p) => p.id), ['current']);
  });

  test('a stale lazy batch cannot merge into a reloaded window', () async {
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
        'Items': [_channel('c1')],
      },
    );
    final pending = <Completer<Map<String, dynamic>>>[];
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) {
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
        'Items': [_channel('c0'), _channel('c1')],
      },
    );

    final start = DateTime(2026, 9, 9, 20);
    void stubGuide(String prefix) {
      when(
        () => liveTv.getGuide(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      ).thenAnswer((invocation) async {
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
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer((_) async => {'Items': channels});

    final vm = LiveTvGuideViewModel(client);
    await vm.load(initialChannelIds: const ['c7', 'c9']);

    final captured = verify(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: captureAny(named: 'channelIds'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).captured;
    expect(captured.length, 1);
    expect(captured.single, ['c7', 'c9']);
    // The ordered scroll prefix is untouched by a targeted open.
    expect(vm.programsHighWater, 0);
  });

  test('a window move during Sports re-entry waits for the new lineup', () async {
    final next = nextWindow.add(const Duration(minutes: 30));
    var clock = firstWindow;
    _stubChannels(liveTv, [_channel('c0')]);
    final windows = <DateTime>[];
    final requests = stubListings((ids, start) => _listings(ids, sports: true, start: start), windows: windows);
    final vm = await loadGuide(now: () => clock, filter: sportsFilter, windowStart: firstWindow);
    windows.clear();
    requests.clear();

    final lineup = Completer<Map<String, dynamic>>();
    when(() => liveTv.getChannels(
      sortBy: any(named: 'sortBy'),
      sortOrder: any(named: 'sortOrder'),
      fields: any(named: 'fields'),
      enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
      userId: 'user',
      addCurrentProgram: false,
    )).thenAnswer((_) => lineup.future);
    clock = nextWindow;
    final reentry = vm.reloadIfStale(windowStart: nextWindow);
    await pumpEventQueue();
    await vm.setWindowStart(next, livePosition: true);
    final earlyRequests = List.of(requests);
    lineup.complete({'Items': [_channel('c9')]});
    await reentry;

    expect(earlyRequests, isEmpty);
    expect(windows, everyElement(next));
    expect(requests.expand((ids) => ids).toSet(), {'c9'});
    expect(vm.filteredChannels.single.id, 'c9');
  });

  test('moving the live window replaces a pending first category page', () async {
    _stubChannels(liveTv, [_channel('c0')]);
    final oldPage = Completer<Map<String, dynamic>>();
    final nextPage = Completer<Map<String, dynamic>>();
    final starts = <DateTime>[];
    stubListings((_, date) => date == firstWindow ? oldPage.future : nextPage.future,
        category: GuideFilter.sports, windows: starts);
    final (vm, opening) = await startGuide(sportsFilter, windowStart: firstWindow);
    expect(starts, [firstWindow]);

    final moving = vm.setWindowStart(nextWindow, livePosition: true);
    await pumpEventQueue();
    expect(starts, [firstWindow, nextWindow]);
    oldPage.complete(_listings(['c0'], sports: true, start: firstWindow));
    await opening;
    expect(vm.state, GuideState.loading);
    nextPage.complete(_listings(['c0'], sports: true, start: nextWindow));
    await moving;

    expectGuide(vm, sportsFilter, ids: ['c0']);
    expect(vm.programsForChannel('c0').single.startDate.toUtc(), nextWindow);
  });

  for (final category in GuideFilter.values.where((filter) => filter.isProgrammeCategory)) {
    test('moving the window in ${category.name} swaps in the channels that match in the new window', () async {
      _stubChannels(liveTv, _numberedChannels(4));
      final replacement = Completer<void>();
      stubListings((_, start) async {
        if (start == firstWindow) return _listings(['c1', 'c2'], category: category, start: start);
        await replacement.future;
        return _listings(['c0', 'c2'], category: category, start: start);
      }, category: category);
      final vm = await loadGuide(filter: (category, null), windowStart: firstWindow);
      expectGuide(vm, (category, null), ids: ['c1', 'c2']);
      final states = <GuideState>{};
      vm.addListener(() => states.add(vm.state));

      final moving = vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      expectGuide(vm, (category, null), ids: ['c1', 'c2']);
      replacement.complete();
      await moving;
      await pumpEventQueue();

      expectGuide(vm, (category, null), ids: ['c0', 'c2']);
      expect(shownStarts(vm), {nextWindow});
      expect(states, isNot(contains(GuideState.loading)));
    });
  }

  for (final (name, opened) in [('a failed Retry', true), ('a failed opening', false)]) {
    test('Favorites recovers from $name when the favorites change', () async {
      _stubChannels(liveTv, _numberedChannels(2, allFavorites: true));
      var failing = !opened;
      stubListings((ids, start) {
        if (failing) throw TimeoutException('listings');
        return _listings(ids, start: start);
      });
      final vm = await loadGuide(filter: favoritesFilter, windowStart: firstWindow);
      if (opened) {
        failing = true;
        await vm.setWindowStart(nextWindow);
        await vm.retry();
      }
      expect(vm.showsError, isTrue);

      failing = false;
      syncFavorite(vm, 'c0', false);
      await pumpEventQueue();
      expectGuide(vm, favoritesFilter, ids: ['c1']);
      expect(shownStarts(vm), {opened ? nextWindow : firstWindow});
    });

    for (final inGuide in [false, true]) {
      test('Favorites is empty after $name when the last favorite is removed (in the guide: $inGuide)', () async {
        _stubChannels(liveTv, _numberedChannels(1, allFavorites: true));
        var failing = !opened;
        stubListings((ids, start) {
          if (failing) throw TimeoutException('listings');
          return _listings(ids, start: start);
        });
        final vm = await loadGuide(filter: favoritesFilter, windowStart: firstWindow);
        if (opened) {
          failing = true;
          await vm.setWindowStart(nextWindow);
          await vm.retry();
        }
        expect(vm.showsError, isTrue);

        if (inGuide) {
          stubUnfavorite('c0');
          await vm.toggleChannelFavorite('c0');
        } else {
          syncFavorite(vm, 'c0', false);
        }
        await pumpEventQueue();
        expectGuide(vm, favoritesFilter, ids: []);
      });
    }
  }

  test('leaving Movies while it recovers from a failed update stops its paging', () async {
    _stubChannels(liveTv, _numberedChannels(400));
    final ordinary = stubListings((ids, start) => _listings(ids, start: start));
    var failing = false;
    final recovery = Completer<void>();
    stubListings((ids, start) async {
      if (failing) throw TimeoutException('half hour');
      if (start == nextWindow) await recovery.future;
      return _listings(ids.take(24), category: GuideFilter.movies, start: start);
    }, category: GuideFilter.movies);
    final vm = await loadGuide(filter: (GuideFilter.movies, null), windowStart: firstWindow);
    failing = true;
    await vm
        .setWindowStart(nextWindow, livePosition: true, keepRowsOnFailure: true)
        .catchError((_) {});

    failing = false;
    final paging = vm.loadMorePrograms();
    await pumpEventQueue();
    await selectFilter(vm, GuideFilter.all);
    recovery.complete();
    await paging;
    await pumpEventQueue();
    expectGuide(vm, all);
    expect(ordinary, [[for (var i = 0; i < 50; i++) 'c$i']]);
    expect(shownStarts(vm), {nextWindow});
  });

  // Each category with how many channels it asks for at a time.
  for (final (category, page) in [(GuideFilter.movies, 200), (GuideFilter.premiere, 50)]) {
    final choice = (category, null);

    test('a failed window move in ${category.name} offers Retry for the new window', () async {
      _stubChannels(liveTv, _numberedChannels(4));
      var failing = true;
      stubListings((_, start) {
        if (start == firstWindow) return _listings(['c1', 'c2'], category: category, start: start);
        if (failing) throw TimeoutException('window move');
        return _listings(['c0', 'c2'], category: category, start: start);
      }, category: category);
      final vm = await loadGuide(filter: choice, windowStart: firstWindow);

      await vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      expectGuide(vm, choice, state: GuideState.error);

      failing = false;
      await vm.retry();
      await pumpEventQueue();
      expectGuide(vm, choice, ids: ['c0', 'c2']);
      expect(shownStarts(vm), {nextWindow});
    });

    for (final leaves in [false, true]) {
      test('paging ${category.name} during a window move never mixes windows '
          '(visits All Channels: $leaves)', () async {
        // Even channels match in the first window and odd ones in the next.
        final lineup = _numberedChannels(page * 3);
        _stubChannels(liveTv, lineup);
        final early = Completer<void>();
        stubListings((ids, start) async {
          if (start == nextWindow && ids.contains('c1')) await early.future;
          final parity = start == firstWindow ? 0 : 1;
          return _listings(ids.where((id) => int.parse(id.substring(1)) % 2 == parity),
              category: category, start: start);
        }, category: category);
        final vm = await loadGuide(filter: choice, windowStart: firstWindow);
        expect(vm.filteredChannels, hasLength(page ~/ 2));
        var mixed = false;
        vm.addListener(() {
          if (vm.filter == category && shownStarts(vm).length > 1) mixed = true;
        });

        final moving = vm.setWindowStart(nextWindow);
        await pumpEventQueue();
        unawaited(vm.loadMorePrograms());
        await pumpEventQueue();
        if (leaves) {
          await selectFilter(vm, GuideFilter.all);
          await selectFilter(vm, category);
        }
        early.complete();
        await moving;
        await pumpEventQueue();

        expect(mixed, isFalse, reason: 'rows from two windows were shown together');
        expectGuide(vm, choice);
        expect(shownStarts(vm), {nextWindow});
        expect(vm.filteredChannels.first.id, 'c1');
        for (var i = 0; i < 3 && vm.hasMorePrograms; i++) {
          await vm.loadMorePrograms();
        }
        expectGuide(vm, choice, ids: [for (var i = 1; i < lineup.length; i += 2) 'c$i']);
        expect(shownStarts(vm), {nextWindow});
      });
    }

    test('a new window offers Retry when finding later ${category.name} fails', () async {
      _stubChannels(liveTv, _numberedChannels(page * 2));
      var failing = true;
      stubListings((ids, start) {
        if (start == firstWindow) return _listings(ids.take(24), category: category, start: start);
        if (failing && ids.contains('c$page')) throw TimeoutException('later channels');
        return _listings(ids.where((id) => id == 'c$page'), category: category, start: start);
      }, category: category);
      final vm = await loadGuide(filter: choice, windowStart: firstWindow);
      expect(vm.filteredChannels, hasLength(24));

      await vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      expectGuide(vm, choice, state: GuideState.error);

      failing = false;
      await vm.retry();
      await pumpEventQueue();
      expectGuide(vm, choice, ids: ['c$page']);
      expect(shownStarts(vm), {nextWindow});
    });

    test('${category.name} loads later channels again after a failed half-hour update', () async {
      _stubChannels(liveTv, _numberedChannels(page * 2));
      var failing = false;
      stubListings((ids, start) {
        if (failing) throw TimeoutException('half hour');
        return _listings(ids.take(24), category: category, start: start);
      }, category: category);
      final vm = await loadGuide(filter: choice, windowStart: firstWindow);
      final firstRows = [for (var i = 0; i < 24; i++) 'c$i'];

      failing = true;
      await expectLater(
        vm.setWindowStart(nextWindow, livePosition: true, keepRowsOnFailure: true),
        throwsA(isA<TimeoutException>()),
      );
      expect(vm.hasMorePrograms, isTrue);
      final states = <GuideState>{};
      vm.addListener(() => states.add(vm.state));

      await vm.loadMorePrograms();
      expect(vm.showsError, isFalse);
      expect(vm.hasFailedPage, isTrue);
      expect(vm.filteredChannels.map((c) => c.id), firstRows);
      expect(shownStarts(vm), {firstWindow});

      failing = false;
      await vm.retry();
      expectGuide(vm, choice, ids: [...firstRows, for (var i = 0; i < 24; i++) 'c${page + i}']);
      expect(shownStarts(vm), {nextWindow});
      expect(states, isNot(contains(GuideState.loading)));
    });

    test('scrolling ${category.name} during a half-hour update does not ask twice', () async {
      _stubChannels(liveTv, _numberedChannels(page * 2));
      final update = Completer<void>();
      final requests = stubListings((ids, start) async {
        if (start == nextWindow) await update.future;
        return _listings(ids.take(24), category: category, start: start);
      }, category: category);
      final vm = await loadGuide(filter: choice, windowStart: firstWindow);

      final moving = vm.setWindowStart(nextWindow, livePosition: true, keepRowsOnFailure: true);
      await pumpEventQueue();
      final pending = requests.length;
      final paging = vm.loadMorePrograms();
      await pumpEventQueue();
      expect(requests, hasLength(pending));

      update.complete();
      await Future.wait([moving, paging]);
      expect(shownStarts(vm), {nextWindow});
    });

    test('All Channels follows a window move whose ${category.name} request fails after leaving', () async {
      _stubChannels(liveTv, _numberedChannels(60));
      final categoryPage = Completer<void>();
      stubListings((ids, start) async {
        // All Channels has only asked for its first 50, so c50 marks a category request.
        if (start == nextWindow && ids.contains('c50')) await categoryPage.future;
        return {'Items': [
          for (final id in ids) _program('p-$id', id, start: start, category: id == 'c1' ? category : null),
        ]};
      });
      final vm = await loadGuide(windowStart: firstWindow);
      await selectFilter(vm, category);
      expectGuide(vm, choice, ids: ['c1']);

      final moving = vm.setWindowStart(nextWindow).catchError((_) {});
      await pumpEventQueue();
      await selectFilter(vm, GuideFilter.all);
      final states = <GuideState>{};
      vm.addListener(() => states.add(vm.state));
      categoryPage.completeError(TimeoutException('category page'));
      await moving;
      await pumpEventQueue();

      expectGuide(vm, all);
      expect(states, isNot(contains(GuideState.loading)));
      expect({
        for (var i = 0; i < 50; i++) vm.programsForChannel('c$i').single.startDate.toUtc(),
      }, {nextWindow});
    });
  }

  for (final returns in [false, true]) {
    test('a late Sports reply for a window already left is ignored (back to the first: $returns)', () async {
      _stubChannels(liveTv, _numberedChannels(3));
      final last = returns ? firstWindow : nextWindow.add(const Duration(hours: 1));
      final late = Completer<void>();
      stubListings((_, start) async {
        if (start == nextWindow) await late.future;
        return _listings([start == nextWindow ? 'c0' : start == firstWindow ? 'c1' : 'c2'],
            sports: true, start: start);
      }, category: GuideFilter.sports);
      final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);

      final left = vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      await vm.setWindowStart(last);
      await pumpEventQueue();
      late.complete();
      await left;
      await pumpEventQueue();

      expectGuide(vm, sportsFilter, ids: [returns ? 'c1' : 'c2']);
      expect(vm.programsForChannel(returns ? 'c1' : 'c2').single.startDate.toUtc(), last);
    });
  }

  for (final searching in [false, true]) {
    for (final fails in [false, true]) {
      test('returning to Sports after leaving a window refresh shows the current window '
          '(searching: $searching, refresh fails: $fails)', () async {
        _stubChannels(liveTv, _numberedChannels(2));
        final refresh = Completer<void>();
        stubListings((ids, start) => _listings(ids, start: start));
        var moved = false;
        stubListings((_, start) async {
          if (start == firstWindow) return _listings(['c0'], sports: true, start: start);
          if (!moved) {
            moved = true;
            await refresh.future;
          }
          return _listings(['c1'], sports: true, start: start);
        }, category: GuideFilter.sports);
        final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);

        final moving = vm.setWindowStart(nextWindow).catchError((_) {});
        await pumpEventQueue();
        if (fails) {
          refresh.completeError(TimeoutException('Sports refresh'));
          await moving;
        }
        await (searching ? searchFor(vm, 'Ch') : selectFilter(vm, GuideFilter.all));
        expect(vm.filterChoice, all);
        await selectFilter(vm, GuideFilter.sports);
        expect(vm.filteredChannels.map((c) => c.id), isNot(contains('c0')));
        if (!fails) refresh.complete();
        await moving;
        await pumpEventQueue();

        expectGuide(vm, sportsFilter, ids: ['c1']);
        expect(vm.programsForChannel('c1').single.startDate.toUtc(), nextWindow);
      });
    }
  }

  for (final (category, page) in [(GuideFilter.sports, 200), (GuideFilter.premiere, 50)]) {
    for (final fails in [false, true]) {
      test('a window move swaps ${category.name} rows once every page is in (last page fails: $fails)', () async {
        _stubChannels(liveTv, _numberedChannels(page * 2));
        final lastPage = Completer<void>();
        stubListings((ids, start) async {
          if (start == nextWindow && ids.contains('c$page')) await lastPage.future;
          final rows = start == firstWindow ? {'c0', 'c$page'} : {'c1', 'c${page + 1}'};
          return {'Items': [
            for (final id in ids)
              if (rows.contains(id)) _program('p-$id', id, start: start, isSports: true, isPremiere: true),
          ]};
        }, category: category);
        final vm = await loadGuide(filter: (category, null), windowStart: firstWindow);
        List<String> rows() => [for (final channel in vm.filteredChannels) channel.id];
        final old = ['c0', 'c$page'];
        expect(rows(), old);
        final shown = [old];
        vm.addListener(() {
          if (rows().join() != shown.last.join()) shown.add(rows());
        });

        final moving = vm.setWindowStart(nextWindow).catchError((_) {});
        await pumpEventQueue();
        expect(rows(), old);
        fails ? lastPage.completeError(TimeoutException('last page')) : lastPage.complete();
        await moving;
        await pumpEventQueue();

        if (!fails) {
          expect(shown, [old, ['c1', 'c${page + 1}']]);
        } else {
          final starts = {for (final id in rows()) vm.programsForChannel(id).single.startDate.toUtc()};
          expect(starts.length, lessThan(2), reason: 'rows from two windows: ${rows()}');
        }
      });
    }
  }

  for (final paging in [false, true]) {
    test('a new window finds Sports past the channels checked so far (page pending: $paging)', () async {
      _stubChannels(liveTv, _numberedChannels(601));
      final oldPage = Completer<void>();
      stubListings((ids, start) async {
        if (start == nextWindow) return _listings(ids.where((id) => id == 'c500'), sports: true, start: start);
        if (!ids.contains('c0')) await oldPage.future;
        return _listings(ids.take(24), sports: true, start: start);
      }, category: GuideFilter.sports);
      final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);
      expect(vm.filteredChannels, hasLength(24));
      if (paging) unawaited(vm.loadMorePrograms());
      await pumpEventQueue();

      await vm.setWindowStart(nextWindow);
      await pumpEventQueue();
      oldPage.complete();
      await pumpEventQueue();

      expectGuide(vm, sportsFilter, ids: ['c500']);
    });
  }

  test('returning to Sports does not mix an old page with the intervening window', () async {
    _stubChannels(liveTv, _numberedChannels(400));
    final oldPage = Completer<void>();
    final returning = Completer<void>();
    var initial = true;
    stubListings((ids, start) async {
      if (start == firstWindow) {
        if (ids.contains('c200')) {
          await oldPage.future;
        } else if (!initial) {
          await returning.future;
        }
      }
      return _listings(ids.take(24), sports: true, start: start);
    }, category: GuideFilter.sports);
    final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);
    initial = false;
    final paging = vm.loadMorePrograms();
    await pumpEventQueue();
    await vm.setWindowStart(nextWindow);
    final back = vm.setWindowStart(firstWindow);
    await pumpEventQueue();

    oldPage.complete();
    await paging;
    await pumpEventQueue();
    expect(shownStarts(vm), {nextWindow});
    returning.complete();
    await back;
    await pumpEventQueue();
    expect(shownStarts(vm), {firstWindow});
  });

  test('changing the sort while Movies moves to a new window shows the new window', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    final late = Completer<void>();
    var moves = 0;
    stubListings((ids, start) async {
      if (start == nextWindow && ++moves == 1) await late.future;
      return _listings([start == firstWindow ? 'c0' : 'c1'], category: GuideFilter.movies, start: start);
    }, category: GuideFilter.movies);
    final vm = await loadGuide(filter: (GuideFilter.movies, null), windowStart: firstWindow);
    final moving = vm.setWindowStart(nextWindow);
    await pumpEventQueue();
    vm.setSortBy(ChannelSortBy.name);
    await pumpEventQueue();
    expectGuide(vm, (GuideFilter.movies, null), ids: ['c1']);
    late.complete();
    await moving;
    await pumpEventQueue();
    expectGuide(vm, (GuideFilter.movies, null), ids: ['c1']);
    expect(shownStarts(vm), {nextWindow});
  });

  test('changing the sort in All Channels after the window moved keeps the rows up', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    stubListings((ids, start) => _listings(ids, start: start));
    final vm = await loadGuide(windowStart: firstWindow);
    await vm.setWindowStart(nextWindow);
    vm.setSortBy(ChannelSortBy.name);
    expectGuide(vm, all, ids: ['c0', 'c1', 'c2']);
  });

  for (final fails in [true, false]) {
    test('a listings refresh during a window move leaves Movies usable (request fails: $fails)', () async {
      _stubChannels(liveTv, _numberedChannels(601));
      final page = Completer<void>();
      stubListings((ids, start) => _listings(ids, start: start));
      stubListings((ids, start) async {
        if (start == firstWindow) return _listings(ids.take(24), category: GuideFilter.movies, start: start);
        if (ids.contains('c0')) await page.future;
        return _listings(ids.where((id) => id == 'c500'), category: GuideFilter.movies, start: start);
      }, category: GuideFilter.movies);
      final vm = await loadGuide(filter: (GuideFilter.movies, null), windowStart: firstWindow);
      final moving = vm.setWindowStart(nextWindow).catchError((_) {});
      await pumpEventQueue();
      await vm.replacePrograms(channelIds: ['c0'], from: nextWindow, to: nextWindow.add(const Duration(hours: 3)));
      fails ? page.completeError(TimeoutException('movies')) : page.complete();
      await moving;
      await pumpEventQueue();
      expectGuide(vm, (GuideFilter.movies, null),
          ids: fails ? null : ['c500'], state: fails ? GuideState.error : GuideState.ready);
    });
  }

  test('a new window with no matches anywhere asks each channel only once', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    var requests = 0;
    stubListings((_, start) {
      requests++;
      return _listings(start == firstWindow ? ['c1'] : [], category: GuideFilter.movies, start: start);
    }, category: GuideFilter.movies);
    final vm = await loadGuide(filter: (GuideFilter.movies, null), windowStart: firstWindow);
    requests = 0;
    await vm.setWindowStart(nextWindow);
    await pumpEventQueue();
    expect(requests, 1);
    expectGuide(vm, (GuideFilter.movies, null), ids: []);
  });

  test('Record in Sports asks only for the rows on show', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    final asked = <List<String>>[];
    stubListings((ids, _) {
      asked.add([...ids]);
      return _listings(['c1'], sports: true);
    }, category: GuideFilter.sports);
    final vm = await loadGuide(filter: sportsFilter);
    asked.clear();
    await vm.recordingChanged();
    expect(asked, [['c1']]);
  });

  test('moving the window while Sports shows an error loads the new time', () async {
    _stubChannels(liveTv, _numberedChannels(3));
    var offline = true;
    stubListings((_, start) {
      if (offline) throw TimeoutException('Sports page');
      return _listings(['c1'], sports: true, start: start);
    }, category: GuideFilter.sports);
    final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);
    expectGuide(vm, sportsFilter, state: GuideState.error);
    offline = false;
    await vm.setWindowStart(nextWindow);
    expectGuide(vm, sportsFilter, ids: ['c1']);
    expect(shownStarts(vm), {nextWindow});
  });

  test('Sports shows the current window after it moved in All Channels', () async {
    _stubChannels(liveTv, _numberedChannels(2));
    stubListings((_, start) => _listings([start == firstWindow ? 'c0' : 'c1'], sports: true, start: start),
        category: GuideFilter.sports);
    final vm = await loadGuide(windowStart: firstWindow);
    await selectFilter(vm, GuideFilter.sports);
    expectGuide(vm, sportsFilter, ids: ['c0']);
    await selectFilter(vm, GuideFilter.all);
    await vm.setWindowStart(nextWindow);
    await selectFilter(vm, GuideFilter.sports);

    expectGuide(vm, sportsFilter, ids: ['c1']);
    expect(vm.programsForChannel('c1').single.startDate.toUtc(), nextWindow);
  });

  for (final opening in [true, false]) {
    for (final fails in [false, true]) {
      test('changing the sort during the first Sports page still finishes loading '
          '(opening: $opening, old page fails: $fails)', () async {
        // Number order is the reverse of name order.
        _stubChannels(liveTv, [for (var i = 0; i < 3; i++) _channel('c$i', number: '${3 - i}')]);
        final oldPage = Completer<Map<String, dynamic>>();
        var pages = 0;
        stubListings((_, _) => ++pages == 1 ? oldPage.future : _listings(['c0', 'c1'], sports: true),
            category: GuideFilter.sports);
        final vm = makeGuide(filter: opening ? sportsFilter : all, sortBy: ChannelSortBy.number);
        final load = vm.load();
        await pumpEventQueue();
        if (!opening) await selectFilter(vm, GuideFilter.sports);
        expectGuide(vm, sportsFilter, state: GuideState.loading);

        vm.setSortBy(ChannelSortBy.name);
        await pumpEventQueue();
        expectGuide(vm, sportsFilter, ids: ['c0', 'c1']);

        fails ? oldPage.completeError(TimeoutException('old order')) : oldPage.complete(_listings(['c2'], sports: true));
        await load;
        await pumpEventQueue();
        expectGuide(vm, sportsFilter, ids: ['c0', 'c1']);
      });
    }
  }

  for (final target in [GuideFilter.all, GuideFilter.favorites]) {
    for (final opening in [true, false]) {
      test('$target shows its listings after Sports failed (opening: $opening)', () async {
        _stubChannels(liveTv, _numberedChannels(2, favorites: {1}));
        stubListings((ids, _) => _listings(ids));
        stubListings((_, _) => throw TimeoutException('Sports page'), category: GuideFilter.sports);
        final vm = await loadGuide(filter: opening ? sportsFilter : all);
        if (!opening) await selectFilter(vm, GuideFilter.sports);
        expectGuide(vm, sportsFilter, state: GuideState.error);

        await selectFilter(vm, target);
        // The screen asks for listings as it draws the rows.
        await vm.loadMorePrograms();
        expectGuide(vm, (target, null), ids: [if (target == GuideFilter.all) 'c0', 'c1']);
        expect(vm.programsForChannel('c1').single.id, 'p-c1');
      });
    }

    for (final reloading in [false, true]) {
      test('$target still shows a channel list failure (reloading: $reloading)', () async {
        _stubChannels(liveTv, _numberedChannels(2, favorites: {1}));
        stubListings((ids, _) => _listings(ids, sports: true));
        final vm = makeGuide(filter: sportsFilter);
        if (reloading) await vm.load();
        when(() => liveTv.getChannels(
          sortBy: any(named: 'sortBy'),
          sortOrder: any(named: 'sortOrder'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          userId: any(named: 'userId'),
          addCurrentProgram: any(named: 'addCurrentProgram'),
        )).thenThrow(TimeoutException('channel list'));
        await vm.load();
        expectGuide(vm, sportsFilter, state: GuideState.error);

        await selectFilter(vm, target);
        expectGuide(vm, (target, null), state: GuideState.error);
      });
    }
  }

  test(
    'moving the window replaces loaded rows without a loading state',
    () async {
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
          'Items': [_channel('c0')],
        },
      );

      final firstStart = DateTime(2026, 9, 9, 20);
      final secondStart = firstStart.add(const Duration(minutes: 30));
      final replacement = Completer<Map<String, dynamic>>();
      var call = 0;
      when(
        () => liveTv.getGuide(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      ).thenAnswer((_) {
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
      expect(vm.windowStart, secondStart);
      expect(vm.programsForChannel('c0').single.id, 'old');

      replacement.complete({
        'Items': [_program('new', 'c0', start: secondStart)],
      });
      await moving;
      expect(vm.programsForChannel('c0').single.id, 'new');
    },
  );

  group('program-end boundary refresh', () {
    final base = DateTime.now();
    late DateTime clock;
    late int guideCalls;
    late List<Map<String, dynamic>> items;
    late List<DateTime> requestedFrom;
    late List<DateTime> requestedTo;
    late List<List<String>> requestedChannelIds;
    late bool guideThrows;

    DateTime at(int minutes) => base.add(Duration(minutes: minutes));

    setUp(() {
      clock = base;
      guideCalls = 0;
      guideThrows = false;
      items = <Map<String, dynamic>>[];
      requestedFrom = <DateTime>[];
      requestedTo = <DateTime>[];
      requestedChannelIds = <List<String>>[];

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
          'Items': [_channel('c0')],
        },
      );

      when(
        () => liveTv.getGuide(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      ).thenAnswer((invocation) async {
        guideCalls++;
        requestedFrom.add(invocation.namedArguments[#startDate] as DateTime);
        requestedTo.add(invocation.namedArguments[#endDate] as DateTime);
        requestedChannelIds.add(
          List<String>.from(
            invocation.namedArguments[#channelIds] as List<String>,
          ),
        );
        if (guideThrows) throw StateError('guide unavailable');
        return {'Items': List<Map<String, dynamic>>.from(items)};
      });
    });

    // A retained ended program plus one airing program. The schedule stops at
    // at(30), so a refresh past that boundary genuinely needs extending.
    void seedLapsingSchedule() {
      items = [
        _span('ended', 'c0', at(-90), at(-60)),
        _span('airing', 'c0', at(-60), at(30)),
      ];
    }

    test('the boundary is the next future end, not the retained minimum', () {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      return vm.load().then((_) {
        vm.scheduleBoundaryRefresh();
        // at(-60) is retained by the back-slice and must never be selected.
        expect(vm.boundaryDueAt, at(30));
        vm.cancelBoundaryRefresh();
      });
    });

    test(
      'a cached future start promotes without a future-guide reload',
      () async {
        items = [_span('upcoming', 'c0', at(30), at(60))];
        final vm = LiveTvGuideViewModel(client, now: () => clock);
        await vm.load(windowStart: at(90), livePosition: false);

        vm.scheduleBoundaryRefresh();
        expect(vm.boundaryDueAt, at(30));

        clock = at(31);
        await vm.handleBoundaryElapsed();

        expect(guideCalls, 1);
        expect(vm.boundaryDueAt, at(60));
        vm.cancelBoundaryRefresh();
      },
    );

    test('an elapsed boundary refreshes exactly once, not in a loop', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();
      expect(guideCalls, 1);

      clock = at(31);
      await vm.handleBoundaryElapsed();
      await pumpEventQueue();

      // The server returns the same retained programs. One request, no storm.
      expect(guideCalls, 2);
      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      // Both past boundaries are processed, so neither can be selected again.
      expect(vm.nextBoundaryAt, isNull);
      vm.cancelBoundaryRefresh();
    });

    test('no newer coverage arms the retry delay', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();

      clock = at(31);
      await vm.handleBoundaryElapsed();

      expect(
        vm.boundaryDueAt,
        at(31).add(LiveTvGuideViewModel.noNewCoverageRetry),
      );
      vm.cancelBoundaryRefresh();
    });

    test('a cached next program promotes with no request', () async {
      items = [
        _span('ended', 'c0', at(-90), at(-60)),
        _span('airing', 'c0', at(-60), at(30)),
        _span('next', 'c0', at(30), at(90)),
      ];
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();
      expect(guideCalls, 1);

      clock = at(31);
      await vm.handleBoundaryElapsed();

      expect(guideCalls, 1);
      expect(vm.boundaryDueAt, at(90));
      vm.cancelBoundaryRefresh();
    });

    test(
      'boundary refresh preserves the viewport and covers live horizon',
      () async {
        seedLapsingSchedule();
        final vm = LiveTvGuideViewModel(client, now: () => clock);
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
        vm.cancelBoundaryRefresh();
      },
    );

    test(
      'rolling refresh reanchors beyond cached coverage in one bounded window',
      () async {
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
            'Items': [_channel('c0'), _channel('c1')],
          },
        );
        items = [
          _span('old-0', 'c0', at(-60), at(30)),
          _span('old-1', 'c1', at(-60), at(30)),
        ];
        final vm = LiveTvGuideViewModel(client, now: () => clock);
        await vm.load();

        // The cache ends before the current clock. Staleness is coverage-based.
        clock = at(45);
        items = [
          _span('new-0', 'c0', at(35), at(90)),
          _span('new-1', 'c1', at(35), at(90)),
        ];
        await vm.refreshCarouselPrograms();

        expect(guideCalls, 2);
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
        vm.cancelBoundaryRefresh();
      },
    );

    test('overlapping rolling refresh calls share one request', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();

      final reply = Completer<Map<String, dynamic>>();
      when(() => _guide(liveTv)).thenAnswer((_) {
        guideCalls++;
        return reply.future;
      });

      final first = vm.refreshCarouselPrograms();
      await pumpEventQueue();
      final second = vm.refreshCarouselPrograms();

      expect(second, same(first));
      expect(guideCalls, 2);
      reply.complete({
        'Items': [_span('new', 'c0', at(-10), at(90))],
      });
      await Future.wait([first, second]);

      expect(vm.programsForChannel('c0').single.id, 'new');
      vm.cancelBoundaryRefresh();
    });

    test('a superseding replacement rejects a stale rolling reply', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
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
      vm.cancelBoundaryRefresh();
    });

    test('a failed rolling refresh preserves the existing cache', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();

      guideThrows = true;
      await vm.refreshCarouselPrograms();

      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      expect(vm.boundaryDueAt, clock.add(LiveTvGuideViewModel.failureBackoff));
      vm.cancelBoundaryRefresh();
    });

    test('a disposed view model ignores a rolling refresh request', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      clearInteractions(liveTv);

      vm.dispose();
      await vm.refreshCarouselPrograms();

      verifyNever(
        () => liveTv.getGuide(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      );
    });

    test('a failed refresh backs off and keeps the data', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();

      clock = at(31);
      guideThrows = true;
      await vm.handleBoundaryElapsed();

      expect(vm.programsForChannel('c0').map((p) => p.id), ['ended', 'airing']);
      expect(vm.boundaryDueAt, at(31).add(LiveTvGuideViewModel.failureBackoff));
      vm.cancelBoundaryRefresh();
    });

    test('a boundary passed while suspended refreshes on resume', () async {
      seedLapsingSchedule();
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();

      // The timer couldn't fire while the app was suspended.
      clock = at(45);
      vm.scheduleBoundaryRefresh();
      await pumpEventQueue();

      expect(guideCalls, 2);
      vm.cancelBoundaryRefresh();
    });

    test('an empty schedule arms no timer', () async {
      items = <Map<String, dynamic>>[];
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();
      vm.scheduleBoundaryRefresh();

      expect(vm.boundaryDueAt, isNull);
      expect(guideCalls, 1);
    });

    test('an all-expired schedule refreshes immediately once', () async {
      items = [_span('expired', 'c0', at(-90), at(-30))];
      final vm = LiveTvGuideViewModel(client, now: () => clock);
      await vm.load();

      vm.scheduleBoundaryRefresh();
      await pumpEventQueue();

      expect(guideCalls, 2);
      expect(
        vm.boundaryDueAt,
        clock.add(LiveTvGuideViewModel.noNewCoverageRetry),
      );
      vm.cancelBoundaryRefresh();
    });
  });

  group('re-entry and exit', () {
    setUp(() {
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
          'Items': [_channel('c0')],
        },
      );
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

        verify(
          () => liveTv.getGuide(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            channelIds: any(named: 'channelIds'),
            fields: any(named: 'fields'),
            enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
            enableImages: any(named: 'enableImages'),
            enableUserData: any(named: 'enableUserData'),
            userId: any(named: 'userId'),
          ),
        ).called(1);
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

      verifyNever(
        () => liveTv.getGuide(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      );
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

      verify(
        () => liveTv.getGuide(
          startDate: liveStart,
          endDate: any(named: 'endDate'),
          channelIds: any(named: 'channelIds'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          enableImages: any(named: 'enableImages'),
          enableUserData: any(named: 'enableUserData'),
          userId: any(named: 'userId'),
        ),
      ).called(1);
    });
  });

  group('recording defaults carry the program id', () {
    setUp(() {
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
          'Items': [_channel('c0')],
        },
      );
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
      when(
        () => liveTv.getChannels(
          sortBy: any(named: 'sortBy'),
          sortOrder: any(named: 'sortOrder'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          userId: any(named: 'userId'),
          addCurrentProgram: any(named: 'addCurrentProgram'),
        ),
      ).thenAnswer((_) async => {'Items': channels});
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

  test('channel favorites follow user-data updates and the favorites filter', () async {
    _stubChannels(liveTv, [_channel('c1'), _channel('c2')]);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    expect(vm.filteredChannels, isEmpty);

    userDataSync.publish('c2', {'IsFavorite': true});
    vm.syncChannelUserData();
    expect(vm.filteredChannels.map((channel) => channel.id), ['c2']);
    userDataSync.publish('c2', {'IsFavorite': false});
    vm.syncChannelUserData();
    expect(vm.filteredChannels, isEmpty);
    vm.dispose();
  });

  test('a channel favorited under the favorites filter gets its programs', () async {
    _stubChannels(liveTv, [
      for (var i = 0; i < 120; i++) _channel('c$i', number: '$i'),
    ]);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    expect(vm.hasProgramsFor('c110'), isFalse);

    userDataSync.publish('c110', {'IsFavorite': true});
    vm.syncChannelUserData();
    await Future<void>.delayed(Duration.zero);
    expect(vm.hasProgramsFor('c110'), isTrue);
    vm.dispose();
  });

  test('overlapping program requests fetch a channel once', () async {
    _stubChannels(liveTv, [
      for (var i = 0; i < 120; i++) _channel('c$i', number: '$i'),
    ]);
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
    _stubChannels(liveTv, [
      for (var i = 0; i < 120; i++) _channel('c$i', number: '$i'),
    ]);
    final vm = LiveTvGuideViewModel(client);
    await vm.load();
    vm.setFilter(GuideFilter.favorites);
    when(() => _guide(liveTv)).thenThrow(Exception('offline'));

    userDataSync.publish('c110', {'IsFavorite': true});
    vm.syncChannelUserData();
    await pumpEventQueue();
    expect(vm.hasProgramsFor('c110'), isFalse);

    when(() => _guide(liveTv)).thenAnswer((_) async => {'Items': <dynamic>[]});
    await vm.ensureProgramsForChannels(['c110']);
    expect(vm.hasProgramsFor('c110'), isTrue);
    vm.dispose();
  });

  test('a lazy batch waits on a request already out and retries it', () async {
    _stubChannels(liveTv, [
      for (var i = 0; i < 120; i++) _channel('c$i', number: '$i'),
    ]);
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

  test('a lineup from before a user switch is dropped', () async {
    final reply = Completer<Map<String, dynamic>>();
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer((_) => reply.future);
    final vm = LiveTvGuideViewModel(client);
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

    expect(userDataSync.favoriteFor('c1'), isNull);
    vm.dispose();
  });

  group('category filters', () {
    test('a category chip walks the lineup in flagged batches', () async {
      final channels = List.generate(120, (i) => _channel('c$i', number: '$i'));
      _stubChannels(liveTv, channels);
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
      _stubChannels(
        liveTv,
        List.generate(500, (i) => _channel('c$i', number: '$i')),
      );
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
        _stubChannels(
          liveTv,
          List.generate(500, (i) => _channel('c$i', number: '$i')),
        );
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

    test('a sparse category keeps walking until it finds rows', () async {
      _stubChannels(
        liveTv,
        List.generate(1000, (i) => _channel('c$i', number: '$i')),
      );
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
      _stubChannels(
        liveTv,
        List.generate(120, (i) => _channel('c$i', number: '$i')),
      );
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

    test('an older category page cannot overwrite a station lookup', () async {
      _stubChannels(liveTv, _numberedChannels(400));
      final older = Completer<Map<String, dynamic>>();
      var attempt = 0;
      final requests = stubListings((ids, _) {
        if (++attempt == 1) return _listings(ids.take(24), sports: true);
        if (attempt == 2) return older.future;
        return {'Items': [_program('new', 'c350', isSports: true)]};
      }, category: GuideFilter.sports);
      final vm = await loadGuide();
      await selectFilter(vm, GuideFilter.sports);

      final page = vm.loadMorePrograms();
      await pumpEventQueue();
      expect(requests[1], contains('c350'));
      await vm.ensureCategoryChannel('c350');
      expect(requests.last, ['c350']);
      expect(vm.programsForChannel('c350').single.id, 'new');

      older.complete({'Items': [_program('old', 'c350', isSports: true)]});
      await page;
      expect(vm.programsForChannel('c350').single.id, 'new');
    });

    test('a category station lookup cannot skip a later page in a new window', () async {
      _stubChannels(liveTv, _numberedChannels(201));
      stubListings((ids, start) {
        final matches = ids.where((id) => id != 'c200' || start == nextWindow);
        return _listings(matches, sports: true, start: start);
      }, category: GuideFilter.sports);
      final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);
      expect(vm.hasMorePrograms, isTrue);
      await vm.ensureCategoryChannel('c200');
      expect(vm.hasProgramsFor('c200'), isFalse);
      await vm.setWindowStart(nextWindow);
      await vm.loadMorePrograms();
      expect(vm.filteredChannels.last.id, 'c200');
      expect(vm.programsForChannel('c200').single.startDate.toUtc(), nextWindow);
    });

    test('shifting the window re-fetches the active category', () async {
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
      await vm.shiftWindow(const Duration(hours: 3));

      verify(() => _guide(liveTv, category: GuideFilter.kids)).called(2);
      expect(vm.filteredChannels.map((c) => c.id), ['c5']);
    });
  });

  group('recording changes refresh the loaded rows in place', () {
    Map<String, dynamic> recorded(Map<String, dynamic> program) => {
      ...program,
      'TimerId': 'timer-1',
    };

    for (final fails in [false, true]) {
      test('an old category recording refresh leaves the new window alone (fails: $fails)', () async {
        _stubChannels(liveTv, [_channel('c0')]);
        final pending = Completer<Map<String, dynamic>>();
        var requests = 0;
        stubListings((_, window) {
          if (++requests == 2) return pending.future;
          final listing = _program('sports', 'c0', start: window, isSports: true);
          return {'Items': [window == nextWindow ? recorded(listing) : listing]};
        }, category: GuideFilter.sports);
        final vm = await loadGuide(filter: sportsFilter, windowStart: firstWindow);

        final refresh = vm.recordingChanged();
        await pumpEventQueue();
        await vm.setWindowStart(nextWindow);
        if (fails) {
          pending.completeError(TimeoutException('old recording window'));
        } else {
          pending.complete({'Items': []});
        }
        await refresh;

        expect(requests, 3);
        expectGuide(vm, sportsFilter, ids: ['c0']);
        expect(vm.windowStart, nextWindow);
        await vm.reloadIfRecordingsChanged();
        expect(requests, 4);
        expect(vm.programsForChannel('c0').single.startDate.toUtc(), nextWindow);
        expect(vm.programsForChannel('c0').single.hasTimer, isTrue);
      });
    }

    test('recordingChanged re-reads programs without a loading state', () async {
      _stubChannels(liveTv, [_channel('c0')]);
      when(() => _guide(liveTv)).thenAnswer(
        (_) async => {
          'Items': [_program('p0', 'c0')],
        },
      );
      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      expect(vm.programsForChannel('c0').single.hasTimer, isFalse);

      when(() => _guide(liveTv)).thenAnswer(
        (_) async => {
          'Items': [recorded(_program('p0', 'c0'))],
        },
      );
      final states = <GuideState>[];
      vm.addListener(() => states.add(vm.state));
      final revision = liveTvRecordingRevision.value;
      await vm.recordingChanged();

      expect(states, isNot(contains(GuideState.loading)));
      expect(vm.state, GuideState.ready);
      expect(vm.programsForChannel('c0').single.hasTimer, isTrue);
      expect(liveTvRecordingRevision.value, revision + 1);
    });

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

    test('reloadIfRecordingsChanged does nothing until a recording changes', () async {
      _stubChannels(liveTv, [_channel('c0')]);
      when(() => _guide(liveTv)).thenAnswer(
        (_) async => {
          'Items': [_program('p0', 'c0')],
        },
      );
      final vm = LiveTvGuideViewModel(client);
      await vm.load();
      clearInteractions(liveTv);

      await vm.reloadIfRecordingsChanged();
      verifyNever(() => _guide(liveTv));

      when(() => _guide(liveTv)).thenAnswer(
        (_) async => {
          'Items': [recorded(_program('p0', 'c0'))],
        },
      );
      final states = <GuideState>[];
      vm.addListener(() => states.add(vm.state));
      notifyLiveTvRecordingsChanged();
      await vm.reloadIfRecordingsChanged();

      expect(states, isNot(contains(GuideState.loading)));
      expect(vm.programsForChannel('c0').single.hasTimer, isTrue);

      clearInteractions(liveTv);
      await vm.reloadIfRecordingsChanged();
      verifyNever(() => _guide(liveTv));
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
