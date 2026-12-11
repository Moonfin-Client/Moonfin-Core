import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/log_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/platform/pip_service.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_channel_cell.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_player_screen.dart';
import 'package:moonfin/ui/screens/playback/appletv_livetv_player_host_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel_card.dart';
import 'package:moonfin/ui/widgets/live_tv/live_tv_mini_player.dart';
import 'package:moonfin/util/platform_detection.dart';

class _Client extends Mock implements MediaServerClient {}

class _Factory extends Mock implements MediaServerClientFactory {}

class _LiveTvApi extends Mock implements LiveTvApi {}

class _GroupedLiveTvApi extends _LiveTvApi implements ChannelGroupApi {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _Log extends Fake implements LogService {
  @override
  void playback(
    String message, {
    LogLevel level = LogLevel.debug,
    Object? error,
  }) {}
}

class _Screensaver extends Fake implements ScreensaverController {
  @override
  void setNativePlayerPresented(bool presented) {}

  @override
  void setPlaybackActive(bool active) {}
}

class _Backend extends Fake implements PlayerBackend {
  LiveSeekWindow? window;
  final volumes = <double>[];

  @override
  LiveSeekWindow? get liveSeekWindow => window;

  @override
  Future<void> setVolume(double volume) async => volumes.add(volume);

  @override
  Stream<void> get tracksChangedStream => const Stream.empty();

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => const [];

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    double? strokeScale,
    int? shadowColor,
    double? shadowOffset,
    double? shadowBlur,
    String? fontFamily,
  }) async {}
}

class _Manager extends PlaybackManager {
  _Manager(this.fakeBackend);

  final _Backend fakeBackend;
  final seeks = <Duration>[];
  final playedChannelIds = <String>[];
  String? playedServerId;
  String? failedChannel;
  Completer<void>? failedTune;
  final resumes = <bool>[];
  var stops = 0;
  final _bringup = StreamController<PlaybackBringupState>.broadcast();

  @override
  PlayerBackend? get backend => fakeBackend;

  @override
  Stream<PlaybackBringupState> get bringupStateStream => Stream.multi((c) {
    final sub = _bringup.stream.listen(c.add);
    // A null cancel future completes outside the fake clock and stalls the tune.
    c.onCancel = () {
      sub.cancel();
      return Future<void>.value();
    };
  }, isBroadcast: true);

  @override
  Future<void> playItems(
    List<dynamic> items, {
    int startIndex = 0,
    Duration startPosition = Duration.zero,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool autoPlay = true,
    bool carryTrackSelections = false,
    bool stopCurrentAsFinished = false,
  }) async {
    final item = items.first as AggregatedItem;
    final id = item.id;
    playedServerId = item.serverId;
    playedChannelIds.add(id);
    final sessionToken = playedChannelIds.length;
    if (id == failedChannel) await failedTune?.future;
    _bringup
      ..add(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.opening,
          sessionToken: sessionToken,
          itemId: id,
        ),
      )
      ..add(
        PlaybackBringupState(
          phase: id == failedChannel ? PlaybackBringupPhase.failed : PlaybackBringupPhase.ready,
          sessionToken: sessionToken,
          itemId: id,
        ),
      );
    state.setPlaying(id != failedChannel);
  }

  @override
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
    state.setPosition(position);
  }

  @override
  Future<void> resume() async {
    resumes.add(true);
    state.setPlaying(true);
  }

  @override
  Future<void> pause() async => state.setPlaying(false);

  @override
  Future<void> stop({bool userInitiated = true}) async {
    stops++;
  }
}

