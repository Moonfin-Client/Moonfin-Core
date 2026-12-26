import 'language_matching.dart';

const _originalLanguagePref = 'originallanguage';

bool isCommentaryAudioStream(Map<String, dynamic> stream) {
  if (stream['IsCommentary'] == true) return true;
  final titleParts = [
    stream['DisplayTitle'] as String?,
    stream['Title'] as String?,
    stream['Name'] as String?,
  ].whereType<String>().map((s) => s.toLowerCase()).join(' ');
  return RegExp(
    r'\b(commentary|director\s*commentary|commentaries|directors\s*commentary)\b',
  ).hasMatch(titleParts);
}

bool isAudioDescriptionAudioStream(Map<String, dynamic> stream) {
  if (stream['IsAudioDescription'] == true) return true;
  final titleParts = [
    stream['DisplayTitle'] as String?,
    stream['Title'] as String?,
    stream['Name'] as String?,
  ].whereType<String>().map((s) => s.toLowerCase()).join(' ');
  return RegExp(
    r'\b(audio\s+description|descriptive\s+audio|visual\s+description|descriptive|description|ad)\b',
  ).hasMatch(titleParts);
}

/// The audio track the file itself plays: the one it flags as default, or its
/// first.
int? fileDefaultAudioIndex(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio');
  final chosen =
      audio.where((s) => s['IsDefault'] == true).firstOrNull ??
      audio.firstOrNull;
  return (chosen?['Index'] as num?)?.toInt();
}

bool matchLang(String? streamLanguage, String target) {
  final targetClean = target.trim();
  final targetLower = targetClean.toLowerCase();
  if (targetClean.isEmpty ||
      targetLower == 'auto' ||
      targetLower == _originalLanguagePref) {
    return false;
  }
  final targetNormalized = normalizeLanguage(targetClean);
  final targetIso3 = toIso3Language(targetNormalized);
  return languageMatchesPreferred(streamLanguage, targetNormalized, targetIso3);
}

