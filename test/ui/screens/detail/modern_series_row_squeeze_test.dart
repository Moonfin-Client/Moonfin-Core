import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ViewModel extends Mock implements ItemDetailViewModel {}

class _Sync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _Users extends Mock implements UserRepository {}

class _Offline extends Mock implements OfflineRepository {}

class _Playback extends Mock implements PlaybackManager {}

class _Queue extends Mock implements QueueService {}

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    final sync = _Sync();
    when(() => sync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);

    final seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    final users = _Users();
    when(() => users.currentUserStream).thenAnswer((_) => const Stream.empty());
    GetIt.instance.registerSingleton<UserRepository>(users);

    final offline = _Offline();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(
      () => offline.getSeriesEpisodes(any()),
    ).thenAnswer((_) async => const []);
    when(
      () => offline.getSeasonEpisodes(any()),
    ).thenAnswer((_) async => const []);
    GetIt.instance.registerSingleton<OfflineRepository>(offline);

    final queue = _Queue();
    final playback = _Playback();
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pumpRow(
    WidgetTester tester,
    String type,
    double width, {
    bool labelsUnderCircles = false,
  }) async {
    final vm = _ViewModel();
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'item-1',
        serverId: 'server-1',
        rawData: {
          'Id': 'item-1',
          'Type': type,
          'SeriesId': 'series-1',
          'ChildCount': 2,
        },
      ),
    );
    when(() => vm.seasonsLoaded).thenReturn(false);
    when(() => vm.episodes).thenReturn([
      for (final id in ['episode-1', 'episode-2'])
        AggregatedItem(
          id: id,
          serverId: 'server-1',
          rawData: {'Id': id, 'Type': 'Episode'},
        ),
    ]);
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.supportsPersonalRating).thenReturn(false);
    when(() => vm.actionsSettled).thenReturn(true);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.features).thenReturn(const []);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: DetailActionButtons(
                viewModel: vm,
                itemId: 'item-1',
                onSelectedMediaSourceChanged: (_) {},
                modernStyle: true,
                rowMaxWidth: width,
                labelsUnderCircles: labelsUnderCircles,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final type in ['Series', 'Season']) {
    for (final width in [180.0, 210.0, 240.0, 270.0]) {
      testWidgets('$type keeps Play whole in a $width column', (tester) async {
        PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
        await pumpRow(tester, type, width);

        expect(tester.takeException(), isNull);
        final play = find.ancestor(
          of: find.byIcon(Icons.play_arrow),
          matching: find.byType(AnimatedContainer),
        );
        expect(tester.getSize(play.first).width, greaterThanOrEqualTo(54));
        expect(find.byIcon(Icons.expand_more), findsOneWidget);
      });
    }
  }

  testWidgets('a button that does not fit is still reachable in More', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpRow(tester, 'Season', 180);
    expect(find.byIcon(Icons.tv), findsNothing);

    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.tv), findsOneWidget);
  });

  testWidgets('labels under the circles leave room for more of them', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpRow(tester, 'Season', 270);
    expect(find.byIcon(Icons.shuffle_rounded), findsNothing);

    await pumpRow(tester, 'Season', 270, labelsUnderCircles: true);
    expect(tester.takeException(), isNull);
    expect(find.byIcon(Icons.shuffle_rounded), findsOneWidget);
    expect(find.byIcon(Icons.expand_more), findsOneWidget);
  });

  test('a 680 column holds Play, six circles and More', () {
    expect(DetailActionButtonsState.inlineRowCapacity(680, 8), 8);
  });

  test('a row with labels under it holds what fits beside a labeled Play', () {
    int capacity(double width) =>
        DetailActionButtonsState.labeledRowCapacity(width, 8, 140);
    expect(capacity(680), 10);
    expect(capacity(320), 4);
    expect(capacity(319), 3);
  });
}
