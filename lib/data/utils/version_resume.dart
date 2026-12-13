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
