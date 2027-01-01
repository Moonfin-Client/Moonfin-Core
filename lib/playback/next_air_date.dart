import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/models/calendar_entry.dart';
import '../data/models/upcoming_episode_info.dart';
import '../data/services/plugin_sync_service.dart';
import '../data/services/upcoming_episode_service.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';

typedef NextAirDate = ({
  UpcomingEpisodeInfo info,
  String title,
  CalendarEntry? reminder,
});

/// When the episode after [item] airs, for an episode the queue has nothing
/// after. Null when nobody knows, or when it's further off than the very next
/// one.
Future<NextAirDate?> lookUpNextAirDate(
  AggregatedItem item, {
  required MediaServerClient client,
  required UserPreferences prefs,
}) async {
  final seriesId = item.seriesId;
  if (item.type != 'Episode' ||
      seriesId == null ||
      !prefs.get(UserPreferences.showNextAirDate) ||
      !GetIt.instance.isRegistered<UpcomingEpisodeService>()) {
    return null;
  }
  try {
    final series = AggregatedItem(
      id: seriesId,
      serverId: item.serverId,
      rawData: await client.itemsApi.getItem(seriesId, fields: 'ProviderIds'),
    );
    final info = await GetIt.instance<UpcomingEpisodeService>()
        .resolveUpcomingEpisode(
          seriesId: seriesId,
          providerIds: series.providerIds,
        );
    if (info == null ||
        info.hasAired ||
        !info.follows(item.parentIndexNumber, item.indexNumber)) {
      return null;
    }
    final offerReminder =
        PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.calendarReminders) &&
        GetIt.instance.isRegistered<PluginSyncService>() &&
        GetIt.instance<PluginSyncService>().calendarRemindersAvailable;
    return (
      info: info,
      title: info.title == null || info.title == 'TBA'
          ? (item.seriesName ?? series.name)
          : info.title!,
      reminder: offerReminder ? upcomingEpisodeReminder(series, info) : null,
    );
  } catch (e) {
    debugPrint('[NextAirDate] Lookup failed: $e');
    return null;
  }
}
