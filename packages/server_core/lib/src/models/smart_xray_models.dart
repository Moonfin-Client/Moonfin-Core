// Models for Smart X-Ray's display endpoint. The server emits camelCase
// JSON; every parser here is deliberately tolerant so an older or newer
// plugin version can never break playback.

/// How sure the server is that a performer plays a character.
enum SmartXRayAssignmentCertainty {
  confirmed,
  estimated,

  /// Older servers do not send `assignmentCertainty`.
  unknown,
}

/// One documented voice credit. A character can have several original voices
/// and several dub voices, which is why the API also returns the legacy
/// single-value fields.
class SmartXRayVoice {
  final String name;
  final String language;
  final bool original;
  final String source;

  const SmartXRayVoice({
    required this.name,
    this.language = '',
    this.original = false,
    this.source = '',
  });

  factory SmartXRayVoice.fromJson(Map<String, dynamic> json) => SmartXRayVoice(
    name: _stringValue(json['name']) ?? '',
    language: _stringValue(json['language']) ?? '',
    original: json['original'] == true,
    source: _stringValue(json['source']) ?? '',
  );
}

/// One performer/character entry of the current scene or of the general cast.
class SmartXRayEntry {
  /// Stable role key, also the path segment for the character portrait.
  final String key;
  final String name;
  final String role;

  /// The character this entry belongs to. Several entries can share it when
  /// different performers play the same figure, or when one performer is
  /// credited for several roles.
  final String characterId;
  final String characterName;
  final List<String> characterAliases;
  final String actorId;
  final String? twinGroup;
  final bool masked;
  final SmartXRayAssignmentCertainty assignmentCertainty;

  final String originalVoice;
  final String dubVoice;
  final String originalSource;
  final String dubSource;
  final String source;
  final double? confidence;

  /// Jellyfin person ID for the performer's portrait.
  final String? imageId;

  /// `local`, `tmdb`, or null. Any other value is ignored by the UI.
  final String? characterImageId;

  final List<SmartXRayVoice> originalVoices;
  final List<SmartXRayVoice> dubVoices;

  const SmartXRayEntry({
    required this.key,
    required this.name,
    this.role = '',
    this.characterId = '',
    this.characterName = '',
    this.characterAliases = const [],
    this.actorId = '',
    this.twinGroup,
    this.masked = false,
    this.assignmentCertainty = SmartXRayAssignmentCertainty.unknown,
    this.originalVoice = '',
    this.dubVoice = '',
    this.originalSource = '',
    this.dubSource = '',
    this.source = '',
    this.confidence,
    this.imageId,
    this.characterImageId,
    this.originalVoices = const [],
    this.dubVoices = const [],
  });

  factory SmartXRayEntry.fromJson(Map<String, dynamic> json) {
    final certainty = (_stringValue(json['assignmentCertainty']) ?? '')
        .toLowerCase();
    return SmartXRayEntry(
      key: _stringValue(json['key']) ?? '',
      // Some older payloads call the performer actorName.
      name: _stringValue(json['name']) ?? _stringValue(json['actorName']) ?? '',
      role: _stringValue(json['role']) ?? '',
      characterId: _stringValue(json['characterId']) ?? '',
      characterName: _stringValue(json['characterName']) ?? '',
      characterAliases: _stringList(json['characterAliases']),
      actorId: _stringValue(json['actorId']) ?? '',
      twinGroup: _stringValue(json['twinGroup']),
      masked: json['masked'] == true,
      assignmentCertainty: switch (certainty) {
        'confirmed' => SmartXRayAssignmentCertainty.confirmed,
        'estimated' => SmartXRayAssignmentCertainty.estimated,
        _ => SmartXRayAssignmentCertainty.unknown,
      },
      originalVoice: _stringValue(json['originalVoice']) ?? '',
      dubVoice: _stringValue(json['dubVoice']) ?? '',
      originalSource: _stringValue(json['originalSource']) ?? '',
      dubSource: _stringValue(json['dubSource']) ?? '',
      source: _stringValue(json['source']) ?? '',
      confidence: _doubleValue(json['confidence']),
      imageId: _nonEmpty(json['imageId']),
      characterImageId: _nonEmpty(json['characterImageId']),
      originalVoices: _voiceList(json['originalVoices']),
      dubVoices: _voiceList(json['dubVoices']),
    );
  }

  /// The role shown to the viewer. `role` is the compatibility name and falls
  /// back to the canonical character name.
  String get displayRole => role.isNotEmpty ? role : characterName;

