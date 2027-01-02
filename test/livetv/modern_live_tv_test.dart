import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/ui/screens/livetv/modern/modern_common.dart';
import 'package:moonfin/data/services/modern_guide_request.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_window.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/screens/livetv/modern/live_tv_guide_entry.dart';
import 'package:moonfin/ui/screens/livetv/modern/modern_channels_view.dart';
import 'package:moonfin/ui/screens/livetv/modern/modern_guide_view.dart';
import 'package:moonfin/ui/screens/livetv/modern/modern_live_tv_screen.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockPlaybackManager extends Mock implements PlaybackManager {}

const _durations = <int>[20, 30, 45, 60, 180];

const _channelCount = 48;

/// The window's left edge, computed exactly as the screen computes it: the
/// previous quarter hour less the fifteen-minute back-slice. Captured once per
/// test so the fixture and the assertions share one origin.
late DateTime _fixtureWindowStart;

int _durationForRow(int row) => _durations[row % _durations.length];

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

/// One film covering the start of the requested window.
Map<String, dynamic> _movie(String channelId, DateTime from) => {
  'Id': '$channelId-m${from.millisecondsSinceEpoch}',
  'ChannelId': channelId,
  'Name': '$channelId film',
  'IsMovie': true,
  'StartDate': from.toIso8601String(),
  'EndDate': from.add(const Duration(hours: 3)).toIso8601String(),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockMediaServerClient client;
  late _MockLiveTvApi liveTvApi;
  late int channelCount;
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

    when(
      () => liveTvApi.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
        isMovie: any(named: 'isMovie'),
      ),
    ).thenAnswer((invocation) async {
      final movies = invocation.namedArguments[#isMovie] == true;
      final from = invocation.namedArguments[#startDate] as DateTime;
      final ids =
          (invocation.namedArguments[#channelIds] as List?)?.cast<String>() ??
          const <String>[];
      final payload = <String, dynamic>{
        'Items': [
          if (movies)
            for (final id in ids) _movie(id, from)
          else
            for (final id in ids) ..._programsFor(id),
        ],
      };
      final gate = deferredChannelId;
      if (gate == null || !ids.contains(gate)) return payload;

      final completer = Completer<Map<String, dynamic>>();
      releaseDeferredGuide.add(() => completer.complete(payload));
      return completer.future;
    });

    when(() => client.imageApi).thenReturn(_MockImageApi());
    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Widget app(Widget home) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );

  void surface(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  /// The screens keep periodic timers, so each test takes them down itself.
  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  const tv = Size(960, 540);
  const phone = Size(390, 844);

  test('the layout is classic until chosen', () {
    expect(
      GetIt.instance<UserPreferences>().get(UserPreferences.liveTvLayout),
      LiveTvLayout.classic,
    );
  });

  testWidgets('the player guide follows the chosen layout', (tester) async {
    surface(tester, tv);
    await tester.pumpWidget(app(const LiveTvGuideEntry()));
    await settle(tester);
    expect(find.byType(LiveTvGuideScreen), findsOneWidget);
    expect(find.byType(ModernGuideView), findsNothing);
    await leave(tester);

    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvLayout,
      LiveTvLayout.modern,
    );
    await tester.pumpWidget(app(const LiveTvGuideEntry()));
    await settle(tester);
    expect(find.byType(ModernGuideView), findsOneWidget);
    expect(find.byType(LiveTvGuideScreen), findsNothing);
    await leave(tester);
  });

  for (final (name, size, layout) in [
    ('a television', tv, InterfaceLayout.tv),
    ('a phone', phone, InterfaceLayout.automatic),
  ]) {
    testWidgets('channels and guide lay out on $name', (tester) async {
      PlatformDetection.setInterfaceLayout(layout);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      surface(tester, size);
      await tester.pumpWidget(app(const ModernLiveTvScreen()));
      await settle(tester);
      expect(find.byType(ModernChannelRow), findsWidgets);
      expect(find.textContaining('ch0 show'), findsWidgets);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Guide'));
      await settle(tester);
      expect(find.byType(ModernGuideView), findsOneWidget);
      expect(tester.takeException(), isNull);
      await leave(tester);
    });
  }

  testWidgets('search narrows the lineup and can come back empty', (
    tester,
  ) async {
    surface(tester, tv);
    await tester.pumpWidget(app(const ModernLiveTvScreen()));
    await settle(tester);

    Future<void> search(String text) async {
      await tester.tap(find.byIcon(Icons.search));
      await settle(tester);
      await tester.enterText(find.byType(TextField), text);
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await settle(tester);
    }

    await search('Channel 17');
    expect(find.byType(ModernChannelRow), findsOneWidget);

    await search('nothing like this');
    expect(find.byType(ModernChannelRow), findsNothing);
    expect(find.text('No channels found'), findsOneWidget);
    await leave(tester);
  });

  testWidgets('the guide keeps its time while moving down, and tunes', (
    tester,
  ) async {
    surface(tester, tv);
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvLayout,
      LiveTvLayout.modern,
    );
    final tuned = <String>[];
    final back = LiveTvGuideBackController();
    await tester.pumpWidget(
      app(
        Material(
          child: LiveTvGuideEntry(
            embedded: true,
            onChannelSelected: tuned.add,
            backController: back,
          ),
        ),
      ),
    );
    await settle(tester);
    final guide = tester.state<ModernGuideViewState>(
      find.byType(ModernGuideView),
    );
    FocusManager.instance.rootScope.descendants
        .firstWhere((n) => n.debugLabel == 'ModernGuideGrid')
        .requestFocus();
    await settle(tester);

    expect(guide.selection.onChannel, isTrue);
    expect(back.consumeBackPress(), isFalse, reason: 'already at now');

    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await settle(tester);
    }

    await press(LogicalKeyboardKey.arrowRight);
    await press(LogicalKeyboardKey.arrowRight);
    await press(LogicalKeyboardKey.arrowRight);
    expect(guide.selection.onChannel, isFalse);
    final anchor = guide.selection.anchor;

    for (var i = 0; i < 6; i++) {
      await press(LogicalKeyboardKey.arrowDown);
    }
    expect(guide.selection.row, 6);
    expect(guide.selection.anchor, anchor);

    await press(LogicalKeyboardKey.select);
    expect(find.byWidgetPredicate((w) => w is AlertDialog), findsOneWidget);
    await tester.tap(find.text('Close'));
    await settle(tester);

    expect(back.consumeBackPress(), isTrue);
    await settle(tester);
    expect(guide.selection.onChannel, isTrue);

    await press(LogicalKeyboardKey.select);
    expect(tuned, ['ch6']);
    await leave(tester);
  });

  Future<void> useModern() => GetIt.instance<UserPreferences>().set(
    UserPreferences.liveTvLayout,
    LiveTvLayout.modern,
  );

  Future<void> search(WidgetTester tester, String text) async {
    await tester.tap(find.byIcon(Icons.search));
    await settle(tester);
    await tester.enterText(find.byType(TextField), text);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await settle(tester);
  }

  testWidgets('asking for the guide switches a screen already open', (
    tester,
  ) async {
    surface(tester, tv);
    await tester.pumpWidget(app(const ModernLiveTvScreen()));
    await settle(tester);
    expect(find.byType(ModernGuideView), findsNothing);

    requestModernGuideTab();
    await settle(tester);
    expect(find.byType(ModernGuideView), findsOneWidget);
    await leave(tester);
  });

  test('category rows follow the guide to another day', () async {
    final vm = LiveTvGuideViewModel(client);
    await vm.load(window: kModernGuideWindow, windowStart: _fixtureWindowStart);
    vm.setFilter(GuideFilter.movies);
    await pumpEventQueue();
    expect(vm.programsForChannel('ch0'), isNotEmpty);

    final tomorrow = _fixtureWindowStart.add(const Duration(days: 1));
    await moveModernWindow(vm, tomorrow);
    await pumpEventQueue();
    expect(vm.programsForChannel('ch0').single.startDate, tomorrow);
    vm.dispose();
  });

  testWidgets('a category search reaches channels not loaded yet', (
    tester,
  ) async {
    surface(tester, tv);
    channelCount = 300;
    await tester.pumpWidget(app(const ModernLiveTvScreen()));
    await settle(tester);
    await tester.tap(find.text('Movies'));
    await settle(tester);

    await search(tester, 'Channel 250');
    expect(find.byType(ModernChannelRow), findsOneWidget);
    await leave(tester);
  });

  testWidgets('tuning from a search gives the player the whole lineup', (
    tester,
  ) async {
    surface(tester, tv);
    Object? extra;
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const ModernLiveTvScreen()),
        GoRoute(
          path: Destinations.liveTvPlayer,
          builder: (_, state) {
            extra = state.extra;
            return const SizedBox();
          },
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
    await settle(tester);
    await search(tester, 'Channel 17');
    await tester.tap(find.byType(ModernChannelRow));
    await settle(tester);

    expect((extra! as Map)['channels'], hasLength(_channelCount));
    expect((extra! as Map)['startIndex'], 17);
    await leave(tester);
  });

  testWidgets('another day keeps the selection inside that day', (
    tester,
  ) async {
    surface(tester, tv);
    await useModern();
    await tester.pumpWidget(
      app(const Material(child: LiveTvGuideEntry(embedded: true))),
    );
    await settle(tester);
    final guide = tester.state<ModernGuideViewState>(
      find.byType(ModernGuideView),
    );
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final chip = MaterialLocalizations.of(
      tester.element(find.byType(ModernGuideView)),
    ).formatShortMonthDay(tomorrow);
    await tester.tap(find.text(chip));
    await settle(tester);

    expect(DateUtils.isSameDay(guide.selection.anchor, tomorrow), isTrue);
    await leave(tester);
  });

  testWidgets('Back in the player guide returns to now before closing', (
    tester,
  ) async {
    surface(tester, tv);
    await useModern();
    await tester.pumpWidget(app(const SizedBox()));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const LiveTvGuideEntry(miniPlayerMode: true),
        ),
      ),
    );
    await settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settle(tester);

    await navigator.maybePop();
    await settle(tester);
    expect(find.byType(ModernGuideView), findsOneWidget);

    await navigator.maybePop();
    await settle(tester);
    expect(find.byType(ModernGuideView), findsNothing);
    await leave(tester);
  });

  test('a held OK opens details only when released', () {
    var presses = 0;
    var holds = 0;
    final press = SelectPress();
    void send(KeyEvent event) =>
        press.handle(event, onPress: () => presses++, onHold: () => holds++);
    const key = LogicalKeyboardKey.select;
    const physical = PhysicalKeyboardKey.select;
    send(
      const KeyDownEvent(
        logicalKey: key,
        physicalKey: physical,
        timeStamp: Duration.zero,
      ),
    );
    send(
      const KeyRepeatEvent(
        logicalKey: key,
        physicalKey: physical,
        timeStamp: Duration.zero,
      ),
    );
    expect(holds, 0);
    send(
      const KeyUpEvent(
        logicalKey: key,
        physicalKey: physical,
        timeStamp: Duration.zero,
      ),
    );
    expect((presses, holds), (0, 1));
  });
}
