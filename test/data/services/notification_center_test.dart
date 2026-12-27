import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/models/notification_history_item.dart';
import 'package:moonfin/data/services/local_notification_bootstrap.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/server_messages_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/notification_settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Session extends Mock implements SessionRepository {}

NotificationHistoryItem _item(String id) => NotificationHistoryItem(
  id: id,
  category: 'newMedia',
  title: 'Dune',
  body: '',
  route: '',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('categories pick their Android channel', () {
    expect(notificationChannelFor('request'), 'moonfin_requests');
    expect(
      notificationChannelFor('requestAvailable'),
      'moonfin_request_updates',
    );
    expect(notificationChannelFor('stuckDownload'), 'moonfin_request_updates');
    expect(notificationChannelFor('issueComment'), 'moonfin_issues');
    expect(notificationChannelFor('newMediaSummary'), 'moonfin_new_media');
    expect(notificationChannelFor('recordingFailed'), 'moonfin_recordings');
    expect(notificationChannelFor(null), seerrNotificationChannelId);
    expect(notificationChannelFor('somethingNew'), seerrNotificationChannelId);
  });

  test('history entries read either key casing and need an id', () {
    final item = NotificationHistoryItem.fromJson({
      'Id': 'a1',
      'Category': 'issueCreated',
      'Title': 'Broken audio',
      'route': ' /seerr/movie/1 ',
      'createdUtc': '2026-12-08T10:00:00Z',
    })!;
    expect(item.id, 'a1');
    expect(item.category, 'issueCreated');
    expect(item.route, '/seerr/movie/1');
    expect(item.createdAt!.toUtc(), DateTime.utc(2026, 12, 8, 10));
    expect(NotificationHistoryItem.fromJson({'title': 'x'}), isNull);
  });

  test('stream notifications land in history once each', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final service = ServerMessagesService(store);
    service.noteNotification(_item('a'));
    expect(service.hasAnything, isFalse);

    service.setSupported(true, notifications: true);
    service.noteNotification(_item('a'));
    service.noteNotification(_item('a'));
    service.noteNotification(_item('b'));
    expect(service.notifications.map((i) => i.id), ['b', 'a']);
    expect(service.badgeCount, 2);
    expect(service.hasAnything, isTrue);
  });

  group('prefs payload', () {
    late SeerrPreferences seerr;
    late UserPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      seerr = SeerrPreferences(store, _Session());
      prefs = UserPreferences(store);
    });

    test('an older plugin always gets the original four', () {
      final body = PluginSyncService.notificationPrefsPayload(seerr, prefs, {
        'quietHoursEnabled',
      }, notificationCenter: false);
      expect(body.keys, {
        'notifyOnNewRequests',
        'notifyOnLibraryAdded',
        'notifyOnIssues',
        'notifyOnNewMedia',
      });
    });

    test('a newer plugin gets only what changed plus the offset', () async {
      await prefs.set(seerr.newMediaLibraryIdsPref, 'lib1,lib2');
      final body = PluginSyncService.notificationPrefsPayload(seerr, prefs, {
        'newMediaLibraryIds',
        'unknownKey',
      }, notificationCenter: true);
      expect(body.keys, {'newMediaLibraryIds', 'utcOffsetMinutes'});
      expect(body['newMediaLibraryIds'], ['lib1', 'lib2']);
    });
  });

  test('test results read as one sentence per outcome', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(
      testNotificationMessage(l10n, null),
      l10n.seerrTestNotificationFailed,
    );
    expect(
      testNotificationMessage(l10n, (
        success: true,
        pushEnabled: true,
        devicesCount: 2,
        devices: null,
      )),
      l10n.seerrTestNotificationSentBody(2),
    );
    expect(
      testNotificationMessage(l10n, (
        success: true,
        pushEnabled: true,
        devicesCount: 3,
        devices: [
          (ok: true, dead: false),
          (ok: false, dead: true),
          (ok: false, dead: false),
        ],
      )),
      '${l10n.testNotificationSent(1)} ${l10n.testNotificationRemoved(1)} '
      '${l10n.testNotificationUnreachable(1)}',
    );
  });
}
