import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart'
    show AppLifecycleListener, AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/current_app_localizations.dart';
import '../../playback/car_artwork.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/aggregated_library.dart';
import '../repositories/user_views_repository.dart';
import 'media_server_client_factory.dart';
import 'row_data_source.dart';
import 'watch_next_service.dart';

/// The two library kinds that get their own recently released launcher row.
enum _ReleaseCollection {
  movies(collectionTypes: ['movies'], itemTypes: ['Movie']),
  tvShows(collectionTypes: ['tvshows', 'shows'], itemTypes: ['Series']);

  const _ReleaseCollection({
    required this.collectionTypes,
    required this.itemTypes,
  });

  /// Library collection types that feed this row.
  final List<String> collectionTypes;

  /// Item types to ask for when the row can't be scoped to a library.
  final List<String> itemTypes;
}

/// Publishes the Android TV launcher channel rows (Next Up, Recently Added
/// Movies, Recently Added TV Shows, Recently Released Movies, Recently
/// Released TV Shows). It reuses the watch next method channel, artwork
/// wrapping, and deep link plumbing, so the only new surface is the channel
/// data itself.
class TvChannelsService {
  // One instance app wide so signing out cancels the publish the home screen
  // asked for, rather than leaving it to fire against a torn down client.
  factory TvChannelsService() => _instance;
  TvChannelsService._();
  static final TvChannelsService _instance = TvChannelsService._();

  static const _channel = MethodChannel('org.moonfin.androidtv/watch_next');
  static const _maxItems = 20;

  bool _pending = false;
  AppLifecycleListener? _lifecycle;
  String? _lastPublishedSignature;
  // Bumped by every publish and by clear(), so a slower publish that started
  // earlier, or before sign-out, can't write over what came after it.
  int _generation = 0;

  bool get _enabled => PlatformDetection.isAndroid && PlatformDetection.isTV;

