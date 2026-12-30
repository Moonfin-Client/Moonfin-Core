import 'dart:convert';

/// How a playlist is read: an Xtream Codes login or a plain M3U link.
enum IptvPlaylistType { xtreamCodes, m3u }

/// The container an Xtream Codes server is asked for. Most players take
/// either, and HLS is the safer choice on a flaky link.
enum IptvStreamFormat { ts, m3u8 }

/// One IPTV playlist the viewer added. Everything but [password] is kept in
/// the app's preferences. The password goes to secure storage.
class IptvPlaylistConfig {
  final String id;
  final String name;
  final IptvPlaylistType type;
  final bool enabled;

  /// Xtream Codes: the panel's base address, like `http://host:8080`.
  final String serverUrl;
  final String username;
  final String password;

  /// M3U: the link to the playlist.
  final String m3uUrl;

  /// An XMLTV guide. Xtream Codes serves one itself, so this is only needed
  /// to use a different guide, or for an M3U playlist with no `url-tvg`.
  final String xmltvUrl;
  final IptvStreamFormat streamFormat;

  const IptvPlaylistConfig({
    required this.id,
    required this.name,
    required this.type,
    this.enabled = true,
    this.serverUrl = '',
    this.username = '',
    this.password = '',
    this.m3uUrl = '',
    this.xmltvUrl = '',
    this.streamFormat = IptvStreamFormat.ts,
  });

  bool get isXtream => type == IptvPlaylistType.xtreamCodes;

  /// Whether enough is filled in to try the playlist.
  bool get isValid {
    if (name.trim().isEmpty) return false;
    final xmltv = xmltvUrl.trim();
    if (xmltv.isNotEmpty && !_isHttpUrl(xmltv)) return false;
    if (isXtream) {
      return _isHttpUrl(serverUrl) &&
          username.trim().isNotEmpty &&
          password.isNotEmpty;
    }
    return _isHttpUrl(m3uUrl);
  }

  static bool _isHttpUrl(String raw) {
    final uri = Uri.tryParse(raw.trim());
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  IptvPlaylistConfig copyWith({
    String? name,
    IptvPlaylistType? type,
    bool? enabled,
    String? serverUrl,
    String? username,
    String? password,
    String? m3uUrl,
    String? xmltvUrl,
    IptvStreamFormat? streamFormat,
  }) => IptvPlaylistConfig(
    id: id,
    name: name ?? this.name,
    type: type ?? this.type,
    enabled: enabled ?? this.enabled,
    serverUrl: serverUrl ?? this.serverUrl,
    username: username ?? this.username,
    password: password ?? this.password,
    m3uUrl: m3uUrl ?? this.m3uUrl,
    xmltvUrl: xmltvUrl ?? this.xmltvUrl,
    streamFormat: streamFormat ?? this.streamFormat,
  );

  /// Everything but the password, for plain preferences.
  Map<String, dynamic> toJsonWithoutSecrets() => {
    'id': id,
    'name': name,
    'type': type.name,
    'enabled': enabled,
    'serverUrl': serverUrl,
    'username': username,
    'm3uUrl': m3uUrl,
    'xmltvUrl': xmltvUrl,
    'streamFormat': streamFormat.name,
  };

  factory IptvPlaylistConfig.fromJson(
    Map<String, dynamic> json, {
    String password = '',
  }) => IptvPlaylistConfig(
    id: json['id']?.toString() ?? '',
    name: json['name']?.toString() ?? '',
    type: IptvPlaylistType.values.firstWhere(
      (t) => t.name == json['type'],
      orElse: () => IptvPlaylistType.m3u,
    ),
    enabled: json['enabled'] != false,
    serverUrl: json['serverUrl']?.toString() ?? '',
    username: json['username']?.toString() ?? '',
    password: password,
    m3uUrl: json['m3uUrl']?.toString() ?? '',
    xmltvUrl: json['xmltvUrl']?.toString() ?? '',
    streamFormat: IptvStreamFormat.values.firstWhere(
      (f) => f.name == json['streamFormat'],
      orElse: () => IptvStreamFormat.ts,
    ),
  );

  static String encodeList(List<IptvPlaylistConfig> playlists) =>
      jsonEncode([for (final p in playlists) p.toJsonWithoutSecrets()]);

  static List<Map<String, dynamic>> decodeList(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final entry in decoded)
          if (entry is Map) Map<String, dynamic>.from(entry),
      ];
    } catch (_) {
      return const [];
    }
  }
}

/// Why a playlist test came back empty handed.
enum IptvTestFailure {
  /// The address is not one this can ask.
  invalidAddress,

  /// The panel answered but refused the login.
  authFailed,

  /// The server could not be reached, or did not answer in time.
  network,

