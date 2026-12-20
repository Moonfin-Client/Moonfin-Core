import 'dart:async';
import 'dart:convert';
import 'dart:math' show min;

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../util/download_utils.dart';
import '../../util/server_url.dart';
import '../database/offline_database.dart';
import '../models/aggregated_item.dart';
import '../offline/offline_media_segments.dart';
import '../repositories/offline_repository.dart';
import 'metadata_language.dart';
import 'pending_rating_store.dart';

enum SyncState { idle, syncing, done, error }

class SyncResult {
  final int synced;
  final int failed;
  const SyncResult({required this.synced, required this.failed});
}

class SyncService extends ChangeNotifier {
  final OfflineRepository _offlineRepo;
  final PendingRatingStore _pendingRatings;

  SyncState _state = SyncState.idle;
  SyncState get state => _state;

  Timer? _doneResetTimer;

  SyncService(this._offlineRepo, this._pendingRatings);

  /// Pushes ratings queued while offline through [client]. Item ids are only
  /// unique within one server, so [serverId] scopes the replay to the server
  /// the client talks to and everything else waits for its own reconnect.
  ///
  /// Runs before the metadata refresh on reconnect, so the refreshed items
  /// come back carrying the rating that was just pushed.
  Future<SyncResult> syncPendingRatings(
    MediaServerClient client, {
    required String? serverId,
  }) async {
    if (serverId == null) return const SyncResult(synced: 0, failed: 0);

    var synced = 0, failed = 0;
    for (final entry in _pendingRatings.all) {
      if (entry.serverId != serverId) continue;
      try {
        if (entry.clear) {
          await client.userLibraryApi.deleteUserRating(entry.itemId);
        } else if (entry.rating != null) {
          await client.userLibraryApi.updateNumericUserRating(
            entry.itemId,
            rating: entry.rating!,
          );
        } else if (entry.likes != null) {
          await client.userLibraryApi.updateUserRating(
            entry.itemId,
            likes: entry.likes!,
          );
        }
        await _pendingRatings.remove(entry.serverId, entry.itemId);
        synced++;
      } catch (e) {
        debugPrint('[Sync] Failed to push rating for ${entry.itemId}: $e');
        failed++;
      }
    }
    return SyncResult(synced: synced, failed: failed);
  }

  /// Whether [row] was downloaded from the server [client] talks to, whose
  /// app server id is [serverId]. Most writers store that id, a few store the
  /// server's base URL instead, so a URL-shaped id is matched the way
  /// MediaServerClientFactory.getClientIfExists resolves one.
  static bool _isFromServer(
    DownloadedItem row,
    MediaServerClient client,
    String serverId,
  ) =>
      isStoredServer(row.serverId, serverId: serverId, baseUrl: client.baseUrl);

