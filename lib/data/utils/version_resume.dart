import 'package:server_core/server_core.dart';

/// The version of a film with several versions that holds the viewer's
/// unfinished progress.
class VersionResume {
  const VersionResume({required this.itemId, required this.userData});

  /// The id of the version's own item, which is also its media source id.
  final String itemId;

  /// That item's UserData, with the position to resume from.
  final Map<String, dynamic> userData;
}

/// Picks the version to resume from the items that make up a film's versions.
///
/// Servers keep each version as its own item, and progress lands on the item
/// of the version that was played, so the item the page opened on can show
/// nothing while a sibling holds the position. The most recently played
/// version with an unfinished position wins; null when none has one.
VersionResume? pickVersionResume(Iterable<Map<String, dynamic>> versions) {
  VersionResume? best;
  DateTime? bestPlayed;
  for (final version in versions) {
    final id = version['Id']?.toString();
    final userData = version['UserData'];
    if (id == null || id.isEmpty || userData is! Map) continue;
    final ticks = userData['PlaybackPositionTicks'];
    if (ticks is! num || ticks <= 0) continue;
    if (userData['Played'] == true) continue;
    final played = parseServerDate(userData['LastPlayedDate']);
    final newer =
        best == null ||
        (played != null && (bestPlayed == null || played.isAfter(bestPlayed)));
    if (!newer) continue;
    best = VersionResume(
      itemId: id,
      userData: Map<String, dynamic>.from(userData),
    );
    bestPlayed = played;
  }
  return best;
}

/// Copies [opened] with only the progress fields of [version]. The rest of
/// [opened], like IsFavorite and Played, stays the opened item's own. With no
/// [version] the progress is cleared, so the page shows Play, not a position
/// that belongs to another cut. Always a fresh map.
Map<String, dynamic> withVersionProgress(
  Map<String, dynamic>? opened,
  Map<String, dynamic>? version,
) {
  final merged = <String, dynamic>{...?opened};
  if (version == null) {
    merged['PlaybackPositionTicks'] = 0;
    merged.remove('PlayedPercentage');
    return merged;
  }
  for (final key in const [
    'PlaybackPositionTicks',
    'PlayedPercentage',
    'LastPlayedDate',
  ]) {
    if (version.containsKey(key)) {
      merged[key] = version[key];
    } else {
      merged.remove(key);
    }
  }
  return merged;
}

/// The UserData the page should show for a film with several versions.
class VersionProgress {
  const VersionProgress({required this.userData, this.resumeSourceId});

  final Map<String, dynamic> userData;

  /// The version to select by default, set only when no version was picked.
  final String? resumeSourceId;
}

/// Works out the progress for [openedId] given its [versions]' items.
///
/// A picked version other than the opened item always takes its own progress,
/// or none when it has none or is missing from [versions]. With no pick, the
/// latest unfinished version wins. Null when the opened item's own UserData
/// already fits.
VersionProgress? resolveVersionProgress({
  required String openedId,
  required Map<String, dynamic>? openedUserData,
  required List<Map<String, dynamic>> versions,
  String? pickedId,
}) {
  if (pickedId != null) {
    if (pickedId == openedId) return null;
    final picked = pickVersionResume(
      versions.where((v) => v['Id']?.toString() == pickedId),
    );
    return VersionProgress(
      userData: withVersionProgress(openedUserData, picked?.userData),
    );
  }
  final resume = pickVersionResume(versions);
  if (resume == null || resume.itemId == openedId) return null;
  return VersionProgress(
    userData: withVersionProgress(openedUserData, resume.userData),
    resumeSourceId: resume.itemId,
  );
}
