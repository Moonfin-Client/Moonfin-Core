import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

/// Whether the active server offers Smart X-Ray for the current playback.
enum SmartXRayAvailability {
  /// Nothing has been asked yet. The player keeps the button hidden.
  unknown,

  /// The plugin answered. The X-Ray button is offered.
  available,

  /// The plugin, the route, or the title is not available (401/403/404).
  /// The button stays hidden and Moonfin carries on as if nothing happened.
  unavailable,

  /// A first request failed for a reason that may go away (network, 5xx,
  /// timeout). The button is offered so the viewer can retry; opening the
  /// panel retries immediately.
  retryable,
}

extension SmartXRayAvailabilityX on SmartXRayAvailability {
  bool get offersButton =>
      this == SmartXRayAvailability.available ||
      this == SmartXRayAvailability.retryable;
}

enum SmartXRayStatus { idle, loading, ready, error }

/// The playback facts Smart X-Ray needs. The position is the media position,
/// not a backend-local position after a cut or remux.
@immutable
class SmartXRayPlaybackInfo {
  final String itemId;
  final String? mediaSourceId;
  final int positionMs;
  final int durationMs;
  final int? audioStreamIndex;
  final String? audioLanguage;

  const SmartXRayPlaybackInfo({
    required this.itemId,
    required this.positionMs,
    this.mediaSourceId,
    this.durationMs = 0,
    this.audioStreamIndex,
    this.audioLanguage,
  });
}

/// Fetches and caches the current scene for the player.
///
/// The controller does no analysis. It asks the server only when it needs a
/// scene, uses the returned interval as the cache lifetime, and stops polling
/// as soon as the panel closes. At most one request per selection is in
/// flight; a reply that belongs to an earlier item, version, language, or
/// audio track is discarded.
///
/// Refresh rules while the panel is open:
/// * current scene: one request per scene interval, plus a cache TTL guard;
/// * general cast (no scene): revalidated after [generalCastTtl] so a scene
///   starting later is picked up;
/// * a seek outside the cached interval, an item/episode change, a media
///   version change, or an audio-track/language change: immediate reload.
///
/// While the panel is closed only [ensureAvailable] may send a single
/// availability/first-scene request per new playback. No periodic requests
/// are made.
class SmartXRayController extends ChangeNotifier {
  SmartXRayController({
    DateTime Function()? clock,
    this.sceneCacheTtl = const Duration(minutes: 5),
    this.generalCastTtl = const Duration(seconds: 8),
    this.networkRetryDelay = const Duration(seconds: 10),
    this.unavailableRetryDelay = const Duration(seconds: 30),
    this.maxCachedScenes = 8,
    this.maxCachedImages = 64,
  }) : _now = clock ?? DateTime.now;

  final DateTime Function() _now;

  /// A documented scene response is reused while the playback position is
  /// inside its interval and it is younger than this.
  final Duration sceneCacheTtl;

  /// Without a scene interval the general cast is the only data available.
  /// It has no end boundary, so it is revalidated at this cadence while the
  /// panel is open.
  final Duration generalCastTtl;

  /// Backoff for a failed request while the panel is open.
  final Duration networkRetryDelay;

  /// Backoff for a definitive "not available" answer. The button is hidden,
  /// so this only matters if the panel is already open.
  final Duration unavailableRetryDelay;

  final int maxCachedScenes;
  final int maxCachedImages;

  final List<_CachedScene> _cache = [];
  final Map<String, Future<Uint8List?>> _imageCache = {};

  SmartXRayApi? _api;
  SmartXRayPlaybackInfo? _info;
  _Selection? _selection;
  SmartXRayResult? _result;
  SmartXRayException? _error;
  SmartXRayAvailability _availability = SmartXRayAvailability.unknown;
  SmartXRayStatus _status = SmartXRayStatus.idle;
  DateTime? _retryAfter;
  bool _open = false;
  bool _disposed = false;

  int _inFlightId = 0;
  int _nextRequestId = 0;
  _Selection? _inFlightSelection;
  Future<void>? _inFlightFuture;

  SmartXRayResult? get result => _result;
  SmartXRayException? get error => _error;
  SmartXRayAvailability get availability => _availability;
  SmartXRayStatus get status => _status;
  bool get isOpen => _open;

