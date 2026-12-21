import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:server_core/server_core.dart';

import 'game_cores.dart';
import 'game_sram_sync.dart';
import 'game_storage.dart';

/// Libretro subsystem identifier exposed by `mupen64plus_next` for the N64
/// Transfer Pak (`RETRO_GAME_TYPE_TRANSFERPAK`).
const String n64TransferPakSubsystemIdent = 'gb';

/// Core option key and value that plug a virtual Transfer Pak into Player 1
/// in `mupen64plus_next`.
const String n64TransferPakOptionKey = 'mupen64plus-pak1';
const String n64TransferPakOptionValue = 'transfer';

/// Whether [core] is an N64 server core that supports Transfer Pak pairing.
bool supportsTransferPakForCore(String core) =>
    libretroCoreId(core) == 'mupen64plus_next';

/// Whether a game's [core], [title], and [fileName] identify an N64 cartridge
/// title known to support the Nintendo 64 Transfer Pak (64 GB Pack).
///
/// Most N64 games never supported the Transfer Pak, so the UI gates the
/// Transfer Pak controls on this predicate to avoid confusing users on titles
/// like Super Mario 64 or Ocarina of Time. 64DD disk images (`.ndd`) are
/// excluded because `mupen64plus_next`'s `"gb"` subsystem only loads standard
/// N64 cartridge ROMs in its N64 slot.
bool supportsTransferPakForGame({
  required String core,
  required String title,
  String fileName = '',
}) {
  if (!supportsTransferPakForCore(core)) return false;
  if (fileName.trim().toLowerCase().endsWith('.ndd')) return false;
  return _matchTransferPakSpec(title, fileName) != null;
}

/// Whether [raw] (a game title or ROM filename) matches one of the N64 titles
/// that officially supports the Transfer Pak.
bool isTransferPakSupportedN64Title(String raw) =>
    _matchTransferPakSpec(raw, '') != null;

/// Whether a Game Boy / Game Boy Color cartridge is compatible with the given
/// N64 title's Transfer Pak support.
///
/// For N64 games that accept only specific companion cartridges (for example
/// Pokémon Stadium accepting Gen 1 Pokémon cartridges, or Mario Golf N64
/// accepting Mario Golf GBC), incompatible cartridges such as Super Mario Land
/// return `false`. For titles that read arbitrary Game Boy cartridges (such as
/// PD Ultraman Battle Collection 64 and Choro Q 64 2), any cartridge returns
/// `true`.
bool isCompatibleTransferPakCartridge({
  required String n64Title,
  String n64FileName = '',
  required String cartridgeTitle,
  String cartridgeFileName = '',
}) {
  final spec = _matchTransferPakSpec(n64Title, n64FileName);
  if (spec == null) return false;
  return spec.matchesCartridge(
    _normalizeTitle(cartridgeTitle),
    _normalizeTitle(cartridgeFileName),
  );
}

/// Short human-readable summary of the Game Boy / Game Boy Color cartridges
/// supported by an N64 Transfer Pak title, or null if the title accepts any GB
/// cartridge (or is unrecognized).
String? transferPakCompatibilityHint({
  required String n64Title,
  String n64FileName = '',
}) => _matchTransferPakSpec(n64Title, n64FileName)?.compatibilityHint;

class _TransferPakTitleSpec {
  const _TransferPakTitleSpec({
    required this.n64Patterns,
    this.cartridgeMatcher,
    this.preferredCartridgePatterns = const [],
    this.compatibilityHint,
  });

  final List<RegExp> n64Patterns;

  /// Returns whether a normalized GB/GBC `(title, fileName)` is compatible.
  /// When null, any GB/GBC cartridge is accepted.
  final bool Function(String title, String fileName)? cartridgeMatcher;

  /// Optional patterns used to sort preferred cartridges to the top when
  /// [cartridgeMatcher] is null (arbitrary cartridge titles) or multiple
  /// cartridges are shown.
  final List<RegExp> preferredCartridgePatterns;

  final String? compatibilityHint;

