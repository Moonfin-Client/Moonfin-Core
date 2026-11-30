import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_window.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi, ChannelGroupApi {}

class _MockPlaybackManager extends Mock implements PlaybackManager {}

/// The window's left edge, computed exactly as the screen computes it: the
/// previous quarter hour less the fifteen-minute back-slice. Captured once per
/// test so the fixture and the screen share one origin.
late DateTime _windowStart;

/// `AlertDialog.adaptive` builds a private subclass, which `find.byType` will
/// not match, so match the supertype instead.
final Finder _alertDialog = find.byWidgetPredicate((w) => w is AlertDialog);

Map<String, dynamic> _channelRaw(String id, String name) => <String, dynamic>{
  'Id': id,
  'Name': name,
  'ChannelNumber': '1',
  'ImageTags': <String, dynamic>{},
  'UserData': <String, dynamic>{'IsFavorite': false},
};

/// A program clipped to the same window every case shares, so cell 0 is
/// always this program regardless of how short its real span is.
Map<String, dynamic> _programRaw({
  required String channelId,
  required DateTime start,
  required DateTime end,
  bool isSeries = false,
  bool hasTimer = false,
  bool hasSeriesTimer = false,
}) => <String, dynamic>{
  'Id': '$channelId-p',
  'ChannelId': channelId,
  'Name': '$channelId show',
  'StartDate': start.toIso8601String(),
  'EndDate': end.toIso8601String(),
  'IsSeries': isSeries,
  if (hasTimer) 'TimerId': '$channelId-t',
  if (hasSeriesTimer) 'SeriesTimerId': '$channelId-s',
};

/// Every focus node in the guide carries a debug label, the only handle a
/// test has on the rows' private nodes. Shared with guide_navigation_widget_test.dart.
FocusNode _nodeLabelled(WidgetTester tester, String label) => tester
    .widgetList<Focus>(find.byType(Focus))
    .map((focus) => focus.focusNode)
    .whereType<FocusNode>()
    .firstWhere((node) => node.debugLabel == label);

