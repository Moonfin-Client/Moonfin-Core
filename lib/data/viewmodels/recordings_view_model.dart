import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../models/recording_group.dart';
import '../services/log_service.dart';
import '../services/recording_owners_service.dart';

/// A server date in local time, or null when the server has none.
DateTime? _serverDate(Object? value) => parseServerDate(value)?.toLocal();

class RecordingItem {
  final String id;

  /// The timer that records this, for a scheduled item. Its [id] is the
  /// program's, since the program carries the artwork.
  final String? timerId;
  final String name;
  final String? channelName;
  final String? episodeTitle;
  final String? seriesName;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? overview;
  final Map<String, dynamic>? imageTags;
  final String? parentThumbItemId;
  final String? parentThumbImageTag;
  final String? seriesId;
  final Map<String, dynamic> rawData;

  const RecordingItem({
    required this.id,
    this.timerId,
    required this.name,
    this.channelName,
    this.episodeTitle,
    this.seriesName,
    this.startDate,
    this.endDate,
    this.overview,
    this.imageTags,
    this.parentThumbItemId,
    this.parentThumbImageTag,
    this.seriesId,
    required this.rawData,
  });

  factory RecordingItem.fromJson(
    Map<String, dynamic> json, {
    String? timerId,
  }) {
    return RecordingItem(
      id: json['Id']?.toString() ?? '',
      timerId: timerId,
      name: json['Name'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      episodeTitle: json['EpisodeTitle'] as String?,
      seriesName: json['SeriesName'] as String?,
      startDate: _serverDate(json['StartDate']),
      endDate: _serverDate(json['EndDate']),
      overview: json['Overview'] as String?,
      imageTags: json['ImageTags'] as Map<String, dynamic>?,
      parentThumbItemId: json['ParentThumbItemId']?.toString(),
      parentThumbImageTag: json['ParentThumbImageTag'] as String?,
      seriesId: json['SeriesId']?.toString(),
      rawData: json,
    );
  }

  /// A scheduled timer, shown as its program when the server includes one.
  factory RecordingItem.fromTimer(TimerItem timer) {
    final program = timer.programInfo;
    if (program != null) {
      return RecordingItem.fromJson(program, timerId: timer.id);
    }
    return RecordingItem(
      id: timer.id,
      timerId: timer.id,
      name: timer.name,
      channelName: timer.channelName,
      startDate: timer.startDate,
      endDate: timer.endDate,
      rawData: timer.rawData,
    );
  }

  String get subtitle {
    final parts = <String>[];
    if (channelName != null && channelName!.isNotEmpty) parts.add(channelName!);
    if (episodeTitle != null && episodeTitle!.isNotEmpty) {
      parts.add(episodeTitle!);
    }
    return parts.join(' \u2022 ');
  }

  String? imageUrl(ImageApi imageApi) =>
      ownImageUrl(imageApi) ??
      (parentThumbItemId == null
          ? null
          : imageApi.getBackdropImageUrl(parentThumbItemId!, maxWidth: 400));

  /// The recording's own artwork, without borrowing from its parent.
  String? ownImageUrl(ImageApi imageApi) {
    if (imageTags != null && imageTags!.containsKey('Thumb')) {
      return imageApi.getBackdropImageUrl(id, maxWidth: 400);
    }
    if (imageTags != null && imageTags!.containsKey('Primary')) {
      return imageApi.getPrimaryImageUrl(
        id,
        maxHeight: 300,
        tag: imageTags!['Primary']?.toString(),
      );
    }
    return null;
  }
}

class TimerItem {
  final String id;
  final String name;
  final String? channelName;
  final String? seriesTimerId;
  final DateTime? startDate;
  final DateTime? endDate;
  final Map<String, dynamic>? programInfo;
  final Map<String, dynamic> rawData;

  const TimerItem({
    required this.id,
    required this.name,
    this.channelName,
    this.seriesTimerId,
    this.startDate,
    this.endDate,
    this.programInfo,
    required this.rawData,
  });

  factory TimerItem.fromJson(Map<String, dynamic> json) {
    return TimerItem(
      id: json['Id']?.toString() ?? '',
      name: json['Name'] as String? ?? '',
      channelName: json['ChannelName'] as String?,
      seriesTimerId: json['SeriesTimerId']?.toString(),
      startDate: _serverDate(json['StartDate']),
      endDate: _serverDate(json['EndDate']),
      programInfo: json['ProgramInfo'] as Map<String, dynamic>?,
      rawData: json,
    );
  }

