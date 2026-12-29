part of '../item_detail_screen.dart';

/// Fetches a series' episodes, flipping connectivity offline and retrying
/// against the offline catalog if the active server cannot be reached.
@visibleForTesting
Future<Map<String, dynamic>> fetchEpisodesOrOfflineFallback(
  MediaServerClient client,
  String seriesId, {
  String? fields,
}) async {
  try {
    return await client.itemsApi.getEpisodes(seriesId, fields: fields);
  } catch (e) {
    if (!isServerUnreachableError(e)) rethrow;
    final getIt = GetIt.instance;
    if (getIt.isRegistered<ConnectivityService>()) {
      final connectivity = getIt<ConnectivityService>();
      if (connectivity.canReachServer) {
        connectivity.reportServerUnanswered();
        if (!connectivity.canReachServer) {
          return client.itemsApi.getEpisodes(seriesId, fields: fields);
        }
      }
    }
    rethrow;
  }
}

/// One picker from [DetailActionButtonsState.trackChoices]: which it is, and
/// the track or version it's set to.
@immutable
class DetailTrackChoice {
  final DetailButton kind;
  final String current;

  const DetailTrackChoice(this.kind, this.current);
}

Map<String, dynamic>? selectedMediaSourceForItem(
  AggregatedItem item,
  String? selectedMediaSourceId,
) {
  if (item.mediaSources.isEmpty) {
    return null;
  }
  if (selectedMediaSourceId == null || selectedMediaSourceId.isEmpty) {
    return item.mediaSources.first;
  }
  for (final source in item.mediaSources) {
    final id = source['Id']?.toString();
    if (id == selectedMediaSourceId) {
      return source;
    }
  }
  return item.mediaSources.first;
}

List<Map<String, dynamic>> mediaStreamsForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource,
) {
  final rawStreams = mediaSource?['MediaStreams'];
  if (rawStreams is List) {
    final parsed = rawStreams
        .whereType<Map>()
        .map((e) => e.cast<String, dynamic>())
        .toList(growable: false);
    if (parsed.isNotEmpty) {
      return parsed;
    }
  }
  return item.mediaStreams;
}

bool _allowDolbyVisionProfile7ElDirectPlay(UserPreferences prefs) {
  return KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
    behavior: prefs.get(UserPreferences.dolbyVisionProfile7DirectPlayBehavior),
    hasHardwareDolbyVisionDecoder: PlatformDetection.supportsHevcDolbyVision,
    hasDoviCompat: PlatformDetection.isAndroid,
  );
}

bool _shouldPromptDolbyVisionDirectPlayStartupFailure(
  PlaybackStartupFailureContext failure,
  UserPreferences prefs,
) {
  if (failure.resolution.playMethod == StreamPlayMethod.transcode) {
    return false;
  }
  if (!_allowDolbyVisionProfile7ElDirectPlay(prefs)) {
    return false;
  }
  return failure.resolution.mediaStreams.any(
    HdrStreamCapability.isDolbyVisionVideoStream,
  );
}

Future<PlaybackStartupRecoveryDecision>
_showDolbyVisionDirectPlayStartupFailureDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  final retryWithTranscode = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog.adaptive(
        title: Text(l10n.dolbyVisionDirectPlayFailedTitle),
        content: Text(l10n.dolbyVisionDirectPlayFailedMessage),
        actions: [
          FocusableButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FocusableButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.retryWithTranscode),
          ),
        ],
      );
    },
  );

  if (retryWithTranscode == true) {
    return PlaybackStartupRecoveryDecision.retryWithTranscode;
  }
  return PlaybackStartupRecoveryDecision.abortPlayback;
}

Future<bool> _runWithDolbyVisionStartupFallbackPrompt(
  BuildContext context,
  PlaybackManager manager,
  Future<void> Function() playAction,
) async {
  final prefs = GetIt.instance<UserPreferences>();

  manager.setStartupRecoveryDecider((failure) async {
    if (!_shouldPromptDolbyVisionDirectPlayStartupFailure(failure, prefs)) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    if (!context.mounted) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    return _showDolbyVisionDirectPlayStartupFailureDecisionDialog(context);
  });

  try {
    await playAction();
    return true;
  } on PlaybackStartupRecoveryAbortedException {
    return false;
  } finally {
    manager.setStartupRecoveryDecider(null);
  }
}

