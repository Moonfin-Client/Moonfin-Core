import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDataSource extends Mock implements RowDataSource {}

class _MockClient extends Mock implements MediaServerClient {}

class _MockMediaBar extends Mock implements MediaBarViewModel {}

class _MockMultiServer extends Mock implements MultiServerRepository {}

class _MockSync extends Mock implements PluginSyncService {}

class _MockSeerrPrefs extends Mock implements SeerrPreferences {}

const _server = 'http://server.test';

Map<String, dynamic> _body(List<String> ids) => {
  'success': true,
  'items': [
    for (final id in ids) {'Id': id, 'Name': id, 'Type': 'Movie'},
  ],
  'schedule': [
    for (final id in ids) {'itemId': id, 'leavingAt': '2026-12-20T00:00:00Z'},
  ],
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _MockDataSource source;
  late _MockClient client;
  late _MockSync sync;
  late HomeViewModel model;
  late UserPreferences prefs;

  // What the plugin says about Leaving Soon, and what the row read answers.
  var supported = true;
  late Future<Map<String, dynamic>?> Function() answer;

  setUp(() async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    supported = true;
    answer = () async => _body(['a', 'b']);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.setHomeSectionsConfig([
      for (final config in HomeSectionConfig.defaults())
        config.copyWith(
          enabled:
              config.type == HomeSectionType.nextUp ||
              config.type == HomeSectionType.leavingSoon,
        ),
    ]);
    await prefs.set(
      UserPreferences.lastExternalRowsRefreshTime,
      DateTime.now().millisecondsSinceEpoch,
    );

    client = _MockClient();
    when(() => client.userId).thenReturn('user');
    when(() => client.baseUrl).thenReturn(_server);

    sync = _MockSync();
    when(() => sync.seerrAvailable).thenReturn(false);
    when(() => sync.pluginAvailable).thenReturn(true);
    when(
      () => sync.externalRowAvailable(HomeSectionType.leavingSoon),
    ).thenAnswer((_) => supported);
    when(() => sync.fetchLeavingSoonRow(client)).thenAnswer((_) => answer());
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
    GetIt.instance.registerSingleton<SeerrPreferences>(_MockSeerrPrefs());

    // Next Up stays full, so the return refresh has nothing of its own to
    // bring back.
    final nextUp = HomeRow(
      id: 'nextUp',
      title: 'Next Up',
      rowType: HomeRowType.nextUp,
      items: [
        AggregatedItem(
          id: 'episode',
          serverId: _server,
          rawData: {'Type': 'Episode'},
        ),
      ],
    );
    source = _MockDataSource();
    when(() => source.loadNextUp(_server)).thenAnswer((_) async => nextUp);
    when(
      () => source.loadNextUp(_server, startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async => nextUp);

    final mediaBar = _MockMediaBar();
    when(
      () => mediaBar.load(force: any(named: 'force')),
    ).thenAnswer((_) async {});
    model = HomeViewModel(
      dataSource: source,
      prefs: prefs,
      client: client,
      mediaBarViewModel: mediaBar,
      multiServerRepo: _MockMultiServer(),
    );
  });

  tearDown(() async {
    model.dispose();
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  List<String>? leavingSoonIds() {
    final row = model.rows.where((r) => r.id == leavingSoonRowId).firstOrNull;
    return row?.items.map((item) => item.id).toList();
  }

  test('the row shows the titles the server says are leaving', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);
  });

  test('an older refresh landing late does not bring a kept title back', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);

    final older = Completer<Map<String, dynamic>?>();
    answer = () => older.future;
    final first = model.refreshResumeAndNextUp();
    await pumpEventQueue();

    // The second return sees the Keep and finishes first.
    answer = () async => _body(['b']);
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), ['b']);

    older.complete(_body(['a', 'b']));
    await first;
    expect(leavingSoonIds(), ['b']);
  });

  test('a row missing at load is fetched again on the next return', () async {
    // The plugin ping had not reported support when Home first loaded.
    supported = false;
    await model.load();
    expect(leavingSoonIds(), isNull);

    supported = true;
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), ['a', 'b']);
  });

  test('a row whose first read failed is fetched again on the next return', () async {
    answer = () async => null;
    await model.load();
    expect(leavingSoonIds(), isNull);

    answer = () async => _body(['a']);
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), ['a']);
  });

  test('the return refresh takes the row off once the server turns it off', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);

    supported = false;
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), isNull);

    // Back on, the row comes back.
    supported = true;
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), ['a', 'b']);
  });

  test('a failure the server reports with a 200 keeps the row', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);

    answer = () async => {'success': false, 'error': 'try again'};
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), ['a', 'b']);
  });

  test('a full load takes the row off once the server turns it off', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);

    supported = false;
    await model.load(preserveExisting: true);
    expect(leavingSoonIds(), isNull);

    supported = true;
    await model.load(preserveExisting: true);
    expect(leavingSoonIds(), ['a', 'b']);

    supported = false;
    await model.load(preserveExisting: true, newSectionsOnly: true);
    expect(leavingSoonIds(), isNull);
  });

  test('leaving soon is a section on by default', () {
    final section = HomeSectionConfig.defaults().firstWhere(
      (c) => c.type == HomeSectionType.leavingSoon,
    );
    expect(section.enabled, isTrue);
  });

  test('a user who hides the section gets no row and no request', () async {
    await prefs.setHomeSectionsConfig([
      for (final config in HomeSectionConfig.defaults())
        config.copyWith(enabled: config.type == HomeSectionType.nextUp),
    ]);

    await model.load();
    await model.refreshResumeAndNextUp();
    expect(leavingSoonIds(), isNull);
    verifyNever(() => sync.fetchLeavingSoonRow(client));
  });

  test('a return refresh overtaken by a full load does not undo it', () async {
    await model.load();
    expect(leavingSoonIds(), ['a', 'b']);

    final older = Completer<Map<String, dynamic>?>();
    answer = () => older.future;
    final refresh = model.refreshResumeAndNextUp();
    await pumpEventQueue();

    // A Keep reaches the full load, which applies the newer row.
    answer = () async => _body(['b']);
    await model.load(preserveExisting: true);
    expect(leavingSoonIds(), ['b']);

    older.complete(_body(['a', 'b']));
    await refresh;
    expect(leavingSoonIds(), ['b']);
  });
}