  /// Pushes progress recorded offline through [client], furthest progress
  /// winning. Only rows from [serverId] are touched: a server answers a stop
  /// report for an item it does not have with success, so another server's
  /// row would be marked synced without its own server ever hearing of it.
  Future<SyncResult> syncPlaybackProgress(
    MediaServerClient client, {
    required String? serverId,
  }) async {
    if (serverId == null) return const SyncResult(synced: 0, failed: 0);
    if (_state == SyncState.syncing) {
      return const SyncResult(synced: 0, failed: 0);
    }

    _setState(SyncState.syncing);

    final unsynced = (await _offlineRepo.getUnsyncedProgress())
        .where((row) => _isFromServer(row, client, serverId))
        .toList();
    if (unsynced.isEmpty) {
      _setState(SyncState.done);
      _scheduleDoneReset();
      return const SyncResult(synced: 0, failed: 0);
    }

    int synced = 0, failed = 0;

    // A server that takes offline progress in one request (Silo) gets the
    // pushes together after the loop, instead of one call per item.
    final userLibrary = client.userLibraryApi;
    final bulk = userLibrary is OfflineProgressSyncApi
        ? userLibrary as OfflineProgressSyncApi
        : null;
    final bulkPushes = <(DownloadedItem, OfflineProgressEntry)>[];

    // Batch-fetch server progress for every unsynced item in one request
    // instead of a round-trip per item on reconnect.
    final serverUserData = await _fetchServerUserData(
      client,
      unsynced.map((i) => i.itemId).toList(),
    );

    for (final item in unsynced) {
      try {
        final userData = serverUserData[item.itemId];
        if (userData != null) {
          final serverPlayed = userData['Played'] as bool? ?? false;
          final serverTicks = userData['PlaybackPositionTicks'] as int? ?? 0;

          if (serverPlayed) {
            // A played item is the furthest possible progress, so a server
            // completion wins even over a newer partial offline position.
            // Adopt the played state locally.
            await _offlineRepo.setSyncedPlaybackPosition(
              item.itemId,
              0,
              metadataJson: mergeServerUserData(item.metadataJson, userData),
            );
            synced++;
            continue;
          }

          // Otherwise furthest progress wins.
          if (serverTicks > item.playbackPositionTicks) {
            await _offlineRepo.setSyncedPlaybackPosition(
              item.itemId,
              serverTicks,
              metadataJson: mergeServerUserData(item.metadataJson, userData),
            );
            synced++;
            continue;
          }
        }

        // An item still at 0 never started, so there is nothing to push.
        if (item.playbackPositionTicks == 0) {
          await _offlineRepo.markProgressSynced(item.itemId);
          synced++;
          continue;
        }

        if (bulk != null) {
          bulkPushes.add((item, _offlineProgressEntry(item)));
          continue;
        }
        final report = PlaybackStopReport(
          itemId: item.itemId,
          mediaSourceId: item.itemId,
          positionTicks: item.playbackPositionTicks,
          runTimeTicks: _runTimeTicks(item.metadataJson),
        );
        await client.playbackApi.reportPlaybackStopped(report.toJson());
        await _offlineRepo.markProgressSynced(item.itemId);
        synced++;
      } catch (e) {
        debugPrint('[Sync] Failed to sync progress for ${item.itemId}: $e');
        failed++;
      }
    }

    if (bulk != null && bulkPushes.isNotEmpty) {
      final limit = bulk.offlineProgressBatchLimit;
      for (var start = 0; start < bulkPushes.length; start += limit) {
        final batch = bulkPushes.sublist(
          start,
          min(start + limit, bulkPushes.length),
        );
        try {
          final taken = await bulk.syncOfflineProgress([
            for (final (_, entry) in batch) entry,
          ]);
          for (final (i, (item, _)) in batch.indexed) {
            if (i < taken.length && taken[i]) {
              await _offlineRepo.markProgressSynced(item.itemId);
              synced++;
            } else {
              debugPrint('[Sync] Server refused progress for ${item.itemId}');
              failed++;
            }
          }
        } catch (e) {
          debugPrint('[Sync] Failed to sync a batch of progress: $e');
          failed += batch.length;
        }
      }
    }

    _setState(failed > 0 && synced == 0 ? SyncState.error : SyncState.done);
    _scheduleDoneReset();
    return SyncResult(synced: synced, failed: failed);
  }

  static int? _runTimeTicks(String metadataJson) {
    try {
      return (jsonDecode(metadataJson) as Map)['RunTimeTicks'] as int?;
    } catch (_) {
      return null;
    }
  }

  /// [item]'s offline progress for a bulk sync.
  ///
  /// The store keeps no time for offline progress, so it is stamped now. The
  /// server's own newer progress was already preferred above.
  OfflineProgressEntry _offlineProgressEntry(DownloadedItem item) {
    var runtimeTicks = 0;
    try {
      final metadata = jsonDecode(item.metadataJson) as Map<String, dynamic>;
      runtimeTicks = (metadata['RunTimeTicks'] as num?)?.toInt() ?? 0;
    } catch (_) {}
    return OfflineProgressEntry(
      itemId: item.itemId,
      position: Duration(microseconds: item.playbackPositionTicks ~/ 10),
      runtime: Duration(microseconds: runtimeTicks ~/ 10),
      played: false,
      recordedAt: DateTime.now(),
    );
  }

  /// Returns [metadataJson] with its `UserData` replaced by the server's, so
  /// the offline UI (which reads played/position from metadata) reflects the
  /// adopted progress immediately rather than waiting for a metadata refresh.
  static String mergeServerUserData(
    String metadataJson,
    Map<String, dynamic> userData,
  ) {
    try {
      final decoded = jsonDecode(metadataJson) as Map<String, dynamic>;
      decoded['UserData'] = userData;
      return jsonEncode(decoded);
    } catch (_) {
      return metadataJson;
    }
  }

  /// Fetches the server's `UserData` for [itemIds] in a single query, keyed by
  /// item id. Returns an empty map on failure so callers fall back to pushing
  /// local progress. Ids are stringified because Emby returns them numerically.
  Future<Map<String, Map<String, dynamic>>> _fetchServerUserData(
    MediaServerClient client,
    List<String> itemIds,
  ) async {
    final result = <String, Map<String, dynamic>>{};
    if (itemIds.isEmpty) return result;
    try {
      final response = await client.itemsApi.getItems(
        ids: itemIds,
        fields: 'UserData',
      );
      final items = response['Items'] as List<dynamic>?;
      if (items != null) {
        for (final raw in items) {
          final map = raw as Map<String, dynamic>;
          final id = map['Id']?.toString();
          final userData = map['UserData'] as Map<String, dynamic>?;
          if (id != null && userData != null) {
            result[id] = userData;
          }
        }
      }
    } catch (_) {}
    return result;
  }

