import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/guide_group_cache.dart';

void main() {
  test('reads saved groups while a different account write is pending', () async {
    final dir = await Directory.systemTemp.createTemp('guide-groups');
    addTearDown(() => dir.delete(recursive: true));
    const storedAccount = ('https://server', 'stored');
    const groups = {'one': {'Local'}};
    await GuideGroupCache(directory: () async => dir)
        .write(storedAccount, groups, revision: 1);

    final blockedWrite = Completer<Directory>();
    final writeStarted = Completer<void>();
    final cache = GuideGroupCache(directory: () async {
      if (writeStarted.isCompleted) return dir;
      writeStarted.complete();
      return blockedWrite.future;
    });
    final pending = cache.write(('https://server', 'other'), groups, revision: 2);
    await writeStarted.future;
    final read = cache.read(storedAccount);
    try {
      expect(
        await read.timeout(const Duration(seconds: 1)),
        groups,
      );
    } finally {
      blockedWrite.complete(dir);
      await pending;
      await read;
    }
  });

  test('group cache survives restart, isolates accounts and tolerates eviction or corruption', () async {
    final dir = await Directory.systemTemp.createTemp('guide-groups');
    addTearDown(() => dir.delete(recursive: true));
    GuideGroupCache restart() => GuideGroupCache(directory: () async => dir);
    const account = ('https://server', 'viewer');
    const groups = {
      '1': {'Sports', 'Local | Québec'},
    };
    final cache = restart();
    await cache.write(account, groups, revision: 2);
    await cache.write(account, {}, revision: 1);
    expect(await restart().read(account), groups);
    expect(await restart().read(('https://other', 'viewer')), isEmpty);
    expect(await restart().read(('https://server', 'other')), isEmpty);
    final file = dir.listSync().single as File;
    await file.writeAsString('{"1":[42]}');
    expect(await restart().read(account), isEmpty);
    await restart().write(account, {}, revision: 3);
    expect(await file.exists(), isFalse);
    expect(await restart().read(account), isEmpty);
  });
}
