import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_sram_sync.dart';
import 'package:moonfin/util/game_transfer_pak.dart';
import 'package:server_core/server_core.dart';

class _FakeGamesApi extends GamesApi {
  List<GameLibrary> libraries = const [];
  final Map<String, List<GameSystem>> systemsByLibrary = {};
  final Map<(String, String?), List<GameSummary>> gamesBySystem = {};
  final Map<(String, String), List<int>> saves = {};
  bool failPutSave = false;
  Completer<void>? putSaveGate;

  @override
  Future<List<GameLibrary>> getLibraries() async => libraries;

  @override
  Future<List<GameSystem>> getSystems(String libraryId) async =>
      systemsByLibrary[libraryId] ?? const [];

  @override
  Future<List<GameSummary>> getGames(
    String libraryId, {
    String? system,
  }) async => gamesBySystem[(libraryId, system)] ?? const [];

  @override
  Future<List<RecentGame>> getRecentGames(
    String libraryId, {
    bool released = false,
    int limit = 16,
  }) async => const [];

  @override
  Future<GameDetail?> getGame(String libraryId, String gameId) async => null;

  @override
  Future<GameDetail?> setGameCoreOverride(
    String libraryId,
    String gameId, {
    String? core,
  }) async => null;

  @override
  Future<GameDetail?> setGameBackendOverride(
    String libraryId,
    String gameId, {
    String? backend,
  }) async => null;

  @override
  String thumbUrl({
    required String libraryId,
    required String gameId,
    String kind = 'boxart',
  }) => '';

  @override
  String playerUrl({
    required String libraryId,
    required String gameId,
    required String core,
    String? romFileName,
    String? biosId,
    String? gameName,
    bool includeSaveUrl = false,
    String? saveId,
    bool includeSramUrl = false,
  }) => '';

  @override
  Future<void> downloadRom(
    String libraryId,
    String gameId,
    String destPath, {
    void Function(int received, int total)? onProgress,
  }) async {}

  @override
  Future<void> downloadBios(
    String libraryId,
    String biosId,
    String destPath,
  ) async {}

  @override
  Future<List<int>?> getSave(String gameId, {String kind = 'state'}) async =>
      saves[(gameId, kind)];

  @override
  Future<void> putSave(
    String gameId,
    List<int> data, {
    String kind = 'state',
  }) async {
    final gate = putSaveGate;
    if (gate != null) await gate.future;
    if (failPutSave) throw Exception('offline');
    saves[(gameId, kind)] = List<int>.from(data);
  }
}