// Issue #1189: a live stream that keeps a window, like an internet channel's
// HLS playlist, can be rewound through it and brought back to live.
void main() {
  late _Manager manager;
  late _Backend backend;
  late _UserLibraryApi userLibrary;
  late AppLocalizations l10n;

  const twoHours = Duration(hours: 2);

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() async {
    PlatformDetection.setTvMode(true);
    userDataSync.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final liveTv = _LiveTvApi();
    when(
      () => liveTv.getGuide(
        channelIds: any(named: 'channelIds'),
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async => const <String, dynamic>{'Items': []});
    when(liveTv.getTimers).thenAnswer((_) async => const <String, dynamic>{});
    userLibrary = _UserLibraryApi();
    when(() => userLibrary.markFavorite(any())).thenAnswer((_) async {});
    when(() => userLibrary.unmarkFavorite(any())).thenAnswer((_) async {});
    final client = _Client();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    when(() => client.liveTvApi).thenReturn(liveTv);

    backend = _Backend();
    manager = _Manager(backend);
    GetIt.instance
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<ScreensaverController>(_Screensaver())
      ..registerSingleton<PipService>(PipService())
      ..registerSingleton<LogService>(_Log())
      ..registerSingleton<UserRepository>(
        UserRepository()..setCurrentUser(
          PrivateUser(
            id: 'u1',
            name: 'Viewer',
            serverId: 's1',
            accessToken: 't',
            lastUsed: DateTime(2026),
            canManageLiveTv: true,
          ),
        ),
      );
  });

  tearDown(() async {
    PlatformDetection.setTvMode(false);
    userDataSync.reset();
    manager.dispose();
    await GetIt.instance.reset();
  });

  const ard = GuideChannel(
    id: 'ard',
    name: 'Das Erste',
    rawData: {'ChannelFavoriteSyncKey': (key: 'channel:http://server\u0000ard')},
  );
  const zdf = GuideChannel(
    id: 'zdf',
    name: 'ZDF',
    rawData: {'ChannelFavoriteSyncKey': (key: 'channel:http://server\u0000zdf')},
  );
  Future<void> pumpPlayer(WidgetTester tester, {
    List<GuideChannel> channels = const [ard, zdf],
    GuideFilterChoice guideFilter = (GuideFilter.all, null),
  }) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: LiveTvPlayerScreen(
          channels: channels, startIndex: 0, guideFilter: guideFilter,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  void useSavedPlexAccount() {
    final client = GetIt.instance<MediaServerClient>();
    when(() => client.baseUrl).thenReturn('https://plex.tv');
    final factory = _Factory();
    when(() => factory.serverIdOf(client)).thenReturn('plex-cloud-viewer');
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
  }

  Future<void> hideControls(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 6));
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsNothing);
  }

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
  }

  const events = MethodChannel('moonfin/native_apple_player_events');
  const sports = (GuideFilter.all, 'Sports');

  void stubProgramListings({
    Future<void> Function(List<String>)? beforeListings,
  }) {
    final api = GetIt.instance<MediaServerClient>().liveTvApi;
    final now = DateTime.now().toUtc();
    when(() => api.getGuide(
      channelIds: any(named: 'channelIds'), startDate: any(named: 'startDate'),
      endDate: any(named: 'endDate'), userId: any(named: 'userId'),
      fields: 'Overview', enableTotalRecordCount: false, enableImages: false, enableUserData: false,
    )).thenAnswer((inv) async {
      final ids = inv.namedArguments[#channelIds] as List<String>;
      if (beforeListings != null) await beforeListings(ids);
      return {'Items': [
        for (final id in ids) {
          'Id': 'program-$id', 'Name': 'Now on $id', 'ChannelId': id,
          'StartDate': now.subtract(const Duration(minutes: 10)).toIso8601String(),
          'EndDate': now.add(const Duration(hours: 1)).toIso8601String(),
        },
      ]};
    });
  }

  Map<dynamic, dynamic> prepareNativePlayer(WidgetTester tester, {
    Future<void> Function(List<String>)? beforeListings,
    ValueChanged<Map>? onMessage,
  }) {
    useSavedPlexAccount();
    final messenger = tester.binding.defaultBinaryMessenger;
    const control = MethodChannel('moonfin/native_apple_player_control');
    messenger.setMockMethodCallHandler(events, (_) async => null);
    final metadata = <dynamic, dynamic>{};
    messenger.setMockMethodCallHandler(control, (call) async {
      if (call.method == 'setUiMetadata') {
        metadata..clear()..addAll(call.arguments as Map);
      }
      if (call.method == 'showMessage') onMessage?.call(call.arguments as Map);
      return null;
    });
    stubProgramListings(beforeListings: beforeListings);
    final native = NativeApplePlayerBackend(GetIt.instance<UserPreferences>());
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(native);
    addTearDown(() {
      native.dispose();
      messenger.setMockMethodCallHandler(events, null);
      messenger.setMockMethodCallHandler(control, null);
    });
    return metadata;
  }

  Future<void> sendNativeAction(WidgetTester tester, Map<String, Object> action) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(action), (_) {});
    await tester.pump();
  }

  Future<void> pumpNativeHost(WidgetTester tester, List<GuideChannel> channels) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: AppleTvLiveTvPlayerHostScreen(
        channels: channels, startIndex: 0, guideFilter: sports,
      ),
    ));
    await tester.pump();
  }

  testWidgets('browsing a different group moves the video with the guide and leaves playback alone', (tester) async {
    final api = _GroupedLiveTvApi();
    when(() => GetIt.instance<MediaServerClient>().liveTvApi).thenReturn(api);
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => ChannelGroupLineup(
      {ard.id: {'Sports'}, zdf.id: {'Local'}},
      channels: [
        for (final channel in [ard, zdf]) {'Id': channel.id, 'Name': channel.name},
      ],
    ));
    stubProgramListings();
    await pumpPlayer(tester, channels: const [ard], guideFilter: sports);
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pumpAndSettle();
    final preview = find.byType(LiveTvMiniPlayer);
    final video = find.byType(AnimatedPositioned).first;
    final initial = tester.getRect(preview);
    expect(initial.size, const Size(300, 168));
    final filter = tester.getRect(find.byTooltip(l10n.filters));
    expect(filter.top, greaterThan(initial.bottom));
    expect(filter.bottom, lessThanOrEqualTo(tester.getTopLeft(find.byType(EpgChannelCell).first).dy));
    expect(tester.getRect(video), initial);
    await tester.tap(find.byTooltip(l10n.filters));
    await tester.pumpAndSettle();
    expect(tester.getRect(preview).left, greaterThan(initial.left));
    expect(tester.getRect(video), tester.getRect(preview));
    await tester.tap(find.widgetWithText(ListTile, 'Local'));
    await tester.pumpAndSettle();
    expect(tester.getRect(video), initial);
    expect(tester.widget<EpgChannelCell>(find.byType(EpgChannelCell)).name, zdf.name);
    await tester.tap(preview);
    await tester.pumpAndSettle();
    expect(preview, findsNothing);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pumpAndSettle();
    expect(tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen)).initialFilter, sports);
    expect(manager.playedChannelIds, [ard.id]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('compact phone guide keeps the video aligned and Close exits only the guide', (tester) async {
    PlatformDetection.setTvMode(false);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));
    final api = _GroupedLiveTvApi();
    when(() => GetIt.instance<MediaServerClient>().liveTvApi).thenReturn(api);
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => ChannelGroupLineup(
      {ard.id: {'Sports'}, zdf.id: {'Sports'}},
      channels: [for (final channel in [ard, zdf]) {'Id': channel.id, 'Name': channel.name}],
    ));
    stubProgramListings();
    await pumpPlayer(tester, guideFilter: sports);
    tester.view.physicalSize = const Size(640, 320);
    await tester.pump();
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pumpAndSettle();
    final preview = find.byType(LiveTvMiniPlayer);
    expect(tester.getSize(preview), const Size(300, 168));
    expect(tester.getRect(find.byType(AnimatedPositioned).first), tester.getRect(preview));
    expect(find.byType(EpgChannelCell).first.hitTestable(), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.byTooltip(l10n.filters));
    await tester.pumpAndSettle();
    final field = find.byType(TextField);
    await tester.tap(field);
    tester.view.viewInsets = const FakeViewPadding(bottom: 215);
    await tester.pump();
    await tester.enterText(field, 'Sports');
    await tester.pumpAndSettle();
    expect(field.hitTestable(), findsOneWidget);
    expect(tester.getSize(preview), const Size(300, 168));
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Sports').first);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byType(AnimatedPositioned).first), tester.getRect(preview));
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(LiveTvGuideScreen), findsNothing);
    expect(find.byType(LiveTvPlayerScreen), findsOneWidget);
    expect(manager.playedChannelIds, [ard.id]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a failed native Guide tune keeps the listings denial until Retry succeeds', (tester) async {
    final api = _GroupedLiveTvApi();
    when(() => GetIt.instance<MediaServerClient>().liveTvApi).thenReturn(api);
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => ChannelGroupLineup(
      {ard.id: {'Sports'}, zdf.id: {'Local'}},
      channels: [
        for (final channel in [ard, zdf]) {'Id': channel.id, 'Name': channel.name},
      ],
    ));
    final request = RequestOptions();
    final listingRequests = <List<String>>[];
    final messages = <Map>[];
    prepareNativePlayer(tester, onMessage: messages.add, beforeListings: (ids) async {
      listingRequests.add(ids);
      if (listingRequests.length == 1) {
        throw DioException(requestOptions: request, response: Response(requestOptions: request, statusCode: 403));
      }
    });
    await pumpNativeHost(tester, [ard]);
    await sendNativeAction(tester, {'event': 'presented'});
    await tester.pump(const Duration(seconds: 1));
    expect(listingRequests, hasLength(1));

    await sendNativeAction(tester, {'event': 'openGuide'});
    await tester.pumpAndSettle();
    final guide = find.byType(LiveTvGuideScreen);
    final vm = (tester.state(guide) as dynamic).debugGuideViewModel as LiveTvGuideViewModel;
    vm.setGroup('Local');
    await tester.pumpAndSettle();
    final readsBeforeSelection = listingRequests.length;
    manager.failedChannel = zdf.id;
    await tester.tap(find.byWidgetPredicate((w) => w is EpgChannelCell && w.name == zdf.name));
    await tester.pumpAndSettle();
    expect(guide, findsNothing);
    expect(manager.playedChannelIds, [ard.id, zdf.id]);
    expect(listingRequests, hasLength(readsBeforeSelection));
    await tester.pump(const Duration(seconds: 1));
    expect(listingRequests, hasLength(readsBeforeSelection));
    expect(messages.single['actionLabel'], 'Retry');

    manager.failedChannel = null;
    await sendNativeAction(tester, {'event': 'messageAction'});
    await tester.pump(const Duration(seconds: 1));
    expect(manager.playedChannelIds, [ard.id, zdf.id, zdf.id]);
    expect(listingRequests.skip(readsBeforeSelection).expand((ids) => ids), contains(zdf.id));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the native Up strip shares the Guide lineup and keeps its selected ID', (tester) async {
    await GetIt.instance<UserPreferences>().set(UserPreferences.liveTvChannelSortBy, ChannelSortBy.favoritesFirst);
    const eleven = GuideChannel(id: 'eleven', name: 'Eleven', number: '11', isFavorite: true, rawData: {});
    const ten = GuideChannel(id: 'ten', name: 'Ten', number: '10', rawData: {});
    final metadata = prepareNativePlayer(tester);
    await pumpNativeHost(tester, [eleven, ten]);
    await tester.pump();
    final cards = (metadata['channelList'] as List).cast<Map>();
    expect(cards.map((card) => card['id']), ['eleven', 'ten']);
    expect(cards.first['isFavorite'], isTrue);
    expect(cards.singleWhere((card) => card['selected'] == true)['id'], 'eleven');
    expect(metadata.containsKey('channelCarouselOrder'), isFalse);
    await tester.pumpWidget(const SizedBox());
  });

  for (final native in [false, true]) {
    final player = native ? 'native' : 'Flutter';
    testWidgets('$player prewarm follows a Favorites First reorder', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.liveTvChannelSortBy, ChannelSortBy.favoritesFirst);
      final requestedIds = <String>{};
      Future<void> recordListings(List<String> ids) async => requestedIds.addAll(ids);

      final metadata = native
          ? prepareNativePlayer(tester, beforeListings: recordListings)
          : null;
      final client = GetIt.instance<MediaServerClient>();
      final channels = [
        for (var i = 1; i <= 20; i++)
          GuideChannel(
            id: 'ch$i',
            name: 'Channel $i',
            number: '$i',
            rawData: withServerChannelKey(client, {'Id': 'ch$i'}),
          ),
      ];
      if (metadata == null) {
        stubProgramListings(beforeListings: recordListings);
        await pumpPlayer(tester, channels: channels);
      } else {
        await pumpNativeHost(tester, channels);
      }
      await tester.pump(const Duration(seconds: 1));
      expect(requestedIds, contains('ch1'));
      expect(requestedIds, isNot(contains('ch10')));

      userDataSync.publish(serverChannelKeyFor(client, 'ch10'), {'IsFavorite': true});
      await tester.pump(const Duration(seconds: 2));
      expect(requestedIds, contains('ch10'));
      if (metadata != null) {
        await sendNativeAction(tester, {'event': 'requestChannelList'});
        final cards = (metadata['channelList'] as List).cast<Map>();
        final first = cards.first;
        expect(first['id'], 'ch10');
        expect(first['programName'], 'Now on ch10');
        expect(cards.where((card) => card['selected'] == true).map((card) => card['id']), ['ch1']);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a native lineup request gets a full snapshot after a partial update', (tester) async {
    final metadata = prepareNativePlayer(tester);
    const third = GuideChannel(id: 'third', name: 'Third', rawData: {});
    final lineup = [ard, zdf, third, for (var i = 3; i < 18; i++) GuideChannel(id: 'ch$i', name: 'Channel $i', rawData: const {})];
    List<dynamic> cardIds() => [for (final card in metadata['channelList'] as List) card['id']];
    await pumpNativeHost(tester, lineup);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(metadata['partialChannelList'], isTrue);
    expect(cardIds(), containsAll([ard.id, zdf.id, third.id]));
    expect(cardIds(), isNot(contains('ch9')));
    final warmed = (metadata['channelList'] as List).cast<Map>();
    expect(warmed.singleWhere((card) => card['id'] == zdf.id)['programName'], 'Now on zdf');

    await sendNativeAction(tester, {'event': 'requestChannelList'});
    expect(metadata.containsKey('partialChannelList'), isFalse);
    expect(cardIds(), lineup.map((channel) => channel.id));
    final cards = (metadata['channelList'] as List).cast<Map>();
    expect(cards.singleWhere((card) => card['selected'] == true)['id'], ard.id);
    expect(cards.singleWhere((card) => card['id'] == third.id)['programName'], 'Now on ${third.id}');

    await sendNativeAction(tester, {'event': 'visibleChannelsChanged', 'channelIds': [third.id]});
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump(const Duration(milliseconds: 500));
    expect(metadata['partialChannelList'], isTrue);
    expect(cardIds(), [ard.id, third.id]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('favorite control toggles the channel and follows tuning', (
    tester,
  ) async {
    await pumpPlayer(tester, channels: const [ard]);
    await pumpPlayer(tester, channels: const [zdf, ard]);
    final favorite = find.byTooltip(l10n.favoriteChannel);
    expect(favorite, findsOneWidget);
    expect(tester.widget<Icon>(find.descendant(
      of: favorite, matching: find.byIcon(Icons.favorite_border),
    )).color, Colors.white);

    await tester.tap(favorite);
    await tester.pump();
    verify(() => userLibrary.markFavorite('ard')).called(1);
    final unfavorite = find.byTooltip(l10n.unfavoriteChannel);
    expect(unfavorite, findsOneWidget);
    expect(tester.widget<Icon>(find.descendant(
      of: unfavorite, matching: find.byIcon(Icons.favorite),
    )).color, Theme.of(tester.element(unfavorite)).colorScheme.error);

    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
    // Two channels: Channel Up wraps back to the favorited first one.
    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.unfavoriteChannel), findsOneWidget);
    // Removing the playing channel from the guide must still unpin that channel.
    await pumpPlayer(tester, channels: const [zdf]);
    await tester.tap(find.byTooltip(l10n.unfavoriteChannel));
    await tester.pump();
    verify(() => userLibrary.unmarkFavorite('ard')).called(1);
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  Future<void> pickFromGuide(
    WidgetTester tester, GuideChannel station, {
    GuideFilterChoice expectedFilter = (GuideFilter.all, null),
    GuideFilterChoice selectedFilter = (GuideFilter.all, null),
  }) async {
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pumpAndSettle();
    expect(find.byType(EpgChannelCell), findsWidgets);
    final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
    expect(guide.initialFilter, expectedFilter);
    guide.onChannelSelected!(station.id, (channels: [station], filter: selectedFilter));
  }

  testWidgets('the warm Up strip and channel buttons share the new Favorites First order', (tester) async {
    const ten = GuideChannel(id: 'ten', name: 'Ten', number: '10', rawData: {});
    const eleven = GuideChannel(id: 'eleven', name: 'Eleven', number: '11', isFavorite: true, rawData: {});
    const twelve = GuideChannel(id: 'twelve', name: 'Twelve', number: '12', rawData: {});
    final liveTv = GetIt.instance<MediaServerClient>().liveTvApi;
    final now = DateTime.now().toUtc();
    Future<Map<String, dynamic>> readListings() => liveTv.getGuide(
      channelIds: any(named: 'channelIds'),
      startDate: any(named: 'startDate'),
      endDate: any(named: 'endDate'),
      userId: any(named: 'userId'),
      fields: 'Overview',
      enableTotalRecordCount: false,
      enableImages: false,
      enableUserData: false,
    );
    when(readListings).thenAnswer((_) async => {
      'Items': [{
        'Id': 'ten-show',
        'Name': 'Now on Ten',
        'ChannelId': ten.id,
        'StartDate': now.subtract(const Duration(minutes: 10)).toIso8601String(),
        'EndDate': now.add(const Duration(hours: 1)).toIso8601String(),
      }],
    });
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvChannelSortBy, ChannelSortBy.number);
    await pumpPlayer(tester, channels: const [ten, eleven, twelve]);
    await tester.pump(const Duration(seconds: 1));
    verify(readListings).called(1);
    await prefs.set(UserPreferences.liveTvChannelSortBy, ChannelSortBy.favoritesFirst);
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pump();
    final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
    guide.onChannelSelected!(ten.id, (channels: const [eleven, ten, twelve], filter: (GuideFilter.all, null)));
    await tester.pump();
    await press(tester, LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 200));
    final strip = tester.widget<ChannelCarousel>(find.byType(ChannelCarousel));
    expect(strip.channels.map((channel) => channel.channelId), ['eleven', 'ten', 'twelve']);
    expect(strip.channels.singleWhere((channel) => channel.channelId == ten.id).programTitle, 'Now on Ten');
    await press(tester, LogicalKeyboardKey.arrowRight);
    final centered = find.byWidgetPredicate((widget) => widget is ChannelCarouselCard && widget.centered);
    expect(tester.widget<ChannelCarouselCard>(centered).channelName, twelve.name);
    await press(tester, LogicalKeyboardKey.escape);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(ChannelCarousel), findsNothing);
    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(manager.playedChannelIds.last, twelve.id);
    await press(tester, LogicalKeyboardKey.channelDown);
    await tester.pump(const Duration(milliseconds: 100));
    expect(manager.playedChannelIds.last, ten.id);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a held arrow stops when the guide tune removes the highlighted station', (tester) async {
    const third = GuideChannel(id: 'third', name: 'Third', rawData: {});
    const last = GuideChannel(id: 'last', name: 'Last', rawData: {});
    await pumpPlayer(tester, channels: const [third, ard, zdf]);
    expect(manager.playedChannelIds, [third.id]);
    expect(manager.state.isPlaying, isTrue);
    manager.failedChannel = ard.id;
    final pendingTune = manager.failedTune = Completer<void>();
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pump();
    final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
    guide.onChannelSelected!(ard.id, (channels: const [third, ard, last], filter: sports));
    await tester.pump();
    expect(manager.playedChannelIds, [third.id, ard.id]);
    expect(pendingTune.isCompleted, isFalse);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 200));
    String? centered() => tester.widget<ChannelCarouselCard>(
      find.byWidgetPredicate((widget) => widget is ChannelCarouselCard && widget.centered),
    ).channelName;
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(centered(), zdf.name);
    manager.failedChannel = null;
    pendingTune.complete();
    await tester.pump();
    expect(centered(), ard.name);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(centered(), ard.name);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(centered(), last.name);
    await tester.pumpWidget(const SizedBox());
  });

  for (final attempt in ['success', 'failure', 'retry']) {
    testWidgets('filtered lineup follows a successful guide tune ($attempt)', (tester) async {
      const sports = (GuideFilter.all, 'Sports');
      const favorites = (GuideFilter.favorites, null);
      final api = _GroupedLiveTvApi();
      when(() => GetIt.instance<MediaServerClient>().liveTvApi).thenReturn(api);
      when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => ChannelGroupLineup(
        {ard.id: {'Sports'}, zdf.id: {'Local'}},
        channels: [for (final channel in [ard, zdf]) {'Id': channel.id, 'Name': channel.name}],
      ));
      stubProgramListings();
      await pumpPlayer(tester, channels: const [ard], guideFilter: sports);
      if (attempt != 'success') manager.failedChannel = zdf.id;
      await pickFromGuide(tester, zdf, expectedFilter: sports, selectedFilter: favorites);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      if (attempt == 'retry') {
        manager.failedChannel = null;
        await tester.tap(find.text(l10n.retry));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
      }
      await press(tester, LogicalKeyboardKey.channelUp);
      expect(manager.playedChannelIds, [
        'ard', 'zdf', if (attempt == 'retry') 'zdf', if (attempt == 'failure') 'ard',
      ]);
      await tester.tap(find.byTooltip(l10n.guide));
      await tester.pump();
      final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
      expect(guide.initialFilter, attempt == 'failure' ? sports : favorites);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('Channel Up works off TV too', (tester) async {
    PlatformDetection.setTvMode(false);
    await pumpPlayer(tester);
    await tester.tap(find.byTooltip(l10n.favoriteChannel));
    await tester.pump();

    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  /// The player pushed over [from], as the guide and Home open it.
  Future<GoRouter> pumpRoutedPlayer(WidgetTester tester, String from) async {
    // Leaving the player resets orientation, which waits on the platform.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: from,
      routes: [
        for (final path in [Destinations.home, Destinations.liveTvGuide])
          GoRoute(path: path, builder: (_, _) => Text('page $path')),
        GoRoute(
          path: Destinations.liveTvPlayer,
          builder: (_, _) => const LiveTvPlayerScreen(
            channels: [GuideChannel(id: 'ard', name: 'Das Erste', rawData: {})],
            startIndex: 0,
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        routerConfig: router,
      ),
    );
    unawaited(router.push(Destinations.liveTvPlayer));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    return router;
  }

  // The test key maps have no physical key for Guide or Audio.
  Future<void> pressUnmapped(
    WidgetTester tester,
    LogicalKeyboardKey key,
  ) async {
    await tester.sendKeyEvent(key, physicalKey: PhysicalKeyboardKey.f12);
    await tester.pump();
  }

  String topLocation(GoRouter router) =>
      router.routerDelegate.currentConfiguration.matches.last.matchedLocation;

  testWidgets("Guide opens the full guide in the player's place", (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.home);
    await pressUnmapped(tester, LogicalKeyboardKey.guide);
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.liveTvGuide);
    router.pop();
    await tester.pump(const Duration(milliseconds: 500));
    expect(topLocation(router), Destinations.home);
  });

  testWidgets('Guide from a player the guide opened goes back to it', (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await pressUnmapped(tester, LogicalKeyboardKey.guide);
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.liveTvGuide);
    expect(router.canPop(), isFalse);
  });

  testWidgets('Stop ends the stream and goes back to the guide', (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    expect(topLocation(router), Destinations.liveTvPlayer);

    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.pump(const Duration(milliseconds: 500));

    expect(manager.stops, 1);
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('Stop leaves even with the channel list open', (tester) async {
    final liveTv = GetIt.instance<MediaServerClient>().liveTvApi;
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer(
      (_) async => const <String, dynamic>{
        'Items': [
          {'Id': 'ard', 'Name': 'Das Erste'},
        ],
      },
    );
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ChannelCarousel), findsOneWidget);

    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.pump(const Duration(milliseconds: 500));

    expect(manager.stops, 1);
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('Audio with one track or none says so', (tester) async {
    await pumpPlayer(tester);
    await pressUnmapped(tester, LogicalKeyboardKey.mediaAudioTrack);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(l10n.noOtherAudioTracks), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Record with nothing airing says so', (tester) async {
    await pumpPlayer(tester);
    await pressUnmapped(tester, LogicalKeyboardKey.mediaRecord);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(l10n.noProgramData), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('failed favorite request leaves the channel unchanged', (
    tester,
  ) async {
    when(() => userLibrary.markFavorite('ard')).thenThrow(Exception('failed'));
    await pumpPlayer(tester);
    await tester.tap(find.byTooltip(l10n.favoriteChannel));
    await tester.pump();
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
    expect(find.text(l10n.failedToUpdateFavoriteChannel), findsOneWidget);
  });

  testWidgets('a long window shows the rewind controls at live', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);

    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsOneWidget);
    expect(find.byTooltip(l10n.playerTooltipSeekForward), findsOneWidget);
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsOneWidget);
    expect(find.text(l10n.liveBadge), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('presses add up into one seek back', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(find.text('-0:20'), findsOneWidget);
    expect(manager.seeks, isEmpty);

    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 20)]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Jump to Live goes back to the edge and plays', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(const Duration(minutes: 30));
    await pumpPlayer(tester);
    await manager.pause();
    await tester.pump();

    await tester.tap(find.byTooltip(l10n.liveTvJumpToLive));
    await tester.pump();

    expect(manager.seeks, [twoHours]);
    expect(manager.resumes, isNotEmpty);
    expect(find.text(l10n.liveBadge), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a rewind never goes past the oldest kept moment', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(const Duration(seconds: 5));
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));

    expect(manager.seeks, [Duration.zero]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('set to seek with the controls up, a press first shows them', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.appleTvClickpadSeekMode,
      AppleTvClickpadSeekMode.controlsVisible,
    );
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, isEmpty);
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsOneWidget);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('set to seek only while paused, playback never seeks', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.appleTvClickpadSeekMode,
      AppleTvClickpadSeekMode.pausedOnly,
    );
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    manager.state.setPlaying(true);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, isEmpty);

    await manager.pause();
    await tester.pump();
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    // Resumed before the step lands, the next press drops it.
    await press(tester, LogicalKeyboardKey.arrowLeft);
    manager.state.setPlaying(true);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, hasLength(1));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('once in the buttons, left and right move between them', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvPlayPause');

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'LiveTvSkipForward',
    );
    expect(manager.seeks, hasLength(1));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the buttons join the row when the window turns up', (
    tester,
  ) async {
    await pumpPlayer(tester);
    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsNothing);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvPlayPause');

    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await tester.pump();
    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsOneWidget);

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'LiveTvSkipForward',
    );

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the remote rewind key steps back', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);

    await press(tester, LogicalKeyboardKey.mediaRewind);
    await tester.pump(const Duration(milliseconds: 700));

    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    await tester.pumpWidget(const SizedBox());
  });

  // Issue #1880: the remote's play and pause buttons work on live channels.
  testWidgets('the remote play and pause buttons pause and resume', (
    tester,
  ) async {
    await pumpPlayer(tester);

    await press(tester, LogicalKeyboardKey.mediaPlayPause);
    expect(manager.state.isPlaying, isFalse);
    await press(tester, LogicalKeyboardKey.mediaPlayPause);
    expect(manager.state.isPlaying, isTrue);
    await press(tester, LogicalKeyboardKey.mediaPause);
    expect(manager.state.isPlaying, isFalse);
    await press(tester, LogicalKeyboardKey.mediaPlay);
    expect(manager.state.isPlaying, isTrue);

    await tester.pumpWidget(const SizedBox());
  });

  for (final window in [
    null,
    const LiveSeekWindow(start: Duration.zero, edge: Duration(seconds: 30)),
  ]) {
    testWidgets('no rewind without a window to rewind through ($window)', (
      tester,
    ) async {
      backend.window = window;
      await pumpPlayer(tester);

      expect(find.byTooltip(l10n.playerTooltipSeekBack), findsNothing);
      expect(find.byTooltip(l10n.liveTvJumpToLive), findsNothing);
      await hideControls(tester);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await tester.pump(const Duration(milliseconds: 700));
      expect(manager.seeks, isEmpty);

      await tester.pumpWidget(const SizedBox());
    });
  }

  // Issue #1921: Live TV on desktop gets a volume slider and mute button.
  group('volume', () {
    Slider slider(WidgetTester tester) =>
        tester.widget<Slider>(find.byType(Slider));

    testWidgets(
      'desktop starts at the saved level and keeps a new one',
      (tester) async {
        PlatformDetection.setTvMode(false);
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.playerVolume, 40.0);
        await pumpPlayer(tester);

        expect(backend.volumes, [40]);
        expect(slider(tester).value, 0.4);

        slider(tester).onChanged!(0.75);
        await tester.pump(const Duration(milliseconds: 500));
        expect(backend.volumes.last, 75);
        expect(prefs.get(UserPreferences.playerVolume), 75);

        manager.reportVolumeState(volume: 20, isMuted: false);
        await tester.pump();
        expect(slider(tester).value, 0.2);

        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'desktop mute goes back to the level it left',
      (tester) async {
        PlatformDetection.setTvMode(false);
        await pumpPlayer(tester);
        slider(tester).onChanged!(0.6);
        await tester.pump();

        await tester.tap(find.byTooltip(l10n.mute));
        await tester.pump();
        expect(backend.volumes.last, 0);

        await tester.tap(find.byTooltip(l10n.unmute));
        await tester.pump();
        expect(backend.volumes.last, 60);

        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets('TV leaves the volume to the remote', (tester) async {
      await pumpPlayer(tester);

      expect(find.byType(Slider), findsNothing);
      expect(find.byTooltip(l10n.mute), findsNothing);
      expect(backend.volumes, isEmpty);

      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('the fullscreen button follows the window and leaves on close', (
    tester,
  ) async {
    PlatformDetection.setTvMode(false);
    const window = MethodChannel('window_manager');
    var fullscreen = false;
    final changes = <bool>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(window, (
      call,
    ) async {
      switch (call.method) {
        case 'isFullScreen':
          return fullscreen;
        case 'isMaximized':
          return false;
        case 'setFullScreen':
          fullscreen = (call.arguments as Map)['isFullScreen'] as bool;
          changes.add(fullscreen);
      }
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        window,
        null,
      ),
    );

    await pumpPlayer(tester);
    expect(find.byTooltip(l10n.playerTooltipEnterFullscreen), findsOneWidget);

    // F11 is handled outside the player.
    fullscreen = true;
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      window.name,
      window.codec.encodeMethodCall(
        const MethodCall('onEvent', {'eventName': 'enter-full-screen'}),
      ),
      (_) {},
    );
    await tester.pump();
    await tester.tap(find.byTooltip(l10n.playerTooltipExitFullscreen));
    await tester.pump();
    expect(changes, [false]);

    await tester.tap(find.byTooltip(l10n.playerTooltipEnterFullscreen));
    await tester.pump();
    expect(changes, [false, true]);
    expect(find.byTooltip(l10n.playerTooltipExitFullscreen), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    expect(changes, [false, true, false]);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