  /// True while a request is running. The panel can show a small indicator
  /// without taking focus away from scrolling or the video.
  bool get isLoading => _inFlightSelection != null;

  /// One detection call per new playback, before the viewer opens the panel.
  /// It lets Moonfin show the X-Ray button only when the plugin answers. On a
  /// transient failure the button is still offered, so opening it can retry.
  Future<void> ensureAvailable({
    required SmartXRayApi? api,
    required SmartXRayPlaybackInfo info,
  }) async {
    _setInputs(api, info);
    if (_selection == null) return;
    if (_availability != SmartXRayAvailability.unknown) return;
    final pending = _evaluate(allowProbe: true);
    await (pending ?? _inFlightFuture ?? Future<void>.value());
  }

  /// Updates the playback facts and, while [open], loads or reuses the scene.
  ///
  /// The player calls this from its one-second tick while the panel is open.
  /// It is deliberately safe to call often: unchanged facts do no network
  /// work, and a position inside the cached interval is a pure lookup.
  Future<void> update({
    required SmartXRayApi? api,
    required SmartXRayPlaybackInfo info,
    required bool open,
  }) async {
    final wasOpen = _open;
    _open = open;
    _setInputs(api, info);
    if (open && !wasOpen) {
      // Opening is an explicit retry, even after a backoff elapsed while the
      // panel was closed.
      _retryAfter = null;
    }
    if (!open || _selection == null) return;
    final pending = _evaluate(allowProbe: false);
    await (pending ?? _inFlightFuture ?? Future<void>.value());
  }

  /// Stops refreshing. A request already on the wire is allowed to finish and
  /// is cached; no further request is sent until the panel opens again.
  void close() {
    _open = false;
  }

  /// Manual retry from the panel. A definitive 404 may become a success if
  /// the administrator just installed the plugin, so the availability probe
  /// is allowed again.
  Future<void> retry() {
    _retryAfter = null;
    _error = null;
    if (_availability == SmartXRayAvailability.unavailable) {
      _availability = SmartXRayAvailability.unknown;
    }
    final pending = _evaluate(allowProbe: true);
    return pending ?? _inFlightFuture ?? Future<void>.value();
  }

  /// The performer's Jellyfin portrait. Failures become null so a missing
  /// picture only leaves the initials.
  Future<Uint8List?> loadActorPortrait(SmartXRayEntry entry) {
    final api = _api;
    final personId = entry.imageId;
    final itemId = _info?.itemId ?? _result?.itemId ?? '';
    if (api == null || personId == null || personId.isEmpty || itemId.isEmpty) {
      return Future.value();
    }
    final key =
        '${identityHashCode(api)}:$itemId:person:$personId:180:${_imageEpochFor(api)}';
    return _image(
      key,
      () => api.getPersonImage(personId: personId, maxHeight: 180),
    );
  }

  /// The character's portrait, served by Smart X-Ray from a local or TMDB
  /// source. The server decides what it can deliver.
  Future<Uint8List?> loadCharacterPortrait(SmartXRayEntry entry) {
    final api = _api;
    final itemId = _result?.itemId ?? _info?.itemId ?? '';
    if (api == null || entry.key.isEmpty || itemId.isEmpty) {
      return Future.value();
    }
    if (!entry.hasCharacterPortrait) return Future.value();
    final key =
        '${identityHashCode(api)}:$itemId:character:${entry.characterImageId}:${entry.key}:${_imageEpochFor(api)}';
    return _image(
      key,
      () => api.getCharacterImage(itemId: itemId, key: entry.key),
    );
  }

  Future<Uint8List?> _image(String key, Future<Uint8List> Function() fetch) {
    final cached = _imageCache[key];
    if (cached != null) return cached;
    final future = () async {
      try {
        return await fetch();
      } catch (_) {
        return null;
      }
    }();
    _imageCache[key] = future;
    if (_imageCache.length > maxCachedImages) {
      _imageCache.remove(_imageCache.keys.first);
    }
    return future;
  }

  final Map<SmartXRayApi, int> _imageEpochs = {};
  int _nextImageEpoch = 0;

  int _imageEpochFor(SmartXRayApi api) =>
      _imageEpochs.putIfAbsent(api, () => _nextImageEpoch++);

