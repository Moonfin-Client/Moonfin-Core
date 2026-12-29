import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_storage.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.root);

  final Directory root;

  @override
  Future<String?> getApplicationCachePath() async => p.join(root.path, 'cache');
}

void main() {
  late Directory tempRoot;
  late PathProviderPlatform originalPathProvider;

  setUp(() async {
    tempRoot = await Directory.systemTemp.createTemp('moonfin_game_storage');
    originalPathProvider = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _FakePathProvider(tempRoot);
  });

  tearDown(() async {
    PathProviderPlatform.instance = originalPathProvider;
    await tempRoot.delete(recursive: true);
  });

  test('uses a fixed-length SHA-256 directory key for cached ROMs', () async {
    const libraryId = '69b89cb9129c660b351c17638c598c2d';
    const gameId =
        'L21lZGlhL1JldHJvR2FtZVJPTXMvTWFzdGVyIFN5c3RlbS9Xb3JsZCBDdXAgJzk0L1dvcmxkIEN1cCBVU0EgOTQgKEV1cm9wZSwgQnJhemlsKSAoRW4sRnIsRGUsRXMsSXQsTmwsUHQuU3YpLnNtcw==';

    final directory = await GameStorage.romDir(libraryId, gameId);

    expect(await directory.exists(), isTrue);
    expect(
      p.basename(directory.path),
      sha256.convert(gameId.codeUnits).toString(),
    );
    expect(p.basename(p.dirname(directory.path)), libraryId);
    expect(p.basename(directory.path), hasLength(64));
    expect(directory.path, isNot(contains(gameId)));
  });

  test('a download cut short is fetched again on the next start', () async {
    final dir = await GameStorage.romDir('lib1', 'game1');
    final target = File(p.join(dir.path, 'game.z64'));

    await expectLater(
      GameStorage.download(target, (path) async {
        await File(path).writeAsBytes([1, 2]);
        throw const SocketException('Connection reset by peer');
      }),
      throwsA(isA<SocketException>()),
    );
    expect(await target.exists(), isFalse);

    await GameStorage.download(
      target,
      (path) => File(path).writeAsBytes([1, 2, 3, 4]),
    );
    expect(await target.readAsBytes(), [1, 2, 3, 4]);
    expect(await dir.list().length, 1);

    await GameStorage.download(target, (_) => fail('It is already here.'));
  });

  test('a second start waits for a download that is still running', () async {
    final dir = await GameStorage.romDir('lib1', 'game1');
    final target = File(p.join(dir.path, 'game.z64'));
    final finish = Completer<void>();
    var fetches = 0;
    Future<void> start() => GameStorage.download(target, (path) async {
      fetches++;
      await finish.future;
      await File(path).writeAsBytes([1, 2, 3, 4]);
    });

    final starts = Future.wait([start(), start()]);
    finish.complete();
    await starts;

    expect(fetches, 1);
    expect(await target.readAsBytes(), [1, 2, 3, 4]);
  });
}
