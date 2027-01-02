import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/services/home_row_cache_store.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.supportPath);

  final String supportPath;

  @override
  Future<String?> getApplicationSupportPath() async => supportPath;
}

HomeRow _row(String id, HomeRowType type) => HomeRow(
  id: id,
  title: id,
  rowType: type,
  items: [
    AggregatedItem(
      id: '$id-item',
      serverId: 'server',
      rawData: {'Name': id, 'Type': 'Program'},
    ),
  ],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory support;
  late HomeRowCacheStore store;

  setUp(() {
    support = Directory.systemTemp.createTempSync('moonfin_home_rows');
    PathProviderPlatform.instance = _FakePathProvider(support.path);
    store = HomeRowCacheStore();
  });

  tearDown(() {
    if (support.existsSync()) support.deleteSync(recursive: true);
  });

  test('does not persist the time-bound On Now row', () async {
    await store.write('key', [
      _row('liveTvOnNow', HomeRowType.liveTvOnNow),
      _row('resume', HomeRowType.resume),
    ]);

    final rows = await store.read('key');

    expect(rows?.map((r) => r.rowType), [HomeRowType.resume]);
  });

  // A title kept since the save would come back with the cached row.
  test('does not persist the Leaving Soon row', () async {
    await store.write('key', [
      _row(leavingSoonRowId, HomeRowType.pluginDynamic),
      _row('resume', HomeRowType.resume),
    ]);

    final rows = await store.read('key');

    expect(rows?.map((r) => r.id), ['resume']);
  });

  // Home hides a section the cache has nothing for as empty, so the rows the
  // cache leaves out on purpose must answer the same way there.
  test('the rows it never saves are the ones it calls never cached', () {
    expect(
      HomeRowCacheStore.isNeverCached(
        _row(leavingSoonRowId, HomeRowType.pluginDynamic),
      ),
      isTrue,
    );
    expect(
      HomeRowCacheStore.isNeverCached(
        _row('liveTvOnNow', HomeRowType.liveTvOnNow),
      ),
      isTrue,
    );
    expect(
      HomeRowCacheStore.isNeverCached(_row('seasonal', HomeRowType.pluginDynamic)),
      isFalse,
    );
    expect(
      HomeRowCacheStore.isNeverCached(_row('resume', HomeRowType.resume)),
      isFalse,
    );
  });

  // The home saves once its sections load and again when the resume row
  // refreshes behind them, and the bigger first save takes longer to encode.
  test('a newer save lands after an older one still encoding', () async {
    final older = store.write('key', [
      for (var i = 0; i < 400; i++) _row('latest$i', HomeRowType.latestMedia),
      _row('stale', HomeRowType.resume),
    ]);
    final newer = store.write('key', [_row('fresh', HomeRowType.resume)]);
    await Future.wait([older, newer]);

    final rows = await store.read('key');

    expect(rows?.map((r) => r.id), ['fresh']);
  });

  group('saving again', () {
    File file() => File('${support.path}/home_rows_cache.json');

    // Deleted between saves, so the file only comes back if it was written.
    Future<bool> writesAgain(List<HomeRow> first, List<HomeRow> second) async {
      await store.write('key', first);
      file().deleteSync();
      await store.write('key', second);
      return file().existsSync();
    }

    test('rows fetched again with the same content are not rewritten', () async {
      expect(
        await writesAgain(
          [_row('resume', HomeRowType.resume)],
          [_row('resume', HomeRowType.resume)],
        ),
        isFalse,
      );
    });

    test('an item that changed is written', () async {
      final row = _row('resume', HomeRowType.resume);
      final item = row.items.single;
      final watched = row.copyWith(
        items: [
          AggregatedItem(
            id: item.id,
            serverId: item.serverId,
            rawData: {
              ...item.rawData,
              'UserData': {'Played': true},
            },
          ),
        ],
      );

      expect(await writesAgain([row], [watched]), isTrue);
    });

    test('the same rows in another order are written', () async {
      final a = _row('a', HomeRowType.latestMedia);
      final b = _row('b', HomeRowType.latestMedia);

      expect(await writesAgain([a, b], [b, a]), isTrue);
    });
  });

  test('a home that loaded empty drops its saved rows', () async {
    await store.write('key', [_row('resume', HomeRowType.resume)]);

    await store.write('key', const []);

    expect(await store.read('key'), isNull);
  });

  test('an empty home leaves rows saved under another key alone', () async {
    await store.write('online', [_row('resume', HomeRowType.resume)]);

    await store.write('offline', const []);

    expect((await store.read('online'))?.map((r) => r.id), ['resume']);
  });
}
