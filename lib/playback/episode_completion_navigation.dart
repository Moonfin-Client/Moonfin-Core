import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../data/models/aggregated_item.dart';
import '../preference/preference_constants.dart';
import '../ui/navigation/destinations.dart';
import '../util/episode_playability.dart';

bool _navigatedOnEpisodeCompletion = false;

/// Marks that completion navigation is pending for the current pop so covered
/// detail screens skip their `lastPlayed` redirect before a post-frame
/// [navigateAfterPlayerPopped] callback runs.
void markEpisodeCompletionNavigationPending() {
  _navigatedOnEpisodeCompletion = true;
}

/// Returns true once when [exitPlayerRoute] just navigated to the next episode
/// on completion, allowing covered detail screens to skip their own post-exit
/// `lastPlayed` redirect before GoRouter finishes mounting the new route.
bool consumeEpisodeCompletionNavigation() {
  if (!_navigatedOnEpisodeCompletion) return false;
  _navigatedOnEpisodeCompletion = false;
  return true;
}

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
  if (nextItem.id.isEmpty ||
      (nextItem.id == currentItem.id &&
          nextItem.serverId == currentItem.serverId)) {
    return null;
  }
  if (!isEligibleNextEpisodeCandidate(nextItem)) {
    return null;
  }
  return nextItem;
}

/// Returns the first regular-season (`parentIndexNumber != 0`) `seasonId` in
/// [items] matching [seriesId], or null when the queue only contains specials.
String? regularSeasonIdFromQueue(
  Iterable<Object?> items, {
  required String? seriesId,
}) {
  if (seriesId == null || seriesId.isEmpty) return null;
  for (final item in items) {
    if (item is AggregatedItem &&
        item.type == 'Episode' &&
        item.seriesId == seriesId &&
        item.parentIndexNumber != 0 &&
        item.seasonId != null &&
        item.seasonId!.isNotEmpty) {
      return item.seasonId;
    }
  }
  return null;
}

String? _resolveSpecialSeasonContext({
  required GoRouter router,
  required RouteMatchBase? targetMatch,
  required AggregatedItem? finishedEpisode,
  required AggregatedItem nextEpisode,
  required String? fallbackSeasonContext,
}) {
  if (nextEpisode.parentIndexNumber != 0) return null;
  final targetUri = targetMatch is ImperativeRouteMatch
      ? targetMatch.matches.uri
      : router.routerDelegate.currentConfiguration.uri;
  final existingContext = targetUri.queryParameters['seasonContext'];
  final candidateSeason =
      (existingContext != null && existingContext.isNotEmpty)
      ? existingContext
      : (finishedEpisode != null &&
                finishedEpisode.parentIndexNumber != 0 &&
                finishedEpisode.seasonId != null &&
                finishedEpisode.seasonId!.isNotEmpty
            ? finishedEpisode.seasonId
            : fallbackSeasonContext);
  if (candidateSeason != null &&
      candidateSeason.isNotEmpty &&
      candidateSeason != nextEpisode.seasonId) {
    return candidateSeason;
  }
  return null;
}

bool _matchesCompletedEpisodeRoute({
  required GoRouter router,
  required RouteMatchBase? targetMatch,
  required AggregatedItem? finishedEpisode,
}) {
  if (finishedEpisode == null || targetMatch == null) return false;
  if (targetMatch.matchedLocation != Destinations.item(finishedEpisode.id)) {
    return false;
  }
  final targetUri = targetMatch is ImperativeRouteMatch
      ? targetMatch.matches.uri
      : router.routerDelegate.currentConfiguration.uri;
  final routeServerId = targetUri.queryParameters['serverId'];
  if (routeServerId != null &&
      routeServerId.isNotEmpty &&
      finishedEpisode.serverId.isNotEmpty &&
      routeServerId != finishedEpisode.serverId) {
    return false;
  }
  return true;
}