  /// A masked role without an explicit value is an estimate. The top-level
  /// result's `estimated` flag means something else: it marks face-derived
  /// scene presence and must not be folded into this getter.
  bool get assignmentIsEstimated =>
      assignmentCertainty == SmartXRayAssignmentCertainty.estimated ||
      (assignmentCertainty == SmartXRayAssignmentCertainty.unknown && masked);

  /// Whether a character portrait can be requested for this entry.
  bool get hasCharacterPortrait {
    final source = characterImageId;
    return (source == 'local' || source == 'tmdb') &&
        RegExp(r'^[a-zA-Z0-9_-]{1,80}$').hasMatch(key);
  }
}

/// One response of `GET /SmartXRay/Items/{itemId}`.
class SmartXRayResult {
  final String itemId;
  final bool inScene;
  final int? startMs;
  final int? endMs;

  /// Language the server used for the dub voices, as a short code. Absent when
  /// the active audio track has no known language.
  final String? language;
  final String? edition;
  final List<SmartXRayEntry> entries;
  final bool tmdb;

  /// The current scene entries include estimates from face recognition. This
  /// is not the same as [SmartXRayEntry.assignmentIsEstimated].
  final bool estimated;

  const SmartXRayResult({
    required this.itemId,
    required this.inScene,
    this.startMs,
    this.endMs,
    this.language,
    this.edition,
    this.entries = const [],
    this.tmdb = false,
    this.estimated = false,
  });

  factory SmartXRayResult.fromJson(Map<String, dynamic> json) {
    final entries = <SmartXRayEntry>[];
    final rawEntries = json['entries'];
    if (rawEntries is List) {
      for (final raw in rawEntries) {
        if (raw is Map) {
          entries.add(SmartXRayEntry.fromJson(raw.cast<String, dynamic>()));
        }
      }
    }
    return SmartXRayResult(
      itemId: _stringValue(json['itemId']) ?? '',
      inScene: json['inScene'] == true,
      startMs: _intValue(json['startMs']),
      endMs: _intValue(json['endMs']),
      language: _nonEmpty(json['language']),
      edition: _nonEmpty(json['edition']),
      entries: List.unmodifiable(entries),
      tmdb: json['tmdb'] == true,
      estimated: json['estimated'] == true,
    );
  }

  /// Whether the server supplied a usable person-combination interval.
  ///
  /// Smart X-Ray returns these boundaries even when [inScene] is false (for
  /// example, every present person is below the confidence threshold). The
  /// interval is still the reload boundary: at its exclusive end the next
  /// combination begins. [inScene] only says which label the entries deserve.
  bool get hasSceneInterval =>
      startMs != null && endMs != null && endMs! > startMs!;

  /// Smart X-Ray intervals include the start and exclude the end.
  bool containsPosition(int positionMs) =>
      hasSceneInterval && startMs! <= positionMs && positionMs < endMs!;
}

enum SmartXRayErrorKind {
  unauthorized,
  forbidden,
  notFound,
  badRequest,
  conflict,
  server,
  network,
  timeout,
  invalidResponse,
  cancelled,
}

/// A typed failure from the Smart X-Ray plugin. The controller maps
/// [notFound], [unauthorized] and [forbidden] to "not available" so the button
/// can disappear instead of offering a feature the server does not have.
class SmartXRayException implements Exception {
  final SmartXRayErrorKind kind;
  final int? statusCode;

  const SmartXRayException(this.kind, {this.statusCode});

  bool get isUnavailable =>
      kind == SmartXRayErrorKind.notFound ||
      kind == SmartXRayErrorKind.unauthorized ||
      kind == SmartXRayErrorKind.forbidden;

  @override
  String toString() =>
      'SmartXRayException(${kind.name}${statusCode == null ? '' : ', $statusCode'})';
}

List<SmartXRayVoice> _voiceList(dynamic value) {
  if (value is! List) return const [];
  final voices = <SmartXRayVoice>[];
  for (final raw in value) {
    if (raw is Map) {
      final voice = SmartXRayVoice.fromJson(raw.cast<String, dynamic>());
      if (voice.name.isNotEmpty) voices.add(voice);
    }
  }
  return List.unmodifiable(voices);
}

String? _stringValue(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

String? _nonEmpty(dynamic value) {
  final text = _stringValue(value)?.trim();
  return (text == null || text.isEmpty) ? null : text;
}

int? _intValue(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

double? _doubleValue(dynamic value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

List<String> _stringList(dynamic value) {
  if (value is! List) return const [];
  final result = <String>[];
  for (final raw in value) {
    final alias = raw is Map ? _nonEmpty(raw['name']) : _nonEmpty(raw);
    if (alias != null && !result.contains(alias)) result.add(alias);
  }
  return List.unmodifiable(result);
}