({bool needsFallback, bool hasUnsupportedProfile}) _analyzeDolbyVisionQueue(
  List<AggregatedItem> queue, {
  String? mediaSourceId,
  bool allowDolbyVisionProfile7ElDirectPlay = false,
}) {
  var needsFallback = false;
  var hasUnsupportedProfile = false;

  for (final item in queue) {
    final selectedSource = selectedMediaSourceForItem(item, mediaSourceId);
    final streams = mediaStreamsForItem(item, selectedSource);
    for (final stream in streams) {
      if (!needsFallback &&
          HdrStreamCapability.needsDolbyVisionFallback(stream)) {
        needsFallback = true;
      }
      if (!hasUnsupportedProfile &&
          HdrStreamCapability.streamNeedsDolbyVisionProfileTranscode(
            stream,
            allowDolbyVisionProfile7ElDirectPlay:
                allowDolbyVisionProfile7ElDirectPlay,
          )) {
        hasUnsupportedProfile = true;
      }
      if (needsFallback && hasUnsupportedProfile) {
        return (needsFallback: true, hasUnsupportedProfile: true);
      }
    }
  }

  return (
    needsFallback: needsFallback,
    hasUnsupportedProfile: hasUnsupportedProfile,
  );
}

Future<_DolbyVisionPlayDecision?> _showDolbyVisionFallbackDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  var rememberChoice = false;

  final choice = await showFocusRestoringDialog<DolbyVisionFallbackBehavior>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog.adaptive(
            title: Text(l10n.dolbyVisionNotSupportedTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dolbyVisionNotSupportedMessage),
                const SizedBox(height: 12),
                FocusableButton(
                  onPressed: () => setDialogState(() {
                    rememberChoice = !rememberChoice;
                  }),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdaptiveIcon(
                        rememberChoice
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      const SizedBox(width: 8),
                      Text(l10n.rememberMyChoice),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              FocusableButton(
                autofocus: true,
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.hdr10Fallback);
                },
                child: Text(l10n.playHdr10Fallback),
              ),
              FocusableButton(
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.transcode);
                },
                child: Text(l10n.requestTranscode),
              ),
            ],
          );
        },
      );
    },
  );

  if (choice == null) return null;
  return _DolbyVisionPlayDecision(
    forceTranscode: choice == DolbyVisionFallbackBehavior.transcode,
    rememberBehavior: rememberChoice ? choice : null,
  );
}

/// Only a version the viewer picked is pinned, so Silo can still fall back
/// from a default this device can't play.
bool _isPickedVersion(ItemDetailViewModel viewModel, String? mediaSourceId) =>
    mediaSourceId != null && mediaSourceId == viewModel.pickedMediaSourceId;

/// Plays [item] from a chapter's [startPosition] with the same Dolby Vision
/// checks, version pinning and track picks as Play.
Future<void> playDetailFromChapter(
  BuildContext context,
  ItemDetailViewModel viewModel,
  AggregatedItem item,
  Duration startPosition,
  String? mediaSourceId,
) async {
  // The picks on the view model are for the item it shows, not for another
  // episode a layout lists with it.
  final picks = viewModel.item?.id == item.id;
  final audioStreamIndex = picks ? viewModel.selectedAudioIndex : null;
  final subtitleStreamIndex = picks ? viewModel.selectedSubtitleIndex : null;
  final manager = GetIt.instance<PlaybackManager>();
  await launchPlayerWhilePreparing(
    context,
    manager: manager,
    destination: Destinations.videoPlayer,
    startPlayback: (launchSession) async {
      final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
        context,
        [item],
        mediaSourceId: mediaSourceId,
      );
      if (!context.mounted) return false;
      return _runWithDolbyVisionStartupFallbackPrompt(
        context,
        manager,
        () => runPlaybackStart(
          launchSession,
          () => manager.playItems(
            [item],
            startPosition: startPosition,
            mediaSourceId: mediaSourceId,
            pinMediaSource: _isPickedVersion(viewModel, mediaSourceId),
            audioStreamIndex: audioStreamIndex,
            subtitleStreamIndex: subtitleStreamIndex,
            audioSelectionExplicit: audioStreamIndex != null,
            subtitleSelectionExplicit: subtitleStreamIndex != null,
            enableDirectPlay: !forceTranscode,
            enableDirectStream: !forceTranscode,
          ),
        ),
      );
    },
  );
}

