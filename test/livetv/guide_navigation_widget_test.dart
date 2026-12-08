import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_filter_picker.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_filter_rail.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_channel_cell.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_program_cell.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_hero_preview.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_window.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart' show DialogBackSuppressor;
import 'package:moonfin/util/clock_format.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

// MaterialApp hosts the guide in these tests. Forward Android's system Back
// through the same dismissal check that MoonfinApp uses before its navigator.
class _DialogBackObserver extends WidgetsBindingObserver {
  int suppressed = 0;

  @override
  Future<bool> didPopRoute() async {
    if (!DialogBackSuppressor.consume()) return false;
    suppressed++;
    return true;
  }
}

class _NoCacheDirectory extends PathProviderPlatform {
  _NoCacheDirectory(this.fallback);

  final PathProviderPlatform fallback;

  @override
  Future<String?> getApplicationCachePath() async => null;

  @override
  Future<String?> getTemporaryPath() => fallback.getTemporaryPath();

  @override
  Future<String?> getApplicationSupportPath() => fallback.getApplicationSupportPath();
}

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi, ChannelGroupApi {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockUserLibrary extends Mock implements UserLibraryApi {}

class _MockPlaybackManager extends Mock implements PlaybackManager {}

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

List<Map<String, dynamic>> _programsFor(String channelId, {bool sports = false}) {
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
      'IsSports': sports,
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

/// Send one remote key and let the guide settle its deferred focus frames.
Future<void> _sendKeyAndPump(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await _pumpFrames(tester);
}

/// Drive a real held Select (rather than a tap) through the TV focus path.
/// Every focus node in the guide carries a debug label, which is the only
/// handle a test has on the rows' private nodes.
FocusNode _nodeLabelled(WidgetTester tester, String label) => tester
    .widgetList<Focus>(find.byType(Focus))
    .map((focus) => focus.focusNode)
    .whereType<FocusNode>()
    .firstWhere((node) => node.debugLabel == label);

String? _focusedLabel() => FocusManager.instance.primaryFocus?.debugLabel;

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

Future<Map<String, dynamic>> _channelsRequest(LiveTvApi api) => api.getChannels(
  startIndex: any(named: 'startIndex'),
  limit: any(named: 'limit'),
  sortBy: any(named: 'sortBy'),
  sortOrder: any(named: 'sortOrder'),
  fields: any(named: 'fields'),
  enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
  userId: any(named: 'userId'),
);

Future<Map<String, dynamic>> _guideRequest(
  LiveTvApi api, {
  DateTime? start,
  DateTime? end,
}) => api.getGuide(
  startDate: start ?? any(named: 'startDate'),
  endDate: end ?? any(named: 'endDate'),
  channelIds: any(named: 'channelIds'),
  isSports: any(named: 'isSports'),
  fields: any(named: 'fields'),
  enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
  enableImages: any(named: 'enableImages'),
  enableUserData: any(named: 'enableUserData'),
  userId: any(named: 'userId'),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockMediaServerClient client;
  late _MockLiveTvApi liveTvApi;
  var fixtureServerId = 0;

  /// Overridable per test so a lineup can outgrow a single program batch.
  late int channelCount;
  Exception? guideFailure;

  /// When set, any guide request covering this channel is held open until the
  /// test releases it, so its row can be observed mid-load.
  String? deferredChannelId;
  late List<VoidCallback> releaseDeferredGuide;

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
    final paths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _NoCacheDirectory(paths);
    addTearDown(() => PathProviderPlatform.instance = paths);
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.programmes,
    );
    channelCount = _channelCount;
    guideFailure = null;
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
    when(() => client.baseUrl).thenReturn('fixture-${++fixtureServerId}');
    when(() => liveTvApi.getChannelGroups(userId: 'user'))
        .thenAnswer((_) async => const ChannelGroupLineup({}));
    when(() => client.userId).thenReturn('user');

    when(() => _channelsRequest(liveTvApi)).thenAnswer(
      (_) async => <String, dynamic>{
        'Items': [for (var i = 0; i < channelCount; i++) _channelRaw(i)],
      },
    );

    when(() => _guideRequest(liveTvApi)).thenAnswer((invocation) async {
      if (guideFailure case final failure?) throw failure;
      final ids =
          (invocation.namedArguments[#channelIds] as List?)?.cast<String>() ??
          const <String>[];
      final sportsChannel = invocation.namedArguments[#startDate] == _fixtureWindowStart ? 'ch0' : 'ch1';
      final payload = <String, dynamic>{
        'Items': [for (final id in ids) ..._programsFor(id, sports: id == sportsChannel)],
      };
      final gate = deferredChannelId;
      if (gate == null || !ids.contains(gate)) return payload;

      final completer = Completer<Map<String, dynamic>>();
      releaseDeferredGuide.add(() => completer.complete(payload));
      return completer.future;
    });

    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pumpGuide(
    WidgetTester tester, {
    bool miniPlayerMode = false,
    bool? embedded,
    GuideChannel? currentChannel,
    GuideFilterChoice initialFilter = (GuideFilter.all, null),
    Size surface = const Size(900, 700),
    List<NavigatorObserver> observers = const [],
    LiveTvGuideBackController? backController,
    Future<void> Function()? onOpenRecordings,
    void Function(String, GuidePlaybackLineup)? onChannelSelected,
    DateTime Function()? now,
    Locale? locale,
  }) async {
    final openedAt = now?.call() ?? DateTime(2026, 9, 11, 10, 10);
    _fixtureWindowStart = guideLeftEdge(openedAt);
    // Wide enough for a multi-hour window and tall enough for a dozen rows.
    // The guide sizes its own time density to whatever surface it is given.
    tester.view.physicalSize = surface;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: observers,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // Embedded mode drops the guide's own Scaffold because the host
        // supplies it. Stand in for that host here.
        home: _hosted(
          LiveTvGuideScreen(
            now: now ?? () => openedAt,
            miniPlayerMode: miniPlayerMode,
            embedded: embedded ?? miniPlayerMode,
            currentChannel: currentChannel,
            initialFilter: initialFilter,
            onChannelSelected: onChannelSelected ?? (miniPlayerMode ? (_, _) {} : null),
            onClose: miniPlayerMode ? () {} : null,
            backController: backController,
            onOpenRecordings: onOpenRecordings,
          ),
          embedded: embedded ?? miniPlayerMode,
        ),
      ),
    );
    // TV labels may keep scrolling, so don't wait for every animation to stop.
    await _pumpFrames(tester);
  }

  Future<void> pumpRoutedGuide(WidgetTester tester, Size size, GoRouter router, {TransitionBuilder? builder}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: builder,
    ));
    await _pumpFrames(tester);
  }

  void stubGroups(ChannelGroupLineup lineup) =>
      when(() => liveTvApi.getChannelGroups(userId: 'user')).thenAnswer((_) async => lineup);

  ChannelGroupLineup moonbaseLineup(Map<String, Set<String>> groups) =>
      ChannelGroupLineup(
        groups,
        channels: [for (var i = 0; i < channelCount; i++) _channelRaw(i)],
      );

  void stubFavoriteChannel(int index) {
    final favorite = _channelRaw(index)
      ..['UserData'] = <String, dynamic>{'IsFavorite': true};
    when(() => _channelsRequest(liveTvApi)).thenAnswer(
      (_) async => <String, dynamic>{
        'Items': [
          for (var i = 0; i < channelCount; i++)
            if (i == index) favorite else _channelRaw(i),
        ],
      },
    );
  }

  void useLayout(InterfaceLayout layout) {
    PlatformDetection.setInterfaceLayout(layout);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
  }

  void useTvLayout() => useLayout(InterfaceLayout.tv);

  /// Open the guide through a host route so Back and focus restoration are real.
  Future<void> openGuideRoute(WidgetTester tester, {DateTime Function()? now}) async {
    final openedAt = now?.call() ?? DateTime(2026, 9, 11, 10, 10);
    _fixtureWindowStart = guideLeftEdge(openedAt);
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
                builder: (_) => LiveTvGuideScreen(now: now ?? () => openedAt),
              ),
            ),
            child: const Text('open guide'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open guide'));
    await tester.pumpAndSettle();
  }

  final picker = find.byType(GuideFilterPicker);
  const phone = Size(390, 844);
  Future<void> tapAndPump(WidgetTester tester, Finder target) async {
    await tester.tap(target);
    await _pumpFrames(tester);
  }
  Finder pickerOption(String name) => find.descendant(of: picker, matching: find.text(name));

  LiveTvGuideViewModel guideModel(WidgetTester tester) =>
      (tester.state(find.byType(LiveTvGuideScreen)) as dynamic).debugGuideViewModel as LiveTvGuideViewModel;

  Future<void> focusGuideNode(WidgetTester tester, String label) async {
    _nodeLabelled(tester, label).requestFocus();
    await _pumpFrames(tester);
  }

  Future<void> expectFocusAfter(WidgetTester tester, LogicalKeyboardKey key, String label) async {
    await _sendKeyAndPump(tester, key);
    expect(_focusedLabel(), label);
  }

  testWidgets('a slow Moonbase lineup opens the TV guide with its groups', (tester) async {
    useTvLayout();
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.both,
    );
    final reply = Completer<ChannelGroupLineup>();
    when(() => liveTvApi.getChannelGroups(userId: 'user')).thenAnswer((_) => reply.future);
    await pumpGuide(tester);
    await tester.pump(const Duration(milliseconds: 600));
    verifyNever(() => _channelsRequest(liveTvApi));
    expect(guideModel(tester).state, GuideState.loading);

    reply.complete(moonbaseLineup({'ch1': {'Local'}}));
    await _pumpFrames(tester);
    expect(guideModel(tester).state, GuideState.ready);
    expect(find.byTooltip('Filters'), findsOneWidget);
    expect(guideModel(tester).selectedGroup, isNull);
    verifyNever(() => _channelsRequest(liveTvApi));
    await focusGuideNode(tester, 'GuideChannel:3');
    expect(_focusedLabel(), 'GuideChannel:3');
  });

  testWidgets('the first Moonbase lineup is visible while programmes load', (tester) async {
    useTvLayout();
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.both,
    );
    deferredChannelId = 'ch0';
    stubGroups(moonbaseLineup({'ch0': {'Local'}}));
    await pumpGuide(tester);

    final guide = guideModel(tester);
    expect(guide.state, GuideState.loading);
    expect(guide.availableGroups, ['Local']);
    expect(find.byTooltip('Filters'), findsOneWidget);
    expect(find.byType(EpgChannelCell), findsWidgets);
    expect(find.byWidgetPredicate((w) => w is EpgProgramCell && w.loading), findsWidgets);
    expect(releaseDeferredGuide, hasLength(1));

    deferredChannelId = null;
    releaseDeferredGuide.removeAt(0)();
    await _pumpFrames(tester);
    expect(guide.state, GuideState.ready);
    expect(guide.hasProgramsFor('ch0'), isTrue);

    deferredChannelId = 'ch0';
    final reloading = guide.load();
    await _pumpFrames(tester);
    expect(guide.state, GuideState.loading);
    expect(find.byType(EpgChannelCell), findsNothing);
    expect(releaseDeferredGuide, hasLength(1));
    deferredChannelId = null;
    releaseDeferredGuide.removeAt(0)();
    await reloading;
    verifyNever(() => _channelsRequest(liveTvApi));
  });

  for (final navigate in [false, true]) {
    testWidgets('early player lineup preserves focus (navigation: $navigate)', (tester) async {
      useTvLayout();
      deferredChannelId = 'ch0';
      stubGroups(moonbaseLineup({'ch0': {'Local'}}));
      await pumpGuide(
        tester,
        miniPlayerMode: true,
        currentChannel: GuideChannel.fromRawItem(_channelRaw(2)),
      );
      final guide = guideModel(tester);
      expect(guide.state, GuideState.loading);
      expect(guide.showInitialMoonbaseLineup, isTrue);
      if (navigate) {
        await focusGuideNode(tester, 'GuideChannel:0');
        await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:1');
      }

      deferredChannelId = null;
      releaseDeferredGuide.removeAt(0)();
      await _pumpFrames(tester);
      expect(guide.state, GuideState.ready);
      expect(_focusedLabel(), navigate ? 'GuideChannel:1' : 'GuideChannel:2');
    });
  }

  testWidgets('the player Browse picker uses groups from the Moonbase lineup', (tester) async {
    useTvLayout();
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.groups,
    );
    stubGroups(moonbaseLineup({'ch1': {'Local'}}));
    await pumpGuide(tester, miniPlayerMode: true);
    expect(guideModel(tester).state, GuideState.ready);
    await focusGuideNode(tester, 'GuideBrowse');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(pickerOption('Sports'), findsNothing);
    expect(pickerOption('Local'), findsOneWidget);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    expect(tester.widget<ListTile>(find.widgetWithText(ListTile, 'Local')).focusNode!.hasPrimaryFocus, isTrue);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(guideModel(tester).filteredChannels.single.id, 'ch1');
  });

  group('TV Browse preference changes', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));

    testWidgets('an open player picker removes groups hidden by a new preference', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.both);
      stubGroups(const ChannelGroupLineup({'ch1': {'Local'}}));
      await pumpGuide(tester, miniPlayerMode: true);
      await focusGuideNode(tester, 'GuideBrowse');
      await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
      final groupNode = tester.widget<ListTile>(find.widgetWithText(ListTile, 'Local')).focusNode!;
      groupNode.requestFocus();
      await _pumpFrames(tester);
      expect(groupNode.hasPrimaryFocus, isTrue);

      await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.programmes);
      await _pumpFrames(tester);
      expect(pickerOption('Local'), findsNothing);
      expect(pickerOption('Favorites'), findsOneWidget);
      expect(pickerOption('Sports'), findsOneWidget);
      expect(guideModel(tester).filterChoice, (GuideFilter.all, null));
      final search = tester.widget<LocalSearchField>(
        find.descendant(of: picker, matching: find.byType(LocalSearchField)),
      );
      expect(search.focusNode.hasPrimaryFocus, isTrue);
      await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
      expect(
        tester.widget<ListTile>(find.widgetWithText(ListTile, 'All channels')).focusNode!.hasPrimaryFocus,
        isTrue,
      );
      await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
      expect(find.byType(GuideFilterPicker), findsNothing);
    });
  });

  testWidgets('opening the Guide restores the saved station after the first lineup is reordered', (tester) async {
    useTvLayout();
    channelCount = 16;
    deferredChannelId = 'ch0';
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch5');
    await pumpGuide(tester);
    final vm = guideModel(tester);
    expect(vm.state, GuideState.loading);

    int? originalRow;
    void reorderWhenReady() {
      if (vm.state != GuideState.ready) return;
      vm.removeListener(reorderWhenReady);
      originalRow = vm.filteredChannels.indexWhere((channel) => channel.id == 'ch5');
      scheduleMicrotask(() => vm.setSortBy(ChannelSortBy.name));
    }
    vm.addListener(reorderWhenReady);

    deferredChannelId = null;
    expect(releaseDeferredGuide, hasLength(1));
    releaseDeferredGuide.removeAt(0)();
    await _pumpFrames(tester);
    final row = vm.filteredChannels.indexWhere((channel) => channel.id == 'ch5');
    expect(originalRow, greaterThanOrEqualTo(0));
    expect(row, isNot(originalRow));
    expect(_focusedLabel(), 'GuideChannel:$row');
  });

  for (final hour in [12, 23]) {
    testWidgets('Right retries a failed page from $hour:45 without moving remote focus', (tester) async {
      useTvLayout();
      await pumpGuide(tester);
      final today = DateTime.now();
      _fixtureWindowStart = DateTime(today.year, today.month, today.day + 1, hour, 45);
      await guideModel(tester).setWindowStart(_fixtureWindowStart);
      await _pumpFrames(tester);

      // Row 4 has one program spanning the visible window.
      final cell = _nodeLabelled(tester, 'GuideProgramRow4:0');
      cell.requestFocus();
      await _pumpFrames(tester);
      final range = _windowRangeText(tester);
      final target = _fixtureWindowStart.add(const Duration(minutes: 30));
      final context = tester.element(find.byType(LiveTvGuideScreen));
      final label = DateUtils.isSameDay(target, _fixtureWindowStart)
          ? formatClockTime(target, use24Hour: GetIt.instance<UserPreferences>().get(UserPreferences.use24HourClock))
          : MaterialLocalizations.of(context).formatMediumDate(target);
      final notice = find.text(AppLocalizations.of(context).guideWindowLoadFailed(label));
      final expectedEnd = target.add(guideModel(tester).guideWindow);
      clearInteractions(liveTvApi);

      guideFailure = Exception('offline');
      await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
      verify(() => _guideRequest(liveTvApi, start: target, end: expectedEnd)).called(1);
      expect(_windowRangeText(tester), range);
      expect(FocusManager.instance.primaryFocus, same(cell));
      expect(notice, findsOneWidget);

      guideFailure = null;
      await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
      verify(() => _guideRequest(liveTvApi, start: target, end: expectedEnd)).called(1);
      expect(_windowRangeText(tester), isNot(range));
      expect(guideModel(tester).windowStart, target);
      expect(notice, findsNothing);
    });
  }

  ({VoidCallback begin, VoidCallback release}) stubDelayedSportsRetry() {
    stubGroups(const ChannelGroupLineup({}, programmeCategories: {'sports'}));
    final release = Completer<void>();
    var retrying = false;
    when(() => _guideRequest(liveTvApi)).thenAnswer((call) async {
      final ids = (call.namedArguments[#channelIds] as List).cast<String>();
      final sports = call.namedArguments[#isSports] == true;
      if (sports && retrying) await release.future;
      return {
        'Items': [
          for (final id in ids)
            if (!sports || retrying || id != 'ch0') ..._programsFor(id, sports: true),
        ],
        if (sports && !retrying && ids.contains('ch0')) 'FailedChannelIds': ['ch0'],
      };
    });
    return (begin: () => retrying = true, release: () => release.complete());
  }

  testWidgets('Sports Retry focuses and previews the newly inserted first station', (tester) async {
    useTvLayout();
    channelCount = 2;
    final retry = stubDelayedSportsRetry();
    await pumpGuide(tester, initialFilter: (GuideFilter.sports, null));
    final vm = guideModel(tester);
    expect(vm.filteredChannels.single.id, 'ch1');
    expect(vm.hasFailedCategoryListings, isTrue);
    await focusGuideNode(tester, 'GuideCategoryRetry');
    retry.begin();
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(vm.retryingCategoryListings, isTrue);
    retry.release();
    await _pumpFrames(tester);

    expect(vm.filteredChannels.first.id, 'ch0');
    expect(_focusedLabel(), 'GuideChannel:0');
    expect(tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title, 'Channel 0');
  });

  Future<void> insertEarlierSportsStation(
    WidgetTester tester, {
    void Function(String, GuidePlaybackLineup)? onChannelSelected,
    int totalChannels = 2,
  }) async {
    useTvLayout();
    channelCount = totalChannels;
    final retry = stubDelayedSportsRetry();
    await pumpGuide(
      tester,
      miniPlayerMode: true,
      initialFilter: (GuideFilter.sports, null),
      onChannelSelected: onChannelSelected,
    );
    final vm = guideModel(tester);
    expect(vm.filteredChannels.map((channel) => channel.id), [
      for (var i = 1; i < totalChannels; i++) 'ch$i',
    ]);
    await focusGuideNode(tester, 'GuideChannel:0');
    retry.begin();
    final loading = vm.retryFailedCategoryListings();
    await tester.pump();
    retry.release();
    await tester.pump();
    await tester.pump();
    await loading;

    expect(vm.filteredChannels.first.id, 'ch0');
    expect(tester.widget<EpgChannelCell>(find.byType(EpgChannelCell).first).name, 'Channel 0');
    expect(_focusedLabel(), 'GuideChannel:0');
  }

  testWidgets('Select tunes the focused station while category rows are being rebound', (tester) async {
    final selections = <String>[];
    await insertEarlierSportsStation(
      tester,
      onChannelSelected: (id, _) => selections.add(id),
    );
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    expect(selections, ['ch1']);
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:1');
    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(selections, ['ch1', 'ch0']);
  });

  testWidgets('Right opens the focused station listings while category rows are being rebound', (tester) async {
    await insertEarlierSportsStation(tester);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(_focusedCell()?.row, 1);
  });

  for (final (key, destination) in [
    (LogicalKeyboardKey.arrowUp, 0),
    (LogicalKeyboardKey.arrowDown, 2),
  ]) {
    testWidgets('${key.keyLabel} moves from the focused station while category rows are being rebound', (tester) async {
      await insertEarlierSportsStation(tester, totalChannels: 3);
      await expectFocusAfter(tester, key, 'GuideChannel:$destination');
      expect(guideModel(tester).filteredChannels[destination].id, 'ch$destination');
    });
  }

  testWidgets('Right follows a focused station when search shortens the channel list', (tester) async {
    useTvLayout();
    channelCount = 3;
    await pumpGuide(tester, miniPlayerMode: true);
    await focusGuideNode(tester, 'GuideChannel:2');

    final vm = guideModel(tester);
    vm.setChannelQuery('Channel 2');
    expect(vm.filteredChannels.single.id, 'ch2');
    expect(_focusedLabel(), 'GuideChannel:2');

    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(_focusedCell()?.row, 0);
    final programme = tester.widget<EpgProgramCell>(find.byWidgetPredicate(
      (widget) => widget is EpgProgramCell && widget.focused,
    ));
    expect(programme.title, startsWith('ch2 show'));
  });

  testWidgets('a TV mini-guide can still navigate after guide-wide Retry', (tester) async {
    useTvLayout();
    await pumpGuide(tester, miniPlayerMode: true);
    expect(_focusedLabel(), 'GuideChannel:0');

    final vm = guideModel(tester);
    guideFailure = Exception('offline');
    await vm.load(windowStart: vm.windowStart);
    await _pumpFrames(tester);
    expect(vm.state, GuideState.error);
    await focusGuideNode(tester, 'GuideErrorRetry');

    guideFailure = null;
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(vm.state, GuideState.ready);
    expect(_focusedLabel(), 'GuideMiniPlayer');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:0');
  });

  testWidgets('the TV mini-player can focus Browse with channels available', (tester) async {
    useTvLayout();
    await pumpGuide(tester, miniPlayerMode: true);
    expect(_focusedLabel(), 'GuideChannel:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowUp, 'GuideMiniPlayer');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowLeft, 'GuideBrowse');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(picker, findsOneWidget);
  });

  testWidgets('a searched channel keeps its group in the playback guide', (
    tester,
  ) async {
    useTvLayout();
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.both,
    );
    stubGroups(const ChannelGroupLineup({
        'ch1': {'Local'},
        'ch46': {'Local'},
        'ch47': {'Local'},
      }));
    late List<GuideChannel> lineup;
    String? picked;
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const LiveTvGuideScreen()),
        GoRoute(
          path: Destinations.liveTvPlayer,
          builder: (_, s) {
            final args = s.extra as Map;
            lineup = args['channels'] as List<GuideChannel>;
            final current = lineup[args['startIndex'] as int];
            expect(current.id, 'ch47');
            return Material(
              child: LiveTvGuideScreen(
                miniPlayerMode: true,
                embedded: true,
                currentChannel: current,
                initialFilter: args['guideFilter'] as GuideFilterChoice,
                onChannelSelected: (id, _) => picked = id,
                onClose: () {},
              ),
            );
          },
        ),
      ],
    );
    await pumpRoutedGuide(tester, const Size(900, 700), router);
    await tapAndPump(tester, find.byTooltip('Filters'));
    await tapAndPump(tester, pickerOption('Local'));
    // Commit the search the same way the TV keyboard does.
    final search = tester.widget<LocalSearchField>(find.byType(LocalSearchField));
    search.controller.text = 'Channel 47';
    await _pumpFrames(tester);
    expect(
      tester.widgetList<EpgChannelCell>(find.byType(EpgChannelCell))
          .map((channel) => channel.name),
      ['Channel 47'],
    );
    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    expect(lineup.map((channel) => channel.id), ['ch1', 'ch46', 'ch47']);
    final playbackGuide = find.byWidgetPredicate(
      (widget) => widget is LiveTvGuideScreen && widget.miniPlayerMode,
    );
    expect(
      tester.widgetList<EpgChannelCell>(
        find.descendant(of: playbackGuide, matching: find.byType(EpgChannelCell)),
      ).map((channel) => channel.name),
      ['Channel 1', 'Channel 46', 'Channel 47'],
    );
    expect(_focusedLabel(), 'GuideChannel:2');
    expect(picked, isNull);
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.groups,
    );
    await _pumpFrames(tester);
    expect(guideModel(tester).filterChoice, (GuideFilter.all, 'Local'));
    await tapAndPump(tester, find.byWidgetPredicate((w) => w is EpgChannelCell && w.name == 'Channel 46'));
    expect(picked, 'ch46');
  });

  testWidgets('player picker restores the channel on cancel and only commits a new lineup on tune', (tester) async {
    useTvLayout();
    channelCount = 3;
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.both,
    );
    stubGroups(const ChannelGroupLineup({
      'ch0': {'Local'},
      'ch1': {'Local'},
      'ch2': {'National'},
    }));
    GuidePlaybackLineup? tuned;
    await pumpGuide(
      tester,
      miniPlayerMode: true,
      currentChannel: GuideChannel.fromRawItem(_channelRaw(1)),
      initialFilter: (GuideFilter.all, 'Local'),
      onChannelSelected: (_, lineup) => tuned = lineup,
    );
    expect(_focusedLabel(), 'GuideChannel:1');
    expect(find.text('Local'), findsOneWidget);
    expect(find.byType(LocalSearchField, skipOffstage: false), findsNothing);
    expect(find.byIcon(Icons.search), findsNothing);
    expect(find.byType(EpgFilterRail), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Favorites'), findsNothing);
    expect(find.byIcon(Icons.calendar_today), findsNothing);

    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(pickerOption('National'), findsOneWidget);
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideChannel:1');
    expect(guideModel(tester).selectedGroup, 'Local');

    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    await expectFocusAfter(tester, LogicalKeyboardKey.select, 'GuideChannel:0');
    expect(find.text('National'), findsOneWidget);
    expect(guideModel(tester).filteredChannels.single.id, 'ch2');
    expect(tuned, isNull);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    expect(tuned?.filter, (GuideFilter.all, 'National'));
    expect(tuned?.channels.single.id, 'ch2');
  });

  testWidgets('the player guide names the tuned station outside its lineup', (tester) async {
    useTvLayout();
    channelCount = 0;
    final current = GuideChannel.fromRawItem(_channelRaw(7));
    await pumpGuide(tester, miniPlayerMode: true, currentChannel: current);
    await tester.pump(const Duration(milliseconds: 500));
    await _pumpFrames(tester);
    expect(guideModel(tester).state, GuideState.ready);
    expect(guideModel(tester).channelForId(current.id), isNull);
    expect(find.text(current.name), findsNWidgets(2));
    expect(find.text('Guide Timeline'), findsNothing);
  });

  testWidgets('holding OK tunes once on key down without changing favorites', (tester) async {
    useTvLayout();
    final api = _MockUserLibrary();
    when(() => client.userLibraryApi).thenReturn(api);
    final tuned = <String>[];
    await pumpGuide(tester, miniPlayerMode: true, onChannelSelected: (id, _) => tuned.add(id));
    await focusGuideNode(tester, 'GuideChannel:0');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    expect(tuned, ['ch0']);
    await tester.pump(const Duration(milliseconds: 550));
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.select);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    await _pumpFrames(tester);
    expect(tuned, ['ch0']);
    verifyNever(() => api.markFavorite(any()));
  });

  testWidgets('player filter stays usable on empty Favorites and respects categories only', (tester) async {
    useTvLayout();
    channelCount = 2;
    stubGroups(const ChannelGroupLineup({'ch1': {'Local'}}, programmeCategories: {'sports'}));
    await pumpGuide(tester, miniPlayerMode: true);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(pickerOption('Local'), findsNothing);
    expect(pickerOption('Sports'), findsOneWidget);
    await tapAndPump(tester, pickerOption('Favorites'));
    expect(guideModel(tester).filteredChannels, isEmpty);
    expect(_focusedLabel(), 'GuideBrowse');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    await tapAndPump(tester, pickerOption('All channels'));
    expect(guideModel(tester).filteredChannels, hasLength(2));
    expect(_focusedLabel(), 'GuideChannel:0');
  });

  testWidgets('an empty player guide leaves focus on the video during a refresh', (tester) async {
    useTvLayout();
    channelCount = 2;
    await pumpGuide(tester, miniPlayerMode: true, initialFilter: (GuideFilter.favorites, null));
    expect(_focusedLabel(), 'GuideBrowse');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowUp, 'GuideMiniPlayer');

    final reply = Completer<Map<String, dynamic>>();
    when(() => _channelsRequest(liveTvApi)).thenAnswer((_) => reply.future);
    final vm = guideModel(tester);
    final refresh = vm.load(windowStart: vm.windowStart);
    await _pumpFrames(tester);
    expect(vm.state, GuideState.loading);
    expect(_focusedLabel(), 'GuideMiniPlayer');

    reply.complete({'Items': [for (var i = 0; i < channelCount; i++) _channelRaw(i)]});
    await refresh;
    await _pumpFrames(tester);
    expect(vm.state, GuideState.ready);
    expect(_focusedLabel(), 'GuideMiniPlayer');
  });

  testWidgets('touch player uses the full-screen picker and keeps groups-only mode', (tester) async {
    channelCount = 2;
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.groups,
    );
    stubGroups(const ChannelGroupLineup({'ch1': {'CA | Sports'}}));
    const landscapePhone = Size(844, 390);
    await pumpGuide(tester, miniPlayerMode: true, surface: landscapePhone);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(tester.getSize(picker).width, landscapePhone.width);
    expect(pickerOption('Sports'), findsNothing);
    await tapAndPump(tester, pickerOption('CA | Sports'));
    expect(find.text('CA | Sports'), findsOneWidget);
    expect(guideModel(tester).filteredChannels.single.id, 'ch1');
  });

  testWidgets('reopening the player guide drops a group hidden by the current preference', (tester) async {
    useTvLayout();
    channelCount = 2;
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}));
    await pumpGuide(tester, miniPlayerMode: true, initialFilter: (GuideFilter.all, 'Local'));

    expect(guideModel(tester).filterChoice, (GuideFilter.all, null));
    expect(guideModel(tester).filteredChannels.map((channel) => channel.id), ['ch0', 'ch1']);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(pickerOption('Local'), findsNothing);
  });

  testWidgets('Tab resumes category paging after canceling a delayed Browse restore', (tester) async {
    useTvLayout();
    channelCount = 1001;
    stubGroups(const ChannelGroupLineup({}, programmeCategories: {'sports'}));
    final lookup = Completer<Map<String, dynamic>>();
    final requests = <List<String>>[];
    var omitPreviousStation = false;
    var holdRestore = false;
    var lookupStarted = false;
    when(() => _guideRequest(liveTvApi)).thenAnswer((call) async {
      if (call.namedArguments[#isSports] != true) return {'Items': []};
      final ids = (call.namedArguments[#channelIds] as List).cast<String>();
      requests.add(ids);
      if (holdRestore && ids.length == 1 && ids.single == 'ch1000') {
        lookupStarted = true;
        return lookup.future;
      }
      return {'Items': [
        for (final id in ids)
          if (!omitPreviousStation || id != 'ch1000') ..._programsFor(id, sports: true),
      ]};
    });
    await pumpGuide(
      tester,
      miniPlayerMode: true,
      currentChannel: GuideChannel.fromRawItem(_channelRaw(1000)),
      initialFilter: (GuideFilter.sports, null),
    );
    final vm = guideModel(tester);
    final lastIndex = vm.filteredChannels.indexWhere((channel) => channel.id == 'ch1000');
    expect(lastIndex, greaterThan(0));
    expect(_focusedLabel(), 'GuideChannel:$lastIndex');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);

    omitPreviousStation = true;
    final move = vm.shiftWindow(const Duration(minutes: 30));
    await _pumpFrames(tester);
    expect(await move, isTrue);
    expect(vm.filteredChannels.any((channel) => channel.id == 'ch1000'), isFalse);
    expect(vm.hasMorePrograms, isTrue);
    holdRestore = true;
    await _sendKeyAndPump(tester, LogicalKeyboardKey.escape);
    expect(picker, findsNothing);
    expect(lookupStarted, isTrue);
    expect(_focusedLabel(), 'GuideBrowse');
    expect(vm.hasMorePrograms, isTrue);
    requests.clear();

    await _sendKeyAndPump(tester, LogicalKeyboardKey.tab);
    lookup.complete({'Items': []});
    await _pumpFrames(tester);

    expect(requests.any((ids) => ids.length > 1), isTrue);
  });

  testWidgets('a reopened Sports Guide focuses the playing station beyond its first page', (tester) async {
    useTvLayout();
    channelCount = 251;
    stubGroups(const ChannelGroupLineup({}, programmeCategories: {'sports'}));
    final requests = <List<String>>[];
    when(() => _guideRequest(liveTvApi)).thenAnswer((call) async {
      final ids = (call.namedArguments[#channelIds] as List).cast<String>();
      if (call.namedArguments[#isSports] != true) return {'Items': []};
      requests.add(ids);
      return {'Items': [for (final id in ids) _programsFor(id, sports: true).first]};
    });
    await pumpGuide(
      tester,
      miniPlayerMode: true,
      currentChannel: GuideChannel.fromRawItem(_channelRaw(250)),
      initialFilter: (GuideFilter.sports, null),
    );

    expect(requests.first, isNot(contains('ch250')));
    expect(requests.any((ids) => ids.length == 1 && ids.single == 'ch250'), isTrue);
    final rows = guideModel(tester).filteredChannels;
    final index = rows.indexWhere((channel) => channel.id == 'ch250');
    expect(index, greaterThan(0));
    expect(_focusedLabel(), 'GuideChannel:$index');
  });

  group('TV mini-player focus during category lookup', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));

    for (final (direction, key, target) in [
      ('Up', LogicalKeyboardKey.arrowUp, 'GuideMiniPlayer'),
      ('Down', LogicalKeyboardKey.arrowDown, 'GuideChannel:0'),
    ]) {
      testWidgets('$direction from Browse keeps focus on its target when a delayed lookup finishes', (tester) async {
        channelCount = 251;
        stubGroups(const ChannelGroupLineup({}, programmeCategories: {'sports'}));
        final lookup = Completer<Map<String, dynamic>>();
        var lookupStarted = false;
        when(() => _guideRequest(liveTvApi)).thenAnswer((call) async {
          if (call.namedArguments[#isSports] != true) return {'Items': []};
          final ids = (call.namedArguments[#channelIds] as List).cast<String>();
          if (ids.length == 1 && ids.single == 'ch250') {
            lookupStarted = true;
            return lookup.future;
          }
          return {'Items': [for (final id in ids) _programsFor(id, sports: true).first]};
        });
        await pumpGuide(
          tester,
          miniPlayerMode: true,
          currentChannel: GuideChannel.fromRawItem(_channelRaw(250)),
          initialFilter: (GuideFilter.sports, null),
        );
        expect(lookupStarted, isTrue);

        await focusGuideNode(tester, 'GuideBrowse');
        await expectFocusAfter(tester, key, target);
        lookup.complete({'Items': [_programsFor('ch250', sports: true).first]});
        await _pumpFrames(tester);

        expect(guideModel(tester).filteredChannels.any((channel) => channel.id == 'ch250'), isTrue);
        expect(_focusedLabel(), target);
      });
    }
  });
  testWidgets('RTL guide keeps its timeline direction when groups are hidden', (tester) async {
    useTvLayout();
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.both);
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}));
    await pumpGuide(tester, locale: const Locale('ar'));
    expect(find.byType(EpgFilterRail), findsNothing);

    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(_focusedCell()?.row, 0);

    await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.programmes);
    await _pumpFrames(tester);
    expect(find.byType(EpgFilterRail), findsOneWidget);
    expect(tester.widget<EpgProgramCell>(find.byType(EpgProgramCell).first).timelineDirection, TextDirection.rtl);
    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(_focusedCell()?.row, 0);
  });

  testWidgets('desktop guide shows category chips when they fit and preserves search on resize', (tester) async {
    useLayout(InterfaceLayout.desktop);
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.both);
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}, programmeCategories: {'sports'}));
    const wide = Size(1440, 800);
    const narrow = Size(800, 650);
    await pumpGuide(tester, surface: wide);
    final favorites = find.widgetWithText(FilledButton, 'Favorites');
    final sports = find.widgetWithText(FilledButton, 'Sports');
    final field = find.byType(TextField);
    expect(favorites, findsOneWidget);
    expect(sports, findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'News'), findsNothing);
    await focusGuideNode(tester, 'GuideBrowse');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideShortcut:category:favorites');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideShortcut:category:sports');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowLeft, 'GuideShortcut:category:favorites');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowLeft, 'GuideBrowse');

    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideShortcut:category:favorites');
    tester.view.physicalSize = narrow;
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideBrowse');
    expect(favorites, findsNothing);
    expect(sports, findsNothing);
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideSearch');
    await tester.enterText(field, 'Channel 0');
    tester.view.physicalSize = wide;
    await _pumpFrames(tester);
    expect(tester.widget<TextField>(field).controller!.text, 'Channel 0');
    expect(_focusedLabel(), 'GuideSearch');
    await tapAndPump(tester, sports);
    expect(guideModel(tester).filter, GuideFilter.sports);
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
  });

  testWidgets('wide desktop player keeps groups-only mode and wide phones keep the picker', (tester) async {
    useLayout(InterfaceLayout.desktop);
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.groups);
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}, programmeCategories: {'sports'}));
    const wide = Size(1024, 720);
    await pumpGuide(tester, miniPlayerMode: true, surface: wide);
    final favorites = find.widgetWithText(FilledButton, 'Favorites');
    final sports = find.widgetWithText(FilledButton, 'Sports');
    expect(favorites, findsNothing);
    expect(sports, findsNothing);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(pickerOption('Favorites'), findsOneWidget);
    expect(pickerOption('Sports'), findsNothing);
    await tapAndPump(tester, pickerOption('All channels'));
    await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.both);
    await _pumpFrames(tester);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(pickerOption('Sports'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    useLayout(InterfaceLayout.phone);
    await pumpGuide(tester, surface: wide);
    expect(favorites, findsNothing);
    expect(sports, findsNothing);
    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(pickerOption('Sports'), findsOneWidget);
  });

  testWidgets('a queued Guide resize waits for the player to close', (tester) async {
    useLayout(InterfaceLayout.desktop);
    channelCount = 2;
    final now = DateTime(2026, 9, 11, 10, 10);
    _fixtureWindowStart = guideLeftEdge(now);
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => LiveTvGuideScreen(now: () => now)),
      GoRoute(
        path: Destinations.liveTvPlayer,
        builder: (_, _) => const Scaffold(body: Text('Playing test station')),
      ),
    ]);
    await pumpRoutedGuide(tester, const Size(900, 700), router);
    final vm = guideModel(tester);
    final originalWindow = vm.guideWindow;
    final pending = Completer<Map<String, dynamic>>();
    final response = {'Items': _programsFor('ch0')};
    var resizeReads = 0;
    when(() => _guideRequest(liveTvApi)).thenAnswer((_) {
      resizeReads++;
      return resizeReads == 1 ? pending.future : Future.value(response);
    });

    tester.view.physicalSize = const Size(1300, 700);
    await _pumpFrames(tester);
    expect(vm.pendingWindowResult, isNotNull);
    tester.view.physicalSize = const Size(1800, 800);
    await _pumpFrames(tester);

    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    expect(find.text('Playing test station'), findsOneWidget);
    pending.complete(response);
    await _pumpFrames(tester);
    expect(resizeReads, 1);
    expect(vm.guideWindow, originalWindow);

    router.pop();
    await tester.pumpAndSettle();
    expect(resizeReads, 2);
    expect(vm.guideWindow, const Duration(hours: 4));
  });

  testWidgets('a queued Guide resize waits for Browse to close', (tester) async {
    useLayout(InterfaceLayout.desktop);
    channelCount = 2;
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.groups,
    );
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}));
    await pumpGuide(tester, surface: const Size(900, 700));
    final vm = guideModel(tester);
    final pending = Completer<Map<String, dynamic>>();
    final response = {'Items': _programsFor('ch0')};
    var resizeReads = 0;
    when(() => _guideRequest(liveTvApi)).thenAnswer((_) =>
        ++resizeReads == 1 ? pending.future : Future.value(response));

    tester.view.physicalSize = const Size(1300, 700);
    await _pumpFrames(tester);
    expect(vm.pendingWindowResult, isNotNull);
    tester.view.physicalSize = const Size(1800, 800);
    await _pumpFrames(tester);
    await focusGuideNode(tester, 'GuideBrowse');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    expect(picker, findsOneWidget);

    pending.complete(response);
    await _pumpFrames(tester);
    expect(resizeReads, 1);
    Navigator.of(tester.element(picker)).pop();
    await _pumpFrames(tester);
    expect(resizeReads, 2);
    expect(vm.guideWindow, const Duration(hours: 4));
  });

  testWidgets('mobile filter picker changes the visible channel group', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.both,
    );
    await prefs.set(UserPreferences.epgMobileView, EpgMobileView.list);
    stubGroups(const ChannelGroupLineup({
        'ch1': {'Sports'},
        'ch47': {'US | PRIME'},
      }));
    await pumpGuide(tester, surface: phone);
    expect(find.widgetWithText(FilledButton, 'All channels'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Channel 4');
    await tester.pump(const Duration(milliseconds: 220));
    await _pumpFrames(tester);
    expect(guideModel(tester).filteredChannels.map((c) => c.id),
        unorderedEquals(['ch4', for (var i = 40; i <= 47; i++) 'ch$i']));

    await tapAndPump(tester, find.byTooltip('Filters'));
    expect(picker, findsOneWidget);
    expect(tester.getSize(picker).width, 390);
    Navigator.of(tester.element(picker)).pop();
    await _pumpFrames(tester);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    expect(guideModel(tester).filteredChannels.length, channelCount);
    await tapAndPump(tester, find.byTooltip('Filters'));
    await tapAndPump(tester, pickerOption('US | PRIME'));
    expect(picker, findsNothing);
    expect(find.text('Channel 47'), findsOneWidget);
  });

  testWidgets('closing Browse reveals a cached row that was scrolled out of view', (tester) async {
    useTvLayout();
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvCategoryDisplay, LiveTvCategoryDisplay.groups);
    stubGroups(const ChannelGroupLineup({'ch0': {'Local'}}));
    await pumpGuide(tester);
    await focusGuideNode(tester, 'GuideChannel:0');
    final first = _nodeLabelled(tester, 'GuideChannel:0');
    final row = find.byWidgetPredicate((w) => w is EpgChannelCell && w.name == 'Channel 0');
    final grid = Scrollable.of(tester.element(find.byType(EpgProgramCell).first), axis: Axis.vertical);
    grid.position.jumpTo(tester.getSize(row).height * 1.5);
    await _pumpFrames(tester);
    expect(first.context?.mounted, isTrue);
    expect(row.hitTestable(), findsNothing);

    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);
    Navigator.of(tester.element(picker)).pop();
    await _pumpFrames(tester);
    expect(_focusedLabel(), 'GuideChannel:0');
    expect(row.hitTestable(), findsOneWidget);
  });

  testWidgets('TV picker selects with OK and closes with Right or Android Back', (
    tester,
  ) async {
    useTvLayout();
    channelCount = 3;
    final observer = _DialogBackObserver();
    tester.binding.addObserver(observer);
    addTearDown(() => tester.binding.removeObserver(observer));
    addTearDown(DialogBackSuppressor.newBackPress);
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvCategoryDisplay,
      LiveTvCategoryDisplay.groups,
    );
    stubGroups(const ChannelGroupLineup({'ch1': {'Sports'}, 'ch2': {'Sports'}}));
    await openGuideRoute(tester);
    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    expect(tester.widget<ListTile>(find.widgetWithText(ListTile, 'Sports')).focusNode!.hasPrimaryFocus, isTrue);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.select);
    expect(picker, findsNothing);
    expect(
      tester.widget<EpgChannelCell>(find.byType(EpgChannelCell).first).name,
      'Channel 1',
    );
    expect(_focusedLabel(), 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    expect(picker, findsOneWidget);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(picker, findsNothing);

    await focusGuideNode(tester, 'GuideBrowse');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
    tester.widget<ListTile>(find.widgetWithText(ListTile, 'Favorites')).focusNode!.requestFocus();
    await _pumpFrames(tester);
    await tester.sendKeyEvent(
      LogicalKeyboardKey.accept,
      platform: 'windows',
      physicalKey: PhysicalKeyboardKey.enter,
    );
    await _pumpFrames(tester);
    expect(picker, findsNothing);
    expect(guideModel(tester).filter, GuideFilter.favorites);

    for (final (apiLevel, earlyPop) in [(32, false), (33, false), (33, true)]) {
      await focusGuideNode(tester, 'GuideBrowse');
      await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
      expect(picker, findsOneWidget);

      DialogBackSuppressor.newBackPress();
      await tester.sendKeyDownEvent(
        LogicalKeyboardKey.goBack,
        physicalKey: PhysicalKeyboardKey.escape,
      );
      final popsBefore = observer.suppressed;
      if (earlyPop) await tester.binding.handlePopRoute();
      if (!earlyPop) {
        await _pumpFrames(tester);
        expect(picker, findsNothing);
        expect(_focusedLabel(), 'GuideBrowse');
      }
      final handledKeyUp = await tester.sendKeyUpEvent(
        LogicalKeyboardKey.goBack,
        physicalKey: PhysicalKeyboardKey.escape,
      );
      if (apiLevel == 32) expect(handledKeyUp, isFalse);
      final sendsPopRoute = apiLevel >= 33 || !handledKeyUp;
      if (sendsPopRoute && !earlyPop) await tester.binding.handlePopRoute();
      await _pumpFrames(tester);
      expect(picker, findsNothing);
      expect(observer.suppressed, popsBefore + (sendsPopRoute ? 1 : 0));
      expect(find.byType(LiveTvGuideScreen), findsOneWidget);
      expect(_focusedLabel(), 'GuideBrowse');
    }
  });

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
    expect(focused.index, seedIndex + 1);
    return _minutesIntoRowCell(0, focused.index);
  }

  Future<void> pressDown(WidgetTester tester, int times) async {
    for (var i = 0; i < times; i++) {
      await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    }
  }

  testWidgets('browsing down the guide and back up keeps the same time in view', (tester) async {
    useTvLayout();
    await pumpGuide(tester);
    final anchor = await establishAnchor(tester);
    final offset = _horizontalOffsets(tester);
    expect(offset, isNotEmpty);
    Future<void> move(LogicalKeyboardKey key, int row) async {
      await _sendKeyAndPump(tester, key);
      expect(_horizontalOffsets(tester), offset, reason: 'horizontal scroll changed on row $row');
      expect(_focusedCell(), (row: row, index: _cellIndexForRow(row, anchor)));
    }

    // Includes clipped and oversized programs and the long scroll that used to drift.
    for (var row = 1; row <= 45; row++) {
      await move(LogicalKeyboardKey.arrowDown, row);
    }
    for (var row = 44; row >= 25; row--) {
      await move(LogicalKeyboardKey.arrowUp, row);
    }
  });

  /// Pumps a lineup one batch longer than the loader fetches, walks focus to
  /// the last loaded row (49), and leaves row 50's request outstanding.
  /// Returns the anchor's offset in minutes from the window start.
  Future<int> reachLoadedEdge(WidgetTester tester) async {
    useTvLayout();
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

  testWidgets('Right on a loading timeline keeps the focused station rebind', (tester) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvChannelSortBy,
      ChannelSortBy.favoritesFirst,
    );
    await reachLoadedEdge(tester);
    await focusGuideNode(tester, 'GuideChannel:49');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:50');
    final vm = guideModel(tester);
    expect(vm.loadStateFor('ch50'), GuideChannelLoadState.loading);

    userDataSync.publish(serverChannelKeyFor(client, 'ch55'), {'IsFavorite': true});
    expect(vm.filteredChannels[51].id, 'ch50');
    expect(_focusedLabel(), 'GuideChannel:50');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    final focused = _focusedLabel();

    deferredChannelId = null;
    await releaseGuideData(tester);
    expect(focused, 'GuideChannel:51');
    expect(_focusedLabel(), 'GuideChannel:51');
  });

  testWidgets('a deferred vertical move keeps its time on the new date', (tester) async {
    final anchor = await reachLoadedEdge(tester);
    final vm = guideModel(tester);
    const nextDay = Duration(days: 1);
    final target = vm.windowStart.add(nextDay);
    final reply = Completer<void>();
    when(() => _guideRequest(liveTvApi, start: target)).thenAnswer((invocation) async {
      await reply.future;
      final ids = invocation.namedArguments[#channelIds] as List<String>;
      return {'Items': [
        for (final id in ids)
          for (final program in _programsFor(id))
            {
              ...program,
              'Id': 'next-${program['Id']}',
              for (final key in ['StartDate', 'EndDate'])
                key: DateTime.parse(program[key] as String).add(nextDay).toIso8601String(),
            },
      ]};
    });

    await tapAndPump(tester, find.byIcon(Icons.calendar_today));
    final dialog = find.byType(DatePickerDialog);
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('12')));
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('OK')));
    expect(vm.pendingWindowStart, target);

    await focusGuideNode(tester, 'GuideProgramRow49:${_cellIndexForRow(49, anchor)}');
    await pressDown(tester, 1);
    expect(_focusedCell()!.row, 49);
    reply.complete();
    deferredChannelId = null;
    await releaseGuideData(tester);
    expect(vm.windowStart, target);
    expect(_focusedCell(), (row: 50, index: _cellIndexForRow(50, anchor)));
  });

  testWidgets('date changes keep focus in the channel column', (tester) async {
    useTvLayout();
    channelCount = 2;
    final now = DateTime(2026, 9, 11, 10, 10);
    await pumpGuide(tester, now: () => now);
    final vm = guideModel(tester);
    final target = vm.windowStart.add(const Duration(days: 1));
    final reply = Completer<Map<String, dynamic>>();
    when(() => _guideRequest(liveTvApi, start: target)).thenAnswer((_) => reply.future);

    await focusGuideNode(tester, 'GuideProgramRow0:0');
    await tapAndPump(tester, find.byIcon(Icons.calendar_today));
    final dialog = find.byType(DatePickerDialog);
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('12')));
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('OK')));
    expect(vm.pendingWindowStart, target);

    await focusGuideNode(tester, 'GuideChannel:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:1');
    reply.complete({'Items': []});
    await _pumpFrames(tester);
    expect(vm.windowStart, target);
    expect(_focusedLabel(), 'GuideChannel:1');
  });

  testWidgets('changing date keeps remote navigation made while listings load', (tester) async {
    useTvLayout();
    channelCount = 1;
    final now = DateTime(2026, 9, 11, 10, 10);
    await pumpGuide(tester, now: () => now);
    const nextDay = Duration(days: 1);
    final target = guideModel(tester).windowStart.add(nextDay);
    final reply = Completer<Map<String, dynamic>>();
    when(() => _guideRequest(liveTvApi, start: target)).thenAnswer((_) => reply.future);

    await tapAndPump(tester, find.byIcon(Icons.calendar_today));
    final dialog = find.byType(DatePickerDialog);
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('12')));
    await tapAndPump(tester, find.descendant(of: dialog, matching: find.text('OK')));
    expect(guideModel(tester).pendingWindowStart, target);

    await focusGuideNode(tester, 'GuideProgramRow0:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideProgramRow0:1');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowRight, 'GuideProgramRow0:2');
    reply.complete({'Items': [
      for (final program in _programsFor('ch0'))
        {
          ...program,
          'Id': 'next-${program['Id']}',
          for (final key in ['StartDate', 'EndDate'])
            key: DateTime.parse(program[key] as String).add(nextDay).toIso8601String(),
        },
    ]});
    await _pumpFrames(tester);
    expect(guideModel(tester).windowStart, target);
    expect(_focusedLabel(), 'GuideProgramRow0:2');
  });

  testWidgets('paging keeps the program selected while the new listings were pending', (tester) async {
    useTvLayout();
    channelCount = 3;
    await pumpGuide(tester);
    final vm = guideModel(tester);
    final start = vm.windowStart;
    final target = start.add(const Duration(minutes: 30));
    final lastCell = _cellIndexForRow(0, vm.guideWindow.inMinutes - 1);
    await focusGuideNode(tester, 'GuideProgramRow0:$lastCell');
    String? focusedTitle() => tester.widget<EpgProgramCell>(find.byWidgetPredicate(
      (widget) => widget is EpgProgramCell && widget.focused,
    )).title;
    final originalTitle = focusedTitle();
    deferredChannelId = 'ch0';
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(vm.pendingWindowStart, target);

    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowLeft);
    final selectedTitle = focusedTitle();
    expect(selectedTitle, isNot(originalTitle));
    expect(vm.pendingWindowStart, target);
    deferredChannelId = null;
    await releaseGuideData(tester);

    expect(vm.windowStart, target);
    expect(focusedTitle(), selectedTitle);
  });

  testWidgets('paging leaves focus on the channel column after the viewer moves there', (tester) async {
    useTvLayout();
    channelCount = 3;
    await pumpGuide(tester);
    final vm = guideModel(tester);
    final target = vm.windowStart.add(const Duration(minutes: 30));
    final lastCell = _cellIndexForRow(0, vm.guideWindow.inMinutes - 1);
    await focusGuideNode(tester, 'GuideProgramRow0:$lastCell');
    deferredChannelId = 'ch0';
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(vm.pendingWindowStart, target);

    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
    expect(_focusedLabel(), 'GuideChannel:1');
    deferredChannelId = null;
    await releaseGuideData(tester);

    expect(vm.windowStart, target);
    expect(_focusedLabel(), 'GuideChannel:1');
  });

  for (final action in ['wait', 'move up', 'open details', 'focus search']) {
    testWidgets('a loading row respects the viewer’s next action: $action', (tester) async {
      final anchor = await reachLoadedEdge(tester);
      void expectRow(int row) =>
          expect(_focusedCell(), (row: row, index: _cellIndexForRow(row, anchor)));
      await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
      expectRow(49);
      switch (action) {
        case 'move up':
          await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowUp);
          expectRow(48);
        case 'open details':
          await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
          expect(_alertDialog, findsOneWidget);
        case 'focus search':
          await focusGuideNode(tester, 'GuideSearch');
          expect(_focusedLabel(), 'GuideSearch');
      }
      await releaseGuideData(tester);
      if (action == 'open details') {
        expect(_focusedCell(), isNull);
        Navigator.of(tester.element(_alertDialog)).pop();
        await _pumpFrames(tester);
        expectRow(49);
      } else if (action == 'focus search') {
        expect(_focusedLabel(), 'GuideSearch');
      } else {
        expectRow(action == 'wait' ? 50 : 48);
      }
    });
  }

  testWidgets('browse from listings through the header, channel column and page controls', (tester) async {
    useTvLayout();
    await pumpGuide(tester);
    Future<void> move(LogicalKeyboardKey key, String label) => expectFocusAfter(tester, key, label);
    await focusGuideNode(tester, 'GuideProgramRow0:0');
    expect(find.byIcon(Icons.calendar_today), findsOneWidget);
    await move(LogicalKeyboardKey.arrowUp, 'GuideWindowBar:0');
    await move(LogicalKeyboardKey.arrowUp, 'GuideFilter:0');
    await move(LogicalKeyboardKey.arrowDown, 'GuideWindowBar:0');
    for (final index in [1, 2, 3, 4, 5, 5]) {
      await move(LogicalKeyboardKey.arrowRight, 'GuideWindowBar:$index');
    }
    for (var index = 4; index >= 0; index--) {
      await move(LogicalKeyboardKey.arrowLeft, 'GuideWindowBar:$index');
    }
    await move(LogicalKeyboardKey.arrowDown, 'GuideChannel:0');
    await move(LogicalKeyboardKey.arrowDown, 'GuideChannel:1');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowRight);
    expect(_focusedLabel(), startsWith('GuideProgramRow1:'));
    await move(LogicalKeyboardKey.arrowLeft, 'GuideChannel:1');
    await move(LogicalKeyboardKey.arrowUp, 'GuideChannel:0');
    await move(LogicalKeyboardKey.arrowLeft, 'GuideFilter:0');
    await focusGuideNode(tester, 'GuideChannel:0');
    await _sendKeyAndPump(tester, LogicalKeyboardKey.mediaFastForward);
    expect(_focusedLabel(), startsWith('GuideChannel:'));
    final pagedRow = int.parse(_focusedLabel()!.split(':').last);
    expect(pagedRow, greaterThan(0));
    await move(LogicalKeyboardKey.mediaRewind, 'GuideChannel:0');

    final anchorMinutes = await establishAnchor(tester);
    final offsets = _horizontalOffsets(tester);
    await _sendKeyAndPump(tester, LogicalKeyboardKey.mediaFastForward);
    expect(_focusedCell()!.row, pagedRow);
    expect(_focusedCell()!.index, _cellIndexForRow(pagedRow, anchorMinutes));
    expect(_horizontalOffsets(tester), offsets);

    await _sendKeyAndPump(tester, LogicalKeyboardKey.mediaRewind);
    expect(_focusedCell()!.row, 0);
    expect(_focusedCell()!.index, _cellIndexForRow(0, anchorMinutes));
    expect(_horizontalOffsets(tester), offsets);
  });

  testWidgets(
    'a paged-ahead guide does not re-anchor at a half-hour boundary',
    (tester) async {
      var now = DateTime(2026, 9, 11, 10, 20);
      await pumpGuide(tester, now: () => now);
      final liveRange = _windowRangeText(tester);

      final next = _nodeLabelled(tester, 'GuideWindowBar:2');
      next.requestFocus();
      await tester.pumpAndSettle();
      for (var page = 0; page < 2; page++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
      }

      final futureRange = _windowRangeText(tester);
      expect(futureRange, isNot(liveRange));
      expect(_focusedLabel(), 'GuideWindowBar:2');

      // Advance the Guide clock and the test timer past the half-hour boundary.
      now = now.add(const Duration(minutes: 11));
      await tester.pump(const Duration(minutes: 11));

      expect(_windowRangeText(tester), futureRange);
      expect(guideModel(tester).atLivePosition, isFalse);
      expect(_focusedLabel(), 'GuideWindowBar:2');
    },
  );

  Future<void> restoresRowAfterScrollReset(WidgetTester tester) async {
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
  }

  testWidgets('DOWN from the controls row re-enters the grid after a full reload',
      restoresRowAfterScrollReset);

  group('TV row restoration', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));

    testWidgets('DOWN returns to the remembered row after a full reload',
        restoresRowAfterScrollReset);
  });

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

  testWidgets('compact desktop search keeps its height when Clear appears', (tester) async {
    useLayout(InterfaceLayout.desktop);
    await pumpGuide(tester, surface: const Size(900, 430));
    final field = find.byType(TextField);
    expect(tester.getSize(field).height, 38);
    expect(tester.getSize(find.byType(EpgHeroPreview)).height, EpgHeroPreview.compactHeight);
    await tester.enterText(field, 'ch1');
    await _pumpFrames(tester);
    expect(tester.getSize(field).height, 38);
    final clear = find.descendant(of: field, matching: find.byType(IconButton));
    expect(tester.getSize(clear), const Size.square(38));
    await tester.tap(clear);
    await tester.pump();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
  });

  double keyboardTop(WidgetTester tester) =>
      (tester.view.physicalSize.height - tester.view.viewInsets.bottom) / tester.view.devicePixelRatio;

  testWidgets('landscape search keeps its field and matches above a tall keyboard', (tester) async {
    useLayout(InterfaceLayout.phone);
    channelCount = 5;
    await pumpGuide(tester, surface: const Size(640, 360));
    final field = find.byType(TextField);
    await tester.tap(field);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await _pumpFrames(tester);
    expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    tester.testTextInput.enterText('Channel 4');
    await _pumpFrames(tester);
    final match = find.widgetWithText(ListTile, 'Channel 4').hitTestable();
    expect(match, findsOneWidget);
    final visibleBottom = keyboardTop(tester);
    expect(tester.getBottomLeft(field).dy, lessThanOrEqualTo(visibleBottom));
    expect(tester.getBottomLeft(match).dy, lessThanOrEqualTo(visibleBottom));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the full Guide loads artwork and the mini Guide skips it on both focus targets', (tester) async {
    useTvLayout();
    channelCount = 1;
    final images = _MockImageApi();
    when(() => client.imageApi).thenReturn(images);
    when(() => images.getPrimaryImageUrl(any(), maxHeight: any(named: 'maxHeight'),
        maxWidth: any(named: 'maxWidth'), tag: 'show-art')).thenAnswer(
      (call) => 'https://example.test/${call.positionalArguments.single}.png',
    );
    when(() => liveTvApi.getProgram(any(), userId: 'user')).thenAnswer((call) async => {
      ..._programsFor('ch0').firstWhere((p) => p['Id'] == call.positionalArguments.single),
      'ImageTags': {'Primary': 'show-art'},
    });
    await pumpGuide(tester);
    await focusGuideNode(tester, 'GuideProgramRow0:0');
    await tester.pump(const Duration(seconds: 1));
    final image = find.descendant(of: find.byType(EpgHeroPreview), matching: find.byType(CachedNetworkImage));
    expect(tester.widget<CachedNetworkImage>(image).imageUrl, 'https://example.test/ch0-p0.png');
    verify(() => liveTvApi.getProgram(any(), userId: any(named: 'userId'))).called(greaterThan(0));
    await tester.pumpWidget(const SizedBox());
    clearInteractions(liveTvApi);
    await pumpGuide(tester, miniPlayerMode: true);
    await focusGuideNode(tester, 'GuideProgramRow0:0');
    expect(_focusedLabel(), 'GuideProgramRow0:0');
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(EpgHeroPreview), findsNothing);
    verifyNever(() => liveTvApi.getProgram(any(), userId: any(named: 'userId')));
    await focusGuideNode(tester, 'GuideChannel:0');
    expect(_focusedLabel(), 'GuideChannel:0');
    await tester.pump(const Duration(seconds: 1));
    verifyNever(() => liveTvApi.getProgram(any(), userId: any(named: 'userId')));
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowUp, 'GuideMiniPlayer');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:0');
    await tester.pump(const Duration(seconds: 1));
    verifyNever(() => liveTvApi.getProgram(any(), userId: any(named: 'userId')));
  });

  testWidgets('UP from row zero reaches the mini player in miniPlayerMode', (
    tester,
  ) async {
    useTvLayout();
    await pumpGuide(tester, miniPlayerMode: true);
    await focusGuideNode(tester, 'GuideProgramRow0:0');
    expect(_focusedLabel(), 'GuideProgramRow0:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowUp, 'GuideMiniPlayer');
  });

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }

  testWidgets('TV back returns to the tuned channel, then header, then exits', (
    tester,
  ) async {
    useTvLayout();
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvLastChannelId,
      'ch3',
    );
    await openGuideRoute(tester);
    _nodeLabelled(tester, 'GuideChannel:4').requestFocus();
    await tester.pumpAndSettle();
    clearInteractions(liveTvApi);
    await back(tester);
    expect(_focusedLabel(), 'GuideChannel:3');
    // Already live, so returning to the channel reloads nothing.
    verifyZeroInteractions(liveTvApi);
    await back(tester);
    expect(_focusedLabel(), 'GuideFilter:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideWindowBar:0');
    await expectFocusAfter(tester, LogicalKeyboardKey.arrowDown, 'GuideChannel:3');

    // Re-entering the rows starts the same sequence again.
    _nodeLabelled(tester, 'GuideChannel:4').requestFocus();
    await tester.pumpAndSettle();
    await back(tester);
    expect(_focusedLabel(), 'GuideChannel:3');
    await back(tester);
    expect(_focusedLabel(), 'GuideFilter:0');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(LiveTvGuideScreen), findsNothing);
  });

  for (final layout in [InterfaceLayout.desktop, InterfaceLayout.tv]) {
    testWidgets('filtering out the entry channel updates the hero and lets Back exit on ${layout.name}', (tester) async {
      useLayout(layout);
      stubFavoriteChannel(5);
      await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, 'ch0');
      await openGuideRoute(tester);
      await focusGuideNode(tester, 'GuideChannel:0');
      String? hero() => tester.widget<EpgHeroPreview>(find.byType(EpgHeroPreview)).title;
      expect(hero(), 'Channel 0');
      final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
      rail.onSelect(rail.labels.indexOf('Favorites'));
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'GuideChannel:0');
      expect(hero(), 'Channel 5');
      await back(tester);
      if (layout == InterfaceLayout.tv) {
        expect(_focusedLabel(), startsWith('GuideFilter:'));
        await back(tester);
      }
      expect(find.byType(LiveTvGuideScreen), findsNothing);
    });
  }

  testWidgets(
    'a lineup change while covered by another route does not steal focus',
    (tester) async {
      useTvLayout();
      stubFavoriteChannel(5);
      await openGuideRoute(tester);
      await establishAnchor(tester);
      final vm = guideModel(tester);
      final rail = tester.widget<EpgFilterRail>(find.byType(EpgFilterRail));
      final playerFocus = FocusNode(debugLabel: 'FakePlayer');
      addTearDown(playerFocus.dispose);

      final context = tester.element(find.byType(LiveTvGuideScreen));
      unawaited(Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => Focus(
            focusNode: playerFocus,
            autofocus: true,
            child: const SizedBox(),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'FakePlayer');

      // Remove the selected row while the player covers the guide.
      rail.onSelect(rail.labels.indexOf('Favorites'));
      await tester.pumpAndSettle();
      expect(vm.filteredChannels.single.id, 'ch5');
      expect(_focusedLabel(), 'FakePlayer');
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

  for (final layout in [InterfaceLayout.desktop, InterfaceLayout.tv]) {
    for (final lastChannel in [null, 'ch2']) {
      testWidgets('Back from a past guide window restores the tuned channel on ${layout.name} ($lastChannel)', (tester) async {
        useLayout(layout);
        await openGuideRoute(tester);
        if (lastChannel != null) {
          await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvLastChannelId, lastChannel);
        } else {
          await focusGuideNode(tester, 'GuideChannel:3');
        }
        final vm = guideModel(tester);
        final live = vm.windowStart;
        await focusGuideNode(tester, 'GuideWindowBar:0');
        await _sendKeyAndPump(tester, LogicalKeyboardKey.enter);
        expect(vm.windowStart.isBefore(live), isTrue);
        if (layout == InterfaceLayout.tv) {
          // Back from the TV header exits. Return to the grid to re-home it.
          await _sendKeyAndPump(tester, LogicalKeyboardKey.arrowDown);
          expect(_focusedLabel(), startsWith('GuideChannel:'));
        }
        await back(tester);
        expect(find.byType(LiveTvGuideScreen), findsOneWidget);
        expect(vm.windowStart, live);
        expect(vm.atLivePosition, isTrue);
        expect(_focusedLabel(), lastChannel == null ? 'GuideChannel:0' : 'GuideChannel:2');
      });
    }
  }
}
