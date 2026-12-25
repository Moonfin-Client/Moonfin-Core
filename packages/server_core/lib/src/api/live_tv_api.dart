/// Reads channel groups from the server's supported source.
abstract interface class ChannelGroupApi {
  Future<ChannelGroupLineup> getChannelGroups({String? userId});
}

/// The grouped response is the authoritative channel list, not an optional
/// plugin lookup. Failures must not fetch the same channels a second time.
abstract interface class DirectChannelGroupApi implements ChannelGroupApi {}

class ChannelGroupLineup {
  static const unavailable = ChannelGroupLineup({}, endpointAvailable: false);

  final Map<String, Set<String>> groupsByChannelId;

  /// Channels this viewer can access, or null if Moonbase doesn't provide them.
  final List<Map<String, dynamic>>? channels;

  /// False if unreadable rows were omitted from the supplied channel list.
  final bool channelsComplete;

  /// Whether group membership is uncertain for channels in the lineup.
  final bool partial;

  /// False if the server doesn't support the channel-group endpoint.
  final bool endpointAvailable;

  /// Channel IDs the tuner couldn't match in a partial response.
  final Set<String>? unresolvedChannelIds;

  /// Null means the plugin couldn't check. An empty set means it found no categories.
  final Set<String>? programmeCategories;

  const ChannelGroupLineup(
    this.groupsByChannelId, {
    this.channels,
    this.channelsComplete = true,
    this.partial = false,
    this.endpointAvailable = true,
    this.unresolvedChannelIds,
    this.programmeCategories,
  });

  /// Validates a station's identity and copies metadata the Guide and player use.
  static Map<String, dynamic>? parseChannel(Object? row) {
    if (row is! Map<String, dynamic> ||
        row['Id'] is! String ||
        (row['Id'] as String).isEmpty ||
        row['Name'] is! String) {
      return null;
    }
    final channel = Map<String, dynamic>.of(row);
    if (channel['ChannelNumber'] is! String) channel.remove('ChannelNumber');
    final userData = channel['UserData'];
    if (userData is! Map<String, dynamic>) {
      channel.remove('UserData');
    } else if (userData.containsKey('IsFavorite') && userData['IsFavorite'] is! bool) {
      channel['UserData'] = Map.of(userData)..remove('IsFavorite');
    }
    if (channel['ImageTags'] case Map<String, dynamic> tags) {
      channel['ImageTags'] = {
        for (final entry in tags.entries)
          if (entry.value is String) entry.key: entry.value,
      };
    } else {
      channel.remove('ImageTags');
    }
    return channel;
  }

  static Set<String> groupLabels(Iterable<Object?> values) => {
    for (final value in values)
      if (value is String && value.trim().isNotEmpty) value.trim(),
  };
}

abstract class LiveTvApi {
  Future<Map<String, dynamic>> getChannels({
    int? startIndex,
    int? limit,
    String? sortBy,
    String? sortOrder,
    String? fields,
    bool? enableTotalRecordCount,
    String? userId,
    bool? addCurrentProgram,
  });

  /// A genre flag ([isMovie], [isSeries], [isSports], [isNews], [isKids]) makes
  /// the server return only that genre's programs for the given [channelIds],
  /// so the guide's category chips can walk the lineup in large batches
  /// without pulling every program. Omitting [channelIds] searches every
  /// channel; the guide does not use that form.
  Future<Map<String, dynamic>> getGuide({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? channelIds,
    bool? isMovie,
    bool? isSeries,
    bool? isSports,
    bool? isNews,
    bool? isKids,
    String? fields,
    bool? enableTotalRecordCount,
    bool? enableImages,
    bool? enableUserData,
    String? userId,
  });

  /// [isAiring] has to be true for the server to recommend anything. Without
  /// it the endpoint falls back to a plain guide listing sorted by start date,
  /// which is neither filtered to what is on right now nor ranked.
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  });

  /// A single program, images enabled. [getGuide] disables images for its
  /// whole batch to keep the payload small (issue #666), which also means a
  /// program's own `ImageTags` never comes back from it even when the server
  /// has one on file — this is the only call that can see it.
  Future<Map<String, dynamic>> getProgram(String programId, {String? userId});

  Future<Map<String, dynamic>> getRecordings({
    int? limit,
    String? fields,
    bool? enableImages,
    bool? isSeries,
    bool? isMovie,
    bool? isSports,
    bool? isKids,
    bool? isInProgress,
  });

  Future<Map<String, dynamic>> getTimers();

  Future<Map<String, dynamic>> getSeriesTimers();

  Future<void> createTimer(String programId);

  /// Records every showing of a program's series, not just this one.
  /// [settings] replaces fields of the server's defaults for the new rule,
  /// such as `RecordNewOnly`.
  Future<void> createSeriesTimer(
    String programId, {
    Map<String, dynamic>? settings,
  });

  Future<Map<String, dynamic>> getSeriesTimer(String seriesTimerId);

  /// The server replaces every field of the rule with [seriesTimer], so pass
  /// the whole rule from [getSeriesTimer] with only the changed fields altered.
  Future<void> updateSeriesTimer(
    String seriesTimerId,
    Map<String, dynamic> seriesTimer,
  );

  Future<void> cancelTimer(String timerId);

  Future<void> cancelSeriesTimer(String seriesTimerId);
}