  /// `/LiveTv/Timers` returns every timer the server keeps, including
  /// showings a series rule or the user cancelled and recordings that already
  /// finished or failed. Only the rest will still record.
  bool isUpcoming(DateTime now) {
    final status = rawData['Status']?.toString();
    if (status == 'Cancelled' || status == 'Completed' || status == 'Error') {
      return false;
    }
    final end = endDate;
    return end == null || end.isAfter(now);
  }
}

enum RecordingsState { loading, ready, error }

class RecordingsViewModel extends ChangeNotifier {
  final MediaServerClient _client;

  RecordingsViewModel(this._client);

  ImageApi get imageApi => _client.imageApi;

  RecordingsState _state = RecordingsState.loading;
  RecordingsState get state => _state;

  bool _rowsMissing = false;

  /// Whether a request failed during [load], so some recordings are left out
  /// while the rest show.
  bool get rowsMissing => _rowsMissing;

  List<RecordingItem> _recentRecordings = const [];
  List<RecordingItem> get recentRecordings => _recentRecordings;

  List<RecordingItem> _seriesRecordings = const [];
  List<RecordingItem> get seriesRecordings => _seriesRecordings;

  List<RecordingItem> _movieRecordings = const [];
  List<RecordingItem> get movieRecordings => _movieRecordings;

  List<RecordingItem> _sportsRecordings = const [];
  List<RecordingItem> get sportsRecordings => _sportsRecordings;

  List<RecordingItem> _kidsRecordings = const [];
  List<RecordingItem> get kidsRecordings => _kidsRecordings;

  List<RecordingItem> _scheduledNext24h = const [];
  List<RecordingItem> get scheduledNext24h => _scheduledNext24h;

  List<RecordingItem> _myRecordings = const [];

  /// The current user's own finished recordings, newest first. Filled by
  /// [load] when given the user's ids, for the My Recordings row.
  List<RecordingItem> get myRecordings => _myRecordings;

  // The finished rows as cards, built when their data lands.
  List<RecordingEntry> _recentEntries = const [];
  List<RecordingEntry> get recentEntries => _recentEntries;

  List<RecordingEntry> _seriesEntries = const [];
  List<RecordingEntry> get seriesEntries => _seriesEntries;

  List<RecordingEntry> _movieEntries = const [];
  List<RecordingEntry> get movieEntries => _movieEntries;

  List<RecordingEntry> _sportsEntries = const [];
  List<RecordingEntry> get sportsEntries => _sportsEntries;

  List<RecordingEntry> _kidsEntries = const [];
  List<RecordingEntry> get kidsEntries => _kidsEntries;

  List<RecordingEntry> _myEntries = const [];
  List<RecordingEntry> get myEntries => _myEntries;

  // The timers the Scheduled in Next 24 Hours row keeps, or null for all.
  Set<String>? _timerFilter;

  // Loads can overlap when the view is switched quickly, so only the newest
  // one fills the rows.
  int _loads = 0;
  int _myLoads = 0;

  RecordingItem? _focusedItem;
  RecordingItem? get focusedItem => _focusedItem;

  void setFocusedItem(RecordingItem item) {
    _focusedItem = item;
    notifyListeners();
  }

  /// Everyone's recordings. With [mine], the user's own recordings are read
  /// too, for [myRecordings].
  Future<void> load({MineIds? mine}) async {
    final load = ++_loads;
    _timerFilter = null;
    _rowsMissing = false;
    _state = RecordingsState.loading;
    notifyListeners();

    try {
      final myFuture = mine == null
          ? Future.value(const <RecordingItem>[])
          : _fetchOwnItems(mine.itemIds);
      final seriesFuture = _fetchAllRecordings(isSeries: true);
      final othersFuture = _fetchRecordings(limit: 40, isSeries: false);
      final moviesFuture = _fetchRecordings(isMovie: true);
      final sportsFuture = _fetchAllRecordings(isSports: true);
      final kidsFuture = _fetchAllRecordings(isKids: true);
      final timersFuture = _loadScheduledTimers();

      final series = await seriesFuture;
      final others = await othersFuture;
      final movies = await moviesFuture;
      final sports = await sportsFuture;
      final kids = await kidsFuture;
      await timersFuture;
      final my = await myFuture;
      if (load != _loads) return;

      if (mine != null) _setMyRecordings(my);
      _rowsMissing =
          others == null ||
          movies == null ||
          [series, sports, kids].any((r) => r.failed);
      _setRecent([
        ...series.items,
        ...?others,
      ], complete: series.complete);
      _seriesRecordings = series.items;
      _seriesEntries = groupRecordings(
        series.items,
        complete: series.complete,
      );
      _movieRecordings = movies ?? const [];
      _movieEntries = _singles(_movieRecordings);
      _sportsRecordings = sports.items;
      _sportsEntries = groupRecordings(
        sports.items,
        complete: sports.complete,
      );
      _kidsRecordings = kids.items;
      _kidsEntries = groupRecordings(kids.items, complete: kids.complete);
      _state = RecordingsState.ready;
    } catch (_) {
      if (load != _loads) return;
      _state = RecordingsState.error;
    }
    notifyListeners();
  }

