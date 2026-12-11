// Models for the Moonbase plugin retro-games (EmulatorJS) API.
// The plugin emits camelCase JSON (System.Text.Json [JsonPropertyName]).

/// A download target must be a single path segment. The server names these
/// files, so a traversal or absolute path here means the server is hostile or
/// compromised — reject rather than sanitize, matching the same decision made
/// for `game_id` in the native host's `lh_load`.
String sanitizeDownloadFileName(String raw) {
  final name = raw.trim();
  if (name.isEmpty || name == '.' || name == '..') {
    throw FormatException('Unusable download file name: "$raw"');
  }
  if (name.contains('/') || name.contains('\\') || name.contains('\u0000')) {
    throw FormatException(
        'Download file name must be a single segment: "$raw"');
  }
  return name;
}

class GameLibrary {
  final String id;
  final String name;

  const GameLibrary({required this.id, required this.name});

  factory GameLibrary.fromJson(Map<String, dynamic> json) => GameLibrary(
        id: (json['id'] as String?) ?? '',
        name: (json['name'] as String?) ?? 'Games',
      );
}

class GameSystem {
  final String id;
  final String name;
  final String core;
  final int gameCount;
  final GameSystemPreviewArtwork? previewArtwork;

  const GameSystem({
    required this.id,
    required this.name,
    required this.core,
    required this.gameCount,
    this.previewArtwork,
  });

  factory GameSystem.fromJson(Map<String, dynamic> json) => GameSystem(
    id: (json['id'] as String?) ?? '',
    name: (json['name'] as String?) ?? '',
    core: (json['core'] as String?) ?? '',
    gameCount: _intValue(json['gameCount']) ?? 0,
    previewArtwork: json['previewArtwork'] is Map
        ? GameSystemPreviewArtwork.fromJson(
            (json['previewArtwork'] as Map).cast<String, dynamic>(),
          )
        : null,
  );
}

/// Additive retro-artwork protocol support advertised by a Moonfin plugin.
/// A missing or malformed capability response is treated as protocol 1.
class GameArtworkCapabilities {
  final int protocolVersion;
  final bool manifest;
  final bool versionedAssets;
  final bool priorityHints;
  final bool systemPreviews;

  /// Protocol 3: descriptors carry artwork width/height.
  final bool dimensions;

  const GameArtworkCapabilities({
    this.protocolVersion = 1,
    this.manifest = false,
    this.versionedAssets = false,
    this.priorityHints = false,
    this.systemPreviews = false,
    this.dimensions = false,
  });

  bool get supportsManifest => protocolVersion >= 2 && manifest;
  bool get supportsVersionedAssets => protocolVersion >= 2 && versionedAssets;
  bool get supportsPriorityHints => protocolVersion >= 2 && priorityHints;
  bool get supportsSystemPreviews => protocolVersion >= 2 && systemPreviews;
  bool get supportsDimensions => protocolVersion >= 3 && dimensions;

  factory GameArtworkCapabilities.fromJson(Map<String, dynamic> json) =>
      GameArtworkCapabilities(
        protocolVersion: _intValue(json['protocolVersion']) ?? 1,
        manifest: json['manifest'] is bool ? json['manifest'] as bool : false,
        versionedAssets: json['versionedAssets'] is bool
            ? json['versionedAssets'] as bool
            : false,
        priorityHints: json['priorityHints'] is bool
            ? json['priorityHints'] as bool
            : false,
        systemPreviews: json['systemPreviews'] is bool
            ? json['systemPreviews'] as bool
            : false,
        dimensions: json['dimensions'] is bool
            ? json['dimensions'] as bool
            : false,
      );
}

/// State and version of one server-owned game artwork artifact.
class GameArtworkDescriptor {
  final String state;
  final String? url;
  final String? revision;
  final int? retryAfterSeconds;
  final int? refreshAfterSeconds;