  /// Refreshes the metadata of [serverId]'s completed downloads from
  /// [client], media segments included, and pulls newer server progress into
  /// rows with nothing left to push. Other servers' rows wait for their own
  /// server.
  Future<void> refreshMetadata(
    MediaServerClient client, {
    required String? serverId,
  }) async {
    if (serverId == null) return;
    final items = await _offlineRepo.getItems(onlyCompleted: true);
    for (final item in items.where((i) => _isFromServer(i, client, serverId))) {
      try {
        final fresh = await withMediaSegments(
          client.itemsApi,
          item.itemId,
          // The server's own titles, like the download kept.
          await MetadataLanguage.serverText(
            () => client.itemsApi.getItem(item.itemId),
          ),
          fallback: () => storedMediaSegmentsJson(item.metadataJson),
        );
        final userData = fresh['UserData'] as Map<String, dynamic>?;
        int? serverTicks;
        if (userData != null) {
          final serverPlayed = userData['Played'] as bool? ?? false;
          serverTicks = serverPlayed ? 0 : (userData['PlaybackPositionTicks'] as int? ?? 0);
        }

        final localItem = await _offlineRepo.getItem(item.itemId);
        if (localItem == null) continue;
        // The version that was downloaded is saved first, wherever the server
        // lists it.
        AggregatedItem withData(Map<String, dynamic> data) => AggregatedItem(
          id: localItem.itemId,
          serverId: localItem.serverId,
          rawData: data,
        );
        final saved = withData(localItem.parsedMetadata).mediaSources.firstOrNull;
        final serverData = withPreferredMediaSource(
          withData(fresh),
          saved?['Id']?.toString(),
        ).rawData;
        final shouldUpdateTicks = localItem.progressSynced && serverTicks != null;

        await _offlineRepo.upsertItem(
          DownloadedItemsCompanion(
            itemId: Value(localItem.itemId),
            serverId: Value(localItem.serverId),
            type: Value(localItem.type),
            name: Value(localItem.name),
            metadataJson: Value(jsonEncode(serverData)),
            downloadStatus: Value(localItem.downloadStatus),
            localFilePath: Value(localItem.localFilePath),
            posterPath: Value(localItem.posterPath),
            backdropPath: Value(localItem.backdropPath),
            logoPath: Value(localItem.logoPath),
            thumbPath: Value(localItem.thumbPath),
            downloadProgress: Value(localItem.downloadProgress),
            errorMessage: Value(localItem.errorMessage),
            fileSizeBytes: Value(localItem.fileSizeBytes),
            downloadedAt: Value(localItem.downloadedAt),
            qualityPreset: Value(localItem.qualityPreset),
            downloadSource: Value(localItem.downloadSource),
            seriesId: Value(localItem.seriesId),
            seasonId: Value(localItem.seasonId),
            seriesName: Value(localItem.seriesName),
            seasonName: Value(localItem.seasonName),
            indexNumber: Value(localItem.indexNumber),
            parentIndexNumber: Value(localItem.parentIndexNumber),
            progressSynced: Value(localItem.progressSynced),
            playbackPositionTicks: shouldUpdateTicks ? Value(serverTicks) : Value(localItem.playbackPositionTicks),
          ),
        );
        // Silo's item doesn't list the subtitles saved beside its download,
        // so their streams are carried over.
        final stored = jsonDecode(localItem.metadataJson) as Map<String, dynamic>;
        await _offlineRepo.addMediaStreams(localItem.itemId, [
          for (final s in stored['MediaStreams'] as List? ?? const [])
            if (s is Map<String, dynamic> && s['Type'] == 'Subtitle') s,
        ]);
      } catch (e) {
        debugPrint('[Sync] Failed to refresh metadata for ${item.itemId}: $e');
      }
    }
  }

  void _setState(SyncState newState) {
    _state = newState;
    notifyListeners();
  }

  void _scheduleDoneReset() {
    _doneResetTimer?.cancel();
    _doneResetTimer = Timer(const Duration(seconds: 5), () {
      if (_state == SyncState.done) {
        _setState(SyncState.idle);
      }
    });
  }

  @override
  void dispose() {
    _doneResetTimer?.cancel();
    super.dispose();
  }
}