/// A started video resumes unless [fromStart] is set.
Future<void> playDetailTracks(
  BuildContext context,
  List<AggregatedItem> items,
  int index, {
  bool fromStart = false,
}) async {
  if (items.isEmpty) return;
  final start = index.clamp(0, items.length - 1);
  final manager = GetIt.instance<PlaybackManager>();
  await launchPlayerWhilePreparing(
    context,
    manager: manager,
    destination: items.every((i) => i.isAudioLike)
        ? Destinations.audioPlayer
        : Destinations.videoPlayer,
    startPlayback: (launchSession) async {
      await runPlaybackStart(
        launchSession,
        () => manager.playItems(
          items,
          startIndex: start,
          startPosition: fromStart
              ? Duration.zero
              : trackResumeStart(items[start]),
        ),
      );
      return true;
    },
  );
}

Future<bool> _anyItemHasCompletedDownload(
  Iterable<AggregatedItem> items,
) async {
  final repo = GetIt.instance<OfflineRepository>();
  for (final item in items) {
    final row = await repo.getItem(item.id);
    if (row != null && row.downloadStatus == 2 && row.localFilePath != null) {
      return true;
    }
  }
  return false;
}

/// Only a playlist with no backdrop of its own borrows its first track's art,
/// so one set through Change Artwork wins.
@visibleForTesting
bool usesFirstTrackBackdrop(AggregatedItem item, List<AggregatedItem> tracks) =>
    item.type == 'Playlist' &&
    tracks.isNotEmpty &&
    item.backdropImageTags.isEmpty;

/// A reload after Change Artwork keeps the item's id but brings new image tags,
/// so the page picks its backdrop again when either changes.
@visibleForTesting
String detailBackdropKey(BackgroundService backgrounds, AggregatedItem item) =>
    '${item.id}|${backgrounds.backdropUrlsFor(item).join('|')}';

/// [queue] with [parts] playing right after [target], or unchanged when the
/// target isn't the item at [startIndex]. Public for its tests. Every
/// production caller lives in this library.
@visibleForTesting
List<AggregatedItem> queueWithAdditionalParts(
  List<AggregatedItem> queue, {
  required int startIndex,
  required AggregatedItem target,
  required List<AggregatedItem> parts,
}) {
  if (parts.isEmpty || queue.elementAtOrNull(startIndex)?.id != target.id) {
    return queue;
  }
  return [
    ...queue.take(startIndex + 1),
    ...parts,
    ...queue.skip(startIndex + 1),
  ];
}

/// The Audio and AudioBook items in an audiobook file's folder. A folder
/// holding many books can outlast the request timeout, so a failed lookup
/// returns nothing and the file plays on its own.
@visibleForTesting
Future<List<dynamic>> audiobookSiblingsRaw(
  ItemsApi itemsApi,
  String parentId, {
  required String fields,
}) async {
  try {
    final data = await itemsApi.getItems(
      parentId: parentId,
      includeItemTypes: const ['Audio', 'AudioBook'],
      sortBy: 'ParentIndexNumber,IndexNumber,SortName',
      fields: fields,
    );
    return (data['Items'] as List?) ?? const [];
  } catch (_) {
    return const [];
  }
}

/// Where [startPosition] lands once [parts] follow the started item. A server
/// that keeps one resume point for a whole split movie can hand back a time
/// past the first file, and that time belongs to a later part.
(int, Duration) startInParts({
  required int startIndex,
  required Duration startPosition,
  required Duration? firstFile,
  required List<AggregatedItem> parts,
}) {
  var index = startIndex;
  var position = startPosition;
  var length = firstFile;
  for (final part in parts) {
    if (length == null || position < length) break;
    position -= length;
    index++;
    length = part.runtime;
  }
  return (index, position);
}