  /// The answer was not a playlist or a panel.
  badResponse,

  /// A playlist with no channels in it.
  empty,
}

/// What testing a playlist found.
class IptvTestResult {
  final bool success;
  final int channelCount;
  final int groupCount;
  final IptvTestFailure? failure;

  /// The server's own words or the HTTP status, to show beside [failure].
  final String? detail;

  /// Xtream Codes only: what the panel says of the account, like `Active`.
  final String? accountStatus;

  const IptvTestResult({
    required this.success,
    this.channelCount = 0,
    this.groupCount = 0,
    this.failure,
    this.detail,
    this.accountStatus,
  });
}

/// A channel as a playlist lists it, before it is given an id of the app's.
class IptvParsedChannel {
  /// Stable within its playlist: the provider's stream id, or a hash of the
  /// stream address.
  final String streamId;
  final String name;
  final String? number;
  final String? logoUrl;

  /// The id the guide uses for this channel, when the playlist names one.
  final String? epgChannelId;
  final String streamUrl;
  final List<String> groups;

  const IptvParsedChannel({
    required this.streamId,
    required this.name,
    this.number,
    this.logoUrl,
    this.epgChannelId,
    required this.streamUrl,
    this.groups = const [],
  });
}

/// One showing from an XMLTV guide.
class IptvParsedProgram {
  final String id;

  /// The XMLTV channel id.
  final String channelKey;
  final String title;
  final String? subtitle;
  final String? overview;
  final DateTime startUtc;
  final DateTime endUtc;
  final String? iconUrl;
  final bool isMovie;
  final bool isSeries;
  final bool isSports;
  final bool isNews;
  final bool isKids;
  final bool isPremiere;
  final bool isRepeat;
  final int? season;
  final int? episode;
  final String? rating;

  const IptvParsedProgram({
    required this.id,
    required this.channelKey,
    required this.title,
    this.subtitle,
    this.overview,
    required this.startUtc,
    required this.endUtc,
    this.iconUrl,
    this.isMovie = false,
    this.isSeries = false,
    this.isSports = false,
    this.isNews = false,
    this.isKids = false,
    this.isPremiere = false,
    this.isRepeat = false,
    this.season,
    this.episode,
    this.rating,
  });
}

/// A parsed XMLTV guide.
class IptvXmltvCatalog {
  /// Programs by XMLTV channel id, ordered by start.
  final Map<String, List<IptvParsedProgram>> programsByChannelId;

  /// Normalized display name to XMLTV channel id, for playlists whose
  /// channels name no guide id.
  final Map<String, String> channelIdByDisplayName;

  const IptvXmltvCatalog({
    this.programsByChannelId = const {},
    this.channelIdByDisplayName = const {},
  });
}

/// A name with the decoration playlists add taken off, so the same channel
/// lines up between a playlist and a guide.
String normalizeIptvName(String name) => name
    .toLowerCase()
    .replaceAll(RegExp(r'\b(hd|fhd|uhd|sd|4k|hevc|h265)\b'), ' ')
    .replaceAll(RegExp(r'[^a-z0-9]+'), '');

final _sportsKeywordsPattern = RegExp(
  r'sport|\b(football|soccer|basketball|baseball|hockey|golf|tennis|boxing|wrestling|mma|ufc|martial\s+arts|racing|motorsport|nascar|formula\s*1|f1|rugby|cricket|volleyball|cycling|athletics|olympics|lacrosse|softball|gymnastics|skiing|snowboarding|skating|surfing|snooker|darts|bowling|rodeo|equestrian|nfl|nba|mlb|nhl|mls|ncaa|pga|wwe|aew|epl|uefa|fifa)\b',
  caseSensitive: false,
);

final _sportsChannelExtraPattern = RegExp(
  r'\b(espn\w*|fs1|fs2|dazn|tsn|bein|ppv|redzone|eurosport|stadium|golf\s+channel|tennis\s+channel|sec\s+network|acc\s+network|big\s+ten|live\s*events?)\b',
  caseSensitive: false,
);

/// True when an XMLTV `<category>` label describes sports programming.
bool isSportsCategoryText(String text) => _sportsKeywordsPattern.hasMatch(text);

/// True when a channel's group labels or display name identify it as a sports
/// channel (even when its EPG omits sports category tags or is missing).
bool isSportsChannelMetadata({
  required String name,
  Iterable<String> groups = const [],
}) =>
    _sportsKeywordsPattern.hasMatch(name) ||
    _sportsChannelExtraPattern.hasMatch(name) ||
    groups.any(
      (g) =>
          _sportsKeywordsPattern.hasMatch(g) ||
          _sportsChannelExtraPattern.hasMatch(g),
    );
