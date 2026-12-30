import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:uuid/uuid.dart';

import '../../../auth/store/credential_store.dart';
import 'iptv_models.dart';
import 'm3u_parser.dart';
import 'xmltv_parser.dart';

/// The playlist the channel with [channelId] came from, or null when it is
/// not a direct IPTV channel.
String? iptvPlaylistIdOf(String channelId) {
  final parts = channelId.split(':');
  return parts.length >= 3 && parts.first == 'iptv' ? parts[1] : null;
}

/// Direct IPTV channels carry this prefix in their ids.
bool isIptvChannelId(String id) => id.startsWith('iptv:');

/// Direct IPTV showings carry this prefix in their ids.
bool isIptvProgramId(String id) => id.startsWith('iptvprog:');

/// Keeps the viewer's IPTV playlists, loads their channels and guides, and
/// remembers which of the server's own tuners they switched off.
///
/// Channels and programs come out in the shape a Jellyfin server would send
/// them, so the Live TV guide treats them like any other.
class IptvSourceService extends ChangeNotifier {
  IptvSourceService(this._store, {this._credentials, Dio? dio})
    : _dio = dio ?? _defaultDio();

  static const playlistsKey = 'pref_iptv_playlists_v1';
  static const disabledSourcesKey = 'pref_live_tv_disabled_sources_v1';
  static const favoritesKey = 'pref_iptv_favorite_channels_v1';
  static const _secretPrefix = 'iptv_playlist_';

  /// The id the server's own Live TV is switched off by.
  static const serverSourceId = 'server:default';

  static const channelCacheLife = Duration(minutes: 15);
  static const guideCacheLife = Duration(minutes: 30);

  final PreferenceStore _store;
  final CredentialStore? _credentials;
  final Dio _dio;

  List<IptvPlaylistConfig> _playlists = const [];
  Set<String> _disabledSources = const {};
  Set<String> _favorites = const {};
  int _configRevision = 0;

  /// Increments only when playlists or server tuner toggles change, or when
  /// the user explicitly asks to refresh a playlist (never on background EPG
  /// cache fills).
  int get configRevision => _configRevision;

  void _notifyConfigChanged() {
    _configRevision++;
    notifyListeners();
  }

  /// Drops cached data for [id] and signals listeners to reload the guide.
  void refreshPlaylist(String id) {
    invalidateCache(id);
    _notifyConfigChanged();
  }

  final Map<String, _ChannelEntry> _channelCache = {};
  final Map<String, Future<_ChannelEntry>> _channelLoads = {};
  final Map<String, _GuideEntry> _guideCache = {};
  final Map<String, Future<_GuideEntry?>> _guideLoads = {};
  final Map<String, ({String playlistId, IptvParsedChannel channel})> _index =
      {};
  final Map<String, Map<String, dynamic>> _programIndex = {};