/// Whether Android TV playback of [queue] must stream a Dolby Vision
/// transcode instead of direct playing the original. Public and annotated for
/// the gate regression tests. Every production caller lives in this library.
@visibleForTesting
Future<bool> shouldForceTranscodeForDolbyVisionQueue(
  BuildContext context,
  List<AggregatedItem> queue, {
  String? mediaSourceId,
}) async {
  if (!(PlatformDetection.isAndroid && PlatformDetection.isTV)) {
    return false;
  }

  if (await _anyItemHasCompletedDownload(queue)) {
    return false;
  }

  final prefs = GetIt.instance<UserPreferences>();
  final allowDolbyVisionProfile7ElDirectPlay =
      _allowDolbyVisionProfile7ElDirectPlay(prefs);

  final dvAnalysis = _analyzeDolbyVisionQueue(
    queue,
    mediaSourceId: mediaSourceId,
    allowDolbyVisionProfile7ElDirectPlay: allowDolbyVisionProfile7ElDirectPlay,
  );
  if (!dvAnalysis.needsFallback) {
    return false;
  }

  if (dvAnalysis.hasUnsupportedProfile) {
    return true;
  }

  if (PlatformDetection.supportsDolbyVision) {
    return false;
  }

  if (!PlatformDetection.supportsAnyHdr) {
    return true;
  }

  final behavior = prefs.get(UserPreferences.dolbyVisionFallbackBehavior);
  if (behavior == DolbyVisionFallbackBehavior.transcode) {
    return true;
  }
  if (behavior == DolbyVisionFallbackBehavior.hdr10Fallback) {
    return !PlatformDetection.supportsHdr10;
  }

  if (!context.mounted) return false;
  final decision = await _showDolbyVisionFallbackDecisionDialog(context);
  if (decision == null) {
    return false;
  }
  final remember = decision.rememberBehavior;
  if (remember != null) {
    await prefs.set(UserPreferences.dolbyVisionFallbackBehavior, remember);
  }

  return decision.forceTranscode;
}

Duration? detailRuntimeForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource, {
  List<AggregatedItem> episodes = const [],
}) {
  final ticks = mediaSource?['RunTimeTicks'];
  if (ticks is num && ticks > 0) {
    return Duration(microseconds: (ticks ~/ 10));
  }
  if (item.type == 'Season') {
    final total = episodes.fold(
      Duration.zero,
      (sum, ep) => sum + (ep.runtime ?? Duration.zero),
    );
    if (total > Duration.zero) return total;
  }
  final runtime = item.runtime;
  return runtime != null && runtime > Duration.zero ? runtime : null;
}

String detailEndsAt(
  AggregatedItem item,
  Duration runtime, {
  required bool use24Hour,
  List<AggregatedItem> episodes = const [],
  DateTime? now,
}) {
  final Duration left;
  if (item.type == 'Season') {
    // A season's played percentage counts episodes, not time.
    final unwatched = episodes.fold(Duration.zero, (sum, ep) {
      if (ep.isPlayed) return sum;
      final rest =
          (ep.runtime ?? Duration.zero) -
          (ep.playbackPosition ?? Duration.zero);
      return rest > Duration.zero ? sum + rest : sum;
    });
    left = unwatched > Duration.zero ? unwatched : runtime;
  } else {
    final percentage = item.playedPercentage ?? 0;
    left = percentage > 0 && percentage < 100
        ? runtime * (1 - percentage / 100)
        : runtime;
  }
  return formatClockTime(
    (now ?? DateTime.now()).add(left),
    use24Hour: use24Hour,
  );
}

String? resolutionFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  if (video == null) {
    return null;
  }
  final width = video['Width'] as int?;
  final height = video['Height'] as int?;
  if (width == null || height == null || width <= 0 || height <= 0) {
    return null;
  }

  final interlaced = video['IsInterlaced'] == true;
  final suffix = interlaced ? 'i' : 'p';

  if (width >= 7600 || height >= 4300) return '8K';
  if (width >= 3800 || height >= 2000) return '4K';
  if (width >= 2500 || height >= 1400) return '1440$suffix';
  if (width >= 1800 || height >= 1000) return '1080$suffix';
  if (width >= 1200 || height >= 700) return '720$suffix';
  if (width >= 600 || height >= 400) return '480$suffix';
  return 'SD';
}

/// The range badges for the video stream (`DV P8`, `HDR10+`, `SDR`), or none
/// when there's no video stream or it carries no range at all.
List<String> hdrBadgesFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  return video == null ? const [] : videoRangeBadges(video);
}

String? audioLabelFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) return null;
  return audioLabelFromProfileCodec(
    audio['Profile'] as String?,
    audio['Codec'] as String?,
  );
}

String? codecFromStreams(
  List<Map<String, dynamic>> streams,
  String streamType,
) {
  final stream = streams.where((s) => s['Type'] == streamType).firstOrNull;
  final codec = stream?['Codec'] as String?;
  if (codec == null || codec.isEmpty) {
    return null;
  }
  return codec.toUpperCase();
}