  bool matchesN64(String normalized) =>
      normalized.isNotEmpty && n64Patterns.any((p) => p.hasMatch(normalized));

  bool matchesCartridge(String normalizedTitle, String normalizedFileName) {
    final matcher = cartridgeMatcher;
    if (matcher == null) return true;
    return matcher(normalizedTitle, normalizedFileName);
  }

  bool isPreferredCartridge(String normalizedTitle, String normalizedFileName) {
    if (preferredCartridgePatterns.isNotEmpty) {
      return preferredCartridgePatterns.any(
        (p) => p.hasMatch(normalizedTitle) || p.hasMatch(normalizedFileName),
      );
    }
    if (cartridgeMatcher != null) {
      return cartridgeMatcher!(normalizedTitle, normalizedFileName);
    }
    return false;
  }
}

final RegExp _pokemonSeriesPattern = RegExp(
  r'(\bpokemon\b|\bpocket monsters\b|ポケモン|ポケットモンスター)',
);
final RegExp _pokemonSpinoffPattern = RegExp(
  r'(\bpinball\b|\btrading card\b|\btcg\b|\bcard gb\b|\bpuzzle\b|ピンボール|カード|パズル)',
);
final RegExp _pokemonGen1VersionPattern = RegExp(
  r'(\bred\b|\bblue\b|\byellow\b|\bgreen\b|\bpikachu\b|\baka\b|\bao\b|\bmidori\b'
  r'|\brouge\b|\bbleue?\b|\bjaune\b|\brote\b|\bblaue\b|\bgelbe\b'
  r'|\brojo\b|\bazul\b|\bamarillo\b|\brossa\b|\bblu\b|\bgialla\b'
  r'|赤|緑|青|ピカチュウ)',
);
final RegExp _pokemonGen2VersionPattern = RegExp(
  r'(\bgold\b|\bsilver\b|\bcrystal\b|\bkin\b|\bgin\b'
  r'|\bversion or\b|\bedition or\b|\bargent\b|\bcristal\b'
  r'|\bgoldene\b|\bsilberne\b|\bkristall\b'
  r'|\boro\b|\bplata\b|\bargento\b|\bcristallo\b'
  r'|金|銀|クリスタル)',
);

bool _matchesPokemonCartridge(
  String title,
  String fileName, {
  required bool allowGen2,
}) {
  bool check(String s) {
    if (s.isEmpty) return false;
    if (!_pokemonSeriesPattern.hasMatch(s)) return false;
    if (_pokemonSpinoffPattern.hasMatch(s)) return false;
    if (_pokemonGen1VersionPattern.hasMatch(s)) return true;
    if (allowGen2 && _pokemonGen2VersionPattern.hasMatch(s)) return true;
    return false;
  }

  return check(title) || check(fileName);
}

bool Function(String, String) _anyPattern(List<RegExp> patterns) =>
    (title, fileName) =>
        patterns.any((p) => p.hasMatch(title) || p.hasMatch(fileName));