  /// Source artwork size; use for shape only, the served thumbnail may be smaller.
  final int? width;
  final int? height;

  const GameArtworkDescriptor({
    required this.state,
    this.url,
    this.revision,
    this.retryAfterSeconds,
    this.refreshAfterSeconds,
    this.width,
    this.height,
  });

  double? get aspectRatio {
    final w = width;
    final h = height;
    if (w == null || h == null || w <= 0 || h <= 0) return null;
    return w / h;
  }

  bool get isRenderable =>
      (state == 'thumbnailReady' || state == 'originalReady') &&
      url != null &&
      url!.isNotEmpty;

  factory GameArtworkDescriptor.fromJson(Map<String, dynamic> json) =>
      GameArtworkDescriptor(
        state: _stringValue(json['state']) ?? '',
        url: _stringValue(json['url']),
        revision: _stringValue(json['revision']),
        retryAfterSeconds: _intValue(json['retryAfterSeconds']),
        refreshAfterSeconds: _intValue(json['refreshAfterSeconds']),
        width: _intValue(json['width']),
        height: _intValue(json['height']),
      );
}

/// One game's artwork entry in a system-scoped manifest.
class GameArtworkManifestEntry {
  final String gameId;
  final Map<String, GameArtworkDescriptor> artwork;

  const GameArtworkManifestEntry({required this.gameId, required this.artwork});

  factory GameArtworkManifestEntry.fromJson(Map<String, dynamic> json) =>
      GameArtworkManifestEntry(
        gameId: _stringValue(json['gameId']) ?? '',
        artwork: _artworkByRole(json['artwork']),
      );
}

/// Current artwork state for one system and one externally visible generation.
class GameArtworkManifest {
  final String generation;
  final List<GameArtworkManifestEntry> entries;

  const GameArtworkManifest({required this.generation, required this.entries});

  factory GameArtworkManifest.fromJson(
    Map<String, dynamic> json,
  ) => GameArtworkManifest(
    generation: _stringValue(json['generation']) ?? '',
    entries: (_listValue(json['entries']) ?? const [])
        .whereType<Map>()
        .map(
          (entry) =>
              GameArtworkManifestEntry.fromJson(entry.cast<String, dynamic>()),
        )
        .toList(growable: false),
  );
}

/// Ordered client hint that promotes existing server artwork work.
class GameArtworkPriorityRequest {
  final String systemId;
  final String knownGeneration;
  final List<GameArtworkPriorityItem> items;

  const GameArtworkPriorityRequest({
    required this.systemId,
    required this.knownGeneration,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
    'systemId': systemId,
    'knownGeneration': knownGeneration,
    'items': items.map((item) => item.toJson()).toList(growable: false),
  };
}

/// One ordered game and its ordered semantic artwork roles in a priority hint.
class GameArtworkPriorityItem {
  final String gameId;
  final List<String> roles;

  const GameArtworkPriorityItem({required this.gameId, required this.roles});

  Map<String, dynamic> toJson() => {'gameId': gameId, 'roles': roles};
}

/// One ordered panel in a server-selected system preview.
class GameSystemPreviewPanel {
  final String gameId;
  final GameArtworkDescriptor artwork;

  const GameSystemPreviewPanel({required this.gameId, required this.artwork});

  factory GameSystemPreviewPanel.fromJson(Map<String, dynamic> json) =>
      GameSystemPreviewPanel(
        gameId: _stringValue(json['gameId']) ?? '',
        artwork: json['artwork'] is Map
            ? GameArtworkDescriptor.fromJson(
                (json['artwork'] as Map).cast<String, dynamic>(),
              )
            : const GameArtworkDescriptor(state: ''),
      );
}

/// Stable server-selected artwork panels for a system card.
class GameSystemPreviewArtwork {
  final String selectionGeneration;
  final List<GameSystemPreviewPanel> panels;

  const GameSystemPreviewArtwork({
    required this.selectionGeneration,
    required this.panels,
  });