  /// Reads only [myRecordings], alongside a [load] already under way.
  Future<void> loadMyRecordings(MineIds mine) async {
    final load = _loads;
    final myLoad = ++_myLoads;
    final my = await _fetchOwnItems(mine.itemIds);
    if (load != _loads || myLoad != _myLoads) return;
    _setMyRecordings(my);
    notifyListeners();
  }

  void _setMyRecordings(List<RecordingItem> items) {
    _myRecordings = items;
    _myEntries = groupRecordings(items);
  }

  /// The newest 40 cards. Grouping comes first, so one busy show can't leave
  /// the row nearly empty.
  void _setRecent(List<RecordingItem> items, {required bool complete}) {
    final sorted = _newestFirst(items);
    _recentEntries = groupRecordings(
      sorted,
      complete: complete,
    ).take(_recentCards).toList();
    final shown = Set<RecordingItem>.identity()
      ..addAll([
        for (final entry in _recentEntries)
          ...switch (entry) {
            SingleRecording(:final item) => [item],
            RecordingGroup(:final items) => items,
          },
      ]);
    _recentRecordings = sorted.where(shown.contains).toList();
  }

  static List<RecordingEntry> _singles(List<RecordingItem> items) => [
    for (final item in items) SingleRecording(item),
  ];

  /// By `DateCreated`, undated items last, otherwise keeping their order.
  static List<RecordingItem> _newestFirst(List<RecordingItem> items) {
    final dated = [
      for (final item in items)
        (item, parseServerDate(item.rawData['DateCreated'])),
    ];
    mergeSort(
      dated,
      compare: (a, b) {
        final ca = a.$2;
        final cb = b.$2;
        if (ca == null || cb == null) {
          return ca == null ? (cb == null ? 0 : 1) : -1;
        }
        return cb.compareTo(ca);
      },
    );
    return [for (final (item, _) in dated) item];
  }

  /// Only the user's own recordings and timers, every one of them rather than
  /// a filtered page of everyone's, split into the same rows as [load].
  Future<void> loadMine(MineIds ids) async {
    final load = ++_loads;
    _timerFilter = {for (final id in ids.timerIds) _normalizeId(id)};
    _rowsMissing = false;
    _state = RecordingsState.loading;
    notifyListeners();

    try {
      final itemsFuture = _fetchOwnItems(ids.itemIds, rethrowErrors: true);
      final timersFuture = _loadScheduledTimers();
      final items = await itemsFuture;
      await timersFuture;
      if (load != _loads) return;

      bool flag(RecordingItem item, String key) => item.rawData[key] == true;
      bool hasGenre(RecordingItem item, Set<String> genres) {
        final value = item.rawData['Genres'];
        return value is List && value.any((g) => genres.contains('$g'));
      }

      // The server sorts its own rows the same way: an episode is a series
      // recording, a movie a movie, and sports and kids go by genre.
      _setMyRecordings(items);
      _recentRecordings = items;
      _recentEntries = _myEntries;
      _seriesRecordings = items
          .where((i) => flag(i, 'IsSeries') || i.rawData['Type'] == 'Episode')
          .toList();
      _movieRecordings = items
          .where((i) => flag(i, 'IsMovie') || i.rawData['Type'] == 'Movie')
          .toList();
      _sportsRecordings = items
          .where((i) => flag(i, 'IsSports') || hasGenre(i, const {'Sports'}))
          .toList();
      _kidsRecordings = items
          .where(
            (i) =>
                flag(i, 'IsKids') ||
                hasGenre(i, const {'Kids', 'Children', 'Family'}),
          )
          .toList();
      _seriesEntries = groupRecordings(_seriesRecordings);
      _movieEntries = _singles(_movieRecordings);
      _sportsEntries = groupRecordings(_sportsRecordings);
      _kidsEntries = groupRecordings(_kidsRecordings);
      _state = RecordingsState.ready;
    } catch (_) {
      if (load != _loads) return;
      _state = RecordingsState.error;
    }
    notifyListeners();
  }

  static String _normalizeId(String id) => id.replaceAll('-', '').toLowerCase();

  // How many ids go in one request, so the query string stays short, and
  // how many of those requests run at once.
  static const _idsPerRequest = 50;
  static const _requestsInFlight = 4;