  void _setInputs(SmartXRayApi? api, SmartXRayPlaybackInfo info) {
    final previous = _selection;
    final previousApi = _api;
    _api = api;
    _info = info;
    final next = (api == null || info.itemId.isEmpty)
        ? null
        : _Selection(
            api: api,
            itemId: info.itemId,
            mediaSourceId: info.mediaSourceId ?? '',
            audioStreamIndex: info.audioStreamIndex,
            audioLanguage: (info.audioLanguage ?? '').trim().toLowerCase(),
          );
    if (next == null) {
      if (previous != null) _selectionChanged(itemChanged: true);
      _selection = null;
      return;
    }
    if (previous != null && _sameSelection(previous, next)) {
      _selection = next;
      return;
    }
    final itemChanged =
        previous == null ||
        !identical(previousApi, api) ||
        previous.itemId != next.itemId;
    _selectionChanged(itemChanged: itemChanged);
    _selection = next;
  }

  void _selectionChanged({required bool itemChanged}) {
    _cache.clear();
    _result = null;
    _error = null;
    _retryAfter = null;
    _status = SmartXRayStatus.idle;
    if (itemChanged) {
      _availability = SmartXRayAvailability.unknown;
      _imageCache.clear();
    }
    // An old reply may still arrive. _inFlightSelection now differs from the
    // current selection, so it cannot be shown and does not block a new
    // request.
  }

  bool _sameSelection(_Selection a, _Selection b) =>
      identical(a.api, b.api) &&
      a.itemId == b.itemId &&
      a.mediaSourceId == b.mediaSourceId &&
      a.audioStreamIndex == b.audioStreamIndex &&
      a.audioLanguage == b.audioLanguage;

  Future<void>? _evaluate({required bool allowProbe}) {
    final selection = _selection;
    final info = _info;
    if (selection == null || info == null) return null;

    final now = _now();
    final cached = _freshCached(selection, info, now);
    if (cached != null) {
      _applyResult(cached.result);
      return null;
    }

    if (!_open &&
        !(allowProbe && _availability == SmartXRayAvailability.unknown)) {
      return null;
    }
    // A definitive "not available" is not retried automatically. The panel's
    // explicit retry re-enables the probe. A transient failure keeps its
    // availability so the backoff below can try again while open.
    if (_availability == SmartXRayAvailability.unavailable) {
      if (_open && _status != SmartXRayStatus.error && _result == null) {
        // A track change cleared the panel while the plugin stays
        // unavailable. Show the unavailable state rather than an empty list.
        _error = const SmartXRayException(SmartXRayErrorKind.notFound);
        _status = SmartXRayStatus.error;
        _notify();
      }
      return null;
    }
    if (_retryAfter != null && now.isBefore(_retryAfter!)) return null;

    if (_inFlightSelection != null) {
      // Same selection already on the wire: wait for it. A different
      // selection is allowed to supersede the old request.
      if (_sameSelection(_inFlightSelection!, selection)) {
        return _inFlightFuture;
      }
    }

    if (_result != null && !_resultApplies(_result!, info)) {
      _result = null;
    }
    _status = SmartXRayStatus.loading;
    _notify();
    return _startFetch(selection, info);
  }

  void _applyResult(SmartXRayResult result) {
    final availabilityChanged =
        _availability != SmartXRayAvailability.available;
    _availability = SmartXRayAvailability.available;
    final changed =
        !identical(_result, result) ||
        _status != SmartXRayStatus.ready ||
        _error != null;
    _result = result;
    _status = SmartXRayStatus.ready;
    _error = null;
    if (changed || availabilityChanged) _notify();
  }

  bool _resultApplies(SmartXRayResult result, SmartXRayPlaybackInfo info) {
    if (!result.hasSceneInterval) return true;
    return result.containsPosition(info.positionMs);
  }

  _CachedScene? _freshCached(
    _Selection selection,
    SmartXRayPlaybackInfo info,
    DateTime now,
  ) {
    for (var i = _cache.length - 1; i >= 0; i--) {
      final cached = _cache[i];
      if (!_sameSelection(cached.selection, selection)) continue;
      final age = now.difference(cached.fetchedAt);
      final result = cached.result;
      if (result.hasSceneInterval) {
        if (age <= sceneCacheTtl && result.containsPosition(info.positionMs)) {
          return cached;
        }
      } else if (age <= generalCastTtl) {
        return cached;
      }
    }
    return null;
  }

