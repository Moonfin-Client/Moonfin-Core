import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/database/offline_database.dart';

void main() {
  late Directory dir;
  late File file;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('offline_db_migration');
    file = File('${dir.path}/offline.sqlite');
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> insertRow(
    OfflineDatabase db,
    String id, {
    required bool played,
    required int ticks,
    bool synced = true,
  }) => db.customStatement(
    'INSERT INTO downloaded_items (item_id, server_id, type, name, '
    'metadata_json, download_status, playback_position_ticks, '
    'progress_synced) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
    [
      id,
      'server-a',
      'Movie',
      id,
      jsonEncode({
        'Id': id,
        'UserData': {'Played': played},
      }),
      2,
      ticks,
      synced ? 1 : 0,
    ],
  );

  test(
    'an upgrade from schema 2 fills in played from stored user data',
    () async {
      final old = OfflineDatabase(NativeDatabase(file));
      await old.customSelect('SELECT 1').get();
      await old.customStatement(
        'ALTER TABLE downloaded_items DROP COLUMN played',
      );
      await insertRow(old, 'watched', played: true, ticks: 0);
      await insertRow(old, 'resumed', played: true, ticks: 600000000);
      await insertRow(old, 'unsynced', played: true, ticks: 0, synced: false);
      await insertRow(old, 'fresh', played: false, ticks: 0);
      await old.customStatement('PRAGMA user_version = 2');
      await old.close();

      final db = OfflineDatabase(NativeDatabase(file));
      final rows = {
        for (final row in await db.select(db.downloadedItems).get())
          row.itemId: row.played,
      };
      await db.close();

      expect(rows, {
        'watched': true,
        'resumed': false,
        'unsynced': false,
        'fresh': false,
      });
    },
  );
}