/// [serverAudioIndex] is the track the server picked. Callers pass it only when
/// the audio language is left to the server, see [autoServerAudioIndex].
int? computeEffectiveAudioIndex({
  required List<Map<String, dynamic>> audioStreams,
  required String preferredAudioLanguage,
  required String fallbackAudioLanguage,
  required bool preferDefaultAudioTrack,
  required bool preferAudioDescription,
  String? originalLanguage,
  int? explicitAudioIndex,
  int? lastExplicitAudioIndex,
  String? lastExplicitAudioTitle,
  int? serverAudioIndex,
}) {
  final streams = audioStreams.where((s) => s['Type'] == 'Audio').toList();
  if (streams.isEmpty) return null;

  // 1. Explicit selection check
  if (explicitAudioIndex != null) {
    final hasExplicit = streams.any((s) => s['Index'] == explicitAudioIndex);
    if (hasExplicit) return explicitAudioIndex;
  }

  // 2. Filter commentary tracks
  final nonCommentary = streams.where((s) => !isCommentaryAudioStream(s)).toList();
  var candidates = nonCommentary.isNotEmpty ? nonCommentary : streams;

  // 3. Filter audio description tracks if not preferred
  if (!preferAudioDescription) {
    final nonAd = candidates.where((s) => !isAudioDescriptionAudioStream(s)).toList();
    if (nonAd.isNotEmpty) {
      candidates = nonAd;
    }
  }

  // 4. Prefer Default Audio Track
  if (preferDefaultAudioTrack) {
    final defaultTracks = candidates.where((s) => s['IsDefault'] == true).toList();
    if (defaultTracks.isNotEmpty) {
      return _rankAudioCandidates(defaultTracks, preferDefaultAudioTrack, preferAudioDescription)['Index'] as int?;
    }
  }

  final normTitle = lastExplicitAudioTitle?.trim().toLowerCase();

  int? preferRemembered(List<Map<String, dynamic>> matches) {
    // Prefer exact same track index.
    if (lastExplicitAudioIndex != null) {
      final m = matches.firstWhere(
        (s) => s['Index'] == lastExplicitAudioIndex,
        orElse: () => const <String, dynamic>{},
      );
      if (m.isNotEmpty) return m['Index'] as int?;
    }
    // Prefer same track name (handles position shifts).
    if (normTitle != null && normTitle.isNotEmpty) {
      final m = matches.firstWhere(
        (s) => _trackTitle(s)?.trim().toLowerCase() == normTitle,
        orElse: () => const <String, dynamic>{},
      );
      if (m.isNotEmpty) return m['Index'] as int?;
    }
    return _rankAudioCandidates(matches, preferDefaultAudioTrack, preferAudioDescription)['Index'] as int?;
  }

  // 5-6. Match preferred language, then fallback language
  for (final language in [preferredAudioLanguage, fallbackAudioLanguage]) {
    if (language.trim().toLowerCase() == _originalLanguagePref) {
      final originalFlagged = candidates.where((s) => s['IsOriginal'] == true).toList();
      if (originalFlagged.isNotEmpty) return preferRemembered(originalFlagged);
      if (originalLanguage != null && originalLanguage.trim().isNotEmpty) {
        final originalMatches = candidates
            .where((s) => matchLang(s['Language'], originalLanguage))
            .toList();
        if (originalMatches.isNotEmpty) return preferRemembered(originalMatches);
      }
      continue;
    }
    final matches = candidates.where((s) => matchLang(s['Language'], language)).toList();
    if (matches.isNotEmpty) return preferRemembered(matches);
  }

  // 7. The server's pick. Its language is kept when the viewer wants described
  // audio, or when the pick itself was filtered out above.
  final serverTrack = streams
      .where((s) => serverAudioIndex != null && s['Index'] == serverAudioIndex)
      .firstOrNull;
  if (serverTrack != null) {
    final language = serverTrack['Language'] as String? ?? '';
    final sameLanguage = candidates
        .where((s) => matchLang(s['Language'], language))
        .toList();
    if (preferAudioDescription && !isAudioDescriptionAudioStream(serverTrack)) {
      // With no language to go by, any described track will do.
      final untagged = const {'', 'und'}.contains(normalizeLanguage(language));
      final described = (untagged ? candidates : sameLanguage)
          .where(isAudioDescriptionAudioStream)
          .toList();
      if (described.isNotEmpty) return preferRemembered(described);
    }
    if (candidates.contains(serverTrack)) return serverAudioIndex;
    if (sameLanguage.isNotEmpty) return preferRemembered(sameLanguage);
  }

  // 8. Match English fallback
  final englishMatches = candidates.where((s) => matchLang(s['Language'], 'eng')).toList();
  if (englishMatches.isNotEmpty) return preferRemembered(englishMatches);

  // 9. Fall back to default track or first candidate
  return _rankAudioCandidates(candidates, preferDefaultAudioTrack, preferAudioDescription)['Index'] as int?;
}

String? _trackTitle(Map<String, dynamic> stream) {
  final t = stream['Title']?.toString();
  if (t != null && t.isNotEmpty) return t;
  return stream['DisplayTitle']?.toString();
}

Map<String, dynamic> _rankAudioCandidates(
  List<Map<String, dynamic>> candidates,
  bool preferDefaultAudioTrack,
  bool preferAudioDescription,
) {
  if (candidates.length <= 1) return candidates.first;
  final list = List<Map<String, dynamic>>.from(candidates);
  list.sort((a, b) {
    if (preferAudioDescription) {
      final aAd = isAudioDescriptionAudioStream(a);
      final bAd = isAudioDescriptionAudioStream(b);
      if (aAd != bAd) {
        return aAd ? -1 : 1;
      }
    }
    if (preferDefaultAudioTrack) {
      final aDefault = a['IsDefault'] == true;
      final bDefault = b['IsDefault'] == true;
      if (aDefault != bDefault) {
        return aDefault ? -1 : 1;
      }
    }
    // Prefer higher channel count (surround sound)
    final aChannels = a['Channels'] as int? ?? 0;
    final bChannels = b['Channels'] as int? ?? 0;
    if (aChannels != bChannels) {
      return bChannels.compareTo(aChannels);
    }
    // If not preferDefaultAudioTrack, check IsDefault here as a tie-breaker
    if (!preferDefaultAudioTrack) {
      final aDefault = a['IsDefault'] == true;
      final bDefault = b['IsDefault'] == true;
      if (aDefault != bDefault) {
        return aDefault ? -1 : 1;
      }
    }
    // Tie-breaker: original index
    final aIdx = a['Index'] as int? ?? 0;
    final bIdx = b['Index'] as int? ?? 0;
    return aIdx.compareTo(bIdx);
  });
  return list.first;
}