  static Dio _defaultDio() => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 90),
      headers: kIsWeb ? null : const {'User-Agent': 'Moonfin'},
    ),
  );

  static String newPlaylistId() => const Uuid().v4().substring(0, 8);

  Future<void> init() async {
    _playlists = await _loadPlaylists();
    _disabledSources = Set.unmodifiable(
      _store.getStringList(disabledSourcesKey) ?? const <String>[],
    );
    _favorites = Set.unmodifiable(
      _store.getStringList(favoritesKey) ?? const <String>[],
    );
  }

  Future<List<IptvPlaylistConfig>> _loadPlaylists() async {
    final loaded = <IptvPlaylistConfig>[];
    for (final json in IptvPlaylistConfig.decodeList(
      _store.getString(playlistsKey),
    )) {
      final id = json['id']?.toString() ?? '';
      if (id.isEmpty) continue;
      loaded.add(
        IptvPlaylistConfig.fromJson(
          json,
          password: await _credentials?.getToken('$_secretPrefix$id') ?? '',
        ),
      );
    }
    return List.unmodifiable(loaded);
  }

  // --- Playlists -----------------------------------------------------------

  List<IptvPlaylistConfig> get playlists => _playlists;

  Iterable<IptvPlaylistConfig> get enabledPlaylists =>
      _playlists.where((p) => p.enabled && p.isValid);

  bool get hasEnabledPlaylists => enabledPlaylists.isNotEmpty;

  IptvPlaylistConfig? playlistById(String id) =>
      _playlists.where((p) => p.id == id).firstOrNull;

  Future<void> upsertPlaylist(IptvPlaylistConfig config) async {
    final next = [..._playlists];
    final at = next.indexWhere((p) => p.id == config.id);
    if (at < 0) {
      next.add(config);
    } else {
      next[at] = config;
    }
    await _credentials?.saveToken('$_secretPrefix${config.id}', config.password);
    await _savePlaylists(next);
    invalidateCache(config.id);
    _notifyConfigChanged();
  }

  Future<void> removePlaylist(String id) async {
    await _credentials?.deleteToken('$_secretPrefix$id');
    await _savePlaylists([
      for (final p in _playlists)
        if (p.id != id) p,
    ]);
    _favorites = Set.unmodifiable({
      for (final f in _favorites)
        if (iptvPlaylistIdOf(f) != id) f,
    });
    await _store.setStringList(favoritesKey, _favorites.toList());
    invalidateCache(id);
    _notifyConfigChanged();
  }

  Future<void> setPlaylistEnabled(String id, bool enabled) async {
    final playlist = playlistById(id);
    if (playlist == null || playlist.enabled == enabled) return;
    await _savePlaylists([
      for (final p in _playlists)
        if (p.id == id) p.copyWith(enabled: enabled) else p,
    ]);
    _notifyConfigChanged();
  }

  Future<void> _savePlaylists(List<IptvPlaylistConfig> next) async {
    _playlists = List.unmodifiable(next);
    // Without secure storage the password has nowhere safe to go, so it is
    // asked for again rather than written beside the rest.
    await _store.setString(
      playlistsKey,
      IptvPlaylistConfig.encodeList(next),
    );
  }

  // --- The server's own sources --------------------------------------------

  Set<String> get disabledServerSources => _disabledSources;

  bool isServerSourceEnabled(String id) => !_disabledSources.contains(id);

  Future<void> setServerSourceEnabled(String id, bool enabled) async {
    if (isServerSourceEnabled(id) == enabled) return;
    final next = {..._disabledSources};
    enabled ? next.remove(id) : next.add(id);
    _disabledSources = Set.unmodifiable(next);
    await _store.setStringList(disabledSourcesKey, next.toList()..sort());
    _notifyConfigChanged();
  }

  // --- Favorites -----------------------------------------------------------

  bool isFavorite(String channelId) => _favorites.contains(channelId);

  Future<void> setFavorite(String channelId, bool favorite) async {
    if (isFavorite(channelId) == favorite) return;
    final next = {..._favorites};
    favorite ? next.add(channelId) : next.remove(channelId);
    _favorites = Set.unmodifiable(next);
    await _store.setStringList(favoritesKey, next.toList()..sort());
  }

  // --- Testing -------------------------------------------------------------

  Future<IptvTestResult> testPlaylist(IptvPlaylistConfig draft) async {
    if (!draft.isValid) {
      return const IptvTestResult(
        success: false,
        failure: IptvTestFailure.invalidAddress,
      );
    }
    try {
      if (draft.isXtream) {
        final account = await _xtreamGet(draft, null);
        final info = account is Map ? account['user_info'] : null;
        if (info is! Map) {
          return const IptvTestResult(
            success: false,
            failure: IptvTestFailure.badResponse,
          );
        }
        final authorized = '${info['auth']}' == '1';
        final status = info['status']?.toString();
        if (!authorized || (status != null && status.toLowerCase() != 'active')) {
          return IptvTestResult(
            success: false,
            failure: IptvTestFailure.authFailed,
            detail: status,
            accountStatus: status,
          );
        }
        final categories = await _xtreamGet(draft, 'get_live_categories');
        final streams = await _xtreamGet(draft, 'get_live_streams');
        final count = streams is List ? streams.length : 0;
        if (count == 0) {
          return IptvTestResult(
            success: false,
            failure: IptvTestFailure.empty,
            accountStatus: status,
          );
        }
        return IptvTestResult(
          success: true,
          channelCount: count,
          groupCount: categories is List ? categories.length : 0,
          accountStatus: status,
        );
      }
      final result = await _fetchM3u(draft);
      if (result.channels.isEmpty) {
        return const IptvTestResult(
          success: false,
          failure: IptvTestFailure.empty,
        );
      }
      return IptvTestResult(
        success: true,
        channelCount: result.channels.length,
        groupCount: result.groups.length,
      );
    } on DioException catch (e) {
      return IptvTestResult(
        success: false,
        failure: IptvTestFailure.network,
        detail: e.response?.statusCode?.toString() ?? e.type.name,
      );
    } catch (e) {
      return IptvTestResult(
        success: false,
        failure: IptvTestFailure.badResponse,
        detail: '$e',
      );
    }
  }

  // --- Channels ------------------------------------------------------------

  /// Every channel of every enabled playlist, in the shape the guide reads.
  /// One playlist failing leaves the others.
  Future<List<Map<String, dynamic>>> getChannels({
    bool forceRefresh = false,
  }) async {
    final playlists = enabledPlaylists.toList();
    final entries = await Future.wait([
      for (final p in playlists)
        _channelsFor(p, force: forceRefresh).then<_ChannelEntry?>(
          (e) => e,
          onError: (Object _) => null,
        ),
    ]);
    final raw = <Map<String, dynamic>>[];
    for (var i = 0; i < playlists.length; i++) {
      final entry = entries[i];
      if (entry == null) continue;
      for (final channel in entry.channels) {
        raw.add(_rawChannel(playlists[i], channel));
      }
    }
    return raw;
  }

  Map<String, dynamic> _rawChannel(
    IptvPlaylistConfig playlist,
    IptvParsedChannel channel,
  ) {
    final id = 'iptv:${playlist.id}:${channel.streamId}';
    return {
      'Id': id,
      'Name': channel.name,
      'Type': 'TvChannel',
      'ChannelNumber': ?channel.number,
      'ImageTags': {
        if (channel.logoUrl != null) 'Primary': channel.logoUrl,
      },
      'UserData': {'IsFavorite': isFavorite(id)},
      'ChannelGroups': channel.groups,
      'SourceId': 'iptv:${playlist.id}',
      'SourceName': playlist.name,
    };
  }

  Future<_ChannelEntry> _channelsFor(
    IptvPlaylistConfig playlist, {
    bool force = false,
  }) {
    final cached = _channelCache[playlist.id];
    if (!force &&
        cached != null &&
        DateTime.now().difference(cached.at) < channelCacheLife) {
      return Future.value(cached);
    }
    return _channelLoads[playlist.id] ??= _loadChannels(playlist).whenComplete(
      () { _channelLoads.remove(playlist.id); },
    );
  }

  Future<_ChannelEntry> _loadChannels(IptvPlaylistConfig playlist) async {
    final List<IptvParsedChannel> channels;
    String? guideUrl;
    if (playlist.isXtream) {
      final categories = await _xtreamGet(playlist, 'get_live_categories');
      final streams = await _xtreamGet(playlist, 'get_live_streams');
      final names = {
        if (categories is List)
          for (final c in categories)
            if (c is Map) '${c['category_id']}': '${c['category_name']}'.trim(),
      };
      final extension = playlist.streamFormat.name;
      final base = _trimSlash(playlist.serverUrl.trim());
      channels = [
        if (streams is List)
          for (final s in streams)
            if (s is Map && s['stream_id'] != null)
              IptvParsedChannel(
                streamId: '${s['stream_id']}',
                name: '${s['name'] ?? ''}'.trim(),
                number: _channelNumber(s['num']),
                logoUrl: _nonEmpty(s['stream_icon']),
                epgChannelId: _nonEmpty(s['epg_channel_id']),
                streamUrl:
                    '$base/live/${Uri.encodeComponent(playlist.username)}'
                    '/${Uri.encodeComponent(playlist.password)}'
                    '/${s['stream_id']}.$extension',
                groups: [
                  if (names['${s['category_id']}'] case final group?)
                    if (group.isNotEmpty) group,
                ],
              ),
      ];
    } else {
      final result = await _fetchM3u(playlist);
      channels = result.channels;
      guideUrl = result.guideUrl;
    }
    final entry = _ChannelEntry(DateTime.now(), channels, guideUrl);
    _channelCache[playlist.id] = entry;
    _index.removeWhere((_, v) => v.playlistId == playlist.id);
    for (final channel in channels) {
      _index['iptv:${playlist.id}:${channel.streamId}'] = (
        playlistId: playlist.id,
        channel: channel,
      );
    }
    return entry;
  }

  static String? _channelNumber(Object? value) {
    final text = '$value'.trim();
    return value == null || text.isEmpty || text == '0' ? null : text;
  }

  static String? _nonEmpty(Object? value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? null : text;
  }

  Future<M3uParseResult> _fetchM3u(IptvPlaylistConfig playlist) async {
    final response = await _dio.get<String>(
      playlist.m3uUrl.trim(),
      options: Options(responseType: ResponseType.plain),
    );
    return compute(parseM3uPlaylist, response.data ?? '');
  }

  /// Asks an Xtream Codes panel. [action] null asks for the account itself.
  Future<dynamic> _xtreamGet(IptvPlaylistConfig playlist, String? action) async {
    final response = await _dio.get<dynamic>(
      '${_trimSlash(playlist.serverUrl.trim())}/player_api.php',
      queryParameters: {
        'username': playlist.username,
        'password': playlist.password,
        'action': ?action,
      },
      options: Options(responseType: ResponseType.plain),
    );
    final data = response.data;
    if (data is! String) return data;
    try {
      return jsonDecode(data);
    } on FormatException {
      return null;
    }
  }

  static String _trimSlash(String url) =>
      url.endsWith('/') ? url.substring(0, url.length - 1) : url;

  /// The address a channel plays from, loading its playlist first if needed.
  /// Kept out of the channel's data so a password never travels with it.
  Future<String?> resolveStreamUrl(String channelId) async {
    final playlistId = iptvPlaylistIdOf(channelId);
    final playlist = playlistId == null ? null : playlistById(playlistId);
    if (playlist == null || !playlist.enabled) return null;
    var known = _index[channelId];
    if (known == null) {
      try {
        await _channelsFor(playlist);
      } catch (_) {
        return null;
      }
      known = _index[channelId];
    }
    return known?.channel.streamUrl;
  }

  // --- Guide ---------------------------------------------------------------

  /// The showings of [channelIds] between [startDate] and [endDate], as a
  /// server would list them. A genre flag keeps only that genre's showings.
  Future<List<Map<String, dynamic>>> getGuide({
    required List<String> channelIds,
    DateTime? startDate,
    DateTime? endDate,
    bool? isMovie,
    bool? isSeries,
    bool? isSports,
    bool? isNews,
    bool? isKids,
  }) async {
    final start = (startDate ?? DateTime.now()).toUtc();
    final end = (endDate ?? start.add(const Duration(hours: 3))).toUtc();

    final byPlaylist = <String, List<String>>{};
    for (final id in channelIds) {
      final playlistId = iptvPlaylistIdOf(id);
      if (playlistId != null) (byPlaylist[playlistId] ??= []).add(id);
    }

    bool keeps(IptvParsedProgram p, bool channelIsSports) =>
        (isMovie != true || p.isMovie) &&
        (isSeries != true || p.isSeries) &&
        (isSports != true || p.isSports || channelIsSports) &&
        (isNews != true || p.isNews) &&
        (isKids != true || p.isKids);

    final programs = <Map<String, dynamic>>[];
    for (final entry in byPlaylist.entries) {
      final playlist = playlistById(entry.key);
      if (playlist == null || !playlist.enabled) continue;
      final guide = await _guideFor(playlist);
      if (guide == null) continue;
      final channels = _channelCache[playlist.id];
      if (channels == null) continue;
      for (final id in entry.value) {
        final channel = _index[id]?.channel;
        if (channel == null) continue;
        final channelIsSports = isSportsChannelMetadata(
          name: channel.name,
          groups: channel.groups,
        );
        for (final program in _programsOf(guide, channel)) {
          if (!program.endUtc.isAfter(start) ||
              !program.startUtc.isBefore(end) ||
              !keeps(program, channelIsSports)) {
            continue;
          }
          programs.add(
            _rawProgram(
              playlist.id,
              id,
              channel,
              program,
              forceSports: isSports == true && channelIsSports,
            ),
          );
        }
      }
    }
    programs.sort(
      (a, b) => (a['StartDate'] as String).compareTo(b['StartDate'] as String),
    );
    return programs;
  }

  List<IptvParsedProgram> _programsOf(
    _GuideEntry guide,
    IptvParsedChannel channel,
  ) {
    final key =
        channel.epgChannelId ??
        guide.catalog.channelIdByDisplayName[normalizeIptvName(channel.name)];
    if (key == null) return const [];
    return guide.catalog.programsByChannelId[key] ??
        guide.catalog.programsByChannelId[
            guide.catalog.channelIdByDisplayName[normalizeIptvName(
              channel.name,
            )]] ??
        const [];
  }

  Map<String, dynamic> _rawProgram(
    String playlistId,
    String channelId,
    IptvParsedChannel channel,
    IptvParsedProgram program, {
    bool forceSports = false,
  }) {
    final raw = <String, dynamic>{
      'Id': 'iptvprog:$playlistId:${channel.streamId}:${program.id}',
      'Type': 'Program',
      'ChannelId': channelId,
      'ChannelName': channel.name,
      'Name': program.title,
      'EpisodeTitle': ?program.subtitle,
      'Overview': ?program.overview,
      'StartDate': program.startUtc.toIso8601String(),
      'EndDate': program.endUtc.toIso8601String(),
      'IsMovie': program.isMovie,
      'IsSeries': program.isSeries,
      'IsSports': program.isSports || forceSports,
      'IsNews': program.isNews,
      'IsKids': program.isKids,
      'IsPremiere': program.isPremiere,
      'IsRepeat': program.isRepeat,
      'ParentIndexNumber': ?program.season,
      'IndexNumber': ?program.episode,
      'OfficialRating': ?program.rating,
      'ImageTags': {
        if (program.iconUrl != null) 'Primary': program.iconUrl,
      },
    };
    _programIndex[raw['Id'] as String] = raw;
    return raw;
  }

  Map<String, dynamic>? getCachedProgram(String programId) =>
      _programIndex[programId];

  /// Showings whose title or episode title contain [query], across every
  /// guide loaded so far, so a search reaches channels the guide has not
  /// scrolled to.
  List<Map<String, dynamic>> searchCachedPrograms(
    String query, {
    required DateTime from,
    required DateTime to,
    int limit = 50,
  }) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return const [];
    final start = from.toUtc();
    final end = to.toUtc();
    final found = <Map<String, dynamic>>[];
    for (final playlist in enabledPlaylists) {
      final guide = _guideCache[playlist.id];
      final channels = _channelCache[playlist.id];
      if (guide == null || channels == null) continue;
      for (final channel in channels.channels) {
        final id = 'iptv:${playlist.id}:${channel.streamId}';
        for (final program in _programsOf(guide, channel)) {
          if (!program.endUtc.isAfter(start) ||
              !program.startUtc.isBefore(end)) {
            continue;
          }
          final text =
              '${program.title} ${program.subtitle ?? ''}'.toLowerCase();
          if (!text.contains(needle)) continue;
          found.add(_rawProgram(playlist.id, id, channel, program));
        }
      }
    }
    found.sort(
      (a, b) => (a['StartDate'] as String).compareTo(b['StartDate'] as String),
    );
    return found.length > limit ? found.sublist(0, limit) : found;
  }

  Future<_GuideEntry?> _guideFor(IptvPlaylistConfig playlist) async {
    final cached = _guideCache[playlist.id];
    if (cached != null &&
        DateTime.now().difference(cached.at) < guideCacheLife) {
      return cached;
    }
    return _guideLoads[playlist.id] ??= _loadGuide(playlist).whenComplete(
      () { _guideLoads.remove(playlist.id); },
    );
  }

  Future<_GuideEntry?> _loadGuide(IptvPlaylistConfig playlist) async {
    String? url = playlist.xmltvUrl.trim();
    if (url.isEmpty) {
      if (playlist.isXtream) {
        url =
            '${_trimSlash(playlist.serverUrl.trim())}/xmltv.php'
            '?username=${Uri.encodeQueryComponent(playlist.username)}'
            '&password=${Uri.encodeQueryComponent(playlist.password)}';
      } else {
        url = (_channelCache[playlist.id] ??
                    await _channelsFor(playlist).catchError(
                      (Object _) => _ChannelEntry(DateTime.now(), const [], null),
                    ))
                .guideUrl;
      }
    }
    if (url == null || url.isEmpty) return null;
    try {
      final response = await _dio.get<List<int>>(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(minutes: 3),
        ),
      );
      final data = response.data;
      if (data == null) return null;
      final catalog = await compute(
        parseXmltvBytes,
        Uint8List.fromList(data),
      );
      final entry = _GuideEntry(DateTime.now(), catalog);
      _programIndex.removeWhere((id, _) => id.startsWith('iptvprog:${playlist.id}:'));
      _guideCache[playlist.id] = entry;
      return entry;
    } catch (_) {
      return null;
    }
  }

  /// Drops what was loaded, so the next ask goes to the server again.
  void invalidateCache([String? playlistId]) {
    if (playlistId == null) {
      _channelCache.clear();
      _guideCache.clear();
      _index.clear();
      _programIndex.clear();
      return;
    }
    _channelCache.remove(playlistId);
    _guideCache.remove(playlistId);
    _index.removeWhere((id, _) => iptvPlaylistIdOf(id) == playlistId);
    _programIndex.removeWhere((id, _) => id.startsWith('iptvprog:$playlistId:'));
  }
}

class _ChannelEntry {
  final DateTime at;
  final List<IptvParsedChannel> channels;
  final String? guideUrl;

  const _ChannelEntry(this.at, this.channels, this.guideUrl);
}

class _GuideEntry {
  final DateTime at;
  final IptvXmltvCatalog catalog;

  const _GuideEntry(this.at, this.catalog);
}