/// Closes the player route and, when [nextEpisode] is non-null, navigates to
/// its details page. If the route uncovered by popping the player is the
/// completed episode's own details page, replaces it so Back returns to the
/// parent screen instead of stacking completed episodes.
///
/// Pass [alreadyPopped] as true when a platform Back action has already removed
/// the player route before this runs, so completion navigation still executes
/// without popping a second route.
void exitPlayerRoute(
  BuildContext context, {
  AggregatedItem? finishedEpisode,
  AggregatedItem? nextEpisode,
  bool alreadyPopped = false,
  String? fallbackSeasonContext,
}) {
  final router = GoRouter.of(context);
  final matches = router.routerDelegate.currentConfiguration.matches;
  final targetMatch = alreadyPopped
      ? _topRouteMatch(matches)
      : _underlyingRouteMatch(matches);
  final replacesCompletedEpisode = _matchesCompletedEpisodeRoute(
    router: router,
    targetMatch: targetMatch,
    finishedEpisode: finishedEpisode,
  );

  final seasonContext = nextEpisode == null
      ? null
      : _resolveSpecialSeasonContext(
          router: router,
          targetMatch: targetMatch,
          finishedEpisode: finishedEpisode,
          nextEpisode: nextEpisode,
          fallbackSeasonContext: fallbackSeasonContext,
        );

  if (nextEpisode != null) {
    _navigatedOnEpisodeCompletion = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigatedOnEpisodeCompletion = false;
    });
  }

  if (!alreadyPopped) {
    if (context.canPop()) {
      context.pop();
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
  if (nextEpisode == null) return;

  final nextRoute = Destinations.item(
    nextEpisode.id,
    serverId: nextEpisode.serverId,
    seasonContext: seasonContext,
  );

  if (replacesCompletedEpisode) {
    router.pushReplacement(nextRoute);
  } else {
    router.push(nextRoute);
  }
}

/// Runs completion navigation after a platform Back pop has settled and
/// [GoRouter] has updated its route list. Skips navigation if the revealed
/// top route no longer matches [expectedUnderlyingPath] (e.g. a notification
/// navigated elsewhere via `router.go`).
void navigateAfterPlayerPopped(
  GoRouter router, {
  required String? expectedUnderlyingPath,
  AggregatedItem? finishedEpisode,
  AggregatedItem? nextEpisode,
  String? fallbackSeasonContext,
}) {
  if (nextEpisode == null) {
    _navigatedOnEpisodeCompletion = false;
    return;
  }
  final matches = router.routerDelegate.currentConfiguration.matches;
  final topMatch = _topRouteMatch(matches);
  if (topMatch?.matchedLocation != expectedUnderlyingPath) {
    _navigatedOnEpisodeCompletion = false;
    return;
  }

  final replacesCompletedEpisode = _matchesCompletedEpisodeRoute(
    router: router,
    targetMatch: topMatch,
    finishedEpisode: finishedEpisode,
  );
  final seasonContext = _resolveSpecialSeasonContext(
    router: router,
    targetMatch: topMatch,
    finishedEpisode: finishedEpisode,
    nextEpisode: nextEpisode,
    fallbackSeasonContext: fallbackSeasonContext,
  );

  _navigatedOnEpisodeCompletion = false;

  final nextRoute = Destinations.item(
    nextEpisode.id,
    serverId: nextEpisode.serverId,
    seasonContext: seasonContext,
  );

  if (replacesCompletedEpisode) {
    router.pushReplacement(nextRoute);
  } else {
    router.push(nextRoute);
  }
}

List<RouteMatchBase> _flattenMatches(List<RouteMatchBase> matches) {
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
  return flat;
}

/// Returns the matched location of the route directly underneath the top-most
/// route (the player), or null if none exists.
String? underlyingPlayerRoutePath(BuildContext context) {
  final matches = GoRouter.of(
    context,
  ).routerDelegate.currentConfiguration.matches;
  return _underlyingRouteMatch(matches)?.matchedLocation;
}

/// Returns the route match directly underneath the top-most route (the player),
/// flattening any enclosing [ShellRouteMatch].
RouteMatchBase? _underlyingRouteMatch(List<RouteMatchBase> matches) {
  final flat = _flattenMatches(matches);
  if (flat.length < 2) return null;
  return flat[flat.length - 2];
}

RouteMatchBase? _topRouteMatch(List<RouteMatchBase> matches) {
  final flat = _flattenMatches(matches);
  if (flat.isEmpty) return null;
  return flat.last;
}
