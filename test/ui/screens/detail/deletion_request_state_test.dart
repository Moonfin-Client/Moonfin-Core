import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/util/date_format_util.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ViewModel extends Mock implements ItemDetailViewModel {}

class _Sync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _Users extends Mock implements UserRepository {}

class _Offline extends Mock implements OfflineRepository {}

class _Playback extends Mock implements PlaybackManager {}

class _Queue extends Mock implements QueueService {}

// Most details styles say where the viewer's own deletion request stands under
// the action buttons. Frost's wide layout is covered in its own test.
void main() {
  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    final sync = _Sync();
    when(() => sync.seerrAvailable).thenReturn(false);
    when(() => sync.leavingSoonSupported).thenReturn(false);
    when(() => sync.leavingSoonRequestsSupported).thenReturn(true);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);

    final seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    final users = _Users();
    when(() => users.currentUserStream).thenAnswer((_) => const Stream.empty());
    GetIt.instance.registerSingleton<UserRepository>(users);

    final offline = _Offline();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    GetIt.instance.registerSingleton<OfflineRepository>(offline);

    final queue = _Queue();
    final playback = _Playback();
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpButtons(
    WidgetTester tester,
    LeavingSoonRequestStatus status, {
    DateTime? deleteAt,
  }) async {
    final vm = _ViewModel();
    when(() => vm.item).thenReturn(
      const AggregatedItem(
        id: 'movie-1',
        serverId: 'server-1',
        rawData: {'Id': 'movie-1', 'Name': 'Movie', 'Type': 'Movie'},
      ),
    );
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.actionsSettled).thenReturn(true);
    when(() => vm.supportsPersonalRating).thenReturn(false);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.features).thenReturn(const []);
    when(() => vm.leavingSoon).thenReturn(
      LeavingSoonStatus(
        requestState: LeavingSoonRequestState(
          status: status,
          deleteAt: deleteAt,
        ),
      ),
    );

    // A new key each time, so one test can pump several states.
    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: SingleChildScrollView(
            child: DetailActionButtons(
              viewModel: vm,
              itemId: 'movie-1',
              onSelectedMediaSourceChanged: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
  }

  testWidgets('a scheduled request shows its date while it is still to come', (
    tester,
  ) async {
    final deleteAt = DateTime.now().add(const Duration(days: 30));
    await pumpButtons(
      tester,
      LeavingSoonRequestStatus.scheduled,
      deleteAt: deleteAt,
    );
    expect(
      find.text(
        'Scheduled to be removed on ${formatMediumDate(deleteAt, locale: 'en')}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a scheduled request says no date once it has passed', (
    tester,
  ) async {
    await pumpButtons(
      tester,
      LeavingSoonRequestStatus.scheduled,
      deleteAt: DateTime.now().subtract(const Duration(days: 3)),
    );
    expect(find.textContaining('Scheduled to be removed'), findsNothing);
  });

  testWidgets('pending and declined requests show under the buttons', (
    tester,
  ) async {
    for (final (status, text) in [
      (
        LeavingSoonRequestStatus.pending,
        'Deletion requested, waiting for an admin',
      ),
      (LeavingSoonRequestStatus.rejected, 'Your deletion request was declined'),
    ]) {
      await pumpButtons(tester, status);
      expect(find.text(text), findsOneWidget);
      expect(
        tester.getTopLeft(find.text(text)).dy,
        greaterThan(tester.getBottomLeft(find.byIcon(Icons.play_arrow)).dy),
      );
    }
  });
}