  /// Every item of [ids] the server still has, newest first.
  Future<List<RecordingItem>> _fetchOwnItems(
    Set<String> ids, {
    bool rethrowErrors = false,
  }) async {
    if (ids.isEmpty) return const [];
    final all = ids.toList();
    try {
      final chunks = [
        for (var i = 0; i < all.length; i += _idsPerRequest)
          all.sublist(i, (i + _idsPerRequest).clamp(0, all.length)),
      ];
      final items = <RecordingItem>[];
      var next = 0;
      Future<void> worker() async {
        while (next < chunks.length) {
          final chunk = chunks[next++];
          final page = await _client.itemsApi.getItems(
            ids: chunk,
            fields: 'ImageTags,Overview,Genres,DateCreated',
            sortBy: 'DateCreated',
            sortOrder: 'Descending',
          );
          items.addAll(_parseRecordings(page));
        }
      }

      await Future.wait([
        for (var i = 0; i < _requestsInFlight && i < chunks.length; i++)
          worker(),
      ]);
      return _newestFirst(items);
    } catch (_) {
      if (rethrowErrors) rethrow;
      return const [];
    }
  }

  static const _recordingFields = 'ImageTags,Overview,DateCreated';
  static const _recentCards = 40;
  static const _pageSize = 200;
  static const _maxRecordings = 2000;

  /// Newest first, or null when the read failed.
  Future<List<RecordingItem>?> _fetchRecordings({
    int limit = 60,
    bool? isSeries,
    bool? isMovie,
  }) async {
    try {
      final response = await _client.liveTvApi.getRecordings(
        limit: limit,
        fields: _recordingFields,
        enableImages: true,
        isSeries: isSeries,
        isMovie: isMovie,
      );
      return _newestFirst(_parseRecordings(response));
    } catch (_) {
      return null;
    }
  }

  /// Every matching recording, newest first. `complete` is false when some are
  /// missing, so counts can't be trusted, and `failed` true when that is because
  /// a request failed.
  Future<({List<RecordingItem> items, bool complete, bool failed})>
  _fetchAllRecordings({
    bool? isSeries,
    bool? isSports,
    bool? isKids,
  }) async {
    final items = <RecordingItem>[];
    final seen = <String>{};
    var start = 0;
    var complete = true;
    var failed = false;
    int? total;
    while (true) {
      final limit = math.min(_pageSize, _maxRecordings - start);
      final List<RecordingItem> page;
      try {
        final response = await _client.liveTvApi.getRecordings(
          startIndex: start == 0 ? null : start,
          limit: limit,
          fields: _recordingFields,
          enableImages: true,
          isSeries: isSeries,
          isSports: isSports,
          isKids: isKids,
        );
        page = _parseRecordings(response);
        total = (response['TotalRecordCount'] as num?)?.toInt() ?? total;
      } catch (_) {
        complete = false;
        failed = true;
        break;
      }

      final fresh = page
          .where((i) => i.id.isEmpty || seen.add(i.id))
          .toList();
      // A server that ignores StartIndex sends the same page again.
      if (start > 0 && page.isNotEmpty && fresh.every((i) => i.id.isEmpty)) {
        complete = false;
        break;
      }
      items.addAll(fresh);
      start += page.length;

      // A server may cap a page below the limit, so its total decides.
      final done = total != null && total > 0
          ? start >= total
          : page.length < limit;
      if (done) break;
      if (page.isEmpty) {
        complete = false;
        break;
      }
      if (start >= _maxRecordings) {
        complete = false;
        _logCapHit(total);
        break;
      }
    }
    return (items: _newestFirst(items), complete: complete, failed: failed);
  }

  void _logCapHit(int? total) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().log(
      LogCategory.general,
      'Recordings stopped loading at $_maxRecordings of ${total ?? 'unknown'}',
      level: LogLevel.warning,
    );
  }

  /// Re-reads only the Scheduled in Next 24 Hours row, after a timer changed.
  /// In the user's own view, [mine] replaces the timers it keeps.
  Future<void> refreshScheduled({MineIds? mine}) async {
    if (mine != null && _timerFilter != null) {
      _timerFilter = {for (final id in mine.timerIds) _normalizeId(id)};
    }
    await _loadScheduledTimers();
    notifyListeners();
  }

  Future<void> _loadScheduledTimers() async {
    try {
      final response = await _client.liveTvApi.getTimers();
      final items = (response['Items'] as List?) ?? [];
      final now = DateTime.now();
      final next24h = now.add(const Duration(days: 1));
      final filter = _timerFilter;

      _scheduledNext24h = items
          .cast<Map<String, dynamic>>()
          .map((json) => TimerItem.fromJson(json))
          .where(
            (t) =>
                t.startDate != null &&
                t.startDate!.isBefore(next24h) &&
                t.isUpcoming(now) &&
                (filter == null || filter.contains(_normalizeId(t.id))),
          )
          .map(RecordingItem.fromTimer)
          .toList();
    } catch (_) {}
  }

  List<RecordingItem> _parseRecordings(Map<String, dynamic> response) {
    final items = (response['Items'] as List?) ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map((json) => RecordingItem.fromJson(json))
        .toList();
  }
}