/// Compatibility table for all 17 officially released cartridge-based N64
/// titles that support the Transfer Pak across US, European, and Japanese
/// releases (64DD `.ndd` titles are excluded because `mupen64plus_next`'s
/// `"gb"` subsystem only accepts N64 cartridge ROMs).
///
/// Order matters: more specific titles (such as Pokémon Stadium 2) appear
/// before broader prefixes (such as Pokémon Stadium).
final List<_TransferPakTitleSpec> _transferPakSpecs = <_TransferPakTitleSpec>[
  // Pokémon Stadium 2 (US/EU) / Pocket Monsters Stadium Kin Gin (JP): Gen 1 + 2
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bpokemon stadium 2\b'),
      RegExp(r'\bpocket monsters stadium (kin gin|gold|silver)\b'),
      RegExp(r'ポケモンスタジアム金銀'),
    ],
    cartridgeMatcher: (t, f) =>
        _matchesPokemonCartridge(t, f, allowGen2: true),
    compatibilityHint: 'Pokémon Red, Blue, Yellow, Gold, Silver, or Crystal',
  ),
  // Pokémon Stadium (US/EU) / Pocket Monsters Stadium 1 & 2 (JP): Gen 1 only
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bpokemon stadium\b'),
      RegExp(r'\bpocket monsters stadium\b'),
      RegExp(r'ポケモンスタジアム'),
    ],
    cartridgeMatcher: (t, f) =>
        _matchesPokemonCartridge(t, f, allowGen2: false),
    compatibilityHint: 'Pokémon Red, Blue, or Yellow',
  ),
  // Mario Golf (N64) -> Mario Golf (GBC)
  _TransferPakTitleSpec(
    n64Patterns: [RegExp(r'\bmario golf\b'), RegExp(r'マリオゴルフ')],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bmario golf\b'),
      RegExp(r'マリオゴルフ'),
    ]),
    compatibilityHint: 'Mario Golf (Game Boy Color)',
  ),
  // Mario Tennis (N64) -> Mario Tennis (GBC)
  _TransferPakTitleSpec(
    n64Patterns: [RegExp(r'\bmario tennis\b'), RegExp(r'マリオテニス')],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bmario tennis\b'),
      RegExp(r'マリオテニス'),
    ]),
    compatibilityHint: 'Mario Tennis (Game Boy Color)',
  ),
  // Mickey's Speedway USA (N64) -> Mickey's Speedway USA (GBC)
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bmickeys? speedway usa\b'),
      RegExp(r'\bmickey no racing challenge\b'),
      RegExp(r'ミッキーのレーシングチャレンジ'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bmickeys? speedway usa\b'),
      RegExp(r'\bmickey no racing challenge\b'),
      RegExp(r'ミッキーのレーシングチャレンジ'),
    ]),
    compatibilityHint: "Mickey's Speedway USA (Game Boy Color)",
  ),
  // Perfect Dark (N64) -> Perfect Dark (GBC)
  _TransferPakTitleSpec(
    n64Patterns: [RegExp(r'\bperfect dark\b'), RegExp(r'パーフェクトダーク')],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bperfect dark\b'),
      RegExp(r'パーフェクトダーク'),
    ]),
    compatibilityHint: 'Perfect Dark (Game Boy Color)',
  ),
  // Choro Q 64 2 (JP) -> Choro Q Hyper Customizable GB + generic GB carts
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bchoro ?q 64 (2|ii)\b'),
      RegExp(r'チョロq ?64 ?(2|ii)'),
    ],
    preferredCartridgePatterns: [
      RegExp(r'\bchoro ?q\b'),
      RegExp(r'チョロq'),
    ],
  ),
  // Jikkyō Powerful Pro Yakyū 2000 (JP) -> Power Pro Kun Pocket 2
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bjikkyou? powerful pro yakyuu? 2000\b'),
      RegExp(r'実況パワフルプロ野球2000'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bpower pro kun pocket 2\b'),
      RegExp(r'パワプロクンポケット2'),
    ]),
    compatibilityHint: 'Power Pro Kun Pocket 2',
  ),
  // Jikkyō Powerful Pro Yakyū 6 (JP) -> Power Pro Kun Pocket
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bjikkyou? powerful pro yakyuu? 6\b'),
      RegExp(r'実況パワフルプロ野球6'),
    ],
    cartridgeMatcher: (t, f) {
      final p = RegExp(r'(\bpower pro kun pocket\b|パワプロクンポケット)');
      final p2 = RegExp(r'(\bpower pro kun pocket 2\b|パワプロクンポケット2)');
      return (p.hasMatch(t) && !p2.hasMatch(t)) ||
          (p.hasMatch(f) && !p2.hasMatch(f));
    },
    compatibilityHint: 'Power Pro Kun Pocket',
  ),
  // Nushi Tsuri 64: Shiokaze ni Notte (JP) -> Kawa no Nushi Tsuri 4
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bshiokaze ni notte\b'),
      RegExp(r'潮風にのって'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bkawa no nushi tsuri 4\b'),
      RegExp(r'\blegend of the river king 2\b'),
      RegExp(r'川のぬし釣り4'),
    ]),
    compatibilityHint: 'Kawa no Nushi Tsuri 4',
  ),
  // PD Ultraman Battle Collection 64 (JP) -> accepts arbitrary GB cartridges
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bpd ultraman\b'),
      RegExp(r'\bultraman battle collection\b'),
      RegExp(r'pdウルトラマン'),
    ],
  ),
  // Puyo Puyo~n Party (JP) -> Pocket Puyo Puyo Sun
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bpuyo ?puyo ?n party\b'),
      RegExp(r'ぷよぷよ[〜ー~]?んパーティー'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bpocket puyo ?puyo sun\b'),
      RegExp(r'(ぽけっと|ポケット)ぷよぷよsun'),
    ]),
    compatibilityHint: 'Pocket Puyo Puyo Sun',
  ),
  // Robot Ponkottsu 64 / Robopon 64 (JP) -> Robopon Sun / Star / Moon
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\brobot ponkottsu 64\b'),
      RegExp(r'\brobopon 64\b'),
      RegExp(r'ロボットポンコッツ64'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\brobopon\b'),
      RegExp(r'\brobot ponkottsu\b'),
      RegExp(r'ロボットポンコッツ'),
    ]),
    compatibilityHint: 'Robopon (Sun, Star, or Moon)',
  ),
  // Super B-Daman: Battle Phoenix 64 (JP) -> Super B-Daman: Fighting Phoenix
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bsuper b daman\b'),
      RegExp(r'\bbattle phoenix 64\b'),
      RegExp(r'スーパービーダマン'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bsuper b daman\b'),
      RegExp(r'\bfighting phoenix\b'),
      RegExp(r'スーパービーダマン'),
    ]),
    compatibilityHint: 'Super B-Daman: Fighting Phoenix',
  ),
  // Super Robot Wars 64 / Super Robot Taisen 64 (JP) -> Link Battler
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bsuper robot (taisen|wars) 64\b'),
      RegExp(r'スーパーロボット大戦64'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bsuper robot (taisen|wars) link battler\b'),
      RegExp(r'スーパーロボット大戦リンクバトラー'),
    ]),
    compatibilityHint: 'Super Robot Taisen Link Battler',
  ),
  // Transformers: Beast Wars Metals 64 / Transmetals -> Beast Wars GB
  _TransferPakTitleSpec(
    n64Patterns: [
      RegExp(r'\bbeast wars (metals 64|transmetals)\b'),
      RegExp(r'ビーストウォーズメタルス64'),
    ],
    cartridgeMatcher: _anyPattern([
      RegExp(r'\bbeast wars\b'),
      RegExp(r'ビーストウォーズ'),
    ]),
    compatibilityHint: 'Transformers: Beast Wars (Game Boy)',
  ),
];

