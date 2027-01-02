import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteTouchEvent, TvRemoteTouchPhase;
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/data/models/live_tv_recording_state.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_channel_cell.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_filter_rail.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_now_next_card.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_program_cell.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_filter_picker.dart';
import 'package:moonfin/ui/widgets/live_tv/live_tv_recording_icon.dart';
import 'package:moonfin/ui/widgets/horizontal_scroll_section.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_hero_preview.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_window.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/util/focus/siri_remote_glide.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi, ChannelGroupApi {}

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _MockUserLibraryApi extends Mock implements UserLibraryApi {}

/// Deliberately asymmetric row shapes: differing program durations give the
/// rows differing cell counts and boundaries, which is what makes a drifting
/// vertical move visible as a different cell index.
const _durations = <int>[20, 30, 45, 60, 180];

const _channelCount = 48;

/// One batch is 50 channels, so a lineup past that leaves the tail rows
/// genuinely unloaded, the only honest way to observe a loading row.
const _deferredChannelCount = 60;
const _firstDeferredChannelId = 'ch50';

/// The window's left edge, computed exactly as the screen computes it: the
/// previous quarter hour less the fifteen-minute back-slice. Captured once per
/// test so the fixture and the assertions share one origin.
late DateTime _fixtureWindowStart;

int _durationForRow(int row) => _durations[row % _durations.length];

/// The cell boundaries the screen derives for a row, in minutes from the
/// window start. Mirrors `buildRowCells` over a gapless fixture lineup.
int _cellIndexForRow(int row, int minutesFromWindowStart) =>
    minutesFromWindowStart ~/ _durationForRow(row);

int _minutesIntoRowCell(int row, int cellIndex) =>
    cellIndex * _durationForRow(row);

Map<String, dynamic> _channelRaw(int index) => <String, dynamic>{
  'Id': 'ch$index',
  'Name': 'Channel $index',
  'ChannelNumber': '${index + 1}',
  'ImageTags': <String, dynamic>{},
  'UserData': <String, dynamic>{'IsFavorite': false},
};

List<Map<String, dynamic>> _programsFor(String channelId) {
  final row = int.parse(channelId.substring(2));
  final duration = _durationForRow(row);
  final start = _fixtureWindowStart;
  final programs = <Map<String, dynamic>>[];
  // Twelve hours of listings, so whatever window width the surface derives is
  // tiled edge to edge and every row's cells are whole programs.
  for (var minute = 0; minute < 720; minute += duration) {
    programs.add(<String, dynamic>{
      'Id': '$channelId-p$minute',
      'ChannelId': channelId,
      'Name': '$channelId show $minute',
      'StartDate': start.add(Duration(minutes: minute)).toIso8601String(),
      'EndDate': start
          .add(Duration(minutes: minute + duration))
          .toIso8601String(),
    });
  }
  return programs;
}

Widget _hosted(Widget guide, {required bool embedded}) =>
    embedded ? Material(color: Colors.black, child: guide) : guide;

/// `AlertDialog.adaptive` builds a private subclass, which `find.byType` will
/// not match, so match the supertype instead.
final Finder _alertDialog = find.byWidgetPredicate((w) => w is AlertDialog);