  factory GameSystemPreviewArtwork.fromJson(
    Map<String, dynamic> json,
  ) => GameSystemPreviewArtwork(
    selectionGeneration: _stringValue(json['selectionGeneration']) ?? '',
    panels: (_listValue(json['panels']) ?? const [])
        .whereType<Map>()
        .map(
          (panel) =>
              GameSystemPreviewPanel.fromJson(panel.cast<String, dynamic>()),
        )
        .toList(growable: false),
  );
}

String? _stringValue(Object? value) => value is String ? value : null;

int? _intValue(Object? value) =>
    value is num && value.isFinite ? value.toInt() : null;

List? _listValue(Object? value) => value is List ? value : null;

Map<String, GameArtworkDescriptor> _artworkByRole(Object? value) {
  if (value is! Map) return const {};
  final artwork = <String, GameArtworkDescriptor>{};
  for (final entry in value.entries) {
    if (entry.key is String && entry.value is Map) {
      artwork[entry.key as String] = GameArtworkDescriptor.fromJson(
        (entry.value as Map).cast<String, dynamic>(),
      );
    }
  }
  return artwork;
}

class GameSummary {
  final String id;
  final String title;
  final String system;
  final String core;
  final String fileName;

  const GameSummary({
    required this.id,
    required this.title,
    required this.system,
    required this.core,
    required this.fileName,
  });

  factory GameSummary.fromJson(Map<String, dynamic> json) => GameSummary(
        id: (json['id'] as String?) ?? '',
        title: (json['title'] as String?) ?? '',
        system: (json['system'] as String?) ?? '',
        core: (json['core'] as String?) ?? '',
        fileName: (json['fileName'] as String?) ?? '',
      );
}

/// A game in a library's Recently Added or Recently Released home row.
class RecentGame extends GameSummary {
  final int? year;
  final String? overview;
  final GameArtworkDescriptor? boxart;

  const RecentGame({
    required super.id,
    required super.title,
    required super.system,
    required super.core,
    required super.fileName,
    this.year,
    this.overview,
    this.boxart,
  });

