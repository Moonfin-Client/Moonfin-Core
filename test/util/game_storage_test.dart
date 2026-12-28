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

  group('downloadInto', () {
    final full = List<int>.generate(4096, (i) => i % 251);

    // Streams into [path] through one open handle, the way a real download
    // does: half the bytes, then waits for [resume], then the rest.
    Future<void> streamInHalves(String path, Future<void> resume) async {
      final handle = await File(path).open(mode: FileMode.write);
      try {
        await handle.writeFrom(full.sublist(0, full.length ~/ 2));
        await resume;
        await handle.writeFrom(full.sublist(full.length ~/ 2));
      } finally {
        await handle.close();
      }
    }

    // Every file under [dir], as paths relative to it.
    Future<List<String>> filesIn(Directory dir) => dir
        .list(recursive: true)
        .where((e) => e is File)
        .map((e) => p.relative(e.path, from: dir.path))
        .toList();

    test('a download cut short leaves no file at the target and no '
        'partial file behind', () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      final target = File(p.join(dir.path, 'game.z64'));
      String? written;

      await expectLater(
        GameStorage.downloadInto(target, (path) async {
          written = path;
          await File(path).writeAsBytes(full.sublist(0, 100));
          throw const SocketException('Connection reset by peer');
        }),
        throwsA(isA<SocketException>()),
      );

      expect(written, isNot(target.path));
      // Staged beside the app's own folders, never inside the game's.
      final games = (await GameStorage.romsRoot()).parent;
      expect(p.dirname(written!), p.join(games.path, 'partial'));
      expect(await File(written!).exists(), isFalse);
      expect(await target.exists(), isFalse);
      expect(await filesIn(dir), isEmpty);
    });

    test('a second download started while the first is still running '
        "never publishes the other's unfinished file", () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      final target = File(p.join(dir.path, 'game.z64'));
      final resumeFirst = Completer<void>();
      final resumeSecond = Completer<void>();
      final secondStarted = Completer<void>();
      final paths = <String>[];

      // The player screen was left mid-download, which doesn't stop the
      // transfer, and the game was started again.
      final first = GameStorage.downloadInto(target, (path) {
        paths.add(path);
        return streamInHalves(path, resumeFirst.future);
      });
      await Future<void>.delayed(Duration.zero);
      final second = GameStorage.downloadInto(target, (path) {
        paths.add(path);
        secondStarted.complete();
        return streamInHalves(path, resumeSecond.future);
      });
      await secondStarted.future;

      resumeFirst.complete();
      await first;
      expect(await target.readAsBytes(), full);

      resumeSecond.complete();
      await second;
      expect(await target.readAsBytes(), full);
      expect(paths.toSet(), hasLength(2));
      expect(await filesIn(dir), ['game.z64']);
    });

    test('finished files are kept and counted whatever they are called, '
        'including names an earlier staging scheme used', () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      const names = [
        '.moonfin-partial',
        'partial',
        '.moonfin-download-0123456789abcdef',
        '0123456789abcdef',
        'game.sfc',
      ];
      for (final name in names) {
        await GameStorage.downloadInto(
          File(p.join(dir.path, name)),
          (path) => File(path).writeAsBytes(full),
        );
      }

      final games = await GameStorage.list();
      for (final name in names) {
        expect(await File(p.join(dir.path, name)).readAsBytes(), full);
      }
      expect(games.single.bytes, full.length * names.length);
    });

    test('a very long file name still downloads', () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      final name = '${'x' * 250}.z64';
      final target = File(p.join(dir.path, name));

      await GameStorage.downloadInto(
        target,
        (path) => File(path).writeAsBytes(full),
      );

      expect(await target.readAsBytes(), full);
    });

    test('Downloaded Games and its Remove actions clear partial downloads '
        'left by an earlier run, but never a running one', () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      final staging = Directory(
        p.join((await GameStorage.romsRoot()).parent.path, 'partial'),
      );
      Future<File> leftover() async {
        await staging.create(recursive: true);
        final file = File(p.join(staging.path, '0123456789abcdef'));
        await file.writeAsBytes(full.sublist(0, 100));
        return file;
      }

      // Listing clears a leftover but leaves a download that's still running.
      final resume = Completer<void>();
      final started = Completer<String>();
      final running = GameStorage.downloadInto(
        File(p.join(dir.path, 'game.z64')),
        (path) {
          started.complete(path);
          return streamInHalves(path, resume.future);
        },
      );
      final runningPath = await started.future;
      var stale = await leftover();
      await GameStorage.list();
      expect(await stale.exists(), isFalse);
      expect(await File(runningPath).exists(), isTrue);
      resume.complete();
      await running;

      final game = (await GameStorage.list()).single;
      stale = await leftover();
      await GameStorage.delete(game);
      expect(await stale.exists(), isFalse);

      stale = await leftover();
      await GameStorage.deleteAll();
      expect(await stale.exists(), isFalse);
    });

    test('a partial download left by an earlier run is never counted in a '
        'game and is cleared by the next download', () async {
      final dir = await GameStorage.romDir('lib1', 'game1');
      await GameStorage.writeMeta(dir, 'Resident Evil 2', 'N64');
      final staging = Directory(
        p.join((await GameStorage.romsRoot()).parent.path, 'partial'),
      );
      await staging.create();
      final leftover = File(p.join(staging.path, '0123456789abcdef'));
      await leftover.writeAsBytes(full.sublist(0, 100));

      await GameStorage.downloadInto(
        File(p.join(dir.path, 'game.z64')),
        (path) => File(path).writeAsBytes(full),
      );
      expect(await leftover.exists(), isFalse);
      final games = await GameStorage.list();
      expect(games.single.title, 'Resident Evil 2');
      expect(games.single.bytes, lessThan(full.length + 100));
    });
  });
}