/// `pumpAndSettle` can't be used once any row is loading. That row's cell
/// draws an indefinite progress indicator, so frames never stop. Pump a fixed
/// span instead, comfortably past the guide's 200 ms row-scroll animation.
Future<void> _pumpFrames(WidgetTester tester) async {
  for (var i = 0; i < 24; i++) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

/// Every focus node in the guide carries a debug label, which is the only
/// handle a test has on the rows' private nodes.
FocusNode _nodeLabelled(WidgetTester tester, String label) => tester
    .widgetList<Focus>(find.byType(Focus))
    .map((focus) => focus.focusNode)
    .whereType<FocusNode>()
    .firstWhere((node) => node.debugLabel == label);

String? _focusedLabel() => FocusManager.instance.primaryFocus?.debugLabel;

void expectRowFocus(WidgetTester tester, String name) {
  final row = find.byWidgetPredicate(
    (widget) => widget is EpgChannelCell && widget.name == name && widget.focused,
  );
  expect(row, findsOneWidget);
  final rowFocus = find.ancestor(of: row, matching: find.byWidgetPredicate(
    (w) => w is Focus && (w.focusNode?.debugLabel?.startsWith('GuideChannel:') ?? false),
  ));
  expect(tester.widget<Focus>(rowFocus).focusNode!.hasPrimaryFocus, isTrue);
}

String _windowRangeText(WidgetTester tester) => tester
    .widgetList<Text>(find.byType(Text))
    .map((text) => text.data)
    .whereType<String>()
    .firstWhere((text) => text.contains(' – '));

/// `(row, cellIndex)` of the focused program cell, or null when focus is
/// somewhere else in the guide.
({int row, int index})? _focusedCell() {
  final label = _focusedLabel();
  if (label == null || !label.startsWith('GuideProgramRow')) return null;
  final parts = label.substring('GuideProgramRow'.length).split(':');
  return (row: int.parse(parts[0]), index: int.parse(parts[1]));
}

/// The horizontal scroll offsets of every horizontal scrollable in the guide
/// (the grid and the time header, which are kept in sync).
List<double> _horizontalOffsets(WidgetTester tester) => tester
    .stateList<ScrollableState>(find.byType(Scrollable))
    .where(
      (state) =>
          state.position.axis == Axis.horizontal &&
          state.widget.physics is! NeverScrollableScrollPhysics,
    )
    .map((state) => state.position.pixels)
    .toList();

List<String> _ids(Invocation call) => call.namedArguments[#channelIds] as List<String>;

List<Map<String, dynamic>> _listingsFor(String id, {String? flag}) => [
  for (final program in _programsFor(id)) {...program, ?flag: true},
];

Map<String, dynamic> _schedule(Iterable<String> ids, {String? flag}) => {
  'Items': [for (final id in ids) ..._listingsFor(id, flag: flag)],
};

void _useLayout(InterfaceLayout layout) {
  PlatformDetection.setInterfaceLayout(layout);
  addTearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockMediaServerClient client;
  late _MockLiveTvApi liveTvApi;

  void stubGroups(Map<String, Set<String>> groups) {
    when(() => liveTvApi.getChannelGroups(userId: 'user'))
        .thenAnswer((_) async => ChannelGroupLineup(groups));
  }

  void stubLocalGroup() => stubGroups(const {'ch0': {'Local'}});

  /// Overridable per test so a lineup can outgrow a single program batch.
  late int channelCount;

  /// When set, any guide request covering this channel is held open until the
  /// test releases it, so its row can be observed mid-load.
  String? deferredChannelId;
  late List<VoidCallback> releaseDeferredGuide;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    channelCount = _channelCount;
    _fixtureWindowStart = guideLeftEdge(DateTime.now());
    deferredChannelId = null;
    releaseDeferredGuide = <VoidCallback>[];

    final playback = _MockPlaybackManager();
    when(() => playback.backend).thenReturn(null);
    when(() => playback.backendChangedStream)
        .thenAnswer((_) => const Stream<PlayerBackend>.empty());
    GetIt.instance.registerSingleton<PlaybackManager>(playback);

    client = _MockMediaServerClient();
    liveTvApi = _MockLiveTvApi();
    when(() => client.liveTvApi).thenReturn(liveTvApi);
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.userId).thenReturn('user');
    when(() => liveTvApi.getChannelGroups(userId: 'user'))
        .thenAnswer((_) async => ChannelGroupLineup.unavailable);

    when(
      () => liveTvApi.getChannels(
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => <String, dynamic>{
        'Items': [for (var i = 0; i < channelCount; i++) _channelRaw(i)],
      },
    );
  });

  void stubGuide({
    GuideFilter? filter,
    FutureOr<Map<String, dynamic>> Function(Invocation)? reply,
  }) {
    when(
      () => liveTvApi.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        isMovie: filter == GuideFilter.movies ? true : null,
        isSports: filter == GuideFilter.sports ? true : null,
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((invocation) async {
      if (reply != null) return reply(invocation);
      final ids =
          (invocation.namedArguments[#channelIds] as List?)?.cast<String>() ??
          const <String>[];
      final payload = <String, dynamic>{
        'Items': [for (final id in ids) ..._programsFor(id)],
      };
      final gate = deferredChannelId;
      if (gate == null || !ids.contains(gate)) return payload;

      final completer = Completer<Map<String, dynamic>>();
      releaseDeferredGuide.add(() => completer.complete(payload));
      return completer.future;
    });
  }

  setUp(() {
    stubGuide();
    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pumpGuide(
    WidgetTester tester, {
    bool miniPlayerMode = false,
    GuideFilterChoice initialFilter = (GuideFilter.all, null),
    int? currentStation,
    GuideProgram? currentProgram,
    ValueChanged<GuidePlaybackSelection>? onChannelSelected,
    LiveTvGuideBackController? backController,
    DateTime Function() now = DateTime.now,
    Size size = const Size(900, 700),
    bool settle = true,
  }) async {
    // Wide enough for a multi-hour window and tall enough for a dozen rows.
    // The guide sizes its own time density to whatever surface it is given.
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // Embedded mode drops the guide's own Scaffold because the host
        // supplies it. Stand in for that host here.
        home: _hosted(
          LiveTvGuideScreen(
            now: now,
            miniPlayerMode: miniPlayerMode,
            initialFilter: initialFilter,
            currentChannel: currentStation == null ? null : GuideChannel.fromRawItem(_channelRaw(currentStation)),
            currentProgram: currentProgram,
            embedded: miniPlayerMode,
            onChannelSelected: miniPlayerMode
                ? onChannelSelected ?? (_) {}
                : null,
            onClose: miniPlayerMode ? () {} : null,
            backController: backController,
          ),
          embedded: miniPlayerMode,
        ),
      ),
    );
    if (!settle) return _pumpFrames(tester);
    await tester.pumpAndSettle();
  }

  /// Focuses a row-0 cell two hours into the window and then steps right once,
  /// which is the only move permitted to rewrite the anchor. Returns the
  /// anchor's offset in minutes from the window start.
  Future<int> establishAnchor(WidgetTester tester) async {
    final seedIndex = _cellIndexForRow(0, 120);
    _nodeLabelled(tester, 'GuideProgramRow0:$seedIndex').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();

    final focused = _focusedCell();
    expect(focused, isNotNull);
    expect(focused!.row, 0);
    return _minutesIntoRowCell(0, focused.index);
  }

  Future<void> pressDown(WidgetTester tester, int times) async {
    for (var i = 0; i < times; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await _pumpFrames(tester);
    }
  }

  /// Asserts the measured on-device regression: after [presses] DOWN presses
  /// the horizontal viewport is byte-for-byte where it started and the
  /// selection is still on the cell holding the anchor. Six presses drifted by
  /// about an hour. Forty-five collapsed onto the row's first cell.
  Future<void> expectNoDrift(WidgetTester tester, int presses) async {
    await pumpGuide(tester);
    final anchorMinutes = await establishAnchor(tester);
    final before = _horizontalOffsets(tester);
    expect(before, isNotEmpty);

    await pressDown(tester, presses);

    expect(_horizontalOffsets(tester), before);

    // Without this the offset check alone would pass on a guide that never
    // moved at all, which isn't what the regression was about.
    final focused = _focusedCell();
    expect(focused, isNotNull, reason: 'focus left the grid');
    expect(focused!.row, presses);
    expect(
      focused.index,
      _cellIndexForRow(presses, anchorMinutes),
      reason: 'the selection drifted away from the anchor in time',
    );
  }

  void testTvGuide(String name, WidgetTesterCallback run) {
    testWidgets(name, (tester) async {
      _useLayout(InterfaceLayout.tv);
      await run(tester);
    });
  }

  final picker = find.byType(GuideFilterPicker);
  final channelCells = find.byType(EpgChannelCell);
  final searchFields = find.byType(LocalSearchField);
  Finder pickerOption(String label) =>
      find.descendant(of: picker, matching: find.widgetWithText(ListTile, label));
  const local = (GuideFilter.all, 'Local');
  const sports = (GuideFilter.sports, null);
  const movies = (GuideFilter.movies, null);

  List<List<String>> stubListings(
    FutureOr<Map<String, dynamic>> Function(List<String> ids, DateTime start) reply, {
    GuideFilterChoice? filter,
  }) {
    final requests = <List<String>>[];
    stubGuide(filter: filter?.$1, reply: (call) async {
      final ids = _ids(call);
      requests.add(ids);
      return reply(ids, call.namedArguments[#startDate] as DateTime);
    });
    return requests;
  }

  const phone = Size(420, 740);
  Future<void> useNowNext() {
    _useLayout(InterfaceLayout.phone);
    channelCount = 2;
    return GetIt.instance<UserPreferences>().set(UserPreferences.epgMobileView, EpgMobileView.list);
  }

  DateTime guideTime(int minute, [int second = 0]) {
    final now = DateTime(2026, 1, 10, 10, minute, second);
    _fixtureWindowStart = guideLeftEdge(now);
    return now;
  }

  LocalSearchField searchField(WidgetTester tester, {bool inPicker = false}) =>
      tester.widget<LocalSearchField>(inPicker ? find.descendant(of: picker, matching: searchFields) : searchFields);

  Future<LocalSearchField> searchFor(WidgetTester tester, String query) async {
    final field = searchField(tester);
    field.controller.text = query;
    await _pumpFrames(tester);
    return field;
  }

  Future<void> setDisplay(LiveTvCategoryDisplay mode) =>
      GetIt.instance<UserPreferences>().set(UserPreferences.liveTvCategoryDisplay, mode);

  Future<void> pumpMiniSports(
    WidgetTester tester,
    int station, {
    DateTime Function() now = DateTime.now,
    LiveTvGuideBackController? backController,
    ValueChanged<GuidePlaybackSelection>? onChannelSelected,
  }) => pumpGuide(
    tester, miniPlayerMode: true, currentStation: station, initialFilter: sports,
    settle: false, now: now, backController: backController, onChannelSelected: onChannelSelected,
  );

  Future<void> releasePage<T>(WidgetTester tester, Completer<T> page, {T? value, String? focus}) async {
    page.complete(value);
    await _pumpFrames(tester);
    if (focus != null) expect(_focusedLabel(), focus);
  }

  Future<void> focus(WidgetTester tester, String label) async {
    _nodeLabelled(tester, label).requestFocus();
    await tester.pump();
    expect(_focusedLabel(), label);
  }

  Future<void> tapAndPump(WidgetTester tester, Finder target) async {
    await tester.tap(target);
    await _pumpFrames(tester);
  }

  Future<void> closePicker(WidgetTester tester) async {
    Navigator.of(tester.element(picker)).pop();
    await _pumpFrames(tester);
  }

  Future<LiveTvGuideViewModel> openPicker(WidgetTester tester, {bool close = false}) async {
    await tapAndPump(tester, find.byTooltip('Filters'));
    final vm = tester.widget<GuideFilterPicker>(picker).vm;
    if (close) await closePicker(tester);
    return vm;
  }

  testTvGuide('a side picker with a hidden selection focuses Search', (tester) async {
    final vm = LiveTvGuideViewModel(client, initialFilter: sports);
    addTearDown(vm.dispose);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(body: GuideFilterPicker(
        vm: vm,
        includeGroups: true,
        includeCategories: () => false,
        sidePanel: true,
      )),
    ));
    await _pumpFrames(tester);
    expect(searchField(tester).focusNode.hasFocus, isTrue);
  });

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key, {String? from, Object? to}) async {
    if (from != null) await focus(tester, from);
    await tester.sendKeyEvent(key);
    await _pumpFrames(tester);
    if (to != null) expect(_focusedLabel(), to);
  }

  Future<void> moveToLastLoadedChannel(WidgetTester tester) async {
    await focus(tester, 'GuideChannel:0');
    await pressDown(tester, 49);
  }

  Future<void> refreshRecordings(WidgetTester tester) async {
    notifyLiveTvRecordingsChanged();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await _pumpFrames(tester);
  }

  void stubFavoriteLineup(int count, {int? excluded, Map<String, Set<String>> groups = const {}}) {
    when(() => liveTvApi.getChannelGroups(userId: 'user')).thenAnswer(
      (_) async => ChannelGroupLineup(groups, channels: [
        for (var i = 0; i < count; i++)
          {..._channelRaw(i), 'UserData': {'IsFavorite': i != excluded}},
      ]),
    );
  }

  Future<void> dragNowNext(WidgetTester tester, double distance) async {
    await tester.drag(find.byType(EpgNowNextCard).hitTestable().first, Offset(0, distance));
    await _pumpFrames(tester);
  }

  testWidgets('Now/Next reserves No program data for an empty schedule', (tester) async {
    await useNowNext();
    final now = DateTime(2026, 1, 10, 10, 30);
    final past = DateTime(2026, 1, 9);
    stubListings((ids, start) {
      _fixtureWindowStart = start;
      return _schedule(ids.where((id) => id == 'ch0'));
    });
    await pumpGuide(tester, now: () => now, size: phone);

    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byType(DatePickerDialog))).pop(past);
    await tester.pumpAndSettle();
    expect(DateUtils.isSameDay(_fixtureWindowStart, past), isTrue);

    final scheduled = find.widgetWithText(EpgNowNextCard, 'Channel 0');
    final empty = find.widgetWithText(EpgNowNextCard, 'Channel 1');
    final label = find.text('No program data');
    expect(scheduled, findsOneWidget);
    expect(find.descendant(of: scheduled, matching: label), findsNothing);
    expect(find.descendant(of: empty, matching: label), findsOneWidget);
  });

  testWidgets('Now/Next distinguishes a failed page from an empty schedule', (tester) async {
    await useNowNext();
    channelCount = 51;
    final now = guideTime(15);
    var offline = true;
    stubListings((ids, _) {
      if (offline && ids.contains('ch50')) throw TimeoutException('page');
      return _schedule([]);
    });
    await pumpGuide(tester, now: () => now, size: phone);
    await dragNowNext(tester, -10000);

    final card = find.widgetWithText(EpgNowNextCard, 'Channel 50');
    final empty = find.descendant(of: card, matching: find.text('No program data'));
    final failed = find.descendant(of: card, matching: find.text('Failed to load'));
    expect(failed, findsOneWidget);
    expect(empty, findsNothing);

    offline = false;
    await dragNowNext(tester, -200);
    expect(failed, findsNothing);
    expect(empty, findsOneWidget);
  });

  testWidgets('a new drag retries a failed Movies page in Now/Next', (tester) async {
    await useNowNext();
    channelCount = 201;
    final now = guideTime(15);
    final requests = stubListings((ids, _) {
      if (ids.contains('ch200')) throw TimeoutException('page');
      return _schedule(ids.take(24), flag: 'IsMovie');
    }, filter: movies);
    await pumpGuide(tester, now: () => now, size: phone, initialFilter: movies);
    await dragNowNext(tester, -5000);
    expect(requests, hasLength(2));
    expect(find.text('Retry'), findsNothing);
    await dragNowNext(tester, -200);
    expect(requests.skip(1), [['ch200'], ['ch200']]);
  });

  for (final (key, destination) in [(LogicalKeyboardKey.arrowDown, 3), (LogicalKeyboardKey.arrowUp, 1)]) {
    testWidgets('Now/Next moves from the focused station on $key when Favorites reorder', (tester) async {
      await useNowNext();
      addTearDown(userDataSync.reset);
      stubFavoriteLineup(4, excluded: 1);
      final now = guideTime(15);
      stubListings((ids, _) => _schedule(ids));
      await pumpGuide(tester, size: phone, now: () => now, initialFilter: (GuideFilter.favorites, null));
      await focus(tester, 'GuideChannel:1');
      expect(tester.widget<EpgNowNextCard>(find.byKey(const ValueKey('ch2'))).focusNode!.hasFocus, isTrue);

      userDataSync.publish('ch1', {'IsFavorite': true});
      await tester.pump();
      await press(tester, key, to: 'GuideChannel:$destination');
    });
  }

  testTvGuide('removing the last favorite from details after a failed half-hour update empties the guide', (tester) async {
    addTearDown(userDataSync.reset);
    stubFavoriteLineup(1);
    final library = _MockUserLibraryApi();
    when(() => client.userLibraryApi).thenReturn(library);
    when(() => library.unmarkFavorite('ch0')).thenAnswer((_) async {});
    var now = guideTime(29, 50);
    final first = _fixtureWindowStart;
    stubListings((ids, start) {
      if (start != first) throw TimeoutException('window');
      return _schedule(ids);
    });
    await pumpGuide(tester, initialFilter: (GuideFilter.favorites, null), now: () => now);
    await establishAnchor(tester);
    await press(tester, LogicalKeyboardKey.enter);
    expect(find.text('Unfavorite Channel'), findsOneWidget);

    now = guideTime(30);
    await tester.pump(const Duration(seconds: 10));
    await _pumpFrames(tester);
    expect(find.text('Retry'), findsNothing);
    await tester.tap(find.text('Unfavorite Channel'));
    await tester.pumpAndSettle();
    expect(find.text('Retry'), findsNothing);
    expect(find.text('No channels found'), findsOneWidget);
  });

  testWidgets('Now/Next keeps station focus when a searched window rolls forward', (tester) async {
    await useNowNext();
    var now = guideTime(29, 50);
    final initialWindow = _fixtureWindowStart;
    final nextWindow = Completer<void>();
    stubListings((ids, start) async {
      _fixtureWindowStart = start;
      if (_fixtureWindowStart != initialWindow) await nextWindow.future;
      return _schedule(ids);
    });
    await pumpGuide(tester, now: () => now, size: phone);
    await searchFor(tester, 'Channel');
    expect(find.widgetWithText(EpgNowNextCard, 'Channel 1'), findsOneWidget);
    await focus(tester, 'GuideChannel:1');

    now = now.add(const Duration(seconds: 12));
    await tester.pump(const Duration(seconds: 12));
    await _pumpFrames(tester);
    expect(_fixtureWindowStart, guideLeftEdge(now));
    await releasePage(tester, nextWindow, focus: 'GuideChannel:1');
  });

  Future<LiveTvGuideBackController> openNowNextForBack(WidgetTester tester, {bool desktop = false}) async {
    await useNowNext();
    if (desktop) _useLayout(InterfaceLayout.desktop);
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, size: desktop ? const Size(580, 700) : phone, backController: back);
    return back;
  }

  testWidgets('narrow desktop Now/Next Back returns to the last station without Search', (tester) async {
    final back = await openNowNextForBack(tester, desktop: true);
    await focus(tester, 'GuideChannel:0');
    for (var attempt = 0; attempt < 2; attempt++) {
      await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:1');
      expect(back.consumeBackPress(), isTrue);
      await _pumpFrames(tester);
      expect(_focusedLabel(), 'GuideChannel:0');
    }
    expect(back.consumeBackPress(), isFalse);
  });

  testWidgets('Now/Next Back can leave after restoring the saved Search result', (tester) async {
    final back = await openNowNextForBack(tester);
    await searchFor(tester, 'Channel');
    for (var attempt = 0; attempt < 2; attempt++) {
      await focus(tester, 'GuideChannel:1');
      expect(back.consumeBackPress(), isTrue);
      await _pumpFrames(tester);
      expect(_focusedLabel(), 'GuideChannel:0');
    }
    expect(back.consumeBackPress(), isFalse);
  });

  testWidgets('Now/Next Back can leave after returning to the tuned channel', (tester) async {
    await useNowNext();
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, size: phone, backController: back);
    await focus(tester, 'GuideChannel:1');

    expect(back.consumeBackPress(), isTrue);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:0');
    expect(back.consumeBackPress(), isFalse);
  });

  testWidgets('Now/Next Back scrolls to a tuned channel that is off screen', (tester) async {
    await useNowNext();
    channelCount = 40;
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, size: phone, backController: back);
    final home = find.widgetWithText(EpgNowNextCard, 'Channel 0');
    await tester.drag(find.byType(EpgNowNextCard).first, const Offset(0, -3000));
    await _pumpFrames(tester);
    expect(home, findsNothing);

    expect(back.consumeBackPress(), isTrue);
    await _pumpFrames(tester);
    expect(home.hitTestable(), findsOneWidget);
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  testWidgets('Back leaves when the tuned channel is not in the list', (tester) async {
    await useNowNext();
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch3');
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, size: phone, backController: back);
    await searchFor(tester, 'Channel 1');
    await focus(tester, 'GuideChannel:0');

    expect(back.consumeBackPress(), isFalse);
  });

  testWidgets('a second Back waits while the first is still loading', (tester) async {
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
    final now = guideTime(10);
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, now: () => now, backController: back);
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:0');
    final listings = Completer<void>();
    stubListings((ids, _) async {
      await listings.future;
      return _schedule(ids);
    });

    expect(back.consumeBackPress(), isTrue);
    await tester.pump();
    expect(back.consumeBackPress(), isTrue);
    await releasePage(tester, listings, focus: 'GuideChannel:0');
    expect(back.consumeBackPress(), isFalse);
  });

  testWidgets('phone Guide Back can leave Search after the keyboard closes', (tester) async {
    final back = await openNowNextForBack(tester);
    final search = await searchFor(tester, 'Channel');
    search.focusNode.requestFocus();
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();
    tester.view.resetViewInsets();
    await tester.pump();
    expect(search.focusNode.hasPrimaryFocus, isTrue);
    expect(tester.view.viewInsets.bottom, 0);

    expect(back.consumeBackPress(), isFalse);
  });

  const shortcut = 'GuideShortcut:category:movies';
  for (final (label, mode) in [
    ('GuideBrowse', LiveTvCategoryDisplay.programmes),
    (shortcut, LiveTvCategoryDisplay.programmes),
    (shortcut, LiveTvCategoryDisplay.groups),
  ]) {
    testTvGuide('TV focus leaves $label when switching to $mode', (tester) async {
      await setDisplay(LiveTvCategoryDisplay.both);
      stubLocalGroup();
      await pumpGuide(tester);
      await focus(tester, label);

      await setDisplay(mode);
      await _pumpFrames(tester);
      if (mode == LiveTvCategoryDisplay.groups) {
        expect(_focusedLabel(), 'GuideBrowse');
      } else {
        expect(find.byTooltip('Filters'), findsNothing);
        final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
        expect(rail.focusNodeFor(rail.selectedIndex).hasPrimaryFocus, isTrue);
      }
    });
  }

  testTvGuide('mini-player Up and Down navigate through the active filter', (tester) async {
    stubLocalGroup();
    await pumpGuide(tester, miniPlayerMode: true, currentStation: 0, initialFilter: local);

    await press(tester, LogicalKeyboardKey.arrowUp, from: 'GuideChannel:0', to: 'GuideBrowse');
    await press(tester, LogicalKeyboardKey.arrowUp, to: 'GuideMiniPlayer');
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);
    await press(tester, LogicalKeyboardKey.escape, to: 'GuideMiniPlayer');
    expect(picker, findsNothing);
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideBrowse');
    await press(tester, LogicalKeyboardKey.select);
    expect(picker, findsOneWidget);
    await closePicker(tester);
    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideBrowse', to: 'GuideChannel:0');

    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);
    await closePicker(tester);

    await press(tester, LogicalKeyboardKey.arrowUp, from: 'GuideProgramRow0:0', to: 'GuideBrowse');
  });

  testTvGuide('mini-player Down reaches Browse while the first listings page loads', (tester) async {
    stubLocalGroup();
    final listings = Completer<void>();
    final requests = stubListings((ids, _) async {
      await listings.future;
      return _schedule(ids);
    });
    await pumpGuide(tester, miniPlayerMode: true, currentStation: 0, settle: false);
    expect(requests, isNotEmpty);
    expect(channelCells, findsNothing);

    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideMiniPlayer', to: 'GuideBrowse');
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideBrowse');

    await releasePage(tester, listings, focus: 'GuideBrowse');
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:0');
  });

  testTvGuide('Down from the mini-player reaches Guide Retry via Browse', (tester) async {
    when(() => liveTvApi.getChannels(
      sortBy: any(named: 'sortBy'),
      sortOrder: any(named: 'sortOrder'),
      fields: any(named: 'fields'),
      enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
      userId: any(named: 'userId'),
      addCurrentProgram: false,
    )).thenAnswer((_) async => throw TimeoutException('channel lineup'));
    await pumpGuide(tester, miniPlayerMode: true);
    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideMiniPlayer', to: 'GuideBrowse');
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideErrorRetry');
    await press(tester, LogicalKeyboardKey.arrowUp, to: 'GuideBrowse');
  });

  testTvGuide('a failed category page keeps rows visible and retries only that page', (tester) async {
    channelCount = 201;
    final failed = Completer<Map<String, dynamic>>();
    final requests = stubListings((ids, _) {
      if (ids.contains('ch200') && !failed.isCompleted) return failed.future;
      return _schedule(ids.take(50), flag: 'IsMovie');
    }, filter: movies);
    await pumpGuide(tester, initialFilter: movies);
    await moveToLastLoadedChannel(tester);
    expect(requests.last, ['ch200']);
    failed.completeError(TimeoutException('category page'));
    await _pumpFrames(tester);

    expect(find.text('Retry'), findsNothing);
    expect(find.widgetWithText(EpgChannelCell, 'Channel 49').hitTestable(), findsWidgets);
    await press(tester, LogicalKeyboardKey.arrowUp, to: 'GuideChannel:48');
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:49');
    expect(requests, hasLength(2));
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:49');
    expect(requests.skip(1), [['ch200'], ['ch200']]);
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:50');
    expect(find.text('Movies'), findsWidgets);
  });

  testWidgets('Down resumes category paging in Now/Next after closing Browse', (tester) async {
    await useNowNext();
    _useLayout(InterfaceLayout.desktop);
    channelCount = 201;
    stubLocalGroup();
    final requests = stubListings((ids, _) => _schedule(ids.take(50), flag: 'IsMovie'), filter: movies);
    await pumpGuide(tester, initialFilter: movies);
    await focus(tester, 'GuideChannel:0');
    await openPicker(tester, close: true);
    expect(_focusedLabel(), 'GuideChannel:0');
    tester.view.physicalSize = const Size(580, 700);
    await _pumpFrames(tester);
    expect(find.byType(EpgNowNextCard), findsWidgets);
    expect(requests, hasLength(1));
    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideChannel:0');
    expect(requests.last, ['ch200']);
  });

  testTvGuide('holding Down after Browse retries a category page only once', (tester) async {
    channelCount = 251;
    stubLocalGroup();
    var attempts = 0;
    stubListings((ids, _) {
      if (ids.contains('ch250')) {
        attempts++;
        throw TimeoutException('category page');
      }
      return _schedule(ids.take(50), flag: 'IsMovie');
    }, filter: movies);
    await pumpGuide(tester, initialFilter: movies);
    await press(tester, LogicalKeyboardKey.arrowLeft, from: 'GuideChannel:0');
    await press(tester, LogicalKeyboardKey.escape, to: 'GuideChannel:0');
    const down = LogicalKeyboardKey.arrowDown;
    await tester.sendKeyDownEvent(down);
    await _pumpFrames(tester);
    expect(attempts, 1);
    await tester.sendKeyRepeatEvent(down);
    await _pumpFrames(tester);
    await tester.sendKeyUpEvent(down);
    expect(attempts, 1);
  });

  testTvGuide('Down retries a category page that failed after closing Browse', (tester) async {
    channelCount = 251;
    stubLocalGroup();
    var nextPageAttempts = 0;
    stubListings((ids, _) {
      final nextPage = ids.contains('ch250');
      if (nextPage && ++nextPageAttempts == 1) throw TimeoutException('category page timed out');
      return _schedule(nextPage ? ['ch250'] : ids.take(50), flag: 'IsMovie');
    }, filter: movies);
    await pumpGuide(tester, initialFilter: movies);
    await press(tester, LogicalKeyboardKey.arrowLeft, from: 'GuideChannel:0');
    final vm = tester.widget<GuideFilterPicker>(picker).vm;
    await press(tester, LogicalKeyboardKey.escape, to: 'GuideChannel:0');
    expect(picker, findsNothing);
    expect(nextPageAttempts, 0);

    for (final row in [1, 2]) {
      await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:$row');
      expect(tester.takeException(), isNull);
      expect(nextPageAttempts, row);
    }
    expect(vm.filteredChannels.last.id, 'ch250');
  });


  for (final lateCategoryResult in [true, false]) {
    testTvGuide(
      'mini-player startup follows the playing station after '
      '${lateCategoryResult ? 'a late category result' : 'a display change'}',
      (tester) async {
        channelCount = 3;
        stubLocalGroup();
        final firstPage = Completer<Map<String, dynamic>>();
        final lateStation = Completer<Map<String, dynamic>>();
        final requests = stubListings(
          (ids, _) => ids.singleOrNull == 'ch0' ? lateStation.future : firstPage.future,
          filter: sports,
        );
        await pumpMiniSports(tester, 1);
        expect(requests.first, ['ch0', 'ch1', 'ch2']);
        final vm = await openPicker(tester, close: true);
        await focus(tester, 'GuideMiniPlayer');

        final ready = Completer<void>();
        vm.addListener(() {
          if (vm.state == GuideState.ready && !ready.isCompleted) ready.complete();
        });
        final lookup = lateCategoryResult ? vm.ensureCategoryChannel('ch0') : null;
        if (lateCategoryResult) expect(requests.last, ['ch0']);
        firstPage.complete(_schedule(['ch1', 'ch2'], flag: 'IsSports'));
        await ready.future;
        expect(vm.filteredChannels.map((channel) => channel.id), ['ch1', 'ch2']);
        expect(_focusedLabel(), 'GuideMiniPlayer');

        if (lateCategoryResult) {
          lateStation.complete(_schedule(['ch0'], flag: 'IsSports'));
          await lookup;
        } else {
          await setDisplay(LiveTvCategoryDisplay.groups);
          expect(vm.filter, GuideFilter.all);
        }
        expect(vm.filteredChannels.map((channel) => channel.id), ['ch0', 'ch1', 'ch2']);
        expect(_focusedLabel(), 'GuideMiniPlayer');
        await _pumpFrames(tester);
        expect(_focusedLabel(), 'GuideChannel:1');
      },
    );
  }

  for (final outcome in ['success', 'failure', 'display change', 'resize', 'reanchor']) {
    testTvGuide('mini-player restores focus after a tuned station lookup ($outcome)', (tester) async {
      channelCount = 251;
      stubLocalGroup();
      final deferred = outcome != 'success' && outcome != 'failure';
      var now = guideTime(29, 50);
      final lookup = Completer<Map<String, dynamic>>();
      var lookups = 0;
      final requests = stubListings((ids, _) {
        if (ids.singleOrNull == 'ch250') {
          lookups++;
          if (outcome == 'failure') throw TimeoutException('tuned station listings');
          if (deferred && lookups == 1) return lookup.future;
        }
        return _schedule(ids.take(24), flag: 'IsSports');
      }, filter: sports);

      await pumpMiniSports(tester, 250, now: () => now);

      expect(requests, contains(equals(['ch250'])));
      if (outcome == 'reanchor') {
        now = guideTime(30);
        await tester.pump(const Duration(seconds: 10));
        await _pumpFrames(tester);
        expect(requests.where((ids) => ids.contains('ch0')), hasLength(2));
        await releasePage(tester, lookup, value: _schedule(['ch250'], flag: 'IsSports'));
        expect(lookups, 2);
      }
      if (outcome == 'display change') {
        await setDisplay(LiveTvCategoryDisplay.groups);
        await _pumpFrames(tester);
      } else if (outcome == 'resize') {
        tester.view.physicalSize = const Size(1480, 860);
        await _pumpFrames(tester);
        expect(requests.where((ids) => ids.firstOrNull == 'ch0'), hasLength(2));
        expect(lookups, 2);
      }
      final expected = outcome == 'failure' ? 'Channel 0' : 'Channel 250';
      expectRowFocus(tester, expected);
      if (deferred && !lookup.isCompleted) {
        await releasePage(tester, lookup, value: _schedule(['ch250'], flag: 'IsSports'));
        expectRowFocus(tester, expected);
      }
    });
  }

  testTvGuide('mini-player follows a new playing station before initial focus lands', (tester) async {
    channelCount = 3;
    stubGroups(const {'ch0': {'Local'}, 'ch1': {'Local'}, 'ch2': {'Local'}});
    final page = Completer<Map<String, dynamic>>();
    final now = guideTime(10);
    stubListings((ids, _) => page.future);
    Future<void> show(int station) => pumpGuide(
      tester, miniPlayerMode: true, initialFilter: local,
      currentStation: station, now: () => now, settle: false,
    );
    await show(0);
    final vm = await openPicker(tester, close: true);
    await focus(tester, 'GuideMiniPlayer');
    final ready = Completer<void>();
    vm.addListener(() {
      if (vm.state == GuideState.ready && !ready.isCompleted) ready.complete();
    });
    page.complete(_schedule(['ch0', 'ch1', 'ch2']));
    await ready.future;
    await show(2);
    expect(_focusedLabel(), 'GuideChannel:2');
  });

  testTvGuide('a late Mini Guide station waits for the new category window', (tester) async {
    channelCount = 202;
    var now = guideTime(29, 50);
    final first = _fixtureWindowStart;
    final initial = Completer<Map<String, dynamic>>();
    final next = Completer<void>();
    final requests = stubListings((ids, start) async {
      if (ids.singleOrNull == 'ch200' && start == first) return initial.future;
      if (ids.contains('ch0') && start != first) await next.future;
      _fixtureWindowStart = start;
      return _schedule(ids.take(24), flag: 'IsSports');
    }, filter: sports);
    await pumpMiniSports(tester, 200, now: () => now);
    expect(requests, contains(equals(['ch200'])));
    now = guideTime(30);
    await tester.pump(const Duration(seconds: 10));
    await _pumpFrames(tester);
    expect(requests.where((ids) => ids.contains('ch0')), hasLength(2));
    await pumpMiniSports(tester, 201, now: () => now);
    expect(requests, isNot(contains(equals(['ch201']))));

    next.complete();
    initial.complete(_schedule(['ch200'], flag: 'IsSports'));
    await tester.pumpAndSettle();
    expect(requests, contains(equals(['ch201'])));
    expectRowFocus(tester, 'Channel 201');
  });

  for (final next in [2, 249]) {
    for (final moved in [false, true]) {
      testTvGuide('mini-player focus follows a late station only before navigation ($next, moved: $moved)', (tester) async {
        channelCount = 251;
        stubLocalGroup();
        final lookup = Completer<Map<String, dynamic>>();
        final now = guideTime(10);
        final requests = stubListings((ids, _) {
          if (ids.singleOrNull == 'ch250') return lookup.future;
          return _schedule(ids.take(24), flag: 'IsSports');
        }, filter: sports);
        await pumpMiniSports(tester, 250, now: () => now);
        expect(requests, contains(equals(['ch250'])));
        if (moved) await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideChannel:0');
        final selected = _focusedLabel();
        await pumpMiniSports(tester, next, now: () => now);
        await releasePage(tester, lookup, value: _schedule(['ch250'], flag: 'IsSports'));
        if (moved) {
          expect(_focusedLabel(), selected);
        } else {
          expectRowFocus(tester, 'Channel $next');
        }
      });
    }
  }

  List<List<String>> stubCategoryInsertion(Completer<void> page) {
    channelCount = 450;
    return stubListings((ids, _) async {
      if (ids.contains('ch200')) await page.future;
      final visible = ids.where((id) {
        final index = int.parse(id.substring(2));
        return index == 449 || index < 24 || (index >= 200 && index < 224);
      });
      return _schedule(visible, flag: 'IsSports');
    }, filter: sports);
  }

  testTvGuide('Down retries a category page while the focused station moves', (tester) async {
    channelCount = 450;
    final page = Completer<void>();
    final retry = Completer<void>();
    var attempts = 0;
    stubListings((ids, _) async {
      if (ids.contains('ch200')) await page.future;
      if (ids.contains('ch400')) {
        if (++attempts == 1) throw TimeoutException('category page');
        await retry.future;
      }
      return _schedule(ids.where((id) {
        final index = int.parse(id.substring(2));
        return index == 449 || index < 24 || (index >= 200 && index < 203);
      }), flag: 'IsSports');
    }, filter: sports);
    final selected = <String>[];
    await pumpMiniSports(tester, 449, onChannelSelected: (choice) => selected.add(choice.channel.id));
    expect(_focusedLabel(), 'GuideChannel:24');
    page.complete();
    await tester.idle();
    expect(attempts, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:27');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    retry.complete();
    await _pumpFrames(tester);
    expect(attempts, 2);
    expect(selected, ['ch449']);
  });

  for (final enterTimeline in [false, true]) {
    testTvGuide('Up and Select use the new station order before redraw (Right first: $enterTimeline)', (tester) async {
      final page = Completer<void>();
      stubCategoryInsertion(page);
      final selected = <String>[];
      await pumpMiniSports(tester, 449, onChannelSelected: (choice) => selected.add(choice.channel.id));
      expect(_focusedLabel(), 'GuideChannel:24');
      page.complete();
      await tester.idle();
      if (enterTimeline) await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await _pumpFrames(tester);
      expect(selected, ['ch223']);
    });
  }

  testTvGuide('held Left keeps station focus while a category page inserts earlier stations', (tester) async {
    final page = Completer<void>();
    stubCategoryInsertion(page);
    await pumpMiniSports(tester, 449);
    await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideChannel:24');
    const left = LogicalKeyboardKey.arrowLeft;
    await tester.sendKeyDownEvent(left);
    await tester.pump();
    expect(_focusedLabel(), 'GuideChannel:24');
    page.complete();
    await tester.pump();
    await tester.sendKeyRepeatEvent(left);
    await tester.sendKeyUpEvent(left);
    await tester.pumpAndSettle();
    expect(picker, findsNothing);
    expect(_focusedLabel(), 'GuideChannel:48');
  });

  testTvGuide('mini-player keeps programme focus when a category page inserts earlier stations', (tester) async {
    final page = Completer<void>();
    final requests = stubCategoryInsertion(page);
    await pumpMiniSports(tester, 449);
    expect(requests.expand((ids) => ids), contains('ch200'));
    expect(_focusedLabel(), 'GuideChannel:24');
    await press(tester, LogicalKeyboardKey.arrowRight);
    final programme = _focusedCell()!;
    expect(programme.row, 24);

    await releasePage(tester, page);

    expect(_focusedCell(), (row: 48, index: programme.index));
  });

  /// Focus is in the channel column or a programme cell of a row on screen,
  /// and on [station]'s row when it's given.
  void expectGuideRowFocus(WidgetTester tester, {int? station}) {
    final node = FocusManager.instance.primaryFocus;
    expect(node?.debugLabel, anyOf(startsWith('GuideChannel:'), startsWith('GuideProgramRow')));
    final y = node!.rect.center.dy;
    final row = (station == null ? channelCells : find.widgetWithText(EpgChannelCell, 'Channel $station')).hitTestable();
    expect(
      row.evaluate().map((cell) => tester.getRect(find.byElementPredicate((e) => e == cell))),
      contains(predicate<Rect>((rect) => rect.top <= y && y < rect.bottom, 'a visible row at the focused height $y')),
    );
  }

  testTvGuide('Up follows the programme station before a category page redraw', (tester) async {
    final page = Completer<void>();
    stubCategoryInsertion(page);
    await pumpMiniSports(tester, 449);
    await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideChannel:24');
    page.complete();
    await tester.idle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await _pumpFrames(tester);
    expectGuideRowFocus(tester, station: 223);
  });

  testTvGuide('Back follows a saved station when a category page inserts earlier rows', (tester) async {
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch449');
    final page = Completer<void>();
    final requests = stubCategoryInsertion(page);
    final back = LiveTvGuideBackController();
    await pumpMiniSports(tester, 449, backController: back);
    expect(requests.expand((ids) => ids), contains('ch200'));
    expect(_focusedLabel(), 'GuideChannel:24');
    await focus(tester, 'GuideChannel:23');
    expect(back.consumeBackPress(), isTrue);
    await tester.pump();
    page.complete();
    await tester.pumpAndSettle();
    expectGuideRowFocus(tester, station: 449);
  });

  Future<Completer<void>> holdCategoryInsertion(WidgetTester tester) async {
    final page = Completer<void>();
    final requests = stubCategoryInsertion(page);
    stubLocalGroup();
    await pumpGuide(tester, initialFilter: sports, settle: false);
    await _pumpFrames(tester);
    final vm = await openPicker(tester, close: true);
    await vm.ensureCategoryChannel('ch449');
    await _pumpFrames(tester);
    await focus(tester, 'GuideChannel:0');
    await pressDown(tester, 24);
    expect(_focusedLabel(), 'GuideChannel:24');
    expect(requests.expand((ids) => ids), contains('ch200'));
    return page;
  }

  for (final moveAgain in [false, true]) {
    testTvGuide('toolbar Down follows the saved station unless the viewer moves again ($moveAgain)', (tester) async {
      final page = await holdCategoryInsertion(tester);
      await focus(tester, 'GuideWindowBar:1');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      if (moveAgain) await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      page.complete();
      await tester.pumpAndSettle();
      if (moveAgain) {
        expect(_focusedLabel(), 'GuideWindowBar:2');
      } else {
        expectGuideRowFocus(tester, station: 449);
      }
    });
  }

  testTvGuide('a display change keeps focus on the station moved by category paging', (tester) async {
    final page = Completer<void>();
    stubCategoryInsertion(page);
    stubLocalGroup();
    await setDisplay(LiveTvCategoryDisplay.both);
    await pumpMiniSports(tester, 449);
    expect(_focusedLabel(), 'GuideChannel:24');
    page.complete();
    await tester.pump();
    await setDisplay(LiveTvCategoryDisplay.groups);
    await tester.pumpAndSettle();
    expectGuideRowFocus(tester, station: 449);
  });

  testWidgets('clicking Search wins over a category row moving during paging', (tester) async {
    _useLayout(InterfaceLayout.desktop);
    final page = await holdCategoryInsertion(tester);

    page.complete();
    await tester.pump();
    await tester.tap(searchFields);
    await tester.pumpAndSettle();
    expect(searchField(tester).focusNode.hasFocus, isTrue);
  });

  /// Right past the last programme moves the window.
  Future<void> pagePastEdge(WidgetTester tester) async {
    final window = _windowRangeText(tester);
    for (var i = 0; i < 20 && _windowRangeText(tester) == window; i++) {
      await press(tester, LogicalKeyboardKey.arrowRight);
    }
    expect(_windowRangeText(tester), isNot(window));
  }

  String focusedProgramme(WidgetTester tester) => tester.widget<EpgProgramCell>(find.descendant(
    of: find.byElementPredicate((e) => e == FocusManager.instance.primaryFocus?.context),
    matching: find.byType(EpgProgramCell),
  )).title;

  for (final (change, before, focused, after) in [
    ('a row appears above', [5, 6, 7], 6, [2, 5, 6, 7]),
    ('a screenful appears above', [5, 41, 42], 41, [for (var i = 0; i < 43; i++) i]),
    ('the row above leaves', [5, 6, 7], 6, [6, 7]),
    ('the rows stay', [5, 6, 7], 6, [5, 6, 7]),
    ('the focused channel leaves', [5, 6, 7], 6, [2]),
    ('another channel takes its row', [5, 6, 7], 6, [4, 5, 8, 9]),
    ('the focused channel leaves a long list', [for (var i = 0; i < 40; i++) i], 25, [2, 3]),
  ]) {
    for (final (from, paging, viaAll) in [
      ('GuideChannel', false, false),
      ('GuideProgramRow', false, false),
      ('GuideProgramRow', true, false),
      ('GuideProgramRow', true, true),
    ]) {
      testTvGuide('Sports focus follows its channel into a new window '
          '($change, from $from, paging: $paging, via All: $viaAll)', (tester) async {
        var now = guideTime(29, 50);
        final firstWindow = _fixtureWindowStart;
        late DateTime end;
        stubGuide(filter: GuideFilter.sports, reply: (call) {
          final first = call.namedArguments[#startDate] == firstWindow;
          if (first) end = call.namedArguments[#endDate] as DateTime;
          return _schedule([for (final i in first ? before : after) 'ch$i'], flag: 'IsSports');
        });
        await pumpGuide(tester, now: () => now, initialFilter: viaAll ? (GuideFilter.all, null) : sports);
        if (viaAll) await tapAndPump(tester, find.text('Sports'));
        final window = _windowRangeText(tester);
        await focus(tester, '${from == 'GuideChannel' ? 'GuideChannel:' : 'GuideProgramRow0:'}0');
        final row = before.indexOf(focused);
        await pressDown(tester, row);
        expectGuideRowFocus(tester, station: focused);

        if (paging) {
          await pagePastEdge(tester);
        } else {
          now = now.add(const Duration(seconds: 12));
          await tester.pump(const Duration(seconds: 12));
        }
        await _pumpFrames(tester);

        expect(_windowRangeText(tester), isNot(window));
        final rail = find.ancestor(of: channelCells.first, matching: find.byType(ListView)).first;
        expect(tester.widget<ListView>(rail).childrenDelegate.estimatedChildCount, after.length, reason: 'Sports rows');
        final stays = after.contains(focused);
        expectGuideRowFocus(tester, station: stays ? focused : after[min(row, after.length - 1)]);
        expect(_focusedLabel(), startsWith(from));
        if (stays && from == 'GuideProgramRow') {
          // The programme that was past the edge, or the one airing now.
          final minutes = (paging ? end : now).difference(firstWindow).inMinutes;
          final duration = _durationForRow(focused);
          expect(focusedProgramme(tester), 'ch$focused show ${minutes ~/ duration * duration}');
        }
      });
    }
  }

  for (final (target, keys) in [
    ('another row', [LogicalKeyboardKey.arrowDown]),
    ('the window controls', [LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp]),
  ]) {
    for (final after in [[5, 6, 7], [2, 5, 6, 7]]) {
      testTvGuide('late Sports replies leave focus on $target the viewer moved to ($after)', (tester) async {
        final now = guideTime(10);
        final firstWindow = _fixtureWindowStart;
        final replies = Completer<void>();
        stubListings((_, start) async {
          if (start != firstWindow) await replies.future;
          return _schedule([for (final i in start == firstWindow ? const [5, 6, 7] : after) 'ch$i'], flag: 'IsSports');
        }, filter: sports);
        await pumpGuide(tester, now: () => now, initialFilter: sports);
        await focus(tester, 'GuideProgramRow1:0');
        await pagePastEdge(tester);
        for (final key in keys) {
          await press(tester, key);
        }
        final control = target != 'another row';
        if (control) {
          expect(_focusedLabel(), startsWith('GuideWindowBar:'));
        } else {
          expectGuideRowFocus(tester, station: 7);
        }
        final label = _focusedLabel();
        final programme = control ? null : focusedProgramme(tester);

        await releasePage(tester, replies);
        if (control) {
          expect(_focusedLabel(), label);
        } else {
          expectGuideRowFocus(tester, station: 7);
          expect(focusedProgramme(tester), programme);
        }
      });
    }
  }

  for (final from in ['GuideChannel:', 'GuideProgramRow']) {
    testTvGuide('one Back from a later Sports window focuses the tuned channel (from $from)', (tester) async {
      await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch6');
      final now = guideTime(10);
      final firstWindow = _fixtureWindowStart;
      stubListings((_, start) => _schedule(
        [for (final i in start == firstWindow ? const [2, 5, 6, 7] : const [5, 6, 9]) 'ch$i'], flag: 'IsSports',
      ), filter: sports);
      final back = LiveTvGuideBackController();
      await pumpGuide(tester, now: () => now, initialFilter: sports, backController: back);
      final live = _windowRangeText(tester);
      await focus(tester, 'GuideProgramRow1:0');
      await pagePastEdge(tester);
      await focus(tester, from == 'GuideChannel:' ? 'GuideChannel:2' : 'GuideProgramRow2:0');
      await _pumpFrames(tester);
      expectGuideRowFocus(tester, station: 9);

      expect(back.consumeBackPress(), isTrue);
      await _pumpFrames(tester);
      expect(_windowRangeText(tester), live);
      expectGuideRowFocus(tester, station: 6);
      expect(_focusedLabel(), startsWith('GuideChannel:'));
    });
  }

  Future<Completer<void>> holdWindow(WidgetTester tester, {bool fail = false}) async {
    final now = guideTime(10);
    final first = _fixtureWindowStart;
    final page = Completer<void>();
    stubListings((ids, start) async {
      if (start != first) {
        await page.future;
        if (fail) throw TimeoutException('window');
        _fixtureWindowStart = start;
      }
      return _schedule(ids);
    });
    await pumpGuide(tester, now: () => now);
    return page;
  }

  testTvGuide('Search keeps focus when a pending window fails and Retry stays reachable', (tester) async {
    final page = await holdWindow(tester, fail: true);
    await focus(tester, 'GuideProgramRow0:0');
    await pagePastEdge(tester);
    await focus(tester, 'GuideSearch');
    await releasePage(tester, page, focus: 'GuideSearch');
    expect(find.widgetWithText(OutlinedButton, 'Retry'), findsOneWidget);
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideWindowBar:0');
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideErrorRetry');
  });

  testTvGuide('Back before a later window has loaded still focuses the tuned channel', (tester) async {
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch6');
    final now = guideTime(10);
    final firstWindow = _fixtureWindowStart;
    final later = Completer<void>();
    var held = false;
    stubListings((ids, start) async {
      // Only the page move waits. Its reply arrives before the one for live.
      if (start != firstWindow) {
        held = true;
        await later.future;
      } else if (held) {
        later.complete();
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      return _schedule(ids);
    });
    final back = LiveTvGuideBackController();
    await pumpGuide(tester, now: () => now, backController: back);
    final live = _windowRangeText(tester);
    await focus(tester, 'GuideProgramRow7:0');
    await pagePastEdge(tester);
    expect(held, isTrue);

    expect(back.consumeBackPress(), isTrue);
    await _pumpFrames(tester);
    expect(_windowRangeText(tester), live);
    expectGuideRowFocus(tester, station: 6);
    expect(_focusedLabel(), startsWith('GuideChannel:'));
  });

  for (final (refill, mini) in [('a later page', false), ('the next window', false), ('a later page', true)]) {
    for (final (from, paging) in [('GuideChannel:1', false), ('GuideProgramRow1:1', false), ('GuideProgramRow1:1', true)]) {
      // Until a later page arrives, Back can still return to live.
      if (paging && refill != 'the next window') continue;
      testTvGuide('focus stays usable when a new window empties Sports '
          '(from $from, paging: $paging, refilled by $refill, mini-player: $mini)', (tester) async {
        final paged = refill == 'a later page';
        if (paged) channelCount = 210;
        var now = guideTime(29, 50);
        final firstWindow = _fixtureWindowStart;
        final emptied = guideLeftEdge(now.add(const Duration(minutes: 1)));
        final laterPage = Completer<void>();
        stubListings((ids, start) async {
          if (start == firstWindow) return _schedule(ids.contains('ch0') ? ids.take(24) : const [], flag: 'IsSports');
          if (start != emptied) return _schedule(['ch3', 'ch4'], flag: 'IsSports');
          if (!paged || !ids.contains('ch200')) return _schedule(const []);
          await laterPage.future;
          return _schedule(['ch200', 'ch201'], flag: 'IsSports');
        }, filter: sports);
        final back = LiveTvGuideBackController();
        await pumpGuide(
          tester, now: () => now, initialFilter: sports, backController: back,
          miniPlayerMode: mini, currentStation: mini ? 0 : null,
        );
        await focus(tester, from);
        void expectUsableFocus() {
          final node = FocusManager.instance.primaryFocus;
          expect(node, allOf(isNotNull, isNot(isA<FocusScopeNode>())));
          expect(node!.context?.mounted, isTrue);
          expect(find.byElementPredicate((e) => e == node.context).hitTestable(), findsOneWidget,
              reason: '${node.debugLabel} is not on screen');
        }

        if (paging) {
          await pagePastEdge(tester);
        } else {
          now = now.add(const Duration(seconds: 12));
          await tester.pump(const Duration(seconds: 12));
        }
        await _pumpFrames(tester);
        if (!paged) expect(channelCells, findsNothing);
        expectUsableFocus();
        final visited = {_focusedLabel()};
        for (final key in [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp]) {
          await press(tester, key);
          expectUsableFocus();
          visited.add(_focusedLabel());
        }
        expect(visited.length, greaterThan(1), reason: 'Up and Down are stuck on $visited');
        var backs = 0;
        while (backs < 4 && back.consumeBackPress()) {
          backs++;
          await _pumpFrames(tester);
          expectUsableFocus();
        }
        expect(backs, lessThan(4), reason: 'Back never leaves');

        if (paged) {
          await releasePage(tester, laterPage);
        } else {
          await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
        }
        expect(channelCells, findsNWidgets(2));
        expectUsableFocus();
        for (var i = 0; i < 6 && !_focusedLabel()!.startsWith('GuideChannel:') && _focusedCell() == null; i++) {
          await press(tester, LogicalKeyboardKey.arrowDown);
        }
        expectGuideRowFocus(tester);
      });
    }
  }

  for (final hasGroups in [true, false]) {
    testTvGuide('Groups mode resolves initial Sports (groups: $hasGroups)', (tester) async {
      if (hasGroups) stubLocalGroup();
      await setDisplay(LiveTvCategoryDisplay.groups);
      final sportsRequests = stubListings((_, _) {
        if (hasGroups) throw TimeoutException('hidden category');
        return _schedule(['ch0'], flag: 'IsSports');
      }, filter: sports);
      await pumpGuide(tester, miniPlayerMode: true, initialFilter: sports);
      expect(sportsRequests, hasLength(hasGroups ? 0 : 1));
      expect(find.text('Retry'), findsNothing);
      final vm = await openPicker(tester);
      final expectedFilter = hasGroups ? GuideFilter.all : GuideFilter.sports;
      expect(vm.filterChoice, (expectedFilter, null));
      expect(vm.filteredChannels.first.id, 'ch0');
    });
  }

  for (final (name, embedded) in [
    ('initial Guide focus survives a resize during the first load', false),
    ('mini-player focus survives a held resize', true),
  ]) {
    testTvGuide(name, (tester) async {
      if (embedded) {
        stubGroups({for (var i = 0; i < channelCount; i++) 'ch$i': {'Local'}});
      } else {
        await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch5');
      }
      final first = Completer<void>();
      final resized = Completer<void>();
      final windows = <DateTime>[];
      stubGuide(reply: (call) async {
        windows.add(call.namedArguments[#endDate] as DateTime);
        if (windows.length == 1) await first.future;
        if (windows.length == 2) await resized.future;
        return _schedule(_ids(call));
      });
      await pumpGuide(
        tester,
        miniPlayerMode: embedded,
        currentStation: embedded ? 5 : null,
        initialFilter: embedded ? local : (GuideFilter.all, null),
        size: const Size(710, 620),
        settle: false,
      );
      tester.view.physicalSize = const Size(1480, 860);
      await _pumpFrames(tester);
      expect(windows, hasLength(1));
      await releasePage(tester, first);
      expect(windows, hasLength(2));
      expect(windows[1], isNot(windows[0]));
      await releasePage(tester, resized, focus: 'GuideChannel:5');
    });
  }

  testTvGuide('Favorites keeps focus when the first Guide page finishes', (tester) async {
    stubLocalGroup();
    final first = Completer<void>();
    stubListings((ids, _) async {
      await first.future;
      return _schedule(ids);
    });
    await pumpGuide(tester, settle: false);
    const shortcut = 'GuideShortcut:category:favorites';
    await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideBrowse', to: shortcut);
    await releasePage(tester, first, focus: shortcut);
  });

  testTvGuide('leaving Search during opening prevents a later page from restoring the old station', (tester) async {
    channelCount = 51;
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch5');
    final first = Completer<void>();
    final next = Completer<void>();
    final requests = stubListings((ids, _) async {
      await (ids.contains('ch0') ? first.future : next.future);
      return _schedule(ids);
    });
    await pumpGuide(tester, settle: false);
    await focus(tester, 'GuideSearch');
    await releasePage(tester, first, focus: 'GuideSearch');
    await press(tester, LogicalKeyboardKey.arrowDown);
    await focus(tester, 'GuideChannel:0');
    await pressDown(tester, 40);
    expect(requests.last, ['ch50']);
    expect(_focusedLabel(), 'GuideChannel:40');
    await releasePage(tester, next, focus: 'GuideChannel:40');
  });

  testTvGuide('Browse scrolls only the focused long group name before selection', (tester) async {
    const prefix = 'International Sports Network Regional Live Coverage';
    const east = '$prefix East', west = '$prefix West';
    stubGroups(const {'ch0': {east}, 'ch1': {west}});
    await pumpGuide(tester, initialFilter: (GuideFilter.all, east));
    final vm = await openPicker(tester);
    await press(tester, LogicalKeyboardKey.arrowDown);
    Finder row(String group) => find.byKey(ValueKey<GuideFilterChoice>((GuideFilter.all, group)));
    expect(find.descendant(of: row(east), matching: find.byType(Scrollable)), findsNothing);
    final scroll = find.descendant(of: row(west), matching: find.byType(Scrollable));
    expect(scroll, findsOneWidget);
    expect(west.allMatches(tester.getSemantics(row(west)).label), hasLength(1));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.state<ScrollableState>(scroll).position.pixels, greaterThan(0));
    await press(tester, LogicalKeyboardKey.select);
    expect(vm.selectedGroup, west);
  });

  testTvGuide('Browse Search folds accents and selects the original group', (tester) async {
    const originalGroup = 'Cafe\u0301';
    stubGroups(const {
      'ch0': {originalGroup},
      'ch1': {'Caf\u00e9 Sports'},
      'ch2': {'Cafe'},
      'ch3': {'Local News'},
    });
    await pumpGuide(tester);
    final vm = await openPicker(tester);
    final newsGroup = pickerOption('Local News');
    expect(newsGroup, findsOneWidget);
    final search = searchField(tester, inPicker: true);
    for (final query in [' CAF\u00c9 ', 'CAFE\u0301', 'cafe']) {
      search.controller.text = query;
      await _pumpFrames(tester);
      for (final match in [originalGroup, 'Caf\u00e9 Sports', 'Cafe']) {
        expect(pickerOption(match), findsOneWidget);
      }
      expect(newsGroup, findsNothing);
    }
    await tapAndPump(tester, pickerOption(originalGroup));
    expect(vm.selectedGroup, originalGroup);
    expect(vm.filteredChannels.single.id, 'ch0');
  });

  testTvGuide('closing Browse after groups are hidden focuses the selected category', (tester) async {
    await setDisplay(LiveTvCategoryDisplay.both);
    stubLocalGroup();
    await pumpGuide(tester);
    await press(tester, LogicalKeyboardKey.select, from: 'GuideBrowse');
    expect(picker, findsOneWidget);

    await setDisplay(LiveTvCategoryDisplay.programmes);
    await _pumpFrames(tester);
    await press(tester, LogicalKeyboardKey.escape);

    expect(picker, findsNothing);
    final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
    final selected = rail.focusNodeFor(rail.selectedIndex);
    expect(selected.context?.mounted, isTrue);
    expect(selected.hasPrimaryFocus, isTrue);
  });

  testTvGuide('an open picker can select Favorites after groups are hidden', (tester) async {
    await setDisplay(LiveTvCategoryDisplay.both);
    stubLocalGroup();
    await pumpGuide(tester);
    await openPicker(tester);
    final localGroup = pickerOption('Local');
    expect(localGroup, findsOneWidget);

    await setDisplay(LiveTvCategoryDisplay.programmes);
    await _pumpFrames(tester);
    expect(localGroup, findsNothing);
    await tapAndPump(tester, pickerOption('Favorites'));

    expect(picker, findsNothing);
    final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
    expect(rail.labels[rail.selectedIndex], 'Favorites');
    expect(rail.focusNodeFor(rail.selectedIndex).hasFocus, isTrue);
  });

  testTvGuide('opening and closing Browse clears channel Search', (tester) async {
    stubLocalGroup();
    await pumpGuide(tester, initialFilter: local);

    final search = await searchFor(tester, 'Channel 2');
    expect(channelCells, findsNothing);

    final vm = await openPicker(tester);
    expect(search.controller.text, isEmpty);
    expect(vm.filteredChannels.single.id, 'ch0');
    await closePicker(tester);

    expect(search.controller.text, isEmpty);
    expect(vm.filterChoice, local);
  });

  // `jumpTo` stands in for focus landing on a control that no Left press leads
  // to while the key is still down.
  for (final (name, mini, from, jumpTo, edge) in [
    ('a programme to the channel', false, 'GuideProgramRow0:2', null, 'GuideChannel:0'),
    ('Now to the first window button', false, 'GuideWindowBar:1', null, 'GuideWindowBar:0'),
    ('Search along the shortcuts to Browse', false, 'GuideSearch', null, 'GuideBrowse'),
    ('a programme to the mini-player channel', true, 'GuideProgramRow0:2', null, 'GuideChannel:0'),
    ('the grid to the mini-player filter', true, 'GuideProgramRow0:2', 'GuideBrowse', 'GuideBrowse'),
    ('the grid to the mini-player', true, 'GuideProgramRow0:2', 'GuideMiniPlayer', 'GuideMiniPlayer'),
  ]) {
    testTvGuide('holding Left from $name opens Browse only on a new press', (tester) async {
      const left = LogicalKeyboardKey.arrowLeft;
      await setDisplay(LiveTvCategoryDisplay.both);
      stubLocalGroup();
      await pumpGuide(tester, miniPlayerMode: mini, currentStation: mini ? 0 : null);
      final search = mini ? null : await searchFor(tester, 'Channel');
      await focus(tester, from);

      await tester.sendKeyDownEvent(left);
      await _pumpFrames(tester);
      expect(picker, findsNothing);
      if (jumpTo != null) await focus(tester, jumpTo);
      for (var i = 0; i < 12; i++) {
        await tester.sendKeyRepeatEvent(left);
        await _pumpFrames(tester);
      }
      expect(picker, findsNothing, reason: 'a held Left must not open Browse');
      expect(_focusedLabel(), edge);
      if (search != null) expect(search.controller.text, 'Channel');
      await tester.sendKeyUpEvent(left);
      await _pumpFrames(tester);
      expect(picker, findsNothing);

      await press(tester, left);
      expect(picker, findsOneWidget);
      if (search != null) expect(search.controller.text, isEmpty);
    });
  }

  // The Apple TV pad sends every step of one swipe as its own press.
  Future<void> swipeLeft(WidgetTester tester, {bool lift = true}) async {
    final glide = SiriRemoteGlide.instance;
    void touch(TvRemoteTouchPhase phase, double x) =>
        glide.debugHandleTouch(TvRemoteTouchEvent(phase: phase, x: x, y: 0));
    addTearDown(glide.debugReset);
    touch(TvRemoteTouchPhase.started, 0.9);
    for (var i = 1; i <= 18; i++) {
      touch(TvRemoteTouchPhase.move, 0.9 - i * 0.1);
      await _pumpFrames(tester);
    }
    if (lift) touch(TvRemoteTouchPhase.ended, -0.9);
  }

  for (final next in ['a new swipe', 'a click', 'a click with the finger still down']) {
    testTvGuide('a swipe left stops at the channel column until $next', (tester) async {
      stubLocalGroup();
      await pumpGuide(tester);
      final search = await searchFor(tester, 'Channel');
      await focus(tester, 'GuideProgramRow0:1');

      await swipeLeft(tester, lift: next != 'a click with the finger still down');
      expect(picker, findsNothing, reason: 'one swipe must not run on into Browse');
      expect(_focusedLabel(), 'GuideChannel:0');
      expect(search.controller.text, 'Channel');

      next == 'a new swipe' ? await swipeLeft(tester) : await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(picker, findsOneWidget);
      expect(search.controller.text, isEmpty);
    });
  }

  for (final groups in [false, true]) {
    testTvGuide('typing a Search from Movies shows All Channels and keeps focus (groups: $groups)', (tester) async {
      await setDisplay(LiveTvCategoryDisplay.both);
      if (groups) stubLocalGroup();
      stubListings((ids, _) => _schedule(ids.take(3), flag: 'IsMovie'), filter: movies);
      await pumpGuide(tester, initialFilter: movies);
      String selected() {
        if (groups) {
          final browse = find.byWidgetPredicate(
            (widget) => widget is FilledButton && widget.focusNode?.debugLabel == 'GuideBrowse',
          );
          return tester.widget<Text>(find.descendant(of: browse, matching: find.byType(Text))).data!;
        }
        final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
        return rail.labels[rail.selectedIndex];
      }
      expect(selected(), 'Movies');
      expect(channelCells, findsNWidgets(3));

      await focus(tester, 'GuideSearch');
      final search = await searchFor(tester, 'Channel 40');

      expect(selected(), groups ? 'All channels' : 'All');
      expect(find.widgetWithText(EpgChannelCell, 'Channel 40'), findsOneWidget);
      expect(_focusedLabel(), 'GuideSearch');
      expect(search.controller.text, 'Channel 40');
    });
  }

  Future<GoRouter> pumpRoutedGuide(
    WidgetTester tester, {
    GuideFilterChoice filter = (GuideFilter.all, null),
    DateTime Function() now = DateTime.now,
  }) async {
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => LiveTvGuideScreen(now: now, initialFilter: filter)),
      for (final (path, title) in [
        (Destinations.liveTvPlayer, 'Player'),
        (Destinations.liveTvRecordings, 'Recording list'),
      ])
        GoRoute(path: path, builder: (_, _) => Scaffold(body: Text(title))),
    ]);
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ));
    await _pumpFrames(tester);
    return router;
  }

  GuidePlaybackSelection playerSelection(WidgetTester tester) {
    final context = tester.element(find.text('Player'));
    final args = GoRouterState.of(context).extra as Map<String, dynamic>;
    return GuidePlaybackSelection(
      channels: args['channels'] as List<GuideChannel>,
      index: args['startIndex'] as int,
      filter: args['guideFilter'] as GuideFilterChoice,
    );
  }

  void expectSelection(GuidePlaybackSelection selection, String id, GuideFilterChoice filter) {
    expect(selection.channel.id, id);
    expect(selection.channels.map((channel) => channel.id), ['ch0', 'ch1']);
    expect(selection.filter, filter);
  }

  Future<void> returnToGuide(WidgetTester tester, GoRouter router, String? confirmed, {GuideFilterChoice? filter}) async {
    router.pop<GuidePlaybackResult>(confirmed == null
        ? null
        : (channelId: confirmed, filter: filter ?? playerSelection(tester).filter));
    await _pumpFrames(tester);
  }

  Future<void> playRow(WidgetTester tester, int row) async {
    await press(tester, LogicalKeyboardKey.select, from: 'GuideChannel:$row');
    expect(find.text('Player'), findsOneWidget);
  }

  Future<void> tapStation(WidgetTester tester, String id) => tapAndPump(tester, find.byWidgetPredicate(
    (widget) => widget is GestureDetector && widget.key == ValueKey(id),
  ));

  testTvGuide(
    'Search preserves the lineup and clears after successful playback',
    (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await setDisplay(LiveTvCategoryDisplay.both);
      channelCount = 4;
      stubGroups(const {
        'ch0': {'Local'},
        'ch1': {'Local'},
        'ch2': {'Other'},
      });
      final router = await pumpRoutedGuide(tester);
      final search = searchField(tester);
      await openPicker(tester);
      final option = tester.widget<ListTile>(pickerOption('Local'));
      option.focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await _pumpFrames(tester);
      expect(picker, findsNothing);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await _pumpFrames(tester);
      expect(find.text('Player'), findsNothing);

      for (final (query, confirmed) in [
        ('Channel 1', null),
        ('Channel 1', 'ch1'),
        ('Channel 1', 'ch0'),
        ('', 'ch1'),
      ]) {
        await searchFor(tester, query);
        final tapFromSearch = query.isNotEmpty && confirmed == 'ch1';
        if (tapFromSearch) {
          search.focusNode.requestFocus();
          await tester.pump();
          await tapStation(tester, 'ch1');
        } else {
          await playRow(tester, query.isEmpty ? 1 : 0);
        }
        expectSelection(playerSelection(tester), 'ch1', local);

        // A failed surf can leave the attempted station in preferences.
        await prefs.set(UserPreferences.liveTvLastChannelId, 'ch0');
        await returnToGuide(tester, router, confirmed);
        expect(search.controller.text, confirmed == null ? 'Channel 1' : '');
        final names = tester.widgetList<EpgChannelCell>(channelCells).map((c) => c.name);
        expect(names, [if (confirmed != null) 'Channel 0', 'Channel 1']);
        if (tapFromSearch) {
          expect(search.focusNode.hasFocus, isTrue);
        } else {
          expect(_focusedLabel(), confirmed == 'ch1' ? 'GuideChannel:1' : 'GuideChannel:0');
        }
      }
    },
  );

  for (final (path, changeDate) in [
    ('in-player', false), ('Browse', false), ('Search', false), ('Browse', true), ('Search', true),
  ]) {
    testTvGuide('$path replaces failed listings on ${changeDate ? 'date change' : 'open'}', (tester) async {
      channelCount = 52;
      stubGroups(const {'ch50': {'Local'}, 'ch51': {'Other'}});
      final now = guideTime(15);
      final mini = path == 'in-player';
      final firstPage = Completer<void>();
      final requests = stubListings((ids, start) async {
        _fixtureWindowStart = start;
        if (!changeDate && ids.contains('ch0')) await firstPage.future;
        if (ids.contains('ch50') && (!changeDate || !DateUtils.isSameDay(start, now))) {
          throw TimeoutException('Local listings');
        }
        return _schedule(ids);
      });
      Future<void> select(int station, String group) async {
        if (path == 'Search') {
          await searchFor(tester, 'Channel $station');
        } else {
          await openPicker(tester);
          await tapAndPump(tester, pickerOption(group));
        }
      }

      await pumpGuide(tester, now: () => now, settle: false, miniPlayerMode: mini,
          currentStation: mini ? 50 : null, initialFilter: mini ? local : (GuideFilter.all, null));
      if (!mini) await select(50, 'Local');
      if (changeDate) {
        await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:4');
        Navigator.of(tester.element(find.byType(DatePickerDialog))).pop(now.subtract(const Duration(days: 1)));
      }
      await releasePage(tester, firstPage);
      final retry = find.widgetWithText(OutlinedButton, 'Retry');
      expect(retry, findsOneWidget);
      requests.clear();
      await select(51, 'Other');
      expect(retry, findsNothing);
      expect(requests.first, ['ch51']);
      expect(tester.widget<EpgChannelCell>(channelCells).name, 'Channel 51');
    });
  }

  Future<void> watchHiddenStation(WidgetTester tester) async {
    expect(find.widgetWithText(EpgChannelCell, 'Channel 0', skipOffstage: false), findsNothing);
    final watch = find.descendant(of: _alertDialog, matching: find.textContaining(RegExp(r'^Watch')));
    await tapAndPump(tester, watch);
  }

  testTvGuide('playback return follows the confirmed channel when groups disappear', (tester) async {
    channelCount = 2;
    var now = guideTime(15);
    stubGroups(const {'ch0': {'Local'}, 'ch1': {'Local'}});
    final router = await pumpRoutedGuide(tester, now: () => now, filter: local);
    await playRow(tester, 1);
    now = now.add(const Duration(hours: 1));
    _fixtureWindowStart = guideLeftEdge(now);
    when(() => liveTvApi.getChannelGroups(userId: 'user'))
        .thenAnswer((_) async => ChannelGroupLineup.unavailable);
    await returnToGuide(tester, router, 'ch0');
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  for (final failed in [false, true]) {
    testTvGuide('All Channels offers Retry after opening a category (failed: $failed)', (tester) async {
      channelCount = 2;
      stubLocalGroup();
      stubListings((ids, _) {
        if (failed) throw TimeoutException('sports');
        return _schedule(ids, flag: 'IsSports');
      }, filter: sports);
      stubListings((ids, _) => throw TimeoutException('all'));
      await pumpGuide(tester, initialFilter: sports);
      expect(find.text('Retry'), failed ? findsOneWidget : findsNothing);
      await openPicker(tester);
      Navigator.of(tester.element(picker)).pop<GuideFilterChoice>((GuideFilter.all, null));
      await _pumpFrames(tester);
      expect(find.text('Retry'), findsOneWidget);
      stubListings((ids, _) => _schedule(ids));
      await tapAndPump(tester, find.text('Retry'));
      expect(channelCells, findsNWidgets(2));
    });
  }

  testTvGuide('Watch reports a station removed from a named group', (tester) async {
    channelCount = 2;
    var now = guideTime(15);
    stubGroups(const {'ch0': {'Local'}, 'ch1': {'Local'}});
    await pumpRoutedGuide(tester, now: () => now, filter: local);
    await press(tester, LogicalKeyboardKey.enter, from: 'GuideProgramRow0:1');
    expect(_alertDialog, findsOneWidget);

    stubGroups(const {'ch0': {'Other'}, 'ch1': {'Local'}});
    now = now.add(const Duration(hours: 1));
    _fixtureWindowStart = guideLeftEdge(now);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await _pumpFrames(tester);

    await watchHiddenStation(tester);
    expect(find.text('Failed to play Channel 0'), findsOneWidget);
    expect(find.text('Player'), findsNothing);
    expect(find.widgetWithText(EpgChannelCell, 'Channel 1'), findsWidgets);
  });

  GuideProgram stationProgram(String id, String name, DateTime start, {int minutes = 10, bool recorded = false}) => GuideProgram(
    id: id,
    channelId: 'ch0',
    name: name,
    startDate: start,
    endDate: start.add(Duration(minutes: minutes)),
    hasTimer: recorded,
    rawData: const {},
  );

  Map<String, dynamic> sportsListing(GuideProgram program, {bool recorded = false}) => {
    'Id': program.id,
    'ChannelId': program.channelId,
    'Name': program.name,
    'StartDate': program.startDate.toIso8601String(),
    'EndDate': program.endDate.toIso8601String(),
    'IsSports': true,
    if (recorded) 'TimerId': 'recording',
  };

  testTvGuide('in-player details can tune after a category resize', (tester) async {
    channelCount = 2;
    final selections = <GuidePlaybackSelection>[];
    final now = guideTime(15);
    final windows = <DateTime>[];
    DateTime? programStart;
    stubGuide(filter: GuideFilter.sports, reply: (call) async {
      final end = call.namedArguments[#endDate] as DateTime;
      windows.add(end);
      final start = programStart ??= end.subtract(const Duration(minutes: 30));
      return {'Items': [
        ..._listingsFor('ch1', flag: 'IsSports'),
        if (start.isBefore(end))
          sportsListing(stationProgram('late-sports', 'Late Sports', start, minutes: 15)),
      ]};
    });
    await pumpGuide(
      tester,
      size: const Size(1920, 860),
      miniPlayerMode: true,
      initialFilter: sports,
      currentStation: 1,
      onChannelSelected: selections.add,
      now: () => now,
    );
    final program = find.text('Late Sports');
    expect(program, findsWidgets);
    await tester.ensureVisible(program.first);
    await tapAndPump(tester, program.first);
    expect(_alertDialog, findsOneWidget);

    tester.view.physicalSize = const Size(710, 620);
    await _pumpFrames(tester);
    expect(windows.last.isBefore(programStart!), isTrue);
    await watchHiddenStation(tester);
    expectSelection(selections.single, 'ch0', sports);
  });

  for (final (navigationKey, changeDate, timeButton) in [
    (null, false, null),
    for (final key in [LogicalKeyboardKey.arrowRight, LogicalKeyboardKey.tab, LogicalKeyboardKey.arrowUp])
      (key, false, null),
    (null, true, null),
    for (final button in [0, 1, 2]) (null, false, button),
  ]) {
    testTvGuide(
      'return from playback restores category focus only if it still owns focus (key: $navigationKey, date: $changeDate, time: $timeButton)',
      (tester) async {
        channelCount = 2;
        final now = guideTime(15);
        final moviesPage = Completer<void>();
        final datePage = Completer<void>();
        final nextDay = now.add(const Duration(days: 1));
        stubListings((ids, start) async {
          if (DateUtils.isSameDay(start, nextDay)) {
            await datePage.future;
            return {'Items': [
              for (final id in ids) {
                ..._listingsFor(id, flag: 'IsMovie').first,
                'Name': 'Tomorrow on $id',
                'StartDate': start.toIso8601String(),
                'EndDate': start.add(const Duration(minutes: 30)).toIso8601String(),
              },
            ]};
          }
          await moviesPage.future;
          return _schedule(ids, flag: 'IsMovie');
        }, filter: movies);
        final router = await pumpRoutedGuide(tester, now: () => now);
        final search = await searchFor(tester, 'Channel 1');
        await playRow(tester, 0);

        await returnToGuide(tester, router, 'ch1', filter: movies);
        expect(search.controller.text, isEmpty);
        expect(channelCells, findsNothing);
        var expectedFocus = 'GuideChannel:1';
        if (navigationKey != null) {
          expectedFocus = navigationKey == LogicalKeyboardKey.arrowUp
              ? 'GuideFilter:${GuideFilter.movies.index}'
              : 'GuideWindowBar:3';
          await press(tester, navigationKey, from: 'GuideWindowBar:2', to: expectedFocus);
        }
        if (changeDate) {
          await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:4');
          await _pumpFrames(tester);
          final dateDialog = tester.element(find.byType(DatePickerDialog));
          Navigator.of(dateDialog).pop(nextDay);
          await _pumpFrames(tester);
          expectedFocus = 'GuideWindowBar:4';
          await releasePage(tester, datePage);
          expect(find.text('Tomorrow on ch0'), findsOneWidget);
          expect(_focusedLabel(), expectedFocus);
        }
        if (timeButton != null) {
          expectedFocus = 'GuideWindowBar:$timeButton';
          await press(tester, LogicalKeyboardKey.select, from: expectedFocus);
        }
        await releasePage(tester, moviesPage, focus: expectedFocus);
        if (changeDate) expect(find.text('Tomorrow on ch0'), findsOneWidget);
      },
    );
  }

  // Only the first refresh waits. A second playback can finish independently.
  Future<void> Function({String? focus}) holdNextRefresh(WidgetTester tester) {
    final refresh = Completer<void>();
    var requests = 0;
    stubListings((ids, _) async {
      if (++requests == 1) await refresh.future;
      return _schedule(ids);
    });
    notifyLiveTvRecordingsChanged();
    return ({String? focus}) async {
      expect(requests, greaterThan(0));
      await releasePage(tester, refresh, focus: focus);
    };
  }

  Future<(GoRouter, LocalSearchField)> playSearchResult(
    WidgetTester tester, {
    GuideFilterChoice filter = (GuideFilter.all, null),
    DateTime Function() now = DateTime.now,
    int station = 0,
  }) async {
    final router = await pumpRoutedGuide(tester, filter: filter, now: now);
    final search = await searchFor(tester, 'Channel $station');
    await playRow(tester, 0);
    return (router, search);
  }

  testTvGuide('a confirmed tune clears Search under Recordings', (tester) async {
    final (router, search) = await playSearchResult(tester, station: 1);

    final releaseRefresh = holdNextRefresh(tester);
    router.pop<GuidePlaybackResult>((channelId: 'ch1', filter: (GuideFilter.all, null)));
    unawaited(router.push(Destinations.liveTvRecordings));
    await _pumpFrames(tester);
    expect(find.text('Recording list'), findsOneWidget);
    await releaseRefresh();
    expect(search.controller.text, isEmpty);
  });

  for (final browse in [false, true]) {
    testTvGuide('a delayed playback return keeps toolbar focus (Browse: $browse)', (tester) async {
      await setDisplay(LiveTvCategoryDisplay.both);
      stubLocalGroup();
      final router = await pumpRoutedGuide(tester, filter: local);
      await playRow(tester, 0);

      final releaseRefresh = holdNextRefresh(tester);
      await returnToGuide(tester, router, 'ch0');
      const shortcut = 'GuideShortcut:category:favorites';
      if (browse) {
        await focus(tester, 'GuideBrowse');
        await openPicker(tester, close: true);
        expect(_focusedLabel(), 'GuideBrowse');
      } else {
        await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideBrowse', to: shortcut);
      }
      await releaseRefresh(focus: browse ? 'GuideBrowse' : shortcut);
    });
  }

  Future<void> checkShortcutFocus(WidgetTester tester, {required bool change}) async {
    await setDisplay(LiveTvCategoryDisplay.both);
    stubLocalGroup();
    stubListings((ids, _) => _schedule(ids, flag: 'IsMovie'), filter: movies);
    final router = await pumpRoutedGuide(tester, filter: movies);
    await playRow(tester, 0);

    final refresh = Completer<void>();
    var waiting = false;
    stubListings((ids, _) async {
      if (!waiting) {
        waiting = true;
        await refresh.future;
      }
      return _schedule(ids, flag: 'IsMovie');
    }, filter: movies);
    notifyLiveTvRecordingsChanged();
    await returnToGuide(tester, router, 'ch0');
    expect(waiting, isTrue);

    if (change) {
      await press(tester, LogicalKeyboardKey.select, from: 'GuideShortcut:category:favorites');
    }
    await press(tester, LogicalKeyboardKey.select, from: 'GuideShortcut:category:movies');

    await releasePage(tester, refresh, focus: 'GuideShortcut:category:movies');
  }

  testTvGuide('reselecting the active filter keeps shortcut focus after playback',
      (tester) => checkShortcutFocus(tester, change: false));
  testTvGuide('changing filters and returning keeps shortcut focus after playback',
      (tester) => checkShortcutFocus(tester, change: true));

  testTvGuide('Search Down wins over a delayed playback focus restore', (tester) async {
    final router = await pumpRoutedGuide(tester);
    final search = await searchFor(tester, 'Channel 1');
    await focus(tester, 'GuideSearch');
    await tapStation(tester, 'ch1');
    expect(find.text('Player'), findsOneWidget);

    final releaseRefresh = holdNextRefresh(tester);
    await returnToGuide(tester, router, 'ch1');
    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideSearch', to: 'GuideWindowBar:0');

    await releaseRefresh(focus: 'GuideWindowBar:0');
    expect(search.controller.text, isEmpty);
  });

  testTvGuide('playback return keeps a newly entered copy of the launch query', (tester) async {
    final (router, search) = await playSearchResult(tester, station: 1);

    final releaseRefresh = holdNextRefresh(tester);
    await returnToGuide(tester, router, 'ch1');
    await searchFor(tester, 'Channel 2');
    await searchFor(tester, 'Channel 1');

    await releaseRefresh();

    expect(search.controller.text, 'Channel 1');
  });

  for (final confirmed in [false, true]) {
    testTvGuide('Search after group fallback on return (confirmed: $confirmed)', (tester) async {
      channelCount = 3;
      stubLocalGroup();
      var now = guideTime(10);
      final (router, search) = await playSearchResult(tester, filter: local, now: () => now);
      expect(playerSelection(tester).filter, local);

      now = guideTime(55);
      when(() => liveTvApi.getChannelGroups(userId: 'user')).thenThrow(TimeoutException('groups'));
      await returnToGuide(tester, router, confirmed ? 'ch0' : null);
      expect(search.controller.text, confirmed ? '' : 'Channel 0');
      expect(channelCells, findsNWidgets(confirmed ? 3 : 1));
    });
  }

  testTvGuide('return follows the successfully tuned group from the mini-player', (tester) async {
    channelCount = 4;
    stubGroups(const {
      'ch0': {'Local'}, 'ch1': {'Local'},
      'ch2': {'Other'}, 'ch3': {'Other'},
    });
    final (router, search) = await playSearchResult(tester, filter: local);
    expect(playerSelection(tester).filter, local);

    final releaseRefresh = holdNextRefresh(tester);
    await returnToGuide(tester, router, 'ch3', filter: (GuideFilter.all, 'Other'));
    expect(find.text('Other'), findsOneWidget);
    await releaseRefresh();
    expect(search.controller.text, isEmpty);
    expect(tester.widgetList<EpgChannelCell>(channelCells).map((c) => c.name), ['Channel 2', 'Channel 3']);
    expect(_focusedLabel(), 'GuideChannel:1');
    final vm = await openPicker(tester, close: true);
    expect(vm.filterChoice, (GuideFilter.all, 'Other'));
  });

  testTvGuide('return focuses the station still in the group after the Search match leaves', (tester) async {
    channelCount = 3;
    stubGroups(const {'ch0': {'Local'}, 'ch1': {'Local'}});
    var now = guideTime(10);
    final (router, search) = await playSearchResult(tester, filter: local, now: () => now, station: 1);
    expectSelection(playerSelection(tester), 'ch1', local);

    now = guideTime(55);
    stubGroups(const {'ch0': {'Local'}, 'ch2': {'Local'}});
    await returnToGuide(tester, router, 'ch0');
    expect(search.controller.text, isEmpty);
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  testTvGuide('confirmed playback clears Search after the display mode changes', (tester) async {
    stubLocalGroup();
    await setDisplay(LiveTvCategoryDisplay.both);
    final (router, search) = await playSearchResult(tester, filter: local);
    expect(playerSelection(tester).filter, local);

    await setDisplay(LiveTvCategoryDisplay.programmes);
    await returnToGuide(tester, router, 'ch0');

    expect(search.controller.text, isEmpty);
    expect(find.byType(EpgFilterRail), findsOneWidget);
  });

  testTvGuide('a superseded date request leaves newer Search focus alone', (tester) async {
    channelCount = 3;
    final now = guideTime(15);
    final oldDay = now.subtract(const Duration(days: 1));
    final gate = Completer<void>();
    var waiting = false;
    stubListings((ids, start) async {
      if (DateUtils.isSameDay(start, oldDay)) {
        waiting = true;
        await gate.future;
      }
      return _schedule(ids);
    });
    await pumpRoutedGuide(tester, now: () => now);
    await searchFor(tester, 'Channel');
    await focus(tester, 'GuideProgramRow0:0');

    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:4');
    Navigator.of(tester.element(find.byType(DatePickerDialog))).pop(oldDay);
    await _pumpFrames(tester);
    expect(waiting, isTrue);
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:1');
    expect(channelCells, findsWidgets);
    await focus(tester, 'GuideProgramRow0:0');
    await focus(tester, 'GuideSearch');

    await releasePage(tester, gate, focus: 'GuideSearch');
  });

  Future<void> scrollGuide(WidgetTester tester, {required bool wheel}) async {
    final row = channelCells.first;
    if (wheel) {
      await tester.sendEventToBinding(PointerScrollEvent(
        position: tester.getCenter(row), scrollDelta: const Offset(0, 100),
      ));
    } else {
      await tester.drag(row, const Offset(0, -100));
    }
    await _pumpFrames(tester);
  }

  for (final (mini, wheel) in [(true, false), (true, true), (false, true)]) {
    testTvGuide('manual scrolling cancels a pending station lookup (mini: $mini, wheel: $wheel)', (tester) async {
      channelCount = 251;
      final lookup = Completer<Map<String, dynamic>>();
      var now = guideTime(15);
      final requests = stubListings((ids, _) {
        if (ids.singleOrNull == 'ch250') return lookup.future;
        return _schedule(ids.take(24), flag: 'IsSports');
      }, filter: sports);
      if (mini) {
        await pumpMiniSports(tester, 250);
      } else {
        final router = await pumpRoutedGuide(tester, now: () => now, filter: sports);
        await playRow(tester, 0);
        now = now.add(const Duration(hours: 1));
        _fixtureWindowStart = guideLeftEdge(now);
        await returnToGuide(tester, router, 'ch250');
      }
      expect(requests, contains(equals(['ch250'])));
      await scrollGuide(tester, wheel: wheel);
      final scroll = Scrollable.of(tester.element(channelCells.first)).position;
      final offset = scroll.pixels;
      expect(offset, greaterThan(0));
      await releasePage(tester, lookup, value: _schedule(['ch250'], flag: 'IsSports'));
      expect(scroll.pixels, offset);
      expect(_focusedLabel(), isNot('GuideChannel:24'));
    });
  }

  testTvGuide('playback return checks the confirmed station beyond the first category page', (tester) async {
    stubLocalGroup();
    channelCount = 205;
    var now = guideTime(15);
    final requests = stubListings((ids, _) {
      final visible = ids.where((id) => int.parse(id.substring(2)) < 24 || id == 'ch204');
      return _schedule(visible, flag: 'IsMovie');
    }, filter: movies);
    final router = await pumpRoutedGuide(tester, now: () => now, filter: movies);
    final vm = await openPicker(tester, close: true);
    await vm.loadMorePrograms();
    await _pumpFrames(tester);
    await playRow(tester, 0);
    expect(playerSelection(tester).channels.last.id, 'ch204');

    now = now.add(const Duration(hours: 1));
    _fixtureWindowStart = guideLeftEdge(now);
    requests.clear();
    await returnToGuide(tester, router, 'ch204');

    expect(requests.firstWhere((ids) => ids.contains('ch204')), ['ch204']);
    expect(_focusedLabel(), 'GuideChannel:24');
  });

  testTvGuide('the older of two playback returns cannot steal Guide focus', (tester) async {
    channelCount = 2;
    final now = guideTime(15);
    final router = await pumpRoutedGuide(tester, now: () => now);
    await playRow(tester, 0);
    final releaseFirstReturn = holdNextRefresh(tester);
    await returnToGuide(tester, router, 'ch0');
    await playRow(tester, 1);
    await returnToGuide(tester, router, 'ch1');
    expect(_focusedLabel(), 'GuideChannel:1');

    await releaseFirstReturn(focus: 'GuideChannel:1');
  });

  Future<void> focusSearchedProgram(WidgetTester tester, DateTime Function() now) async {
    await pumpGuide(tester, now: now);
    await searchFor(tester, 'Channel 0');
    await focus(tester, 'GuideProgramRow0:0');
  }

  testTvGuide('a searched time-header shift updates the anchor without moving focus', (tester) async {
    final now = guideTime(5);
    channelCount = 1;
    stubListings((_, _) => _schedule(['ch0']));
    await focusSearchedProgram(tester, () => now);
    await focus(tester, 'GuideWindowBar:2');
    tester.widget<HorizontalScrollSection>(find.byType(HorizontalScrollSection)).onScrollPastEnd!();
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideWindowBar:2');

    await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideChannel:0');
    expect(_focusedCell()!.index, greaterThan(0));
  });

  for (final (query, target) in [
    ('Channel 0', 'GuideChannel:0'),
    ('No station', 'GuideSearch'),
    ('Channel', 'GuideChannel:3'),
  ]) {
    final unchanged = query == 'Channel';
    testTvGuide(unchanged
        ? 'search preserves the focused preview when rows are unchanged'
        : 'TV Search retains a navigation target when its focused row disappears ($query)', (tester) async {
      await pumpGuide(tester);
      // Without groups the last category is the keyboard entry point to Search.
      final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
      rail.focusNodeFor(rail.labels.length - 1).requestFocus();
      await tester.pump();
      await press(tester, LogicalKeyboardKey.arrowRight, to: 'GuideSearch');

      searchField(tester).controller.text = query;
      await focus(tester, 'GuideChannel:3');
      String? preview() => tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title;
      if (unchanged) {
        expect(preview(), 'Channel 3');
        await tester.pump(const Duration(milliseconds: 200));
      }
      await _pumpFrames(tester);
      expect(_focusedLabel(), target);
      if (unchanged) expect(preview(), 'Channel 3');
    });
  }

  void stubNamedChannels(int count, bool Function(int) isLocal) {
    when(() => liveTvApi.getChannelGroups(userId: 'user')).thenAnswer(
      (_) async => ChannelGroupLineup(const {}, channels: [
        for (var i = 0; i < count; i++)
          {..._channelRaw(i), 'Name': '${isLocal(i) ? 'Local' : 'Other'} Channel $i'},
      ]),
    );
  }

  testTvGuide('Search keeps a focused station visible when only later rows disappear', (tester) async {
    channelCount = 48;
    stubNamedChannels(channelCount, (index) => index < 30);
    await pumpGuide(tester);
    final station = find.widgetWithText(EpgChannelCell, 'Local Channel 25').hitTestable();
    await focus(tester, 'GuideChannel:0');
    await pressDown(tester, 25);
    expect(_focusedLabel(), 'GuideChannel:25');
    expect(station, findsWidgets);

    await focus(tester, 'GuideSearch');
    searchField(tester).controller.text = 'Local';
    await focus(tester, 'GuideChannel:25');
    await _pumpFrames(tester);

    expect(_focusedLabel(), 'GuideChannel:25');
    expect(station, findsWidgets);
    final rail = find.ancestor(of: station, matching: find.byType(ListView)).first;
    expect(tester.widget<ListView>(rail).childrenDelegate.estimatedChildCount, 30);
  });

  Future<void> showKeyboard(WidgetTester tester, {double height = 620}) async {
    tester.view.viewInsets = FakeViewPadding(bottom: height);
    addTearDown(tester.view.resetViewInsets);
    await _pumpFrames(tester);
  }

  testTvGuide('Browse Search resets scrolling even when the keyboard hides the list', (tester) async {
    channelCount = 30;
    stubGroups({
      for (var i = 0; i < channelCount; i++) 'ch$i': {'Local ${i.toString().padLeft(2, '0')}'},
    });
    await pumpGuide(tester, initialFilter: (GuideFilter.all, 'Local 25'));
    await openPicker(tester);
    final list = find.descendant(of: picker, matching: find.byType(ListView));
    final scroll = tester.widget<ListView>(list).controller!;
    expect(scroll.offset, greaterThan(0));

    final search = searchField(tester, inPicker: true);
    search.focusNode.requestFocus();
    await tester.pump();
    await showKeyboard(tester, height: 648);
    expect(list, findsNothing);
    expect(scroll.hasClients, isFalse);
    search.controller.text = 'Local';
    await tester.pump();
    tester.view.resetViewInsets();
    await _pumpFrames(tester);

    expect(scroll.offset, 0);
    expect(pickerOption('Local 00').hitTestable(), findsOneWidget);

    scroll.jumpTo(scroll.position.maxScrollExtent);
    expect(scroll.offset, greaterThan(0));
    search.controller.clear();
    await _pumpFrames(tester);
    expect(scroll.offset, 0);
  });

  testTvGuide('Left from Search keeps the filter rail focused during a row move', (tester) async {
    channelCount = 4;
    final now = guideTime(15);
    final refresh = Completer<void>();
    final first = _fixtureWindowStart;
    stubListings((ids, start) async {
      if (start != first) await refresh.future;
      return _schedule(start == first ? ids : ids.skip(1), flag: 'IsSports');
    }, filter: sports);
    await pumpGuide(tester, initialFilter: sports, now: () => now);
    await focus(tester, 'GuideChannel:2');
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
    await focus(tester, 'GuideChannel:2');
    await tester.idle();
    refresh.complete();
    await tester.idle();
    searchField(tester).focusNode.requestFocus();
    await tester.idle();
    expect(_focusedLabel(), 'GuideSearch');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideFilter:${GuideFilter.sports.index}');
  });

  testTvGuide('TV Search points only to mounted controls with the keyboard inset', (tester) async {
    await pumpGuide(tester);
    await showKeyboard(tester, height: 180);
    expect(_nodeLabelled(tester, 'GuideChannel:0').context?.mounted, isTrue);
    await press(tester, LogicalKeyboardKey.arrowDown, from: 'GuideSearch', to: startsWith('GuideChannel:'));

    await showKeyboard(tester);
    await focus(tester, 'GuideSearch');
    final search = searchField(tester);
    final left = search.onTvKeyEvent!(search.focusNode, const KeyDownEvent(
      physicalKey: PhysicalKeyboardKey.arrowLeft,
      logicalKey: LogicalKeyboardKey.arrowLeft,
      timeStamp: Duration.zero,
    ));
    expect(left, KeyEventResult.ignored);
    await focus(tester, 'GuideChannel:0');
    await tester.binding.handlePopRoute();
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideSearch');
  });

  testWidgets('desktop Browse fits scaled labels', (tester) async {
    _useLayout(InterfaceLayout.desktop);
    tester.platformDispatcher.textScaleFactorTestValue = 3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    stubLocalGroup();
    tester.view.viewInsets = const FakeViewPadding(bottom: 180);
    await pumpGuide(tester, initialFilter: local, size: const Size(2300, 1250));
    final button = find.ancestor(of: find.text('Local'), matching: find.byType(FilledButton));
    final label = find.descendant(of: button, matching: find.text('Local'));
    expect(button, findsOneWidget);
    final paragraph = tester.renderObject<RenderBox>(label);
    expect(paragraph.size.height, greaterThanOrEqualTo(paragraph.computeMinIntrinsicHeight(paragraph.size.width)));
  });

  testTvGuide('compact Search supports moving out and activating', (tester) async {
    channelCount = 12;
    await pumpRoutedGuide(tester);
    await showKeyboard(tester);
    await searchFor(tester, 'Channel 1');
    await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideSearch');
    expect(_focusedLabel(), 'GuideChannel:0', reason: 'Search moves to the list');
    expect(find.widgetWithText(ListTile, 'Channel 1'), findsOneWidget);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(_focusedLabel(), 'GuideSearch', reason: 'results move back to Search');
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.select);
    expect(playerSelection(tester).channel.id, 'ch1');
  });

  testTvGuide('compact Back can restore an offscreen home result', (tester) async {
    channelCount = 24;
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
    await pumpRoutedGuide(tester);
    await focus(tester, 'GuideChannel:3');
    await showKeyboard(tester);
    await searchFor(tester, 'Channel');
    final list = find.byType(ListView);
    expect(list, findsOneWidget);
    final scroll = tester.state<ScrollableState>(
      find.descendant(of: list, matching: find.byType(Scrollable)),
    );
    scroll.position.jumpTo(scroll.position.maxScrollExtent);
    await _pumpFrames(tester);
    expect(find.widgetWithText(ListTile, 'Channel 0'), findsNothing);
    await focus(tester, 'GuideChannel:23');
    await tester.binding.handlePopRoute();
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:0');
    expect(find.widgetWithText(ListTile, 'Channel 0'), findsOneWidget);
  });

  testTvGuide('grid Back follows the home station while Search narrows', (tester) async {
    stubNamedChannels(5, (index) => index != 1);
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch3');
    await pumpRoutedGuide(tester);
    await focus(tester, 'GuideSearch');
    searchField(tester).controller.text = 'Local';
    await focus(tester, 'GuideChannel:0');

    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 180));
    await _pumpFrames(tester);

    expect(_focusedLabel(), 'GuideChannel:2');
    expect(tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title, 'Local Channel 3');
  });

  // Open a future window, then pause the live request initiated by Back.
  Future<Completer<void>> startBackToLive(WidgetTester tester, {bool compact = false}) async {
    channelCount = compact ? 36 : 3;
    final now = guideTime(15);
    final live = guideLeftEdge(now);
    final returning = Completer<void>();
    DateTime? lastRequest;
    var holdLive = false;
    stubListings((ids, start) async {
      lastRequest = start;
      if (holdLive && start == live) await returning.future;
      _fixtureWindowStart = start;
      return _schedule(ids);
    });
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, compact ? 'ch28' : 'ch0');
    await pumpRoutedGuide(tester, now: () => now);
    await searchFor(tester, 'Channel');
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
    expect(lastRequest!.isAfter(live), isTrue);
    if (compact) {
      await showKeyboard(tester);
      await focus(tester, 'GuideChannel:0');
      expect(find.widgetWithText(ListTile, 'Channel 28'), findsNothing);
    } else {
      await focus(tester, 'GuideChannel:1');
    }

    lastRequest = null;
    holdLive = true;
    await tester.binding.handlePopRoute();
    await _pumpFrames(tester);
    expect(lastRequest, live);
    return returning;
  }

  for (final leaveSearch in [false, true]) {
    testTvGuide('Back reset respects newer Search navigation (Down: $leaveSearch)', (tester) async {
      final returning = await startBackToLive(tester);
      await focus(tester, 'GuideSearch');
      if (leaveSearch) await press(tester, LogicalKeyboardKey.arrowDown);
      final target = leaveSearch ? 'GuideWindowBar:0' : 'GuideSearch';
      expect(_focusedLabel(), target);

      await releasePage(tester, returning, focus: target);
    });
  }

  testTvGuide('compact Back restores the saved result after returning to live', (tester) async {
    final returning = await startBackToLive(tester, compact: true);

    await releasePage(tester, returning, focus: 'GuideChannel:28');
    final row = find.widgetWithText(ListTile, 'Channel 28');
    expect(row, findsOneWidget);
    expect(tester.getRect(find.byType(ListView)).overlaps(tester.getRect(row)), isTrue);
    expect(FocusManager.instance.primaryFocus?.context?.mounted, isTrue);
  });

  final previewRecordingIcon = find.byElementPredicate(
    (element) => element.widget is LiveTvRecordingIcon &&
        element.findAncestorWidgetOfExactType<EpgProgramCell>() == null,
  );

  Future<void> showSportsPreview(WidgetTester tester, DateTime now, GuideProgram airing) async {
    await pumpGuide(tester, miniPlayerMode: true, currentStation: 0,
        currentProgram: airing, initialFilter: sports, now: () => now);
    await focus(tester, 'GuideChannel:0');
    expect(find.text('Airing News'), findsNWidgets(2));
  }

  testTvGuide('the mini-player rail uses current recording status', (tester) async {
    final now = guideTime(7);
    final airing = stationProgram('same-airing', 'Airing Sports', now.subtract(const Duration(minutes: 5)));
    for (final filter in [null, sports]) {
      stubListings((_, _) => {
        'Items': [sportsListing(airing, recorded: filter == sports)],
      }, filter: filter);
    }
    await pumpGuide(tester, miniPlayerMode: true, currentStation: 0, now: () => now);
    final vm = await openPicker(tester);
    await tapAndPump(tester, pickerOption('Sports'));
    await focus(tester, 'GuideChannel:0');
    expect(vm.unfilteredProgramsForChannel('ch0').single.hasTimer, isFalse);
    expect(vm.programsForChannel('ch0').single.hasTimer, isTrue);
    expect(previewRecordingIcon, findsOneWidget);
  });

  testTvGuide('the tuned station rail shows its airing programme in a category', (tester) async {
    final now = guideTime(7);
    final programmes = _listingsFor('ch0', flag: 'IsSports');
    final airing = stationProgram('airing', 'Airing News', now.subtract(const Duration(minutes: 5)));
    var recorded = false;
    stubListings((_, _) => {
      'Items': [
        if (recorded) sportsListing(airing, recorded: true),
        ...programmes.skip(1),
      ],
    }, filter: sports);
    await showSportsPreview(tester, now, airing);
    expect(previewRecordingIcon, findsNothing);

    recorded = true;
    await refreshRecordings(tester);
    expect(previewRecordingIcon, findsOneWidget);
  });

  testTvGuide('the mini-player clears a canceled recording outside its category', (tester) async {
    final now = guideTime(7);
    final airing = stationProgram(
      'airing',
      'Airing News',
      now.subtract(const Duration(minutes: 5)),
      recorded: true,
    );
    final sportsListings = _listingsFor('ch0', flag: 'IsSports').skip(1);
    stubListings((_, _) => {'Items': sportsListings.toList()}, filter: sports);
    final ordinaryRequests = stubListings(
      (_, _) => {'Items': [{...sportsListing(airing), 'IsSports': false}]},
    );
    await showSportsPreview(tester, now, airing);
    expect(previewRecordingIcon, findsOneWidget);

    await refreshRecordings(tester);

    expect(ordinaryRequests, [['ch0']]);
    expect(find.text('Airing News'), findsNWidgets(2));
    expect(previewRecordingIcon, findsNothing);
  });

  for (final (name, control) in [('Now', find.text('Now')), ('Sort', find.byIcon(Icons.sort))]) {
    testWidgets('narrow desktop $name keeps focus when a favorite is removed', (tester) async {
      _useLayout(InterfaceLayout.desktop);
      addTearDown(userDataSync.reset);
      await GetIt.instance<UserPreferences>().set(UserPreferences.epgMobileView, EpgMobileView.grid);
      stubFavoriteLineup(2);
      final now = guideTime(15);
      stubListings((ids, _) => _schedule(ids));
      await pumpGuide(
        tester,
        size: const Size(580, 500),
        now: () => now,
        initialFilter: (GuideFilter.favorites, null),
      );
      expect(channelCells, findsNWidgets(2));
      await focus(tester, 'GuideProgramRow0:0');
      final button = Focus.of(tester.element(control.hitTestable()));
      button.requestFocus();
      await tester.pump();
      expect(button.hasPrimaryFocus, isTrue);

      userDataSync.publish('ch1', {'IsFavorite': false});
      await _pumpFrames(tester);
      expect(channelCells, findsOneWidget);
      expect(button.hasPrimaryFocus, isTrue);
    });
  }

  for (final (filter, query) in [
    (local, ''),
    ((GuideFilter.all, null), 'Channel 0'),
    ((GuideFilter.all, null), ''),
  ]) {
    testTvGuide('newer date keeps focus after an older Now reply ($filter, $query)', (tester) async {
      channelCount = 2;
      stubGroups(const {'ch0': {'Local'}, 'ch1': {'Other'}});
      await setDisplay(LiveTvCategoryDisplay.both);
      final now = guideTime(15);
      final earlier = now.subtract(const Duration(days: 1));
      final first = Completer<void>();
      var startedNow = false;
      var waiting = false;
      stubListings((ids, start) async {
        if (startedNow && !waiting && DateUtils.isSameDay(start, now)) {
          waiting = true;
          await first.future;
        }
        _fixtureWindowStart = start;
        return _schedule(ids);
      });

      await pumpGuide(tester, initialFilter: filter, now: () => now);
      await searchFor(tester, query);
      await press(tester, LogicalKeyboardKey.arrowRight, from: 'GuideChannel:0');
      startedNow = true;
      await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:1');
      expect(waiting, isTrue);
      await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:4');
      Navigator.of(tester.element(find.byType(DatePickerDialog))).pop(earlier);
      await _pumpFrames(tester);
      final header = _windowRangeText(tester);
      expect(DateUtils.isSameDay(_fixtureWindowStart, earlier), isTrue);
      expect(_focusedLabel(), 'GuideWindowBar:4');

      final browse = filter.$2 == null && query.isEmpty;
      if (browse) await press(tester, LogicalKeyboardKey.arrowUp, to: 'GuideBrowse');
      await releasePage(tester, first, focus: browse ? 'GuideBrowse' : 'GuideWindowBar:4');
      expect(_windowRangeText(tester), header);
    });
  }

  testWidgets('a live window refresh keeps focus in channel search', (tester) async {
    _useLayout(InterfaceLayout.desktop);
    var now = guideTime(29, 30);
    await pumpGuide(tester, now: () => now);

    _nodeLabelled(tester, 'GuideProgramRow0:0').requestFocus();
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideProgramRow0:0');

    await tester.tap(searchFields);
    await tester.pumpAndSettle();
    expect(_nodeLabelled(tester, 'GuideSearch').hasFocus, isTrue);
    final beforeRefresh = _windowRangeText(tester);

    now = now.add(const Duration(minutes: 1));
    await tester.pump(const Duration(minutes: 1));
    await _pumpFrames(tester);

    expect(_windowRangeText(tester), isNot(beforeRefresh));
    expect(_nodeLabelled(tester, 'GuideSearch').hasFocus, isTrue);
  });

  for (final (name, key) in [
    ('Page Down is safe when Search removes the focused row', LogicalKeyboardKey.pageDown),
    ('Select cannot tune a row Search has removed', LogicalKeyboardKey.enter),
  ]) {
    testTvGuide(name, (tester) async {
      stubLocalGroup();
      final selections = <GuidePlaybackSelection>[];
      await pumpGuide(
        tester,
        miniPlayerMode: key == LogicalKeyboardKey.enter,
        onChannelSelected: selections.add,
      );
      final vm = await openPicker(tester, close: true);
      final row = _nodeLabelled(tester, 'GuideChannel:0');
      await focus(tester, 'GuideChannel:0');
      expect(row.hasPrimaryFocus, isTrue);

      vm.setChannelQuery('No channel has this name');
      expect(vm.filteredChannels, isEmpty);
      expect(row.hasPrimaryFocus, isTrue);
      await press(tester, key);

      expect(tester.takeException(), isNull);
      expect(selections, isEmpty);
      if (key == LogicalKeyboardKey.pageDown) {
        expect(find.text('No channels found'), findsOneWidget);
      }
    });
  }

  Future<void> checkDebouncedSearch(WidgetTester tester, String query, String row, {int count = 4}) async {
    channelCount = count;
    final now = guideTime(7);
    await pumpGuide(tester, now: () => now);
    await focus(tester, 'GuideSearch');
    searchField(tester).controller.text = query;
    await focus(tester, row);
    await _pumpFrames(tester);
  }

  for (final wheel in [true, false]) {
    testTvGuide('scroll cancels a deferred category Search programme move (wheel: $wheel)', (tester) async {
      channelCount = 110;
      final now = guideTime(7);
      final listings = Completer<void>();
      stubListings((ids, _) => _schedule(ids, flag: 'IsSports'), filter: sports);
      final requests = stubListings((ids, _) async {
        await listings.future;
        return _schedule(ids);
      });
      await pumpGuide(tester, now: () => now, initialFilter: sports);
      await focus(tester, 'GuideSearch');
      searchField(tester).controller.text = 'Channel 1';
      await focus(tester, 'GuideProgramRow1:1');
      await _pumpFrames(tester);
      expect(requests, hasLength(1));
      await scrollGuide(tester, wheel: wheel);
      final scroll = Scrollable.of(tester.element(channelCells.first)).position;
      final offset = scroll.pixels;
      expect(offset, greaterThan(0));
      await releasePage(tester, listings);
      expect(scroll.pixels, offset);
      expect(_focusedCell(), isNull);
    });
  }

  for (final move in [false, true]) {
    testTvGuide('debounced category Search restores programme focus after listings arrive (moved: $move)', (tester) async {
      channelCount = 4;
      final now = guideTime(7);
      final listings = Completer<void>();
      stubListings((ids, _) => _schedule(ids, flag: 'IsSports'), filter: sports);
      final requests = stubListings((ids, _) async {
        await listings.future;
        return _schedule(ids);
      });
      await pumpGuide(tester, now: () => now, initialFilter: sports);
      await focus(tester, 'GuideSearch');
      searchField(tester).controller.text = 'Channel 2';
      await focus(tester, 'GuideProgramRow2:1');
      await _pumpFrames(tester);
      expect(requests, [['ch2']]);
      if (move) await press(tester, LogicalKeyboardKey.arrowUp);
      await releasePage(tester, listings);
      if (move) {
        expect(_focusedLabel(), startsWith('GuideWindowBar:'));
      } else {
        expect(_focusedCell(), (row: 0, index: 1));
      }
    });
  }

  testTvGuide('debounced Search moves focus off a reused channel row', (tester) async {
    await checkDebouncedSearch(tester, 'Channel 1', 'GuideChannel:2', count: 12);
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  for (final matches in [true, false]) {
    testTvGuide('debounced Search restores programme navigation (match: $matches)', (tester) async {
      await checkDebouncedSearch(tester, matches ? 'Channel 2' : 'No matching station', 'GuideProgramRow2:0');

      if (matches) {
        expect(find.widgetWithText(EpgChannelCell, 'Channel 2'), findsOneWidget);
        expect(_focusedCell()?.row, 0, reason: 'Current focus is ${_focusedLabel()}');
      } else {
        expect(find.byType(EpgChannelCell), findsNothing);
        expect(_focusedLabel(), 'GuideSearch');
      }
    });
  }

  testWidgets('six DOWN presses leave the horizontal offset untouched', (
    tester,
  ) async {
    await expectNoDrift(tester, 6);
  });

  testWidgets('forty-five DOWN presses leave the horizontal offset untouched', (
    tester,
  ) async {
    await expectNoDrift(tester, 45);
  });

  testWidgets('every row visited selects the cell holding the anchor', (
    tester,
  ) async {
    await pumpGuide(tester);
    final anchorMinutes = await establishAnchor(tester);

    for (var step = 1; step <= 12; step++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();

      final focused = _focusedCell();
      expect(focused, isNotNull, reason: 'focus left the grid at step $step');
      expect(focused!.row, step);
      expect(
        focused.index,
        _cellIndexForRow(step, anchorMinutes),
        reason: 'row $step drifted away from the anchor',
      );
    }
  });

  testWidgets('focus is never null across a long vertical sequence', (
    tester,
  ) async {
    await pumpGuide(tester);
    await establishAnchor(tester);

    for (var i = 0; i < 20; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(_focusedCell(), isNotNull);
    }
    for (var i = 0; i < 20; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, isNotNull);
    }
  });

  testWidgets('landing on a clipped cell and on an oversized cell does not '
      'scroll', (tester) async {
    await pumpGuide(tester);
    final anchorMinutes = await establishAnchor(tester);
    final before = _horizontalOffsets(tester);

    // Row 3's hour-long cell around the anchor extends past the viewport's
    // right edge. Row 4 is a single cell wider than the viewport.
    for (var step = 1; step <= 4; step++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(_horizontalOffsets(tester), before, reason: 'row $step scrolled');
    }

    final focused = _focusedCell();
    expect(focused, isNotNull);
    expect(focused!.row, 4);
    expect(focused.index, _cellIndexForRow(4, anchorMinutes));
  });

  /// Pumps a lineup one batch longer than the loader fetches, walks focus to
  /// the last loaded row (49), and leaves row 50's request outstanding.
  /// Returns the anchor's offset in minutes from the window start.
  Future<int> reachLoadedEdge(WidgetTester tester) async {
    channelCount = _deferredChannelCount;
    deferredChannelId = _firstDeferredChannelId;

    await pumpGuide(tester);
    final anchorMinutes = await establishAnchor(tester);
    await pressDown(tester, 49);

    final focused = _focusedCell();
    expect(focused, isNotNull);
    expect(focused!.row, 49, reason: 'did not reach the last loaded row');
    expect(
      releaseDeferredGuide,
      isNotEmpty,
      reason: 'the next batch was never requested, so no row is loading',
    );
    return anchorMinutes;
  }

  Future<void> releaseGuideData(WidgetTester tester) async {
    for (final release in releaseDeferredGuide) {
      release();
    }
    releaseDeferredGuide.clear();
    await _pumpFrames(tester);
  }

  testTvGuide('Favorites shortcut cancels a deferred Down move', (tester) async {
    stubGroups(const {'ch0': {'Local'}});
    when(() => liveTvApi.getChannels(
      sortBy: 'SortName', sortOrder: 'Ascending', fields: 'ImageTags,UserData',
      enableTotalRecordCount: false, userId: 'user', addCurrentProgram: false,
    )).thenAnswer((_) async => {'Items': [
      for (var i = 0; i < channelCount; i++)
        {..._channelRaw(i), 'UserData': {'IsFavorite': i == 50}},
    ]});
    await reachLoadedEdge(tester);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tapAndPump(tester, find.widgetWithText(FilledButton, 'Favorites'));
    await releaseGuideData(tester);
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  testTvGuide('Browse retains focus during saved-channel restore and Down works afterward', (tester) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvLastChannelId, 'ch49');
    channelCount = 50;
    deferredChannelId = 'ch0';
    stubLocalGroup();
    await pumpGuide(tester, settle: false);
    expect(releaseDeferredGuide, isNotEmpty);
    await focus(tester, 'GuideBrowse');

    deferredChannelId = null;
    await releaseGuideData(tester);
    expect(find.byType(EpgChannelCell), findsWidgets);
    expect(_focusedLabel(), 'GuideBrowse');

    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideWindowBar:0');
  });

  for (final filter in [(GuideFilter.all, null), local, (GuideFilter.favorites, null)]) {
    for (final failures in [1, 2]) {
      testTvGuide('Retry updates the failed time window (filter: $filter, failures: $failures)', (tester) async {
        channelCount = 2;
        if (filter == local) stubGroups(const {'ch0': {'Local'}});
        if (filter.$1 == GuideFilter.favorites) stubFavoriteLineup(channelCount);
        final now = guideTime(15);
        final windows = <DateTime>[];
        final requests = stubListings((ids, start) {
          windows.add(start);
          if (windows.length > 1 && windows.length <= failures + 1) {
            throw TimeoutException('new window');
          }
          _fixtureWindowStart = start;
          return _schedule(ids);
        });
        await pumpGuide(tester, now: () => now, initialFilter: filter);
        await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');

        expect(windows, hasLength(3));
        final failedWindow = windows.last;
        expect(failedWindow, isNot(windows.first));
        final retry = find.widgetWithText(OutlinedButton, 'Retry');
        if (failures == 2) {
          expect(retry, findsOneWidget);
          expect(channelCells, findsNothing);
          expect(_focusedLabel(), 'GuideErrorRetry');
          await press(tester, LogicalKeyboardKey.enter);
          expect(_focusedLabel(), startsWith('GuideChannel:'));
        }
        expect(windows.skip(1), List.filled(failures + 1, failedWindow));
        expect(requests, everyElement(requests.first));
        expect(retry, findsNothing);
        expect(channelCells, findsNWidgets(filter == local ? 1 : 2));
        final cells = tester.widgetList<EpgProgramCell>(find.byType(EpgProgramCell));
        expect(cells.any((cell) => cell.title == 'ch0 show 0'), isTrue);
        verify(() => liveTvApi.getChannelGroups(userId: 'user')).called(1);
      });
    }
  }

  Map<String, dynamic> windowSchedule(List<String> ids, DateTime start) {
    _fixtureWindowStart = start;
    return {
      'Items': [
        for (final id in ids)
          for (final program in _programsFor(id)) {...program, 'Name': 'Listings ${start.toLocal()}', 'IsMovie': true},
      ],
    };
  }

  void expectListings(WidgetTester tester, DateTime window, {int rows = 5}) {
    expect(find.text('Retry'), findsNothing);
    expect(channelCells, findsNWidgets(rows));
    final cells = tester.widgetList<EpgProgramCell>(find.byType(EpgProgramCell));
    expect(cells.map((cell) => cell.title), contains('Listings ${window.toLocal()}'));
  }

  void stubFiveStations(GuideFilterChoice filter) {
    channelCount = 5;
    if (filter == local) stubGroups({for (var i = 0; i < 5; i++) 'ch$i': {'Local'}});
    if (filter.$1 == GuideFilter.favorites) stubFavoriteLineup(5);
  }

  for (final filter in [(GuideFilter.all, null), local, (GuideFilter.favorites, null), movies]) {
    for (final recovery in ['next half hour', 'viewer move']) {
      testTvGuide('a failed half-hour update keeps the guide usable (filter: $filter, recovery: $recovery)', (tester) async {
        stubFiveStations(filter);
        var now = guideTime(29, 50);
        final first = _fixtureWindowStart;
        var offline = false;
        final windows = <DateTime>[];
        stubListings((ids, start) {
          windows.add(start);
          if (offline) throw TimeoutException('window');
          return windowSchedule(ids, start);
        }, filter: filter);
        await pumpGuide(tester, now: () => now, initialFilter: filter);
        // This programme runs for three hours, so it spans the half hour.
        await focus(tester, 'GuideProgramRow4:0');

        offline = true;
        now = DateTime(2026, 1, 10, 10, 30);
        await tester.pump(const Duration(seconds: 10));
        await _pumpFrames(tester);
        expect(windows.last.isAtSameMomentAs(now), isTrue, reason: 'the guide never tried to update');
        expectListings(tester, first);
        expect(_focusedLabel(), 'GuideProgramRow4:0');

        offline = false;
        if (recovery == 'viewer move') {
          await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
          expect(windows.last.isAfter(now), isTrue);
          expectListings(tester, windows.last);
        } else {
          now = DateTime(2026, 1, 10, 11);
          await tester.pump(const Duration(minutes: 30));
          await _pumpFrames(tester);
          expectListings(tester, now);
        }
      });
    }
  }

  testTvGuide('a time move that fails after a failed half-hour update offers Retry', (tester) async {
    channelCount = 5;
    var now = guideTime(29, 50);
    var offline = false;
    final windows = <DateTime>[];
    stubListings((ids, start) {
      windows.add(start);
      if (offline) throw TimeoutException('window');
      return windowSchedule(ids, start);
    });
    await pumpGuide(tester, now: () => now);
    offline = true;
    now = DateTime(2026, 1, 10, 10, 30);
    await tester.pump(const Duration(seconds: 10));
    await _pumpFrames(tester);
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
    expect(find.text('Retry'), findsOneWidget);
    expect(channelCells, findsNothing);
    final target = windows.last;
    expect(target.isAfter(now), isTrue);

    offline = false;
    await tapAndPump(tester, find.text('Retry'));
    expectListings(tester, target);
  });

  for (final (button, index) in [('Now', 1), ('Previous', 0)]) {
    testTvGuide('Retry stays through the half hour after a failed return to live ($button)', (tester) async {
      channelCount = 5;
      var now = guideTime(29, 50);
      var offline = false;
      stubListings((ids, start) {
        if (offline) throw TimeoutException('window');
        return windowSchedule(ids, start);
      });
      await pumpGuide(tester, now: () => now);
      await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
      offline = true;
      await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:$index');
      expect(find.text('Retry'), findsOneWidget);

      now = DateTime(2026, 1, 10, 10, 30);
      await tester.pump(const Duration(seconds: 10));
      await _pumpFrames(tester);
      expect(find.text('Retry'), findsOneWidget);
      expect(channelCells, findsNothing);

      offline = false;
      await tapAndPump(tester, find.text('Retry'));
      expectListings(tester, now);
    });
  }

  testWidgets('Back tries again after a failed return to live on a phone', (tester) async {
    channelCount = 5;
    final now = guideTime(15);
    final first = _fixtureWindowStart;
    final back = LiveTvGuideBackController();
    var offline = false;
    stubListings((ids, start) {
      if (offline) throw TimeoutException('window');
      return windowSchedule(ids, start);
    });
    await pumpGuide(tester, now: () => now, backController: back);
    await focus(tester, 'GuideChannel:3');
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
    offline = true;
    expect(back.consumeBackPress(), isTrue);
    await _pumpFrames(tester);
    expect(find.text('Retry'), findsOneWidget);

    offline = false;
    expect(back.consumeBackPress(), isTrue);
    await _pumpFrames(tester);
    expectListings(tester, first);
  });

  for (final filter in [(GuideFilter.all, null), local, (GuideFilter.favorites, null), movies]) {
    for (final recovery in ['next half hour', 'viewer move']) {
      testTvGuide('the guide recovers after a failed Retry (filter: $filter, recovery: $recovery)', (tester) async {
        stubFiveStations(filter);
        var now = guideTime(29, 50);
        var offline = false;
        final windows = <DateTime>[];
        stubListings((ids, start) {
          windows.add(start);
          if (offline) throw TimeoutException('window');
          return windowSchedule(ids, start);
        }, filter: filter);
        await pumpGuide(tester, now: () => now, initialFilter: filter);
        await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
        offline = true;
        await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:0');
        await press(tester, LogicalKeyboardKey.enter, from: 'GuideErrorRetry');
        expect(find.text('Retry'), findsOneWidget);
        expect(_focusedLabel(), 'GuideErrorRetry');

        if (recovery == 'viewer move') {
          await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
          expect(_focusedLabel(), 'GuideErrorRetry');
          offline = false;
          await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
          expectListings(tester, windows.last);
        } else {
          offline = false;
          now = DateTime(2026, 1, 10, 10, 30);
          await tester.pump(const Duration(seconds: 10));
          await _pumpFrames(tester);
          expectListings(tester, now);
        }
      });
    }
  }

  testTvGuide('Retry after a failed opening lands on the last watched channel', (tester) async {
    channelCount = 5;
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch3');
    final now = guideTime(15);
    var offline = true;
    stubListings((ids, start) {
      if (offline) throw TimeoutException('opening');
      return windowSchedule(ids, start);
    });
    await pumpGuide(tester, now: () => now);
    offline = false;
    await press(tester, LogicalKeyboardKey.enter, from: 'GuideErrorRetry');
    expect(_focusedLabel(), 'GuideChannel:3');
  });

  for (final filter in [(GuideFilter.all, null), local, (GuideFilter.favorites, null)]) {
    testTvGuide('Retry shows a slow time window loading (filter: $filter)', (tester) async {
      FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
      addTearDown(() => FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic);
      stubFiveStations(filter);
      final now = guideTime(15);
      var offline = false;
      Completer<void>? slow;
      final windows = <DateTime>[];
      stubListings((ids, start) async {
        windows.add(start);
        await slow?.future;
        if (offline) throw TimeoutException('window');
        return windowSchedule(ids, start);
      });
      await pumpGuide(tester, now: () => now, initialFilter: filter);
      offline = true;
      await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
      final target = windows.last;

      for (final succeeds in [false, true]) {
        final reply = slow = Completer<void>();
        final button = tester.getCenter(find.text('Retry'));
        windows.clear();
        await focus(tester, 'GuideErrorRetry');
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await _pumpFrames(tester);
        await tester.tapAt(button);
        await _pumpFrames(tester);
        expect(
          (
            spinners: find.byType(CircularProgressIndicator).evaluate().length,
            retries: find.text('Retry').evaluate().length,
            requests: windows.length,
          ),
          (spinners: 1, retries: 0, requests: 1),
        );

        offline = !succeeds;
        await releasePage(tester, reply);
        if (!succeeds) {
          expect(_focusedLabel(), 'GuideErrorRetry');
          final ink = Material.of(tester.element(find.text('Retry'))) as dynamic;
          expect(ink.debugInkFeatures, isNotEmpty, reason: 'Retry is not highlighted');
        }
      }
      expectListings(tester, target);
      expect(_focusedLabel(), startsWith('GuideChannel:'));
      expect(find.widgetWithText(FilledButton, 'Local'), filter == local ? findsOneWidget : findsNothing);
    });
  }

  testTvGuide('Up during a pending Retry keeps focus above the grid', (tester) async {
    channelCount = 2;
    final now = guideTime(15);
    final retry = Completer<void>();
    var requests = 0;
    stubListings((ids, start) async {
      requests++;
      if (requests == 2 || requests == 3) throw TimeoutException('window');
      if (requests == 4) await retry.future;
      _fixtureWindowStart = start;
      return _schedule(ids);
    });
    await pumpGuide(tester, now: () => now);
    await press(tester, LogicalKeyboardKey.select, from: 'GuideWindowBar:2');
    expect(_focusedLabel(), 'GuideErrorRetry');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _pumpFrames(tester);
    await press(tester, LogicalKeyboardKey.arrowUp);
    final target = _focusedLabel();
    expect(target, startsWith('GuideWindowBar:'));
    await releasePage(tester, retry, focus: target);
    expect(channelCells, findsNWidgets(2));
  });

  testTvGuide('Favorites Search keeps loaded rows and retries the missing page on Down', (tester) async {
    channelCount = 51;
    stubFavoriteLineup(channelCount, groups: const {'ch0': {'Local'}});
    final now = guideTime(15);
    var failed = false;
    final requests = stubListings((ids, start) {
      _fixtureWindowStart = start;
      if (ids.contains('ch50') && !failed) {
        failed = true;
        throw TimeoutException('page');
      }
      return _schedule(ids);
    });
    await pumpGuide(tester, now: () => now);
    final vm = await openPicker(tester, close: true);
    await searchFor(tester, 'Channel');
    vm.setFilter(GuideFilter.favorites);
    await _pumpFrames(tester);
    await moveToLastLoadedChannel(tester);
    expect(requests, hasLength(2));
    expect(find.text('Retry'), findsNothing);
    expect(_focusedLabel(), 'GuideChannel:49');
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(requests.skip(1), [['ch50'], ['ch50']]);
    await press(tester, LogicalKeyboardKey.arrowDown, to: 'GuideChannel:50');
  });

  List<List<String>> failSecondPage() {
    channelCount = 51;
    return stubListings((ids, start) {
      _fixtureWindowStart = start;
      if (ids.contains('ch50')) throw TimeoutException('page');
      return _schedule(ids);
    });
  }

  Future<List<List<String>>> reachFailedPage(WidgetTester tester) async {
    final requests = failSecondPage();
    final now = guideTime(15);
    await pumpGuide(tester, now: () => now);
    await moveToLastLoadedChannel(tester);
    expect(requests, hasLength(2));
    return requests;
  }

  testTvGuide('a failed later page keeps the saved station focused (mini: false)', (tester) async {
    final requests = failSecondPage();
    final now = guideTime(15);
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch49');
    await pumpGuide(tester, now: () => now);
    await _pumpFrames(tester);
    expect(requests.last, ['ch50']);
    expect(_focusedLabel(), 'GuideChannel:49');
  });

  testTvGuide('one Down swipe retries a failed page only once', (tester) async {
    final requests = await reachFailedPage(tester);
    final glide = SiriRemoteGlide.instance;
    addTearDown(glide.debugReset);
    void touch(TvRemoteTouchPhase phase, double y) =>
        glide.debugHandleTouch(TvRemoteTouchEvent(phase: phase, x: 0, y: y));
    touch(TvRemoteTouchPhase.started, -0.9);
    for (var i = 1; i <= 18; i++) {
      touch(TvRemoteTouchPhase.move, -0.9 + i * 0.1);
      await _pumpFrames(tester);
    }
    touch(TvRemoteTouchPhase.ended, 0.9);
    expect(requests.skip(1), [['ch50'], ['ch50']]);
    expect(_focusedLabel(), 'GuideChannel:49');
  });

  testTvGuide('Down retries a failed All Channels page once per press', (tester) async {
    final requests = await reachFailedPage(tester);
    expect(find.text('Retry'), findsNothing);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(requests.skip(1), [['ch50'], ['ch50']]);
    expect(_focusedLabel(), 'GuideChannel:49');
  });

  testTvGuide('a fresh Down retry starts a new hold before paging', (tester) async {
    channelCount = 100;
    var failed = false;
    stubListings((ids, start) {
      _fixtureWindowStart = start;
      if (ids.contains('ch50') && !failed) {
        failed = true;
        throw TimeoutException('page');
      }
      return _schedule(ids);
    });
    await pumpGuide(tester, now: () => guideTime(15));
    await focus(tester, 'GuideChannel:0');
    await pressDown(tester, 48);
    const down = LogicalKeyboardKey.arrowDown;
    await tester.sendKeyDownEvent(down);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.sendKeyUpEvent(down);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:49');

    await tester.sendKeyDownEvent(down);
    await _pumpFrames(tester);
    await tester.sendKeyRepeatEvent(down);
    await tester.sendKeyUpEvent(down);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:50');
  });

  testTvGuide('Down retries a failed named group page from the programme row', (tester) async {
    channelCount = _deferredChannelCount + 1;
    stubGroups({for (var i = 0; i < _deferredChannelCount; i++) 'ch$i': {'Local'}});
    final secondPage = Completer<Map<String, dynamic>>();
    var page = 0;
    final requests = stubListings((ids, start) {
      _fixtureWindowStart = start;
      if (++page == 2) return secondPage.future;
      return _schedule(ids);
    });
    await pumpGuide(tester, initialFilter: local, now: () => DateTime(2026, 1, 10, 10, 10));
    await establishAnchor(tester);
    await pressDown(tester, 49);
    final failedPage = [for (var i = 50; i < _deferredChannelCount; i++) 'ch$i'];
    expect(requests, hasLength(2));
    expect(requests.last, failedPage);
    secondPage.completeError(TimeoutException('later group listings'));
    await _pumpFrames(tester);

    expect(find.text('Retry'), findsNothing);
    expect(find.widgetWithText(EpgChannelCell, 'Channel 49'), findsOneWidget);
    expect(requests, hasLength(2));
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(requests.skip(2), [failedPage]);
    expect(_focusedCell()?.row, 49);
    expect(find.widgetWithText(FilledButton, 'Local'), findsOneWidget);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(_focusedCell()?.row, 50);
    verify(() => liveTvApi.getChannelGroups(userId: 'user')).called(1);
  });

  testWidgets('DOWN onto a loading row holds focus and consumes the key', (
    tester,
  ) async {
    final anchorMinutes = await reachLoadedEdge(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);

    final focused = _focusedCell();
    expect(focused, isNotNull, reason: 'focus left the grid');
    expect(focused!.row, 49);
    expect(focused.index, _cellIndexForRow(49, anchorMinutes));
  });

  testWidgets('a later UP supersedes the deferred DOWN', (tester) async {
    final anchorMinutes = await reachLoadedEdge(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 49);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 48);

    await releaseGuideData(tester);

    final focused = _focusedCell();
    expect(focused, isNotNull);
    expect(focused!.row, 48, reason: 'the deferred DOWN fired anyway');
    expect(focused.index, _cellIndexForRow(48, anchorMinutes));
  });

  testWidgets('opening a dialog cancels the deferred DOWN', (tester) async {
    final anchorMinutes = await reachLoadedEdge(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 49);

    // Select on the focused program opens the details dialog.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _pumpFrames(tester);
    expect(_alertDialog, findsOneWidget);

    await releaseGuideData(tester);
    expect(
      _focusedCell(),
      isNull,
      reason: 'the deferred DOWN pulled focus back into the grid',
    );

    Navigator.of(tester.element(_alertDialog)).pop();
    await _pumpFrames(tester);

    final focused = _focusedCell();
    expect(focused, isNotNull);
    expect(
      focused!.row,
      49,
      reason: 'the deferred DOWN fired after the dialog',
    );
    expect(focused.index, _cellIndexForRow(49, anchorMinutes));
  });

  testWidgets('the deferred DOWN applies when the row data arrives', (
    tester,
  ) async {
    final anchorMinutes = await reachLoadedEdge(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 49);

    await releaseGuideData(tester);

    final focused = _focusedCell();
    expect(focused, isNotNull, reason: 'the deferred DOWN never fired');
    expect(focused!.row, 50);
    expect(focused.index, _cellIndexForRow(50, anchorMinutes));
  });

  testWidgets('UP from row zero climbs the controls row then the genre rail', (
    tester,
  ) async {
    await pumpGuide(tester);

    _nodeLabelled(tester, 'GuideProgramRow0:0').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideWindowBar:0');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideFilter:0');
  });

  testWidgets('DOWN from the controls row re-enters the grid after a full '
      'reload put the rows back at the top', (tester) async {
    await pumpGuide(tester);
    _nodeLabelled(tester, 'GuideProgramRow0:0').requestFocus();
    await tester.pumpAndSettle();
    await pressDown(tester, 20);
    expect(_focusedCell()?.row, 20);

    // Cancelling a recording on the Cube reloaded the guide and brought the
    // rows back scrolled to the top while the guide still remembered row 20.
    // Put the rows in that state directly.
    for (final state in tester.stateList<ScrollableState>(
      find.byType(Scrollable),
    )) {
      if (state.position.axis == Axis.vertical && state.position.pixels > 0) {
        state.position.jumpTo(0);
      }
    }
    _nodeLabelled(tester, 'GuideWindowBar:1').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();

    final label = _focusedLabel() ?? '';
    expect(
      label == 'GuideChannel:20' || label.startsWith('GuideProgramRow20:'),
      isTrue,
      reason: 'focus stayed on $label instead of entering row 20',
    );
  });

  testWidgets('LEFT from the channel column jumps to the genre rail', (
    tester,
  ) async {
    await pumpGuide(tester);

    _nodeLabelled(tester, 'GuideChannel:5').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideFilter:0');
  });

  testWidgets('the controls row is one horizontal run and descends to the '
      'channel column', (tester) async {
    await pumpGuide(tester);

    _nodeLabelled(tester, 'GuideWindowBar:0').requestFocus();
    await tester.pumpAndSettle();

    // Every button from the window chevrons through to Recordings.
    for (var index = 1; index <= 5; index++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'GuideWindowBar:$index');
    }
    // The right-hand end refuses rather than escaping the row.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideWindowBar:5');

    for (var index = 4; index >= 0; index--) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'GuideWindowBar:$index');
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideChannel:0');

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await _pumpFrames(tester);
    expect(_focusedLabel(), startsWith('GuideChannel:'));
    final pagedRow = int.parse(_focusedLabel()!.split(':').last);
    expect(pagedRow, greaterThan(0));

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:0');

    final anchorMinutes = await establishAnchor(tester);
    final offsets = _horizontalOffsets(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, pagedRow);
    expect(_focusedCell()!.index, _cellIndexForRow(pagedRow, anchorMinutes));
    expect(_horizontalOffsets(tester), offsets);

    await tester.sendKeyEvent(LogicalKeyboardKey.mediaRewind);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 0);
    expect(_focusedCell()!.index, _cellIndexForRow(0, anchorMinutes));
    expect(_horizontalOffsets(tester), offsets);
  });

  testWidgets(
    'a paged-ahead guide does not re-anchor at a half-hour boundary',
    (tester) async {
      await pumpGuide(tester);

      final next = _nodeLabelled(tester, 'GuideWindowBar:2');
      next.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      final futureRange = _windowRangeText(tester);
      expect(_focusedLabel(), 'GuideWindowBar:2');

      // The fake timer advances far enough for the scheduled half-hour callback
      // to run. DateTime.now remains fixed in Flutter's test clock, so the
      // assertion exercises the non-live guard rather than simulating a wall
      // clock change.
      await tester.pump(const Duration(minutes: 31));

      expect(_windowRangeText(tester), futureRange);
      expect(_focusedLabel(), 'GuideWindowBar:2');
    },
  );

  testWidgets('holding DOWN steps rows, then pages at a steady pace', (
    tester,
  ) async {
    await pumpGuide(tester);
    await establishAnchor(tester);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 180));
    }
    expect(_focusedCell()!.row, 4, reason: 'the first repeats move a row each');

    await tester.pump(const Duration(seconds: 1));
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 16));
    // Comes right behind a page, so it moves nothing.
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    final page = _focusedCell()!.row - 4;
    expect(page, greaterThan(1));

    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    expect(_focusedCell()!.row, 4 + 2 * page);

    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
  });

  testWidgets('holding DOWN pages the channel column too', (tester) async {
    await pumpGuide(tester);
    _nodeLabelled(tester, 'GuideChannel:0').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 1600));
    expect(_focusedLabel(), 'GuideChannel:1');

    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
    await _pumpFrames(tester);
    final label = _focusedLabel()!;
    expect(label, startsWith('GuideChannel:'));
    expect(int.parse(label.split(':').last), greaterThan(2));

    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
  });

  testWidgets('the channel column handles ordinary vertical arrows', (
    tester,
  ) async {
    await pumpGuide(tester);

    final first = _nodeLabelled(tester, 'GuideChannel:0');
    first.requestFocus();
    await tester.pumpAndSettle();

    final downResult = first.onKeyEvent!(
      first,
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.arrowDown,
        logicalKey: LogicalKeyboardKey.arrowDown,
        timeStamp: Duration.zero,
      ),
    );
    await tester.pumpAndSettle();

    expect(downResult, KeyEventResult.handled);
    expect(_focusedLabel(), 'GuideChannel:1');

    final second = _nodeLabelled(tester, 'GuideChannel:1');
    final upResult = second.onKeyEvent!(
      second,
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.arrowUp,
        logicalKey: LogicalKeyboardKey.arrowUp,
        timeStamp: Duration.zero,
      ),
    );
    await tester.pumpAndSettle();

    expect(upResult, KeyEventResult.handled);
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  testWidgets('RIGHT enters the program row and LEFT returns to its channel', (
    tester,
  ) async {
    await pumpGuide(tester);

    final channel = _nodeLabelled(tester, 'GuideChannel:1');
    channel.requestFocus();
    await tester.pumpAndSettle();

    final rightResult = channel.onKeyEvent!(
      channel,
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.arrowRight,
        logicalKey: LogicalKeyboardKey.arrowRight,
        timeStamp: Duration.zero,
      ),
    );
    await tester.pumpAndSettle();

    expect(rightResult, KeyEventResult.handled);
    expect(_focusedLabel(), startsWith('GuideProgramRow1:'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideChannel:1');
  });

  testWidgets(
    'the mini-player guide fetches no program artwork, having no hero band',
    (tester) async {
      when(
        () => liveTvApi.getProgram(any(), userId: any(named: 'userId')),
      ).thenAnswer(
        (inv) async => <String, dynamic>{
          'Id': inv.positionalArguments[0],
          'ChannelId': 'ch0',
          'Name': 'anything',
          'StartDate': DateTime.now().toUtc().toIso8601String(),
          'EndDate': DateTime.now()
              .toUtc()
              .add(const Duration(minutes: 30))
              .toIso8601String(),
          'ImageTags': <String, dynamic>{'Primary': 'tag'},
        },
      );

      await pumpGuide(tester, miniPlayerMode: true);
      // Past both the scroll debounce and the on-focus artwork debounce.
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      verifyNever(
        () => liveTvApi.getProgram(any(), userId: any(named: 'userId')),
      );
    },
  );

  testWidgets('UP from row zero reaches the mini player in miniPlayerMode', (
    tester,
  ) async {
    await pumpGuide(tester, miniPlayerMode: true);

    _nodeLabelled(tester, 'GuideProgramRow0:0').requestFocus();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();

    expect(_focusedLabel(), 'GuideMiniPlayer');
  });

  testWidgets('TV back returns to the tuned channel, then header, then exits', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvLastChannelId,
      'ch3',
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const LiveTvGuideScreen(),
              ),
            ),
            child: const Text('open guide'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open guide'));
    await tester.pumpAndSettle();
    _nodeLabelled(tester, 'GuideChannel:4').requestFocus();
    await tester.pumpAndSettle();
    clearInteractions(liveTvApi);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideChannel:3');
    // Already live, so returning to the channel reloads nothing.
    verifyNever(
      () => liveTvApi.getChannels(
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideFilter:0');

    // Down from the filters goes through the header, then returns to the
    // channel row where Back left the grid, not the first channel.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideWindowBar:0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideChannel:3');

    // Re-entering the rows starts the same sequence again.
    _nodeLabelled(tester, 'GuideChannel:4').requestFocus();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideChannel:3');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_focusedLabel(), 'GuideFilter:0');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(LiveTvGuideScreen), findsNothing);
  });

  testWidgets(
    'a back press is not consumed when the entry channel is filtered out',
    (tester) async {
      // ch5 is the only favorite; the entry channel (ch0, the default when no
      // last-channel preference is set) is not, so switching to the
      // favorites filter drops the entry channel from filteredChannels.
      final favoriteChannel = _channelRaw(5)
        ..['UserData'] = <String, dynamic>{'IsFavorite': true};
      when(
        () => liveTvApi.getChannels(
          startIndex: any(named: 'startIndex'),
          limit: any(named: 'limit'),
          sortBy: any(named: 'sortBy'),
          sortOrder: any(named: 'sortOrder'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          userId: any(named: 'userId'),
          addCurrentProgram: any(named: 'addCurrentProgram'),
        ),
      ).thenAnswer(
        (_) async => <String, dynamic>{
          'Items': [
            for (var i = 0; i < channelCount; i++)
              if (i == 5) favoriteChannel else _channelRaw(i),
          ],
        },
      );

      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LiveTvGuideScreen(),
                ),
              ),
              child: const Text('open guide'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open guide'));
      await tester.pumpAndSettle();
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);

      // Switch to the favorites filter, which excludes the entry channel.
      final filterRail = tester.widget<EpgFilterRail>(
        find.byType(EpgFilterRail),
      );
      filterRail.onSelect(GuideFilter.values.indexOf(GuideFilter.favorites));
      await tester.pumpAndSettle();

      // Move real focus onto the one remaining (favorited) channel row, so
      // the guide's tracked focused channel differs from the entry channel.
      _nodeLabelled(tester, 'GuideChannel:0').requestFocus();
      await tester.pumpAndSettle();

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // Back was NOT consumed by the guide's reset-to-entry handling, so the
      // route popped back to the host screen instead of getting stuck.
      expect(find.byType(LiveTvGuideScreen), findsNothing);
    },
  );

  testWidgets(
    'a lineup change while covered by another route does not steal focus',
    (tester) async {
      // ch5 is the only favorite, so switching to the favorites filter later
      // drops every other channel (including the one holding the current
      // selection) from filteredChannels.
      final favoriteChannel = _channelRaw(5)
        ..['UserData'] = <String, dynamic>{'IsFavorite': true};
      when(
        () => liveTvApi.getChannels(
          startIndex: any(named: 'startIndex'),
          limit: any(named: 'limit'),
          sortBy: any(named: 'sortBy'),
          sortOrder: any(named: 'sortOrder'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          userId: any(named: 'userId'),
          addCurrentProgram: any(named: 'addCurrentProgram'),
        ),
      ).thenAnswer(
        (_) async => <String, dynamic>{
          'Items': [
            for (var i = 0; i < channelCount; i++)
              if (i == 5) favoriteChannel else _channelRaw(i),
          ],
        },
      );

      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LiveTvGuideScreen(),
                ),
              ),
              child: const Text('open guide'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open guide'));
      await tester.pumpAndSettle();
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);

      // Establish a selection in the grid before the guide is covered.
      await establishAnchor(tester);

      // A fully opaque covering route wraps the guide in an Offstage, which
      // finders skip by default, so grab the filter callback while the guide
      // is still on top.
      final onSelectFavorites = tester
          .widget<EpgFilterRail>(find.byType(EpgFilterRail))
          .onSelect;

      // Simulate tuning a channel: push a route on top of the guide (the
      // guide stays mounted underneath, exactly like the player) and move
      // focus into it, as the real player does on entry.
      final playerFocusNode = FocusNode(debugLabel: 'FakePlayer');
      addTearDown(playerFocusNode.dispose);
      final guideContext = tester.element(find.byType(LiveTvGuideScreen));
      Navigator.of(guideContext).push(
        MaterialPageRoute<void>(
          builder: (_) => Focus(
            focusNode: playerFocusNode,
            autofocus: true,
            child: const SizedBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'FakePlayer');

      // Switch to the favorites filter, which changes filteredChannels while
      // the guide is covered by the pushed route.
      onSelectFavorites(GuideFilter.values.indexOf(GuideFilter.favorites));
      await tester.pumpAndSettle();

      // Focus must still belong to the pushed route, not to a guide cell it
      // cannot see.
      expect(
        _focusedLabel(),
        'FakePlayer',
        reason:
            'the covered guide stole focus after a lineup change instead '
            'of leaving it with the route on top',
      );
    },
  );

  testWidgets(
    'returning from the player focuses the preference channel, not the '
    'one launched',
    (tester) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (_, _) => const LiveTvGuideScreen()),
          GoRoute(
            path: Destinations.liveTvPlayer,
            builder: (_, _) => const Scaffold(body: SizedBox.shrink()),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      );
      await tester.pumpAndSettle();

      // Launch ch0 from the guide.
      _nodeLabelled(tester, 'GuideChannel:0').requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      // The player route is up. Simulate it having switched to ch3 while the
      // guide waited underneath, exactly as the carousel does.
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.liveTvLastChannelId,
        'ch3',
      );

      router.pop();
      await tester.pumpAndSettle();

      expect(_focusedLabel(), 'GuideChannel:3');
    },
  );

  testWidgets(
    'a back press re-homes to the channel the user has since tuned, not '
    'the one playing when the guide opened',
    (tester) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LiveTvGuideScreen(),
                ),
              ),
              child: const Text('open guide'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open guide'));
      await tester.pumpAndSettle();
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);

      // Simulate the player having tuned ch2 while the guide sat underneath;
      // the guide itself never touches the preference here.
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.liveTvLastChannelId,
        'ch2',
      );

      // Page the window off live so back has somewhere to reset from.
      final before = _windowRangeText(tester);
      _nodeLabelled(tester, 'GuideWindowBar:0').requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      final after = _windowRangeText(tester);
      expect(after, isNot(before), reason: 'window did not page');

      await tester.binding.handlePopRoute();
      // The reset schedules its own frames, so ordinary pumping settles it
      // without waiting on the guide's periodic display-clock timer.
      await tester.pumpAndSettle();

      // Back re-homed to the last-tuned channel (ch2), not the channel
      // playing when the guide opened (ch0) -- and did not exit the guide.
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);
      expect(_focusedLabel(), 'GuideChannel:2');
    },
  );

  testWidgets(
    'a back press re-homes to row 0 when no channel has ever been tuned',
    (tester) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LiveTvGuideScreen(),
                ),
              ),
              child: const Text('open guide'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open guide'));
      await tester.pumpAndSettle();
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);

      // liveTvLastChannelId is empty (never tuned), so the guide entered on
      // row 0 by falling back to it in _scheduleInitialChannelFocus. Move
      // focus onto another channel and page the window off live.
      _nodeLabelled(tester, 'GuideChannel:3').requestFocus();
      await tester.pumpAndSettle();

      final before = _windowRangeText(tester);
      _nodeLabelled(tester, 'GuideWindowBar:0').requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      final after = _windowRangeText(tester);
      expect(after, isNot(before), reason: 'window did not page');

      await tester.binding.handlePopRoute();
      // The reset schedules its own frames, so ordinary pumping settles it
      // without waiting on the guide's periodic display-clock timer.
      await tester.pumpAndSettle();

      // Back re-homed to row 0, not exited the guide -- even though no
      // channel has ever actually been tuned.
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);
      expect(_focusedLabel(), 'GuideChannel:0');
    },
  );

  testWidgets(
    'a genre filter that swaps a focused row\'s channel updates the hero '
    'band',
    (tester) async {
      // ch5 is the only favorite; switching to favorites collapses the
      // lineup to that one channel, so row 0 -- still focused from entry --
      // now holds ch5 instead of the entry channel ch0.
      final favoriteChannel = _channelRaw(5)
        ..['UserData'] = <String, dynamic>{'IsFavorite': true};
      when(
        () => liveTvApi.getChannels(
          startIndex: any(named: 'startIndex'),
          limit: any(named: 'limit'),
          sortBy: any(named: 'sortBy'),
          sortOrder: any(named: 'sortOrder'),
          fields: any(named: 'fields'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          userId: any(named: 'userId'),
          addCurrentProgram: any(named: 'addCurrentProgram'),
        ),
      ).thenAnswer(
        (_) async => <String, dynamic>{
          'Items': [
            for (var i = 0; i < channelCount; i++)
              if (i == 5) favoriteChannel else _channelRaw(i),
          ],
        },
      );

      await pumpGuide(tester);

      // Put real focus on row 0 (the entry channel, ch0) and confirm the
      // hero band describes it before the filter changes anything.
      _nodeLabelled(tester, 'GuideChannel:0').requestFocus();
      await tester.pumpAndSettle();
      expect(
        tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title,
        'Channel 0',
      );

      final filterRail = tester.widget<EpgFilterRail>(
        find.byType(EpgFilterRail),
      );
      filterRail.onSelect(GuideFilter.values.indexOf(GuideFilter.favorites));
      await tester.pumpAndSettle();

      // Row 0's FocusNode is still the one focused (true -> true fires no
      // onFocusChange), but it now holds ch5. The hero band must describe
      // the channel actually in that row, not the pre-filter one.
      expect(_focusedLabel(), 'GuideChannel:0');
      expect(
        tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title,
        'Channel 5',
      );
    },
  );
}