void main() {
  group('supportsTransferPakForGame', () {
    test('allows all official international and Japanese Transfer Pak N64 titles', () {
      const supported = [
        'Pokémon Stadium',
        'Pokemon Stadium (USA) (Rev 1).z64',
        'Pokémon Stadium 2',
        'Pocket Monsters Stadium 2 (Japan).z64',
        'Pocket Monsters Stadium Kin Gin (Japan).z64',
        'ポケモンスタジアム2',
        'Mario Golf (USA)',
        'Mario Golf 64 (Japan)',
        'Mario Tennis (USA)',
        "Mickey's Speedway USA (USA)",
        'Perfect Dark (USA) (Rev 1)',
        'Choro Q 64 2 - Hachamecha Grand Prix Race (Japan)',
        'Jikkyou Powerful Pro Yakyuu 6 (Japan)',
        'Jikkyō Powerful Pro Yakyū 2000 (Japan)',
        'Nushi Tsuri 64 - Shiokaze ni Notte (Japan)',
        'PD Ultraman Battle Collection 64 (Japan)',
        'Puyo Puyo~n Party (Japan)',
        'Robot Ponkottsu 64 - Nanatsu no Umi no Caramel (Japan)',
        'Super B-Daman - Battle Phoenix 64 (Japan)',
        'Super Robot Taisen 64 (Japan)',
        'Super Robot Wars 64',
        'Transformers - Beast Wars Metals 64 (Japan)',
        'Transformers: Beast Wars Transmetals',
      ];
      for (final title in supported) {
        expect(
          supportsTransferPakForGame(core: 'n64', title: title),
          isTrue,
          reason: 'Expected Transfer Pak support for "$title"',
        );
      }
    });

    test('matches via ROM filename when scraped title is generic', () {
      expect(
        supportsTransferPakForGame(
          core: 'n64',
          title: 'Stadium',
          fileName: 'Pokemon Stadium (USA).z64',
        ),
        isTrue,
      );
    });

    test('rejects unsupported N64 titles and non-N64 cores', () {
      const unsupportedN64 = [
        'Super Mario 64',
        'The Legend of Zelda: Ocarina of Time',
        'GoldenEye 007',
        'Mario Kart 64',
        'Super Smash Bros.',
        'Pokémon Snap',
        'Pokémon Puzzle League',
        'Hey You, Pikachu!',
        'Choro Q 64 (Japan)',
        'Jikkyou Powerful Pro Yakyuu 5 (Japan)',
        'Jikkyou Powerful Pro Yakyuu Basic-ban 2001 (Japan)',
        'Nushi Tsuri 64 (Japan)',
        'Puyo Puyo Sun 64 (Japan)',
        'Mario Artist - Paint Studio (Japan) (64DD)',
        'Mario Artist - Polygon Studio (Japan)',
        'Mario Artist - Talent Studio (Japan)',
      ];
      for (final title in unsupportedN64) {
        expect(
          supportsTransferPakForGame(core: 'n64', title: title),
          isFalse,
          reason: 'Did not expect Transfer Pak support for "$title"',
        );
      }

      // 64DD disk images (.ndd) are never accepted by mupen64plus_next's "gb" subsystem.
      expect(
        supportsTransferPakForGame(
          core: 'n64',
          title: 'Pokémon Stadium',
          fileName: 'stadium.ndd',
        ),
        isFalse,
      );

      expect(
        supportsTransferPakForGame(core: 'snes', title: 'Pokémon Stadium'),
        isFalse,
      );
      expect(
        supportsTransferPakForGame(core: 'gb', title: 'Mario Golf'),
        isFalse,
      );
    });
  });

  group('TransferPakStore', () {
    test('persists and clears a pairing per user via settings save kind', () async {
      final games = _FakeGamesApi();
      const pairing = TransferPakPairing(
        libraryId: 'lib1',
        gameId: 'pkmn-blue',
        title: 'Pokemon - Blue Version',
        system: 'Game Boy',
        fileName: 'Pokemon - Blue Version (USA, Europe).gb',
      );

      expect(await TransferPakStore.load(games, 'stadium'), isNull);

      await TransferPakStore.save(games, 'stadium', pairing);
      expect(await TransferPakStore.load(games, 'stadium'), pairing);
      expect(
        games.saves[(TransferPakStore.saveIdFor('stadium'), 'settings')],
        isNotNull,
      );

      await TransferPakStore.save(games, 'stadium', null);
      expect(await TransferPakStore.load(games, 'stadium'), isNull);
    });

    test('filters to compatible cartridges by default for Pokémon Stadium 1 & 2', () async {
      final games = _FakeGamesApi();
      games.systemsByLibrary['lib1'] = const [
        GameSystem(id: 'n64', name: 'Nintendo 64', core: 'n64', gameCount: 1),
        GameSystem(id: 'gb', name: 'Game Boy', core: 'gb', gameCount: 3),
        GameSystem(id: 'gbc', name: 'Game Boy Color', core: 'gb', gameCount: 3),
        GameSystem(id: 'gba', name: 'Game Boy Advance', core: 'gba', gameCount: 1),
      ];
      games.gamesBySystem[('lib1', 'gb')] = const [
        GameSummary(
          id: 'mario-land',
          title: 'Super Mario Land',
          system: 'Game Boy',
          core: 'gb',
          fileName: 'Super Mario Land.gb',
        ),
        GameSummary(
          id: 'blue',
          title: 'Pokemon - Blue Version',
          system: 'Game Boy',
          core: 'gb',
          fileName: 'Pokemon Blue.gb',
        ),
        GameSummary(
          id: 'pinball',
          title: 'Pokemon Pinball',
          system: 'Game Boy Color',
          core: 'gb',
          fileName: 'Pokemon Pinball.gbc',
        ),
      ];
      games.gamesBySystem[('lib1', 'gbc')] = const [
        GameSummary(
          id: 'zelda',
          title: 'Zelda - Oracle of Ages',
          system: 'Game Boy Color',
          core: 'gb',
          fileName: 'Zelda.gbc',
        ),
        GameSummary(
          id: 'crystal',
          title: 'Pokémon Crystal',
          system: 'Game Boy Color',
          core: 'gb',
          fileName: 'Crystal.gbc',
        ),
        GameSummary(
          id: 'mario-golf-gbc',
          title: 'Mario Golf',
          system: 'Game Boy Color',
          core: 'gb',
          fileName: 'Mario Golf (USA).gbc',
        ),
      ];

      // Pokémon Stadium 1 accepts only Gen 1 Pokémon cartridges.
      final stadium1 = await TransferPakStore.listCompatibleCartridges(
        games,
        'lib1',
        n64Title: 'Pokémon Stadium',
      );
      expect(stadium1.map((g) => g.id).toList(), ['blue']);

      // Pokémon Stadium 2 accepts Gen 1 + Gen 2 mainline Pokémon cartridges,
      // excluding Pokémon Pinball and non-Pokémon titles.
      final stadium2 = await TransferPakStore.listCompatibleCartridges(
        games,
        'lib1',
        n64Title: 'Pokémon Stadium 2',
      );
      expect(stadium2.map((g) => g.id).toList(), ['blue', 'crystal']);

      // Mario Golf N64 accepts only Mario Golf GBC.
      final golf = await TransferPakStore.listCompatibleCartridges(
        games,
        'lib1',
        n64Title: 'Mario Golf',
      );
      expect(golf.map((g) => g.id).toList(), ['mario-golf-gbc']);

      // Opt-in includeIncompatible still surfaces everything with compatible first.
      final allForStadium2 = await TransferPakStore.listCompatibleCartridges(
        games,
        'lib1',
        n64Title: 'Pokémon Stadium 2',
        includeIncompatible: true,
      );
      expect(allForStadium2.map((g) => g.id).toList(), [
        'blue',
        'crystal',
        'mario-golf-gbc',
        'pinball',
        'mario-land',
        'zelda',
      ]);
    });

    test('discovers compatible cartridges across separate game libraries and preserves libraryId', () async {
      final games = _FakeGamesApi();
      games.libraries = const [
        GameLibrary(id: 'lib-n64', name: 'N64'),
        GameLibrary(id: 'lib-gb', name: 'Handhelds'),
      ];
      games.systemsByLibrary['lib-n64'] = const [
        GameSystem(id: 'n64', name: 'Nintendo 64', core: 'n64', gameCount: 1),
      ];
      games.systemsByLibrary['lib-gb'] = const [
        GameSystem(id: 'gb', name: 'Game Boy', core: 'gb', gameCount: 1),
      ];
      games.gamesBySystem[('lib-gb', 'gb')] = const [
        GameSummary(
          id: 'blue-other-lib',
          title: 'Pokemon Blue',
          system: 'Game Boy',
          core: 'gb',
          fileName: 'Pokemon Blue.gb',
        ),
      ];

      final candidates =
          await TransferPakStore.listCompatibleCartridgeCandidates(
            games,
            'lib-n64',
            n64Title: 'Pokémon Stadium',
          );

      expect(candidates, hasLength(1));
      expect(candidates.single.libraryId, 'lib-gb');
      expect(candidates.single.game.id, 'blue-other-lib');
    });
  });

  group('TransferPakRamSync', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('moonfin_tp_test_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('downloads same-user SRAM before launch and uploads changes on exit', () async {
      final games = _FakeGamesApi();
      final userDir = await Directory('${tempDir.path}/userA').create();
      final sharedSaveDir = await Directory('${tempDir.path}/saves').create();
      final initialBytes = utf8.encode('PKMN-BLUE-SAVE-V1');
      final updatedBytes = utf8.encode('PKMN-BLUE-SAVE-V2-SURFING-PIKACHU');

      games.saves[('pkmn-blue', 'sram')] = initialBytes;
      // Seed matching local GB .srm (belongs to same user).
      final sharedSrm = File('${sharedSaveDir.path}/pkmn-blue.srm');
      await sharedSrm.writeAsBytes(initialBytes);

      final sync = TransferPakRamSync(games, 'pkmn-blue', userDir);
      expect(await sync.prepare(), isTrue);
      expect(await sync.file.readAsBytes(), initialBytes);

      // Simulate mupen64plus_next writing back to the Transfer Pak .sav file.
      await sync.file.writeAsBytes(updatedBytes);
      await sync.finishFromFile(sharedSaveDir: sharedSaveDir);

      expect(games.saves[('pkmn-blue', 'sram')], updatedBytes);
      expect(await sharedSrm.readAsBytes(), updatedBytes);
    });

    test('does not overwrite another users local shared .srm on mirror', () async {
      final games = _FakeGamesApi();
      final userBDir = await Directory('${tempDir.path}/userB').create();
      final sharedSaveDir = await Directory('${tempDir.path}/saves').create();

      final userASave = utf8.encode('USER-A-LOCAL-SAVE');
      final userBInitial = utf8.encode('USER-B-REMOTE-SAVE');
      final userBUpdated = utf8.encode('USER-B-UPDATED-SAVE');

      // Shared saveDir currently holds User A's file.
      final sharedSrm = File('${sharedSaveDir.path}/pkmn-blue.srm');
      await sharedSrm.writeAsBytes(userASave);
      // Moonbase (authenticated as User B) has User B's save.
      games.saves[('pkmn-blue', 'sram')] = userBInitial;

      final sync = TransferPakRamSync(games, 'pkmn-blue', userBDir);
      expect(await sync.prepare(), isTrue);
      expect(await sync.file.readAsBytes(), userBInitial);

      await sync.file.writeAsBytes(userBUpdated);
      await sync.finishFromFile(sharedSaveDir: sharedSaveDir);

      // Server gets User B's updated save, while User A's unowned local file is untouched.
      expect(games.saves[('pkmn-blue', 'sram')], userBUpdated);
      expect(await sharedSrm.readAsBytes(), userASave);
    });

    test('does not mirror into shared .srm when putSave fails offline', () async {
      final games = _FakeGamesApi();
      final userDir = await Directory('${tempDir.path}/userOffline').create();
      final sharedSaveDir = await Directory('${tempDir.path}/savesOffline').create();
      final initialBytes = utf8.encode('PKMN-BLUE-V1');
      final updatedBytes = utf8.encode('PKMN-BLUE-V2-OFFLINE');

      games.saves[('pkmn-blue', 'sram')] = initialBytes;
      final sharedSrm = File('${sharedSaveDir.path}/pkmn-blue.srm');
      final sharedSynced = File('${sharedSaveDir.path}/pkmn-blue.srm.synced');
      await sharedSrm.writeAsBytes(initialBytes);
      await sharedSynced.writeAsBytes(initialBytes);

      final sync = TransferPakRamSync(games, 'pkmn-blue', userDir);
      expect(await sync.prepare(), isTrue);

      games.failPutSave = true;
      await sync.file.writeAsBytes(updatedBytes);
      await sync.finishFromFile(sharedSaveDir: sharedSaveDir);

      // Upload failed: neither server nor shared .srm/.srm.synced was mutated.
      expect(games.saves[('pkmn-blue', 'sram')], initialBytes);
      expect(await sharedSrm.readAsBytes(), initialBytes);
      expect(await sharedSynced.readAsBytes(), initialBytes);
    });

    test('waitForPendingSync waits for an in-flight finishFromFile upload', () async {
      final games = _FakeGamesApi();
      final userDir = await Directory('${tempDir.path}/userRace').create();
      final initialBytes = utf8.encode('PKMN-BLUE-V1');
      final updatedBytes = utf8.encode('PKMN-BLUE-V2-RACE');
      games.saves[('pkmn-blue', 'sram')] = initialBytes;

      final sync = TransferPakRamSync(games, 'pkmn-blue', userDir);
      expect(await sync.prepare(), isTrue);

      final gate = Completer<void>();
      games.putSaveGate = gate;
      await sync.file.writeAsBytes(updatedBytes);
      final finishFuture = sync.finishFromFile();

      var waited = false;
      final waitFuture = TransferPakRamSync.waitForPendingSync('pkmn-blue').then((_) {
        waited = true;
      });
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(waited, isFalse);

      gate.complete();
      await Future.wait([finishFuture, waitFuture]);
      expect(waited, isTrue);
      expect(games.saves[('pkmn-blue', 'sram')], updatedBytes);
    });

    test('prepare waits for a pending direct GameSramSync upload before downloading', () async {
      final games = _FakeGamesApi();
      final userDir = await Directory('${tempDir.path}/userCross').create();
      final sharedSaveDir = await Directory('${tempDir.path}/savesCross').create();
      final oldBytes = utf8.encode('PKMN-BLUE-V1');
      final freshBytes = utf8.encode('PKMN-BLUE-V2-DIRECT-GB');
      games.saves[('pkmn-blue', 'sram')] = oldBytes;

      final gbSync = GameSramSync(games, 'pkmn-blue', sharedSaveDir);
      await gbSync.file.writeAsBytes(freshBytes);

      final gate = Completer<void>();
      games.putSaveGate = gate;
      final gbFinish = gbSync.finishFromFile();

      final tpSync = TransferPakRamSync(games, 'pkmn-blue', userDir);
      var tpPrepared = false;
      final tpPrepareFuture = tpSync.prepare().then((ok) {
        tpPrepared = ok;
      });
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(tpPrepared, isFalse);

      gate.complete();
      await Future.wait([gbFinish, tpPrepareFuture]);
      expect(tpPrepared, isTrue);
      expect(await tpSync.file.readAsBytes(), freshBytes);
    });

    test('offline retry uploads when server is still at base, but backs up conflict if server moved ahead', () async {
      final games = _FakeGamesApi();
      final userDir = await Directory('${tempDir.path}/userConflict').create();
      final v1 = utf8.encode('PKMN-BLUE-V1');
      final v2Offline = utf8.encode('PKMN-BLUE-V2-OFFLINE-TP');
      final v3Server = utf8.encode('PKMN-BLUE-V3-NEWER-DIRECT');

      games.saves[('pkmn-blue', 'sram')] = v1;
      final sync = TransferPakRamSync(games, 'pkmn-blue', userDir);
      expect(await sync.prepare(), isTrue);

      // Simulate offline Transfer Pak exit: local .sav has v2Offline, .synced is v1.
      games.failPutSave = true;
      await sync.file.writeAsBytes(v2Offline);
      await sync.finishFromFile();
      expect(games.saves[('pkmn-blue', 'sram')], v1);

      // Case A: Server moved ahead to v3Server while offline -> do NOT clobber v3Server.
      games.failPutSave = false;
      games.saves[('pkmn-blue', 'sram')] = v3Server;
      expect(await sync.prepare(), isTrue);
      expect(games.saves[('pkmn-blue', 'sram')], v3Server);
      expect(await sync.file.readAsBytes(), v3Server);
      expect(await sync.conflictBackupFile.readAsBytes(), v2Offline);

      // Case B: Server still matches base (v3Server) on next offline edit -> retry uploads cleanly.
      final v4Offline = utf8.encode('PKMN-BLUE-V4-OFFLINE-TP');
      games.failPutSave = true;
      await sync.file.writeAsBytes(v4Offline);
      await sync.finishFromFile();
      expect(games.saves[('pkmn-blue', 'sram')], v3Server);

      games.failPutSave = false;
      expect(await sync.prepare(), isTrue);
      expect(games.saves[('pkmn-blue', 'sram')], v4Offline);
      expect(await sync.file.readAsBytes(), v4Offline);
    });
  });
}
