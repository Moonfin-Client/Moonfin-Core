import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../data/models/aggregated_item.dart';
import '../preference/preference_constants.dart';
import '../ui/navigation/destinations.dart';
import '../util/episode_playability.dart';

/// Returns the next episode to open after [currentItem] finishes playback,
/// or null when the setting is inactive or no distinct next episode exists.
AggregatedItem? resolveEpisodeCompletionTarget({
  required bool autoplayNextEpisode,
  required EpisodeCompletionBehavior behavior,
  required Object? currentItem,
  required Object? nextItem,
  required bool completed,
}) {
  if (!completed) return null;
  if (autoplayNextEpisode) return null;
  if (behavior != EpisodeCompletionBehavior.nextEpisode) return null;
  if (currentItem is! AggregatedItem || currentItem.type != 'Episode') {
    return null;
  }
  if (nextItem is! AggregatedItem || nextItem.type != 'Episode') {
    return null;
  }
  if (nextItem.id.isEmpty || nextItem.id == currentItem.id) {
    return null;
  }
  if (!isEligibleNextEpisodeCandidate(nextItem)) {
    return null;
  }
  return nextItem;
}

/// Closes the player route and, when [nextEpisode] is non-null, navigates to
/// its details page. If the route uncovered by popping the player is the
/// completed episode's own details page, replaces it so Back returns to the
/// parent screen instead of stacking completed episodes.
void exitPlayerRoute(
  BuildContext context, {
  AggregatedItem? finishedEpisode,
  AggregatedItem? nextEpisode,
}) {
  final router = GoRouter.of(context);
  final completedPath = finishedEpisode == null
      ? null
      : Destinations.item(finishedEpisode.id);
  final underlyingPath = _underlyingRoutePath(
    router.routerDelegate.currentConfiguration.matches,
  );
  final replacesCompletedEpisode =
      completedPath != null && underlyingPath == completedPath;

  if (context.canPop()) {
    context.pop();
  } else if (Navigator.of(context).canPop()) {
    Navigator.of(context).pop();
  }
  if (nextEpisode == null) return;

  final nextRoute = Destinations.item(
    nextEpisode.id,
    serverId: nextEpisode.serverId,
  );

  if (replacesCompletedEpisode) {
    router.pushReplacement(nextRoute);
  } else {
    router.push(nextRoute);
  }
}

/// Returns the matched path of the route directly underneath the top-most
/// route (the player), flattening any enclosing [ShellRouteMatch].
String? _underlyingRoutePath(List<RouteMatchBase> matches) {
  final flat = <RouteMatchBase>[];
  void collect(List<RouteMatchBase> list) {
    for (final match in list) {
      if (match is ShellRouteMatch) {
        collect(match.matches);
      } else {
        flat.add(match);
      }
    }
  }

  collect(matches);
  if (flat.length < 2) return null;
  return flat[flat.length - 2].matchedLocation;
}