  factory RecentGame.fromJson(Map<String, dynamic> json) {
    final boxart = json['boxart'];
    return RecentGame(
      id: (json['id'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      system: (json['system'] as String?) ?? '',
      core: (json['core'] as String?) ?? '',
      fileName: (json['fileName'] as String?) ?? '',
      year: _intValue(json['year']),
      overview: _stringValue(json['overview']),
      boxart: boxart is Map
          ? GameArtworkDescriptor.fromJson(boxart.cast<String, dynamic>())
          : null,
    );
  }
}

class GameBios {
  final String id;
  final String fileName;
  final int sizeBytes;

  const GameBios({
    required this.id,
    required this.fileName,
    required this.sizeBytes,
  });

  factory GameBios.fromJson(Map<String, dynamic> json) => GameBios(
        id: (json['id'] as String?) ?? '',
        fileName: (json['fileName'] as String?) ?? '',
        sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
      );
}

class GameDetail {
  final String id;
  final String title;
  final String system;
  final String core;

  /// Server-selected core for this game before any per-user override is applied.
  /// Present for arcade games when the server has compatibility data.
  final String? recommendedCore;

  /// Compatible arcade cores the user may select. Empty on servers that do not
  /// expose alternate-core support, and for non-arcade games.
  final List<String> availableCores;

  /// Whether the server explicitly advertised core-override support for this
  /// detail response. Older plugins omit [availableCores], while a supporting
  /// server can legitimately supply an empty list for a non-arcade game.
  final bool? _coreOverridesAdvertised;

  bool get supportsCoreOverrides =>
      _coreOverridesAdvertised ?? availableCores.isNotEmpty;

  /// The server explicitly supports a per-game player choice between the
  /// native libretro host and EmulatorJS. This is unrelated to the arcade-only
  /// [availableCores] response field.
  final bool supportsBackendOverrides;

  /// The current user's explicit core choice, or null when following the
  /// server recommendation.
  final String? userCoreOverride;

  /// Explicit player backend selection. `emulatorjs` forces the WebView even
  /// when a native libretro core is available, and `stream` streams a RomM
  /// game from RomM's emulator containers; null follows normal routing.
  final String? userBackendOverride;

  /// Set when this RomM game can stream from RomM's emulator containers for
  /// the signed-in user, or when they must link RomM again to stream it.
  final GameStreamOffer? stream;

  /// Server-provided explanation for why [recommendedCore] (or the sole
  /// available core) was chosen, e.g. "Validated against both installed
  /// FBNeo and MAME DATs; FBNeo is preferred." Null when the server has no
  /// compatibility data or doesn't expose this field.
  final String? coreCompatibilityReason;
  final String fileName;
  final int sizeBytes;
  final List<GameBios> bios;

  // Optional libretro-database metadata; any field may be null (coverage is uneven).
  final String? genre;
  final String? developer;
  final String? publisher;
  final String? franchise;
  final String? region;
  final int? year;
  final int? players;
  final String? overview;
  final double? rating;

  const GameDetail({
    required this.id,
    required this.title,
    required this.system,
    required this.core,
    required this.fileName,
    required this.sizeBytes,
    required this.bios,
    this.recommendedCore,
    this.availableCores = const [],
    bool? supportsCoreOverrides,
    this.supportsBackendOverrides = false,
    this.userCoreOverride,
    this.userBackendOverride,
    this.stream,
    this.coreCompatibilityReason,
    this.genre,
    this.developer,
    this.publisher,
    this.franchise,
    this.region,
    this.year,
    this.players,
    this.overview,
    this.rating,
  }) : _coreOverridesAdvertised = supportsCoreOverrides;

  factory GameDetail.fromJson(Map<String, dynamic> json) => GameDetail(
    id: (json['id'] as String?) ?? '',
    title: (json['title'] as String?) ?? '',
    system: (json['system'] as String?) ?? '',
    core: (json['core'] as String?) ?? '',
    recommendedCore: json['recommendedCore'] as String?,
    availableCores: ((json['availableCores'] as List?) ?? const [])
        .whereType<String>()
        .toList(growable: false),
    supportsCoreOverrides: json.containsKey('availableCores'),
    supportsBackendOverrides: json['backendOverrideSupported'] is bool
        ? json['backendOverrideSupported'] as bool
        : false,
    userCoreOverride: json['userCoreOverride'] as String?,
    userBackendOverride: json['userBackendOverride'] as String?,
    stream: json['stream'] is Map
        ? GameStreamOffer.fromJson((json['stream'] as Map).cast<String, dynamic>())
        : null,
    coreCompatibilityReason: json['coreCompatibilityReason'] as String?,
    fileName: (json['fileName'] as String?) ?? '',
    sizeBytes: (json['sizeBytes'] as num?)?.toInt() ?? 0,
    bios: ((json['bios'] as List?) ?? const [])
        .whereType<Map>()
        .map((m) => GameBios.fromJson(m.cast<String, dynamic>()))
        .toList(growable: false),
    genre: json['genre'] as String?,
    developer: json['developer'] as String?,
    publisher: json['publisher'] as String?,
    franchise: json['franchise'] as String?,
    region: json['region'] as String?,
    year: (json['year'] as num?)?.toInt(),
    players: (json['players'] as num?)?.toInt(),
    overview: json['overview'] as String?,
    rating: (json['rating'] as num?)?.toDouble(),
  );
}

/// A RomM game's `stream` field: it can stream from one of RomM's emulator
/// containers ([label] is RomM's play button text, like "DuckStation"), or the
/// user's RomM link predates streaming and must be made again.
class GameStreamOffer {
  final String? label;
  final bool needsRelink;

  /// A stream of this game starts on old progress: a state RomM resumes as it
  /// is, or a save archive it restores. Continue is the play action then.
  final bool hasSave;

  const GameStreamOffer({
    this.label,
    this.needsRelink = false,
    this.hasSave = false,
  });

  /// The game streams for this user now.
  bool get available => label != null && !needsRelink;

  factory GameStreamOffer.fromJson(Map<String, dynamic> json) => GameStreamOffer(
    label: _stringValue(json['label']),
    needsRelink: json['needsRelink'] == true,
    hasSave: json['hasSave'] == true,
  );
}

/// A stream RomM started. [sessionId] goes back on every later call.
class GameStreamSession {
  final String sessionId;
  final String label;

  const GameStreamSession({required this.sessionId, required this.label});

  factory GameStreamSession.fromJson(Map<String, dynamic> json) => GameStreamSession(
    sessionId: _stringValue(json['sessionId']) ?? '',
    label: _stringValue(json['label']) ?? '',
  );
}

/// Where a stream is: `starting` (with an optional [phase] such as unpacking),
/// `ready` with the [roomUrl] to open, or `ended`.
class GameStreamState {
  final String state;
  final String? phase;
  final String? roomUrl;

  const GameStreamState({required this.state, this.phase, this.roomUrl});

  bool get isReady => state == 'ready' && (roomUrl?.isNotEmpty ?? false);
  bool get hasEnded => state == 'ended';

  factory GameStreamState.fromJson(Map<String, dynamic> json) => GameStreamState(
    state: _stringValue(json['state']) ?? 'starting',
    phase: _stringValue(json['phase']),
    roomUrl: _stringValue(json['roomUrl']),
  );
}

/// Why the server couldn't start or keep a stream: `busy`, `alreadyPlaying`,
/// `needsRelink`, `notLinked`, `unavailable`, `needsCardImport` or
/// `unreachable`. [romName] names the game holding the container, when known.
class GameStreamException implements Exception {
  final String error;
  final String? romName;

  const GameStreamException(this.error, {this.romName});

  @override
  String toString() => 'GameStreamException($error)';
}

/// The signed-in user's RomM link, from /Moonfin/Games/Romm/Account.
class RommAccount {
  /// False when the server has no RomM library to link to.
  final bool available;
  final bool linked;
  final String? username;

  /// The code waiting for approval in RomM, while a link is in progress.
  final RommLinkCode? pending;

  /// `expired`, `denied` or `unreachable`, set on the answer right after it
  /// happened.
  final String? error;

  const RommAccount({
    required this.available,
    required this.linked,
    this.username,
    this.pending,
    this.error,
  });

  static const unavailable = RommAccount(available: false, linked: false);

  factory RommAccount.fromJson(Map<String, dynamic> json) => RommAccount(
    available: json['available'] == true,
    linked: json['linked'] == true,
    username: _stringValue(json['username']),
    pending: json['pending'] is Map
        ? RommLinkCode.fromJson((json['pending'] as Map).cast<String, dynamic>())
        : null,
    error: _stringValue(json['error']),
  );
}

class RommLinkCode {
  final String userCode;
  final String verificationUrl;

  /// [verificationUrl] with the code filled in, for a QR or a link.
  final String verificationUrlComplete;
  final int intervalSeconds;

  const RommLinkCode({
    required this.userCode,
    required this.verificationUrl,
    required this.verificationUrlComplete,
    required this.intervalSeconds,
  });

  factory RommLinkCode.fromJson(Map<String, dynamic> json) {
    final url = _stringValue(json['verificationUrl']) ?? '';
    return RommLinkCode(
      userCode: _stringValue(json['userCode']) ?? '',
      verificationUrl: url,
      verificationUrlComplete:
          _stringValue(json['verificationUrlComplete']) ?? url,
      intervalSeconds: _intValue(json['intervalSeconds']) ?? 5,
    );
  }
}
