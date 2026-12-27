import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:sqlite3/wasm.dart';

import '../../preview/preview_mode.dart';

QueryExecutor openConnection() {
  return LazyDatabase(() async {
    if (PreviewMode.active) {
      // The theme preview shares the browser's storage with the real app.
      final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('sqlite3.wasm'));
      sqlite3.registerVirtualFileSystem(InMemoryFileSystem(), makeDefault: true);
      return WasmDatabase.inMemory(sqlite3);
    }
    final result = await WasmDatabase.open(
      databaseName: 'moonfin_offline',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );
    return result.resolvedExecutor;
  });
}
