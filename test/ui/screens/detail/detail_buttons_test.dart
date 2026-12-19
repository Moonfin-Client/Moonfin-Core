import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/services/incomplete_recordings_service.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/detail_buttons.dart';
import 'package:moonfin/util/download_utils.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _LeavingSoonSync extends Fake implements PluginSyncService {
  _LeavingSoonSync({this.requests = false});

  final bool requests;

  @override
  bool get leavingSoonRequestsSupported => requests;

  @override
  bool get leavingSoonSupported => false;
}

class _IncompleteRecordings extends Mock
    implements IncompleteRecordingsService {}

/// Seeds the arrangement through the layout itself, so the test follows
/// whichever per-device preference this platform reads.
Future<UserPreferences> _prefs({String? order, String? hidden}) async {
  SharedPreferences.setMockInitialValues({});
  final store = PreferenceStore();
  await store.init();
  final prefs = UserPreferences(store);
  if (order != null) {
    await prefs.set(detailButtonLayout.orderPreference, order);
  }
  if (hidden != null) {
    await prefs.set(detailButtonLayout.hiddenPreference, hidden);
  }
  return prefs;
}

List<String> _arrangedIds(UserPreferences prefs) => detailButtonLayout
    .ordered(DetailButton.values, (b) => b.id, prefs)
    .map((b) => b.id)
    .toList();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    PlatformDetection.setTvMode(false);
    debugDefaultTargetPlatformOverride = null;
  });

  group('DetailButton', () {
    test('every id is distinct, since the id is what gets stored', () {
      final ids = DetailButton.values.map((b) => b.id).toList();
      expect(ids.toSet(), hasLength(ids.length));
    });

    test('the request buttons lead the row when nothing is arranged', () async {
      final prefs = await _prefs();
      expect(_arrangedIds(prefs).take(2), ['seerrRequest', 'seerrRequest4k']);
    });

    test('the request buttons still lead a row arranged before they existed',
        () async {
      // What an existing viewer has stored, with no idea the Seerr buttons are
      // coming. Anything declared before the first placed button keeps rank -1,
      // so the new ones land at the head rather than the end.
      final prefs = await _prefs(order: 'favorite,watched,shuffle');
      final ids = _arrangedIds(prefs);

      expect(ids.take(2), ['seerrRequest', 'seerrRequest4k']);
      expect(
        ids.where((id) => ['favorite', 'watched', 'shuffle'].contains(id)),
        ['favorite', 'watched', 'shuffle'],
      );
    });

    test('the trailing Seerr buttons follow the one they were declared after',
        () async {
      final prefs = await _prefs(order: 'goToSeries,admin');
      final ids = _arrangedIds(prefs);

      // Declared between goToSeries and admin, so they inherit goToSeries'
      // place rather than jumping to either end.
      expect(ids.sublist(ids.indexOf('goToSeries')), [
        'goToSeries',
        'seerrWatchlist',
        'seerrReportIssue',
        'seerrManage',
        'keepAsComplete',
        'addToMyRecordings',
        'admin',
      ]);
    });

    test('hiding a Seerr button is honoured like any other', () async {
      final prefs = await _prefs(hidden: 'seerrWatchlist');
      expect(
        detailButtonLayout.hidden(prefs),
        contains(DetailButton.seerrWatchlist.id),
      );
    });

    test('Android TV offers offline controls but not casting', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setTvMode(true);

      expect(DetailButton.download.isOffered, isTrue);
      expect(DetailButton.deleteFiles.isOffered, isTrue);
      expect(DetailButton.cast.isOffered, isFalse);
    });

    test('watchWithGroup is hidden from offered buttons when SyncPlay is not enabled', () {
      expect(DetailButton.watchWithGroup.isOffered, isFalse);
    });

    test('Request deletion needs the ping flag, and no flag means no button', () {
      expect(DetailButton.requestDeletion.isOffered, isFalse);

      GetIt.instance.registerSingleton<PluginSyncService>(_LeavingSoonSync());
      addTearDown(GetIt.instance.reset);
      expect(DetailButton.requestDeletion.isOffered, isFalse);

      GetIt.instance
        ..unregister<PluginSyncService>()
        ..registerSingleton<PluginSyncService>(
          _LeavingSoonSync(requests: true),
        );
      expect(DetailButton.requestDeletion.isOffered, isTrue);
    });

    test('Request deletion is not Keep, and rides its own flag', () {
      GetIt.instance.registerSingleton<PluginSyncService>(
        _LeavingSoonSync(requests: true),
      );
      addTearDown(GetIt.instance.reset);

      expect(DetailButton.requestDeletion.isOffered, isTrue);
      expect(DetailButton.leavingSoonKeep.isOffered, isFalse);
    });

    test('Request deletion is out of Kids Mode even when requests are on',
        () async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.kidsModeEnabled, true);
      GetIt.instance
        ..registerSingleton<UserPreferences>(prefs)
        ..registerSingleton<PluginSyncService>(
          _LeavingSoonSync(requests: true),
        );
      addTearDown(GetIt.instance.reset);

      expect(DetailButton.requestDeletion.isOffered, isFalse);
    });

    test('Request deletion can be hidden like any other button', () async {
      final prefs = await _prefs(hidden: 'requestDeletion');
      expect(
        detailButtonLayout.hidden(prefs),
        contains(DetailButton.requestDeletion.id),
      );
    });

    test('Keep as Complete is only offered to someone who can manage Live TV', () {
      final incomplete = _IncompleteRecordings();
      when(() => incomplete.supported).thenReturn(true);
      final users = UserRepository();
      GetIt.instance
        ..registerSingleton<IncompleteRecordingsService>(incomplete)
        ..registerSingleton<UserRepository>(users);
      addTearDown(GetIt.instance.reset);

      PrivateUser user({required bool canManageLiveTv}) => PrivateUser(
        id: 'u1',
        name: 'viewer',
        serverId: 's1',
        accessToken: 'token',
        lastUsed: DateTime(2026),
        canManageLiveTv: canManageLiveTv,
      );

      users.setCurrentUser(user(canManageLiveTv: false));
      expect(DetailButton.keepAsComplete.isOffered, isFalse);

      users.setCurrentUser(user(canManageLiveTv: true));
      expect(DetailButton.keepAsComplete.isOffered, isTrue);
    });
  });

  group('showsTvDownloadActions', () {
    test('TV hides the download actions until the user opts in', () async {
      PlatformDetection.setTvMode(true);
      final prefs = await _prefs();

      expect(showsTvDownloadActions(prefs), isFalse);

      await setTvDownloadActionsShown(prefs, true);
      expect(showsTvDownloadActions(prefs), isTrue);
    });

    test('the synced TV button list is the switch', () async {
      PlatformDetection.setTvMode(true);
      final prefs = await _prefs();

      // As a sync from another TV would write it.
      await prefs.set(UserPreferences.hiddenDetailButtonsTv, 'trailer');
      expect(showsTvDownloadActions(prefs), isTrue);

      await setTvDownloadActionsShown(prefs, false);
      expect(showsTvDownloadActions(prefs), isFalse);
      expect(
        prefs.get(UserPreferences.hiddenDetailButtonsTv),
        'trailer,download',
      );
    });

    test('non-TV platforms offer downloads unconditionally', () async {
      PlatformDetection.setTvMode(false);
      final prefs = await _prefs();
      expect(showsTvDownloadActions(prefs), isTrue);
    });

    test('a saved button order does not opt TV in on its own', () async {
      PlatformDetection.setTvMode(true);
      // Moving any row writes the whole arrangement back, download included,
      // so the order says nothing about whether downloads were asked for.
      final prefs = await _prefs(order: 'play,download,subtitles');

      expect(showsTvDownloadActions(prefs), isFalse);
    });
  });
}
