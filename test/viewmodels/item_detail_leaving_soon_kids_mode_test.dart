import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _PluginSyncService extends Mock implements PluginSyncService {}

// Kids Mode and the server's support flag decide whether the details page
// shows the Leaving Soon label and Keep button, including when either changes
// while the page is open.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _PluginSyncService pluginSync;
  late UserPreferences prefs;

  // What the server says, one answer per read. Reads after these run out
  // fail, so a status can only come from an answer queued here.
  late List<Future<LeavingSoonStatus?>> reads;
  late List<VoidCallback> syncListeners;
  late bool supported;
  var readCount = 0;

  final status = LeavingSoonStatus(
    leaving: true,
    leavingAt: DateTime(2026, 12, 20),
    canKeep: true,
  );

  setUpAll(() => registerFallbackValue(() {}));

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    client = _Client();
    final itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    when(
      () => itemsApi.getItem(
        'movie-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) async => {'Id': 'movie-1', 'Type': 'Movie'});
    when(
      () => itemsApi.getItem('movie-1'),
    ).thenAnswer((_) async => {'Id': 'movie-1', 'Type': 'Movie'});

    reads = [];
    readCount = 0;
    syncListeners = [];
    supported = true;
    pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.leavingSoonSupported).thenAnswer((_) => supported);
    when(() => pluginSync.addListener(any())).thenAnswer((invocation) {
      syncListeners.add(invocation.positionalArguments.first as VoidCallback);
    });
    when(
      () => pluginSync.fetchLeavingSoonItem(client, 'movie-1'),
    ).thenAnswer((_) {
      readCount++;
      return reads.isEmpty ? Future.value(null) : reads.removeAt(0);
    });
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
  });

  tearDown(() => GetIt.instance.reset());

  ItemDetailViewModel createViewModel() {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: 'movie-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
  }

  void supportChanges(bool now) {
    supported = now;
    for (final listener in List.of(syncListeners)) {
      listener();
    }
  }

  test('a status read in flight is dropped when Kids Mode comes on', () async {
    final read = Completer<LeavingSoonStatus?>();
    reads.add(read.future);
    final viewModel = createViewModel();
    await viewModel.load();
    await prefs.set(UserPreferences.kidsModeEnabled, true);

    read.complete(status);
    await pumpEventQueue();
    expect(viewModel.leavingSoon, isNull);
    expect(await viewModel.keepLeavingSoon(), isNull);

    // The late read was dropped, so nothing comes back with Kids Mode off.
    await prefs.set(UserPreferences.kidsModeEnabled, false);
    await pumpEventQueue();
    expect(readCount, 1);
    expect(viewModel.leavingSoon, isNull);
  });

  test('a status already showing goes with Kids Mode and comes back after', () async {
    reads.add(Future.value(status));
    final viewModel = createViewModel();
    await viewModel.load();
    await pumpEventQueue();
    expect(viewModel.leavingSoon?.canKeep, isTrue);

    await prefs.set(UserPreferences.kidsModeEnabled, true);
    expect(viewModel.leavingSoon, isNull);
    expect(await viewModel.keepLeavingSoon(), isNull);

    await prefs.set(UserPreferences.kidsModeEnabled, false);
    await pumpEventQueue();
    expect(viewModel.leavingSoon?.canKeep, isTrue);
    expect(readCount, 1);
  });

  test('Kids Mode already on never asks for the status', () async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    reads.add(Future.value(status));
    final viewModel = createViewModel();
    await viewModel.load();
    await pumpEventQueue();

    expect(viewModel.leavingSoon, isNull);
    expect(readCount, 0);
  });

  test('the server turning the feature off hides the status and on shows it again', () async {
    reads.add(Future.value(status));
    final viewModel = createViewModel();
    await viewModel.load();
    await pumpEventQueue();
    expect(viewModel.leavingSoon?.canKeep, isTrue);

    supportChanges(false);
    expect(viewModel.leavingSoon, isNull);
    expect(await viewModel.keepLeavingSoon(), isNull);

    supportChanges(true);
    await pumpEventQueue();
    expect(viewModel.leavingSoon?.canKeep, isTrue);
  });

  test('a page opened while the feature is off asks nothing', () async {
    supported = false;
    final viewModel = createViewModel();
    await viewModel.load();
    await pumpEventQueue();
    expect(readCount, 0);
    expect(viewModel.leavingSoon, isNull);
  });

  group('a Keep the server turns down', () {
    setUp(() {
      reads.add(Future.value(status));
    });

    Future<ItemDetailViewModel> shown() async {
      final viewModel = createViewModel();
      await viewModel.load();
      await pumpEventQueue();
      expect(viewModel.leavingSoon?.canKeep, isTrue);
      return viewModel;
    }

    test('404 clears the countdown even when asking again fails', () async {
      when(() => pluginSync.keepLeavingSoonItem(client, 'movie-1')).thenAnswer(
        (_) async =>
            const LeavingSoonKeepResult(success: false, statusCode: 404),
      );
      final viewModel = await shown();

      await viewModel.keepLeavingSoon();
      await pumpEventQueue();

      expect(viewModel.leavingSoon?.leavingAt, isNull);
      expect(viewModel.leavingSoon?.canKeep, isFalse);
    });

    test('403 keeps the countdown and drops the button', () async {
      when(() => pluginSync.keepLeavingSoonItem(client, 'movie-1')).thenAnswer(
        (_) async =>
            const LeavingSoonKeepResult(success: false, statusCode: 403),
      );
      final viewModel = await shown();

      await viewModel.keepLeavingSoon();
      await pumpEventQueue();

      expect(viewModel.leavingSoon?.leavingAt, status.leavingAt);
      expect(viewModel.leavingSoon?.canKeep, isFalse);
    });
  });

  group('a deletion request', () {
    Future<ItemDetailViewModel> shown() async {
      reads.add(Future.value(const LeavingSoonStatus(canRequestDelete: true)));
      final viewModel = createViewModel();
      await viewModel.load();
      await pumpEventQueue();
      expect(viewModel.leavingSoon?.canRequestDelete, isTrue);
      return viewModel;
    }

    void answer(LeavingSoonRequestResult result) => when(
      () => pluginSync.requestLeavingSoonDeletion(
        client,
        'movie-1',
        any(),
      ),
    ).thenAnswer((_) async => result);

    test('that goes through is pending and not offered again', () async {
      answer(const LeavingSoonRequestResult(success: true, statusCode: 200));
      final viewModel = await shown();

      final result = await viewModel.requestLeavingSoonDeletion('Too long');

      expect(result?.success, isTrue);
      expect(viewModel.leavingSoon?.canRequestDelete, isFalse);
      expect(
        viewModel.leavingSoon?.requestState?.status,
        LeavingSoonRequestStatus.pending,
      );
      verify(
        () => pluginSync.requestLeavingSoonDeletion(
          client,
          'movie-1',
          'Too long',
        ),
      ).called(1);
    });

    test('that never reached the server can be sent again', () async {
      answer(const LeavingSoonRequestResult(success: false));
      final viewModel = await shown();

      await viewModel.requestLeavingSoonDeletion('Too long');

      expect(viewModel.leavingSoon?.canRequestDelete, isTrue);
    });
  });
}