/// Whether the widget subtree rooted at the current primary focus contains a
/// [Text] with the given data. Used instead of comparing [FocusNode] identity
/// directly, since Material buttons own their focus nodes internally.
bool _primaryFocusHasText(String text) {
  final context = FocusManager.instance.primaryFocus?.context;
  if (context == null) return false;
  var found = false;
  void visit(Element element) {
    if (found) return;
    final widget = element.widget;
    if (widget is Text && widget.data == text) {
      found = true;
      return;
    }
    element.visitChildren(visit);
  }

  visit(context as Element);
  return found;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockMediaServerClient client;
  late _MockLiveTvApi liveTvApi;
  late List<Map<String, dynamic>> channels;
  late List<Map<String, dynamic>> programs;
  late UserRepository users;

  PrivateUser viewer({required bool canManageLiveTv}) => PrivateUser(
    id: 'user',
    name: 'Viewer',
    serverId: 's1',
    accessToken: 't',
    lastUsed: DateTime(2026),
    canManageLiveTv: canManageLiveTv,
  );

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    users = UserRepository()..setCurrentUser(viewer(canManageLiveTv: true));
    GetIt.instance.registerSingleton<UserRepository>(users);

    channels = <Map<String, dynamic>>[];
    programs = <Map<String, dynamic>>[];
    _windowStart = guideLeftEdge(DateTime.now());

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
    when(() => client.baseUrl).thenReturn('fixture');
    when(() => liveTvApi.getChannelGroups(userId: 'user'))
        .thenAnswer((_) async => const ChannelGroupLineup({}));

    when(
      () => liveTvApi.getChannels(
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async => <String, dynamic>{'Items': channels});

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
      ),
    ).thenAnswer((_) async => <String, dynamic>{'Items': programs});

    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pumpGuide(
    WidgetTester tester, {
    bool miniPlayerMode = false,
    ValueChanged<String>? onChannelSelected,
  }) async {
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final guide = LiveTvGuideScreen(
      miniPlayerMode: miniPlayerMode,
      embedded: miniPlayerMode,
      onChannelSelected: miniPlayerMode
          ? (id, _) => onChannelSelected?.call(id)
          : null,
      onClose: miniPlayerMode ? () {} : null,
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // Embedded mode drops the guide's own Scaffold because the host
        // supplies it. Stand in for that host here.
        home: miniPlayerMode
            ? Material(color: Colors.black, child: guide)
            : guide,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openDialogOnRow0(WidgetTester tester) async {
    _nodeLabelled(tester, 'GuideProgramRow0:0').requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
  }

  /// The back chevron is the one way to see programs that ended before the
  /// live window opened.
  Future<void> pageBackOnce(WidgetTester tester) async {
    _nodeLabelled(tester, 'GuideWindowBar:0').requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'opening the dialog leaves Watch holding primary focus, not Record',
    (tester) async {
      channels = [_channelRaw('cA', 'Channel A')];
      // Spans the whole window, whatever width the surface derives, so the
      // program is neither ended nor future and cell 0 is always it.
      programs = [
        _programRaw(
          channelId: 'cA',
          start: _windowStart.subtract(const Duration(minutes: 30)),
          end: _windowStart.add(const Duration(hours: 13)),
        ),
      ];

      await pumpGuide(tester);
      await openDialogOnRow0(tester);

      expect(_alertDialog, findsOneWidget);
      final l10n = AppLocalizations.of(tester.element(_alertDialog));
      expect(_primaryFocusHasText(l10n.watch), isTrue);
      expect(_primaryFocusHasText(l10n.record), isFalse);
    },
  );

  testWidgets('an ended series program offers no single-episode record '
      'action but offers series recording', (tester) async {
    channels = [_channelRaw('cB', 'Channel B')];
    programs = [
      _programRaw(
        channelId: 'cB',
        // Ends before the live window opens, so it has ended whatever the
        // clock reads, and it fills the whole paged-back window.
        start: _windowStart.subtract(const Duration(days: 1)),
        end: _windowStart.subtract(const Duration(minutes: 5)),
        isSeries: true,
      ),
    ];

    await pumpGuide(tester);
    await pageBackOnce(tester);
    await openDialogOnRow0(tester);

    expect(_alertDialog, findsOneWidget);
    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(find.text(l10n.record), findsNothing);
    expect(find.text(l10n.cancelRecordingAction), findsNothing);
    expect(find.text(l10n.recordSeries), findsOneWidget);
  });

  testWidgets('an ended non-series program offers no record action and no '
      'series action either', (tester) async {
    channels = [_channelRaw('cC', 'Channel C')];
    programs = [
      _programRaw(
        channelId: 'cC',
        start: _windowStart.subtract(const Duration(days: 1)),
        end: _windowStart.subtract(const Duration(minutes: 5)),
        isSeries: false,
      ),
    ];

    await pumpGuide(tester);
    await pageBackOnce(tester);
    await openDialogOnRow0(tester);

    expect(_alertDialog, findsOneWidget);
    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(find.text(l10n.record), findsNothing);
    expect(find.text(l10n.cancelRecordingAction), findsNothing);
    expect(find.text(l10n.recordSeries), findsNothing);
    expect(find.text(l10n.cancelSeriesRecording), findsNothing);
  });

  testWidgets('a program recording right now focuses cancelling it, not '
      'Watch', (tester) async {
    channels = [_channelRaw('cE', 'Channel E')];
    programs = [
      _programRaw(
        channelId: 'cE',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
        hasTimer: true,
      ),
    ];

    await pumpGuide(tester);
    await openDialogOnRow0(tester);

    expect(_alertDialog, findsOneWidget);
    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(_primaryFocusHasText(l10n.cancelRecordingAction), isTrue);
    expect(_primaryFocusHasText(l10n.watch), isFalse);
  });

  testWidgets('a user who may not manage recordings gets no record, series or '
      'cancel action', (tester) async {
    users.setCurrentUser(viewer(canManageLiveTv: false));
    channels = [_channelRaw('cG', 'Channel G')];
    programs = [
      _programRaw(
        channelId: 'cG',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
        isSeries: true,
        hasTimer: true,
        hasSeriesTimer: true,
      ),
    ];

    await pumpGuide(tester);
    await openDialogOnRow0(tester);

    expect(_alertDialog, findsOneWidget);
    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    for (final label in [
      l10n.record,
      l10n.cancelRecordingAction,
      l10n.recordSeries,
      l10n.cancelSeriesRecording,
      l10n.seriesRecordingSettings,
      l10n.addToMyRecordings,
      l10n.addSeriesToMyRecordings,
    ]) {
      expect(find.text(label), findsNothing, reason: label);
    }
    expect(find.text(l10n.watch), findsOneWidget);
  });

  testWidgets('a series rule that skips this showing says so and offers '
      'Series Settings', (tester) async {
    channels = [_channelRaw('cF', 'Channel F')];
    programs = [
      _programRaw(
        channelId: 'cF',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
        isSeries: true,
        hasSeriesTimer: true,
      ),
    ];

    await pumpGuide(tester);
    await openDialogOnRow0(tester);

    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(find.text(l10n.seriesRecordingSkipsShowing), findsOneWidget);
    expect(find.text(l10n.seriesRecordingSettings), findsOneWidget);
    expect(find.text(l10n.cancelSeriesRecording), findsOneWidget);
  });

  testWidgets('a showing the series rule will record offers Series Settings '
      'without the skip note', (tester) async {
    channels = [_channelRaw('cG', 'Channel G')];
    programs = [
      _programRaw(
        channelId: 'cG',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
        isSeries: true,
        hasTimer: true,
        hasSeriesTimer: true,
      ),
    ];

    await pumpGuide(tester);
    await openDialogOnRow0(tester);

    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(find.text(l10n.seriesRecordingSkipsShowing), findsNothing);
    expect(find.text(l10n.seriesRecordingSettings), findsOneWidget);
  });

  testWidgets('a series without a recording rule offers no Series Settings '
      'and no skip note', (tester) async {
    channels = [_channelRaw('cH', 'Channel H')];
    programs = [
      _programRaw(
        channelId: 'cH',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
        isSeries: true,
      ),
    ];

    await pumpGuide(tester);
    await openDialogOnRow0(tester);

    final l10n = AppLocalizations.of(tester.element(_alertDialog));
    expect(find.text(l10n.recordSeries), findsOneWidget);
    expect(find.text(l10n.seriesRecordingSettings), findsNothing);
    expect(find.text(l10n.seriesRecordingSkipsShowing), findsNothing);
  });

  testWidgets('arrow keys move between sort options instead of committing one '
      'and closing', (tester) async {
    channels = [_channelRaw('cF', 'Channel F')];
    programs = [
      _programRaw(
        channelId: 'cF',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
      ),
    ];

    await pumpGuide(tester);
    await tester.tap(find.byIcon(Icons.sort));
    await tester.pumpAndSettle();
    expect(_alertDialog, findsOneWidget);

    final first = ChannelSortBy.values.first;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();

    expect(_alertDialog, findsOneWidget, reason: 'the dialog must stay open');
    expect(
      _primaryFocusHasText(ChannelSortBy.values[1].displayName),
      isTrue,
      reason: 'DOWN moves focus to the next option',
    );
    expect(
      GetIt.instance<UserPreferences>().get(
        UserPreferences.liveTvChannelSortBy,
      ),
      first,
      reason: 'moving must not commit a sort',
    );
  });

  testWidgets('in miniPlayerMode a focused channel previews what it airs', (
    tester,
  ) async {
    channels = [_channelRaw('cD', 'Channel D'), _channelRaw('cE', 'Channel E')];
    programs = [
      for (final id in ['cD', 'cE'])
        {
          ..._programRaw(
            channelId: id,
            start: _windowStart.subtract(const Duration(minutes: 30)),
            end: _windowStart.add(const Duration(hours: 13)),
          ),
          'Overview': 'About $id',
        },
    ];

    await pumpGuide(tester, miniPlayerMode: true);
    _nodeLabelled(tester, 'GuideChannel:1').requestFocus();
    await tester.pumpAndSettle();

    expect(find.text('About cE'), findsOneWidget);
    expect(find.text('About cD'), findsNothing);
  });

  testWidgets('in miniPlayerMode centre-press offers options, Watch tunes', (
    tester,
  ) async {
    channels = [_channelRaw('cD', 'Channel D')];
    programs = [
      _programRaw(
        channelId: 'cD',
        start: _windowStart.subtract(const Duration(minutes: 30)),
        end: _windowStart.add(const Duration(hours: 13)),
      ),
    ];
    String? tunedChannelId;

    await pumpGuide(
      tester,
      miniPlayerMode: true,
      onChannelSelected: (id) => tunedChannelId = id,
    );
    await openDialogOnRow0(tester);

    expect(_alertDialog, findsOneWidget);
    expect(tunedChannelId, isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_alertDialog, findsNothing);
    expect(tunedChannelId, 'cD');
  });
}