  Future<void> _startFetch(
    _Selection selection,
    SmartXRayPlaybackInfo requestedInfo,
  ) {
    final requestId = ++_nextRequestId;
    _inFlightId = requestId;
    _inFlightSelection = selection;
    final future = _fetch(selection, requestedInfo, requestId);
    _inFlightFuture = future;
    return future;
  }

  Future<void> _fetch(
    _Selection selection,
    SmartXRayPlaybackInfo requestedInfo,
    int requestId,
  ) async {
    try {
      final result = await selection.api.getScene(
        itemId: requestedInfo.itemId,
        positionMs: _safePositionMs(requestedInfo),
        language: requestedInfo.audioLanguage,
      );
      if (_disposed || requestId != _inFlightId) return;

      // The reply belongs to the selection that asked for it. A selection
      // change while the request was on the wire makes it obsolete.
      final current = _selection;
      if (current == null || !_sameSelection(current, selection)) return;

      _cache.add(
        _CachedScene(selection: selection, result: result, fetchedAt: _now()),
      );
      while (_cache.length > maxCachedScenes) {
        _cache.removeAt(0);
      }
      final info = _info;
      if (info != null && _resultApplies(result, info)) {
        _applyResult(result);
      } else {
        // The viewer moved on while the request was running. Keep the
        // response cached, but never show it for the new position; the next
        // update tick asks for what is visible now.
        if (_availability != SmartXRayAvailability.available) {
          _availability = SmartXRayAvailability.available;
          _notify();
        }
        if (_status == SmartXRayStatus.loading && _result == null) {
          _status = SmartXRayStatus.idle;
          _notify();
        }
      }
    } on SmartXRayException catch (error) {
      if (_disposed || requestId != _inFlightId) return;
      final current = _selection;
      if (current == null || !_sameSelection(current, selection)) return;
      _applyError(error);
    } catch (_) {
      if (_disposed || requestId != _inFlightId) return;
      final current = _selection;
      if (current == null || !_sameSelection(current, selection)) return;
      _applyError(const SmartXRayException(SmartXRayErrorKind.invalidResponse));
    } finally {
      if (requestId == _inFlightId) {
        _inFlightId = 0;
        _inFlightSelection = null;
        _inFlightFuture = null;
      }
    }
  }

  int _safePositionMs(SmartXRayPlaybackInfo info) {
    final position = info.positionMs < 0 ? 0 : info.positionMs;
    if (info.durationMs > 0 && position > info.durationMs) {
      // The route rejects a position beyond the runtime. At the very end of
      // playback this is the closest valid timestamp; every normal position
      // is sent unchanged.
      return info.durationMs;
    }
    return position;
  }

  void _applyError(SmartXRayException error) {
    _error = error;
    final unavailable = error.isUnavailable;
    if (unavailable) {
      _availability = SmartXRayAvailability.unavailable;
      _result = null;
      _status = SmartXRayStatus.error;
      _retryAfter = _now().add(unavailableRetryDelay);
    } else {
      if (_availability != SmartXRayAvailability.available) {
        _availability = SmartXRayAvailability.retryable;
      }
      final stale = _result;
      final info = _info;
      if (stale != null && info != null && _resultApplies(stale, info)) {
        // A failed refresh keeps the data that is still valid for this
        // position. The panel shows a quiet retry note instead of blanking.
        _status = SmartXRayStatus.ready;
      } else {
        _status = SmartXRayStatus.error;
      }
      _retryAfter = _now().add(
        error.kind == SmartXRayErrorKind.badRequest ||
                error.kind == SmartXRayErrorKind.invalidResponse ||
                error.kind == SmartXRayErrorKind.conflict
            ? unavailableRetryDelay
            : networkRetryDelay,
      );
    }
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _open = false;
    _cache.clear();
    _imageCache.clear();
    super.dispose();
  }
}

class _Selection {
  final SmartXRayApi api;
  final String itemId;
  final String mediaSourceId;
  final int? audioStreamIndex;
  final String audioLanguage;

  const _Selection({
    required this.api,
    required this.itemId,
    required this.mediaSourceId,
    required this.audioStreamIndex,
    required this.audioLanguage,
  });
}

class _CachedScene {
  final _Selection selection;
  final SmartXRayResult result;
  final DateTime fetchedAt;

  const _CachedScene({
    required this.selection,
    required this.result,
    required this.fetchedAt,
  });
}
