import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart' show blurredImageSize;

import '../data/models/aggregated_item.dart';
import '../preference/user_preferences.dart';

/// The size a hidden still is asked for. Stretched over a card, a picture this
/// small reads as a blur and costs a TV nothing to draw. Silo can't resize, so
/// its cards show their placeholder instead.
const spoilerStillSize = blurredImageSize;

/// Whether [item] is an episode the viewer hasn't watched and asked not to
/// have given away. Kids Mode has its own rules for both halves.
bool hidesEpisodeSpoilers(AggregatedItem item, [UserPreferences? prefs]) {
  if (item.type != 'Episode' || item.isPlayed) return false;
  if (prefs == null) {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserPreferences>()) return false;
    prefs = getIt<UserPreferences>();
  }
  return prefs.get(UserPreferences.hideUnwatchedEpisodeSpoilers) &&
      !prefs.get(UserPreferences.kidsModeEnabled);
}

/// The width or height to ask for one of [item]'s own pictures at, [size]
/// unless it has to stay blurred.
T stillSize<T extends int?>(AggregatedItem item, T size) =>
    hidesEpisodeSpoilers(item) ? spoilerStillSize as T : size;
