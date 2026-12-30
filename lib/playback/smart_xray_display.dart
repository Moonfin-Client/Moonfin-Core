import 'package:server_core/server_core.dart';

/// Smart X-Ray's voice catalogs may use ISO 639-1 or ISO 639-2 codes. The
/// panel compares them against the language the server used for the scene,
/// so normalize both sides the same way the plugin's own web player does.
const _languageAliases = <String, String>{
  'deu': 'de',
  'ger': 'de',
  'fre': 'fr',
  'fra': 'fr',
  'chi': 'zh',
  'zho': 'zh',
  'dut': 'nl',
  'nld': 'nl',
  'cze': 'cs',
  'ces': 'cs',
  'gre': 'el',
  'ell': 'el',
  'eng': 'en',
  'jpn': 'ja',
  'ita': 'it',
  'spa': 'es',
  'por': 'pt',
  'rus': 'ru',
  'kor': 'ko',
  'pol': 'pl',
  'tur': 'tr',
  'hun': 'hu',
  'swe': 'sv',
  'nor': 'no',
  'dan': 'da',
  'fin': 'fi',
};

/// Returns a short language code, or an empty string when the value is not a
/// usable language (for example `und` or `zxx`).
String smartXRayLanguageCode(String? value) {
  if (value == null) return '';
  final lower = value.trim().toLowerCase();
  if (lower.isEmpty) return '';
  final code = lower.split(RegExp(r'[-_]')).first;
  if (!RegExp(r'^[a-z]{2,3}$').hasMatch(code)) return '';
  final normalized = _languageAliases[code] ?? code;
  if (!RegExp(r'^[a-z]{2}$').hasMatch(normalized)) return '';
  if (const {'und', 'mul', 'zxx', 'iv'}.contains(normalized)) return '';
  return normalized;
}

/// All documented original voices. Arrays are authoritative; the singular
/// fields keep older Smart X-Ray servers working.
List<SmartXRayVoice> smartXRayOriginalVoices(SmartXRayEntry entry) {
  final voices = entry.originalVoices.where((voice) => voice.name.isNotEmpty);
  if (voices.isNotEmpty) return _uniqueVoices(voices);
  final fallback = entry.originalVoice.trim();
  if (fallback.isEmpty) return const [];
  return [
    SmartXRayVoice(
      name: fallback,
      original: true,
      source: entry.originalSource.trim(),
    ),
  ];
}

/// Documented dub voices that match the active audio language. The server
/// already scopes `dubVoices` to the active language; the client repeats the
/// filter defensively so a stale or mixed catalog cannot show the wrong dub.
List<SmartXRayVoice> smartXRayDubVoices(
  SmartXRayEntry entry,
  String? activeLanguage,
) {
  final active = smartXRayLanguageCode(activeLanguage);
  if (entry.dubVoices.isNotEmpty) {
    final matching = entry.dubVoices.where((voice) {
      if (voice.name.isEmpty) return false;
      final voiceLanguage = smartXRayLanguageCode(voice.language);
      if (active.isEmpty || voiceLanguage.isEmpty) return true;
      return voiceLanguage == active;
    });
    return _uniqueVoices(matching);
  }
  final fallback = entry.dubVoice.trim();
  if (fallback.isEmpty) return const [];
  return [
    SmartXRayVoice(
      name: fallback,
      language: active,
      source: entry.dubSource.trim(),
    ),
  ];
}

List<SmartXRayVoice> _uniqueVoices(Iterable<SmartXRayVoice> voices) {
  final seen = <String>{};
  final result = <SmartXRayVoice>[];
  for (final voice in voices) {
    final key = [
      voice.name.trim().toLowerCase(),
      smartXRayLanguageCode(voice.language),
      voice.source.trim().toLowerCase(),
      voice.original,
    ].join('\u0001');
    if (seen.add(key)) result.add(voice);
  }
  return result;
}

/// Derived badges that need the whole list, not a single entry.
///
/// Smart X-Ray supplies `actorId`, `characterId` and `twinGroup`; the twin
/// badge comes straight from the server. "Multiple roles" and "multiple
/// actors" are display-only observations about the returned list. They never
/// replace or reinterpret the server's assignment certainty.
class SmartXRaySceneRelations {
  final Set<String> _multiRoleActors;
  final Set<String> _multiActorCharacters;

  const SmartXRaySceneRelations._(
    this._multiRoleActors,
    this._multiActorCharacters,
  );

  factory SmartXRaySceneRelations.fromEntries(List<SmartXRayEntry> entries) {
    final rolesByActor = <String, Set<String>>{};
    final actorsByCharacter = <String, Set<String>>{};
    for (final entry in entries) {
      final roleKey = entry.characterId.isNotEmpty
          ? entry.characterId
          : entry.displayRole;
      if (entry.actorId.isNotEmpty && roleKey.isNotEmpty) {
        (rolesByActor[entry.actorId] ??= <String>{}).add(roleKey);
      }
      final actorKey = entry.actorId.isNotEmpty ? entry.actorId : entry.name;
      if (entry.characterId.isNotEmpty && actorKey.isNotEmpty) {
        (actorsByCharacter[entry.characterId] ??= <String>{}).add(actorKey);
      }
    }
    return SmartXRaySceneRelations._(
      {
        for (final item in rolesByActor.entries)
          if (item.value.length > 1) item.key,
      },
      {
        for (final item in actorsByCharacter.entries)
          if (item.value.length > 1) item.key,
      },
    );
  }

  bool hasMultipleRoles(SmartXRayEntry entry) =>
      entry.actorId.isNotEmpty && _multiRoleActors.contains(entry.actorId);

  bool hasMultipleActors(SmartXRayEntry entry) =>
      entry.characterId.isNotEmpty &&
      _multiActorCharacters.contains(entry.characterId);
}