  /// Building the channels asks the server for every row again, which slows
  /// whatever the user opens next. The launcher only shows them once the app
  /// is in the background, so they're published then.
  void update() {
    if (!_enabled) return;
    _pending = true;
    _lifecycle ??= AppLifecycleListener(onHide: _publishPending);
    // A load that finishes after the app was hidden has no hide left to wait
    // for.
    final state = WidgetsBinding.instance.lifecycleState;
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      _publishPending();
    }
  }

  void _publishPending() {
    if (!_pending) return;
    _pending = false;
    unawaited(publish());
  }

  Future<void> publish() async {
    if (!_enabled) return;
    final generation = ++_generation;
    try {
      final client = GetIt.instance<MediaServerClient>();
      final channels = await buildChannels(client, serverId: _serverIdFor(client));
      if (generation != _generation) return;
      final signature = _signatureFor(channels);
      if (signature == _lastPublishedSignature) return;

      await CarArtwork.instance.persistHosts();
      if (generation != _generation) return;
      await _channel.invokeMethod('publishChannels', {'channels': channels});
      // If this was overtaken meanwhile, what the launcher shows isn't known.
      _lastPublishedSignature = generation == _generation ? signature : null;
    } catch (_) {}
  }

  void clear() {
    if (!_enabled) return;
    _pending = false;
    _generation++;
    _lastPublishedSignature = null;
    unawaited(_channel.invokeMethod('clearChannels').catchError((_) {}));
  }

  static String _serverIdFor(MediaServerClient client) {
    try {
      final factory = GetIt.instance<MediaServerClientFactory>();
      for (final entry in factory.clients.entries) {
        if (identical(entry.value, client)) return entry.key;
      }
    } catch (_) {}
    return client.baseUrl;
  }

  static String _signatureFor(List<Map<String, dynamic>> channels) {
    final buffer = StringBuffer();
    for (final channel in channels) {
      buffer.write(channel['key']);
      final items = channel['items'] as List<Map<String, dynamic>>? ?? [];
      for (final item in items) {
        buffer
          ..write('|')
          ..write(item['id'] ?? '')
          ..write(':')
          ..write(item['posterUri'] ?? '');
      }
      buffer.write(';');
    }
    return buffer.toString();
  }

  /// Builds a recently released row for [collection] out of every library of
  /// that kind. Falls back to the unscoped query when the libraries can't be
  /// listed, which is what happens in the background isolate where the views
  /// repository is not registered.
  static Future<List<AggregatedItem>> _loadRecentlyReleased(
    RowDataSource dataSource,
    String serverId,
    _ReleaseCollection collection,
  ) async {
    final views = await _viewsFor(collection);
    if (views.isEmpty) {
      try {
        return await dataSource.loadRecentlyReleasedByType(
          serverId,
          collection.itemTypes,
          limit: _maxItems,
        );
      } catch (_) {
        return const [];
      }
    }

    final rows = await Future.wait([
      for (final view in views)
        dataSource
            .loadRecentlyReleased(
              view.id,
              view.name,
              serverId,
              view.collectionType.toLowerCase(),
            )
            .then((row) => row.items)
            .catchError((_) => <AggregatedItem>[]),
    ]);

    // Each library sorts on its own, so they are merged on release date before
    // the row gets capped. Concatenating would let the first library fill the
    // row and crowd the rest out.
    final merged = rows.expand((items) => items).toList();
    merged.sort((a, b) {
      final left = a.premiereDate;
      final right = b.premiereDate;
      if (left == null) return right == null ? 0 : 1;
      if (right == null) return -1;
      return right.compareTo(left);
    });
    return merged;
  }

  static Future<List<AggregatedLibrary>> _viewsFor(
    _ReleaseCollection collection,
  ) async {
    try {
      final views = await GetIt.instance<UserViewsRepository>().getUserViews();
      return views.where((v) {
        return collection.collectionTypes.contains(
          v.collectionType.toLowerCase(),
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }

  /// Fetches the launcher rows and shapes them into the native payload. Shared
  /// by the foreground trigger and the background refresh isolate, both of
  /// which run without a widget tree.
  static Future<List<Map<String, dynamic>>> buildChannels(
    MediaServerClient client, {
    required String serverId,
  }) async {
    final l10n = currentAppLocalizations();
    final dataSource = RowDataSource(client);
    final prefs = GetIt.instance<UserPreferences>();

    // The rows are independent, so fetch them together and warm the artwork
    // cache while they are in flight. Next Up is built first as the primary row.
    final fetches = Future.wait([
      dataSource
          .loadNextUp(serverId)
          .then((row) => prefs.filterNextUp(row.items))
          .catchError((_) => <AggregatedItem>[]),
      dataSource
          .loadLatestByType(
            serverId,
            const ['Movie'],
            limit: _maxItems,
            respectLibraryVisibility: true,
          )
          .catchError((_) => <AggregatedItem>[]),
      dataSource
          .loadLatestByType(
            serverId,
            const ['Series', 'Episode'],
            limit: _maxItems,
            respectLibraryVisibility: true,
          )
          .catchError((_) => <AggregatedItem>[]),
      _loadRecentlyReleased(dataSource, serverId, _ReleaseCollection.movies),
      _loadRecentlyReleased(dataSource, serverId, _ReleaseCollection.tvShows),
    ]);
    await CarArtwork.instance.ensureReady();
    final results = await fetches;

    final defs = <(String, String, List<AggregatedItem>)>[
      ('next_up', l10n.nextUp, results[0]),
      ('latest_movies', l10n.latestLibraryName(l10n.movies), results[1]),
      ('latest_shows', l10n.latestLibraryName(l10n.tvShows), results[2]),
      (
        'recently_released_movies',
        l10n.recentlyReleasedLibraryName(l10n.movies),
        results[3],
      ),
      (
        'recently_released_shows',
        l10n.recentlyReleasedLibraryName(l10n.tvShows),
        results[4],
      ),
    ];

    final channels = <Map<String, dynamic>>[];
    for (final (key, title, sourceItems) in defs) {
      final seen = <String>{};
      final items = <Map<String, dynamic>>[];
      for (final item in sourceItems) {
        if (item.id.isEmpty || !seen.add(item.id)) continue;
        final payload = WatchNextService.buildProgramPayload(
          item,
          client,
          index: items.length,
        );
        if (payload != null) items.add(payload);
        if (items.length >= _maxItems) break;
      }
      channels.add({'key': key, 'title': title, 'items': items});
    }
    return channels;
  }
}