_TransferPakTitleSpec? _matchTransferPakSpec(String title, String fileName) {
  final normTitle = _normalizeTitle(title);
  final normFile = _normalizeTitle(fileName);
  for (final spec in _transferPakSpecs) {
    if (spec.matchesN64(normTitle) || spec.matchesN64(normFile)) {
      return spec;
    }
  }
  return null;
}

String _normalizeTitle(String raw) {
  if (raw.isEmpty) return '';
  var s = raw.toLowerCase();
  s = s
      .replaceAll('é', 'e')
      .replaceAll('è', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('ō', 'o')
      .replaceAll('ô', 'o')
      .replaceAll('ū', 'u')
      .replaceAll('û', 'u')
      .replaceAll('ā', 'a')
      .replaceAll('â', 'a')
      .replaceAll('ī', 'i')
      .replaceAll('î', 'i');
  // Strip apostrophes so "Mickey's" and "Mickeys" normalize identically.
  s = s.replaceAll("'", '').replaceAll('\u2019', '');
  // Drop common ROM / archive file extensions at the end of a filename.
  s = s.replaceFirst(RegExp(r'\.(z64|n64|v64|ndd|gb|gbc|zip|7z|rar)$'), '');
  // Turn ASCII punctuation/separators into spaces while keeping letters,
  // digits, and Japanese/CJK characters intact.
  s = s.replaceAll(RegExp(r'[\-_.:;~!/\\()\[\],+&]+'), ' ');
  return s.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// Whether [core] is a Game Boy / Game Boy Color core whose cartridge and
/// battery save can be inserted into an N64 Transfer Pak.
bool isTransferPakCartridgeCore(String core) => core == 'gb';

/// A Game Boy / Game Boy Color cartridge discovered in an accessible game
/// library, preserving the library it lives in so N64 and Game Boy titles in
/// separate libraries can still be paired.
@immutable
class TransferPakCartridgeCandidate {
  const TransferPakCartridgeCandidate({
    required this.libraryId,
    required this.game,
  });

  final String libraryId;
  final GameSummary game;
}

/// A Game Boy / Game Boy Color cartridge paired into Player 1's N64 Transfer
/// Pak for a specific N64 game and the currently signed-in user.
@immutable
class TransferPakPairing {
  const TransferPakPairing({
    required this.libraryId,
    required this.gameId,
    required this.title,
    required this.system,
    required this.fileName,
  });

  factory TransferPakPairing.fromSummary(
    String libraryId,
    GameSummary game,
  ) => TransferPakPairing(
    libraryId: libraryId,
    gameId: game.id,
    title: game.title,
    system: game.system,
    fileName: game.fileName,
  );

  final String libraryId;
  final String gameId;
  final String title;
  final String system;
  final String fileName;

  Map<String, dynamic> toJson() => {
    'libraryId': libraryId,
    'gameId': gameId,
    'title': title,
    'system': system,
    'fileName': fileName,
  };

  static TransferPakPairing? fromJson(Object? decoded) {
    if (decoded is! Map) return null;
    final map = decoded.cast<String, dynamic>();
    final libraryId = (map['libraryId'] as String?)?.trim() ?? '';
    final gameId = (map['gameId'] as String?)?.trim() ?? '';
    if (libraryId.isEmpty || gameId.isEmpty) return null;
    return TransferPakPairing(
      libraryId: libraryId,
      gameId: gameId,
      title: (map['title'] as String?)?.trim() ?? '',
      system: (map['system'] as String?)?.trim() ?? '',
      fileName: (map['fileName'] as String?)?.trim() ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TransferPakPairing &&
      other.libraryId == libraryId &&
      other.gameId == gameId &&
      other.title == title &&
      other.system == system &&
      other.fileName == fileName;

  @override
  int get hashCode => Object.hash(libraryId, gameId, title, system, fileName);
}

/// Persists N64 Transfer Pak pairings per user through Moonbase's authenticated
/// `settings` save slot, and discovers compatible Game Boy / Game Boy Color
/// cartridges in the user's game library.
class TransferPakStore {
  const TransferPakStore._();

  static const _timeout = Duration(seconds: 10);

  /// Moonbase save ID for an N64 game's Transfer Pak pairing. Stored with
  /// `kind: 'settings'`, which Moonbase scopes strictly to the authenticated
  /// user.
  static String saveIdFor(String n64GameId) => 'moonfin-transferpak-$n64GameId';

  /// Loads the current user's paired Game Boy cartridge for [n64GameId], or
  /// null when none is paired (or when the server cannot be reached).
  static Future<TransferPakPairing?> load(
    GamesApi games,
    String n64GameId,
  ) async {
    try {
      final blob = await games
          .getSave(saveIdFor(n64GameId), kind: 'settings')
          .timeout(_timeout);
      if (blob == null || blob.isEmpty) return null;
      final decoded = jsonDecode(utf8.decode(blob));
      return TransferPakPairing.fromJson(decoded);
    } catch (e) {
      debugPrint('[TransferPakStore] load failed for $n64GameId: $e');
      return null;
    }
  }

  /// Stores [pairing] for the current user and [n64GameId]. Passing null clears
  /// the pairing so the Transfer Pak is unplugged.
  static Future<void> save(
    GamesApi games,
    String n64GameId,
    TransferPakPairing? pairing,
  ) async {
    final payload = pairing == null ? '{}' : jsonEncode(pairing.toJson());
    await games
        .putSave(
          saveIdFor(n64GameId),
          utf8.encode(payload),
          kind: 'settings',
        )
        .timeout(_timeout);
  }

  /// Lists Game Boy / Game Boy Color cartridges across accessible game
  /// libraries (starting with [libraryId]) eligible for the Transfer Pak,
  /// keeping each cartridge's own `libraryId` so users who split N64 and Game
  /// Boy titles into separate libraries can pair them seamlessly.
  static Future<List<TransferPakCartridgeCandidate>>
  listCompatibleCartridgeCandidates(
    GamesApi games,
    String libraryId, {
    String? n64Title,
    String? n64FileName,
    bool includeIncompatible = false,
  }) async {
    final libraryIds = <String>[libraryId];
    try {
      final libraries = await games.getLibraries().timeout(_timeout);
      for (final lib in libraries) {
        if (lib.id.isNotEmpty && !libraryIds.contains(lib.id)) {
          libraryIds.add(lib.id);
        }
      }
    } catch (_) {
      // Fall back to the N64 game's own library if listing libraries fails.
    }

    final spec = _matchTransferPakSpec(n64Title ?? '', n64FileName ?? '');
    final seenIds = <String>{};
    final candidates = <TransferPakCartridgeCandidate>[];
    for (final libId in libraryIds) {
      final List<GameSystem> systems;
      try {
        systems = await games.getSystems(libId).timeout(_timeout);
      } catch (_) {
        if (libId == libraryId) rethrow;
        continue;
      }
      final gbSystems = systems
          .where((s) => isTransferPakCartridgeCore(s.core))
          .toList(growable: false);
      for (final system in gbSystems) {
        final List<GameSummary> gamesInSystem;
        try {
          gamesInSystem = await games
              .getGames(libId, system: system.id)
              .timeout(_timeout);
        } catch (_) {
          if (libId == libraryId) rethrow;
          continue;
        }
        for (final game in gamesInSystem) {
          if (!isTransferPakCartridgeCore(game.core) || !seenIds.add(game.id)) {
            continue;
          }
          if (!includeIncompatible &&
              spec != null &&
              !spec.matchesCartridge(
                _normalizeTitle(game.title),
                _normalizeTitle(game.fileName),
              )) {
            continue;
          }
          candidates.add(
            TransferPakCartridgeCandidate(libraryId: libId, game: game),
          );
        }
      }
    }

    candidates.sort((a, b) {
      if (spec != null) {
        final aPref = spec.isPreferredCartridge(
          _normalizeTitle(a.game.title),
          _normalizeTitle(a.game.fileName),
        );
        final bPref = spec.isPreferredCartridge(
          _normalizeTitle(b.game.title),
          _normalizeTitle(b.game.fileName),
        );
        if (aPref != bPref) return aPref ? -1 : 1;
      }
      final aName = (a.game.title.isNotEmpty ? a.game.title : a.game.fileName)
          .toLowerCase();
      final bName = (b.game.title.isNotEmpty ? b.game.title : b.game.fileName)
          .toLowerCase();
      return aName.compareTo(bName);
    });
    return candidates;
  }

  /// Lists Game Boy / Game Boy Color cartridges in [libraryId] (and any other
  /// accessible libraries) eligible for the Transfer Pak.
  ///
  /// When [n64Title] or [n64FileName] identifies a Transfer Pak N64 title with
  /// specific companion cartridges (for example Pokémon Stadium accepting Gen 1
  /// Pokémon games, or Mario Golf N64 accepting Mario Golf GBC), incompatible
  /// cartridges are filtered out unless [includeIncompatible] is true. When
  /// [includeIncompatible] is true, compatible/preferred cartridges are still
  /// sorted to the top.
  static Future<List<GameSummary>> listCompatibleCartridges(
    GamesApi games,
    String libraryId, {
    String? n64Title,
    String? n64FileName,
    bool includeIncompatible = false,
  }) async {
    final candidates = await listCompatibleCartridgeCandidates(
      games,
      libraryId,
      n64Title: n64Title,
      n64FileName: n64FileName,
      includeIncompatible: includeIncompatible,
    );
    return candidates.map((c) => c.game).toList(growable: false);
  }

  /// Returns whether the currently authenticated user has a non-empty battery
  /// save (`sram`) for [gbGameId] on the server or in their user-scoped
  /// Transfer Pak folder.
  static Future<bool> hasUserBatterySave(
    GamesApi games,
    String gbGameId, {
    String? userId,
  }) async {
    try {
      final remote = await games
          .getSave(gbGameId, kind: 'sram')
          .timeout(_timeout);
      if (remote != null && remote.isNotEmpty) return true;
    } catch (_) {
      // Fall through to the user-scoped local Transfer Pak copy when offline.
    }
    try {
      final dir = await GameStorage.transferPakDir(userId);
      final local = File(p.join(dir.path, '${sanitizeDownloadFileName(gbGameId)}.sav'));
      if (await local.exists() && await local.length() > 0) return true;
    } catch (_) {}
    return false;
  }
}

/// Syncs the *same user's* Game Boy battery save (`kind: 'sram'`) into a
/// user-scoped `.sav` file that `mupen64plus_next`'s Transfer Pak reads and
/// writes directly during an N64 session, then pushes any changes (such as
/// Oak's Lab transfers or Game Boy Tower saves) back to Moonbase on exit.
class TransferPakRamSync {
  TransferPakRamSync(this._games, this._gbGameId, Directory transferPakDir)
    : file = File(
        p.join(
          transferPakDir.path,
          '${sanitizeDownloadFileName(_gbGameId)}.sav',
        ),
      ),
      _synced = File(
        p.join(
          transferPakDir.path,
          '${sanitizeDownloadFileName(_gbGameId)}.sav.synced',
        ),
      );

  static Future<TransferPakRamSync?> open(
    GamesApi games,
    String gbGameId, {
    String? userId,
  }) async {
    try {
      final dir = await GameStorage.transferPakDir(userId);
      return TransferPakRamSync(games, gbGameId, dir);
    } catch (_) {
      return null;
    }
  }

  static const _timeout = Duration(seconds: 10);

  /// Waits for any in-flight SRAM upload (from either a Transfer Pak exit or a
  /// direct Game Boy session exit) for [gbGameId] to settle.
  static Future<void> waitForPendingSync(String gbGameId) =>
      GameSramSync.waitForPendingSync(gbGameId);

  final GamesApi _games;
  final String _gbGameId;

  /// The `.sav` path handed to `mupen64plus_next`'s Transfer Pak slot 0.
  final File file;
  final File _synced;

  /// Backup path written if an offline Transfer Pak edit conflicts with a
  /// newer save already uploaded to the server from another session.
  File get conflictBackupFile => File('${file.path}.conflict');

  /// Prepares [file] before launching the N64 core.
  ///
  /// Waits for any pending upload for [_gbGameId] (including direct Game Boy
  /// exits), then pulls the current user's latest Game Boy battery save from
  /// Moonbase (`kind: 'sram'`). Unsynced local Transfer Pak progress is only
  /// retried automatically when the server still matches [_synced] (the base
  /// revision those edits came from); if the server has moved ahead, the
  /// offline copy is preserved at [conflictBackupFile] and the newer server
  /// save is loaded so newer progress is never overwritten silently.
  Future<bool> prepare() async {
    await GameSramSync.waitForPendingSync(_gbGameId);
    try {
      final hasLocal = await file.exists();
      final local = hasLocal ? await file.readAsBytes() : const <int>[];
      final hasUnsyncedLocal =
          local.isNotEmpty && !await _matches(_synced, local);

      final remote = await _games
          .getSave(_gbGameId, kind: 'sram')
          .timeout(_timeout);

      if (hasUnsyncedLocal) {
        final serverAtBase =
            remote == null || remote.isEmpty || await _matches(_synced, remote);
        if (serverAtBase) {
          await _upload(local);
          return true;
        }
        // Server already advanced (e.g. direct Game Boy session synced newer
        // progress while this Transfer Pak edit was offline). Keep a backup
        // of the offline copy and load the newer server save instead of
        // clobbering it.
        await conflictBackupFile.writeAsBytes(local, flush: true);
        await file.writeAsBytes(remote, flush: true);
        await _synced.writeAsBytes(remote, flush: true);
        return true;
      }

      if (remote != null && remote.isNotEmpty) {
        await file.writeAsBytes(remote, flush: true);
        await _synced.writeAsBytes(remote, flush: true);
        return true;
      }
      // If the server has no battery save for this user and there are no
      // unsynced local edits, do not leave a stale file behind.
      if (await file.exists()) {
        await file.delete();
      }
      if (await _synced.exists()) {
        await _synced.delete();
      }
      return false;
    } catch (e) {
      debugPrint('[TransferPakRamSync] $_gbGameId prepare failed: $e');
      return await file.exists() && await file.length() > 0;
    }
  }

  /// Syncs any changes written by `mupen64plus_next` to [file] back to
  /// Moonbase for the same user.
  ///
  /// When [sharedSaveDir] is provided, the upload succeeded, and the shared
  /// `<gbGameId>.srm` matches the exact pre-session synced bytes (proving it
  /// belonged to the same user with no separate unsynced edits), that local
  /// `.srm` is refreshed too so launching the Game Boy title next on this
  /// device sees the updated save immediately.
  Future<void> finishFromFile({Directory? sharedSaveDir}) {
    try {
      if (!file.existsSync()) return Future<void>.value();
      final bytes = file.readAsBytesSync();
      if (bytes.isEmpty) return Future<void>.value();
      final previousSynced = _synced.existsSync()
          ? _synced.readAsBytesSync()
          : null;
      if (previousSynced != null && listEquals(previousSynced, bytes)) {
        return Future<void>.value();
      }
      return GameSramSync.trackPendingSync(
        _gbGameId,
        () => _uploadAndMirror(
          bytes,
          previousSynced: previousSynced,
          sharedSaveDir: sharedSaveDir,
        ),
      );
    } catch (e) {
      debugPrint('[TransferPakRamSync] $_gbGameId finish failed: $e');
      return Future<void>.value();
    }
  }

  Future<void> _uploadAndMirror(
    List<int> bytes, {
    required List<int>? previousSynced,
    Directory? sharedSaveDir,
  }) async {
    try {
      final uploaded = await _upload(bytes);
      if (uploaded && sharedSaveDir != null && previousSynced != null) {
        await _mirrorIfOwned(sharedSaveDir, previousSynced, bytes);
      }
    } catch (e) {
      debugPrint('[TransferPakRamSync] $_gbGameId finish failed: $e');
    }
  }

  Future<bool> _upload(List<int> bytes) async {
    try {
      await _games.putSave(_gbGameId, bytes, kind: 'sram').timeout(_timeout);
      await _synced.writeAsBytes(bytes, flush: true);
      return true;
    } catch (e) {
      debugPrint('[TransferPakRamSync] $_gbGameId upload failed, kept: $e');
      return false;
    }
  }

  Future<void> _mirrorIfOwned(
    Directory sharedSaveDir,
    List<int> previousSynced,
    List<int> updatedBytes,
  ) async {
    try {
      final safeId = sanitizeDownloadFileName(_gbGameId);
      final sharedSrm = File(p.join(sharedSaveDir.path, '$safeId.srm'));
      final sharedSynced = File(
        p.join(sharedSaveDir.path, '$safeId.srm.synced'),
      );
      if (!await sharedSrm.exists()) return;
      if (!await _matches(sharedSrm, previousSynced)) return;
      await sharedSrm.writeAsBytes(updatedBytes, flush: true);
      await sharedSynced.writeAsBytes(updatedBytes, flush: true);
    } catch (e) {
      debugPrint('[TransferPakRamSync] $_gbGameId mirror failed: $e');
    }
  }

  static Future<bool> _matches(File file, List<int> bytes) async =>
      await file.exists() && listEquals(await file.readAsBytes(), bytes);
}