/// Formatted file size and technical stream badges (resolution, HDR, video and
/// audio codec, channel layout) for an item, shared by the classic and modern
/// detail layouts.
({String? formattedSize, List<String> badges}) technicalDetailsFor(
  AggregatedItem item,
  Map<String, dynamic>? selectedMediaSource,
) {
  final streams = mediaStreamsForItem(item, selectedMediaSource);
  final badges = <String>[];
  final res = resolutionFromStreams(streams) ?? item.videoResolution;
  if (res != null) badges.add(res);
  var hdr = hdrBadgesFromStreams(streams);
  // The item's own streams are its first version's, so they only stand in for
  // that one.
  if (hdr.isEmpty &&
      selectedMediaSource?['Id'] == item.mediaSources.firstOrNull?['Id']) {
    hdr = hdrBadgesFromStreams(item.mediaStreams);
  }
  badges.addAll(hdr);
  final vcodec =
      codecFromStreams(streams, 'Video') ?? item.videoCodec?.toUpperCase();
  if (vcodec != null) badges.add(vcodec);
  final acodec =
      audioLabelFromStreams(streams) ??
      audioLabelFromProfileCodec(item.audioProfile, item.audioCodec);
  if (acodec != null) badges.add(acodec);
  final layout = channelLayoutFromStreams(streams) ?? item.channelLayout;
  if (layout != null) badges.add(layout);

  final sizeBytes =
      selectedMediaSource?['Size'] as int? ??
      (item.mediaSources.isNotEmpty
          ? item.mediaSources.first['Size'] as int?
          : null);
  String? formattedSize;
  if (sizeBytes != null &&
      sizeBytes > 0 &&
      item.type != 'Series' &&
      item.type != 'Season') {
    final double mb = sizeBytes / (1024 * 1024);
    formattedSize = mb > 999
        ? '${(mb / 1024).toStringAsFixed(2)} GB'
        : '${mb.toStringAsFixed(0)} MB';
  }

  return (formattedSize: formattedSize, badges: badges);
}

String? channelLayoutFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) {
    return null;
  }
  final layout = audio['ChannelLayout'] as String?;
  if (layout != null && layout.isNotEmpty) {
    return layout;
  }
  final channels = audio['Channels'];
  if (channels is int) {
    return switch (channels) {
      1 => 'Mono',
      2 => 'Stereo',
      6 => '5.1',
      8 => '7.1',
      _ => '${channels}ch',
    };
  }
  return null;
}

String? _episodeOverview(AggregatedItem episode, UserPreferences prefs) =>
    detailOverview(episode, prefs, isSeerr: episode.serverId == 'seerr');

/// A book's author: its Author field, its Authors, an author or writer
/// among its people, else its first artist.
String? bookAuthorName(AggregatedItem item) {
  final directAuthor = (item.rawData['Author'] as String?)?.trim();
  if (directAuthor != null && directAuthor.isNotEmpty) return directAuthor;

  final authors = (item.rawData['Authors'] as List?)
      ?.whereType<String>()
      .map((name) => name.trim())
      .where((name) => name.isNotEmpty)
      .toList();
  if (authors != null && authors.isNotEmpty) return authors.first;

  final peopleAuthor = item.people
      .where((person) {
        final type = (person['Type'] as String?)?.toLowerCase();
        return type == 'author' || type == 'writer';
      })
      .map((person) => (person['Name'] as String?)?.trim() ?? '')
      .firstWhere((name) => name.isNotEmpty, orElse: () => '');
  if (peopleAuthor.isNotEmpty) return peopleAuthor;

  if (item.artists.isNotEmpty) return item.artists.first;

  return null;
}

bool _isReadableBookItem(AggregatedItem item) {
  final mediaType = item.rawData['MediaType'] as String?;
  return item.type == 'Book' && mediaType != 'Audio';
}

bool _isAudiobookCollectionItem(AggregatedItem item) {
  if (item.type == 'AudioBook') return true;

  final genres =
      (item.rawData['Genres'] as List?)
          ?.whereType<String>()
          .map((g) => g.toLowerCase())
          .toList() ??
      const <String>[];
  return genres.any((g) => g.contains('audiobook') || g.contains('audio book'));
}

bool _isDownloadable(String? type) {
  return type == 'Movie' ||
      type == 'Audio' ||
      type == 'AudioBook' ||
      type == 'Book' ||
      type == 'Episode' ||
      type == 'Season' ||
      type == 'Series' ||
      type == 'BoxSet' ||
      type == 'MusicVideo' ||
      type == 'Video' ||
      type == 'MusicAlbum';
}
