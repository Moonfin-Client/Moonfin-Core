import 'dart:convert';

import 'package:server_core/server_core.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../database/offline_database.dart';

class AggregatedItem {
  final String id;
  final String serverId;
  final Map<String, dynamic> rawData;

  const AggregatedItem({
    required this.id,
    required this.serverId,
    required this.rawData,
  });

  factory AggregatedItem.fromOffline(DownloadedItem row) {
    final rawData = jsonDecode(row.metadataJson) as Map<String, dynamic>;
    return AggregatedItem(
      id: row.itemId,
      serverId: row.serverId,
      rawData: rawData,
    );
  }

  String get name => rawData['Name'] as String? ?? '';
  String? get originalTitle => rawData['OriginalTitle'] as String?;
  String? get sortName => rawData['SortName'] as String?;
  String? get type => rawData['Type'] as String?;

  /// The channel a live TV program belongs to. Read through toString because
  /// Emby returns numeric ids.
  String? get channelId => rawData['ChannelId']?.toString();

  /// Whether this item is music/audio content (track, audiobook, or any item
  /// whose server MediaType is Audio). Used to decide when to show the music
  /// mini-player and when to keep the audio media session alive.
  bool get isAudioLike =>
      type == 'Audio' || type == 'AudioBook' || rawData['MediaType'] == 'Audio';

  /// Whether the item is a container/folder on the server.
  bool get isFolder =>
      rawData['IsFolder'] == true || (childCount ?? 0) > 0;

  bool get canDelete => rawData['CanDelete'] as bool? ?? false;
  String? get seriesName => rawData['SeriesName'] as String?;
  String? get originalLanguage => rawData['OriginalLanguage'] as String?;
  int? get productionYear => _toInt(rawData['ProductionYear']);
  double? get communityRating =>
      (rawData['CommunityRating'] as num?)?.toDouble();
  String? get overview => rawData['Overview'] as String?;
  String? get officialRating => rawData['OfficialRating'] as String?;
  int? get indexNumber => _toInt(rawData['IndexNumber']);
  int? get parentIndexNumber => _toInt(rawData['ParentIndexNumber']);

  /// The last episode a multi-episode file covers (2 for an E01-E02 file);
  /// null for a single episode.
  int? get indexNumberEnd {
    final start = indexNumber;
    final end = _toInt(rawData['IndexNumberEnd']);
    return start != null && end != null && end > start ? end : null;
  }

  /// The episode number as shown: "5", or "5-6" for a multi-episode file.
  String? get episodeNumberText {
    final start = indexNumber;
    if (start == null) return null;
    final end = indexNumberEnd;
    return end == null ? '$start' : '$start-$end';
  }

  /// "S2:E5", or "S2:E5-6" for one file holding several episodes, for titles
  /// built without a widget context.
  String? get seasonEpisodeCode => seasonEpisodeLabel(currentAppLocalizations());

  String? seasonEpisodeLabel(AppLocalizations l10n) {
    final season = parentIndexNumber;
    final first = indexNumber;
    if (season == null || first == null) return null;
    final last = indexNumberEnd;
    return last == null
        ? l10n.seasonEpisodeLabel(season, first)
        : l10n.seasonEpisodeRangeLabel(season, first, last);
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  int? get runTimeTicks => _toInt(rawData['RunTimeTicks']);
  Duration? get runtime =>
      runTimeTicks != null ? Duration(microseconds: runTimeTicks! ~/ 10) : null;

  List<String> get genres => _toListOfStrings(rawData['Genres']);

  String? get primaryImageTag =>
      (rawData['ImageTags'] as Map?)?['Primary'] as String?;

  String? get thumbImageTag =>
      (rawData['ImageTags'] as Map?)?['Thumb'] as String?;

  String? get bannerImageTag =>
      (rawData['ImageTags'] as Map?)?['Banner'] as String?;

  String? get primaryImageTagField => rawData['PrimaryImageTag'] as String?;

  String? get primaryImageItemId => rawData['PrimaryImageItemId']?.toString();

  double? get primaryImageAspectRatio =>
      (rawData['PrimaryImageAspectRatio'] as num?)?.toDouble();

  List<String> get backdropImageTags => _toListOfStrings(rawData['BackdropImageTags']);

  String? get parentBackdropItemId =>
      rawData['ParentBackdropItemId']?.toString();

  List<String> get parentBackdropImageTags =>
      _toListOfStrings(rawData['ParentBackdropImageTags']);

  String? get logoImageTag =>
      (rawData['ImageTags'] as Map?)?['Logo'] as String?;

  // Series logo is delivered as the parent logo; servers send no SeriesLogoImageTag.
  String? get seriesLogoImageTag =>
      rawData['ParentLogoImageTag'] as String?;

  String? get parentLogoItemId => rawData['ParentLogoItemId']?.toString();

  Map? get _userData => rawData['UserData'] as Map?;

  double? get playedPercentage =>
      (_userData?['PlayedPercentage'] as num?)?.toDouble();

  bool get isPlayed => _userData?['Played'] as bool? ?? false;

  bool get isFavorite => _userData?['IsFavorite'] as bool? ?? false;

  /// A numeric personal rating at or above this counts as liked when the
  /// server holds a score without an explicit thumb.
  static const likedRatingThreshold = 6.5;

  double? get personalRating => (_userData?['Rating'] as num?)?.toDouble();

  bool? get personalRatingLikes => _userData?['Likes'] as bool?;

  int? get playbackPositionTicks => _toInt(_userData?['PlaybackPositionTicks']);

  /// Whether it's watched with no rewatch under way.
  bool get isWatchedThrough => isPlayed && (playbackPositionTicks ?? 0) == 0;

  Duration? get playbackPosition => playbackPositionTicks != null
      ? Duration(microseconds: playbackPositionTicks! ~/ 10)
      : null;

  int? get unplayedItemCount => _toInt(_userData?['UnplayedItemCount']);

  int? get criticRating => _toInt(rawData['CriticRating']);

  String? get tagline {
    final taglines = rawData['Taglines'] as List?;
    return taglines != null && taglines.isNotEmpty
        ? taglines.first as String?
        : null;
  }

  String? get subtitle {
    if (type == 'Program' || type == 'LiveTvProgram') {
      final episodeTitle = (rawData['EpisodeTitle'] as String?)
          ?.replaceAll(r'\"', '"')
          .trim();
      if (episodeTitle != null &&
          episodeTitle.isNotEmpty &&
          episodeTitle != name.trim()) {
        return episodeTitle;
      }
    }
    final customSubtitle = rawData['Subtitle'] as String?;
    if (customSubtitle != null && customSubtitle.isNotEmpty) {
      return customSubtitle;
    }
    if (type == 'Episode') {
      final series = seriesName?.trim();
      final episodeInfo = seasonEpisodeCode;

      if (episodeInfo != null && series != null && series.isNotEmpty) {
        return '$episodeInfo - $series';
      }
      if (episodeInfo != null) {
        return episodeInfo;
      }
      if (series != null && series.isNotEmpty) {
        return series;
      }
    }

    if (type == 'MusicAlbum' || type == 'Audio') {
      final artist = (albumArtist ?? '').trim().isNotEmpty
          ? albumArtist!.trim()
          : (albumArtists.isNotEmpty
              ? (albumArtists.first['Name'] as String?)?.trim()
              : (artists.isNotEmpty ? artists.first.trim() : ''));
      final year = productionYear;
      if (artist != null && artist.isNotEmpty) {
        if (year != null) {
          return '$artist ($year)';
        }
        return artist;
      }
      if (year != null) {
        return '$year';
      }
      return null;
    }

    final year = productionYear;
    final resolution = videoResolution;
    if (year == null && resolution == null) return null;
    if (year != null && resolution != null) return '$year  • $resolution';
    if (year != null) return '$year';
    return resolution;
  }

  String? get seriesId => rawData['SeriesId']?.toString();
  String? get seasonId => rawData['SeasonId']?.toString();
  String? get seriesPrimaryImageTag =>
      rawData['SeriesPrimaryImageTag'] as String?;
  String? get seriesThumbImageTag => rawData['SeriesThumbImageTag'] as String?;
  String? get parentPrimaryImageTag =>
      rawData['ParentPrimaryImageTag'] as String?;
  String? get parentPrimaryImageItemId =>
      rawData['ParentPrimaryImageItemId']?.toString();
  String? get parentThumbItemId => rawData['ParentThumbItemId']?.toString();
  String? get parentThumbImageTag => rawData['ParentThumbImageTag'] as String?;
  String? get status => rawData['Status'] as String?;

  /// Whether the title is only in Seerr, so no library has it.
  bool get isSeerrOnly => serverId == 'seerr' || id.startsWith('tmdb:');
  String? get seerrMediaType => rawData['SeerrMediaType'] as String?;
  int? get seerrStatus => _toInt(rawData['SeerrStatus']);
  int? get childCount => _toInt(rawData['ChildCount']);

  DateTime? get premiereDate => parseServerDate(rawData['PremiereDate']);

  /// When the user last played the item, per the server.
  DateTime? get lastPlayedDate =>
      parseServerDate(_userData?['LastPlayedDate']);

  /// When the server added the item to its library.
  DateTime? get dateCreated => parseServerDate(rawData['DateCreated']);

  DateTime? get endDate => parseServerDate(rawData['EndDate']);

  List<String> get productionLocations =>
      _toListOfStrings(rawData['ProductionLocations']);

  String? get albumArtist => rawData['AlbumArtist'] as String?;
  String? get album => rawData['Album'] as String?;

  /// The book an audiobook file is one part of, null when the file carries
  /// the book's own name.
  String? get partOfBook {
    final book = album?.trim();
    if (type != 'AudioBook' || book == null || book.isEmpty) return null;
    return book == name.trim() ? null : book;
  }

  String? get albumId => rawData['AlbumId']?.toString();
  String? get albumPrimaryImageTag =>
      rawData['AlbumPrimaryImageTag'] as String?;
  List<String> get artists => _toListOfStrings(rawData['Artists']);
  String? get parentId => rawData['ParentId']?.toString();
  int? get recursiveItemCount => _toInt(rawData['RecursiveItemCount']);
  List<Map<String, dynamic>> get albumArtists =>
      _toListOfMaps(rawData['AlbumArtists']);

  /// The album a track can link to, or null when the server sent no id.
  String? get albumLinkId => _linkId(rawData['AlbumId']);

  /// The artists a track can link to, each once. The track's own artists
  /// come first, then its album artists, and entries without an id are
  /// left out.
  List<({String id, String name})> get artistLinks {
    final seen = <String>{};
    return [
      for (final entry in [
        ..._toListOfMaps(rawData['ArtistItems']),
        ...albumArtists,
      ])
        if ((_linkId(entry['Id']), entry['Name'])
            case (final String id, final String name)
            when name.isNotEmpty && seen.add(id))
          (id: id, name: name),
    ];
  }

  // Mappers that interpolate a missing id produce the string "null".
  static String? _linkId(Object? value) {
    final id = value?.toString();
    return id == null || id.isEmpty || id == 'null' ? null : id;
  }

  Map<String, String> get providerIds {
    final ids = rawData['ProviderIds'] as Map?;
    if (ids == null) return const {};
    final result = <String, String>{};
    ids.forEach((k, v) {
      if (k != null && v != null) {
        result[k.toString()] = v.toString();
      }
    });
    return result;
  }

  String? get tmdbId => providerIds['Tmdb'] ?? providerIds['tmdb'] ?? providerIds['TMDB'];
  String? get imdbId => providerIds['Imdb'] ?? providerIds['imdb'] ?? providerIds['IMDB'];

  List<Map<String, dynamic>> get people => _toListOfMaps(rawData['People']);

  /// What [personId] plays in this title, like "Bender (voice)". Several
  /// roles come one per line and are joined into one.
  String? roleOf(String personId) {
    for (final person in people) {
      if (person['Id'] != personId) continue;
      final role = ((person['Role'] as String?) ?? '')
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .join(', ');
      if (role.isNotEmpty) return role;
    }
    return null;
  }

  /// The role a person page tagged this title with, see [roleOf].
  String? get personRole => rawData['__moonfinPersonRole'] as String?;

  List<Map<String, dynamic>> get studios => _toListOfMaps(rawData['Studios']);

  List<Map<String, dynamic>> get mediaSources =>
      _toListOfMaps(rawData['MediaSources']);

  List<Map<String, dynamic>> get mediaStreams =>
      _toListOfMaps(rawData['MediaStreams']);

  List<Map<String, dynamic>> get remoteTrailers =>
      _toListOfMaps(rawData['RemoteTrailers']);

  /// Trailers stored alongside the media, counted by the server.
  ///
  /// A trailers folder, a bare trailer file and a name ending in a trailer
  /// suffix all land in this one count, so it answers for every layout the
  /// server recognizes.
  int get localTrailerCount => _toInt(rawData['LocalTrailerCount']) ?? 0;

  /// How many files a video is split across, like DVD1 and DVD2.
  int get partCount => _toInt(rawData['PartCount']) ?? 1;

  List<Map<String, dynamic>> get chapters => chaptersFrom(rawData['Chapters']);

  /// A raw `Chapters` list as maps of its own. Some files put their first
  /// chapter before the start, and that one is moved to zero.
  static List<Map<String, dynamic>> chaptersFrom(dynamic raw) {
    final chapters = _toListOfMaps(raw);
    for (final chapter in chapters) {
      final ticks = chapter['StartPositionTicks'];
      if (ticks is num && ticks < 0) chapter['StartPositionTicks'] = 0;
    }
    return chapters;
  }

  static const _comicExtensions = {'cbz', 'cbr', 'cb7', 'cbt'};

  /// Whether this item is a comic / graphic novel (archive or server Comic type).
  bool get isComic {
    final t = (type ?? '').toLowerCase();
    if (t == 'comic') return true;
    final container = (rawData['Container'] as String? ?? '').toLowerCase();
    if (_comicExtensions.contains(container)) return true;
    for (final source in mediaSources) {
      final sc = (source['Container'] as String? ?? '').toLowerCase();
      if (_comicExtensions.contains(sc)) return true;
      final path =
          (source['Path'] as String? ?? source['Name'] as String? ?? '')
              .toLowerCase();
      final dot = path.lastIndexOf('.');
      if (dot >= 0 && dot < path.length - 1) {
        if (_comicExtensions.contains(path.substring(dot + 1))) return true;
      }
    }
    for (final candidate in [
      rawData['Path'],
      rawData['FileName'],
      rawData['FilePath'],
      rawData['Name'],
      name,
    ]) {
      if (candidate is String && candidate.isNotEmpty) {
        final lower = candidate.toLowerCase();
        final dot = lower.lastIndexOf('.');
        if (dot >= 0 && dot < lower.length - 1) {
          final ext = lower.substring(dot + 1).split('?').first;
          if (_comicExtensions.contains(ext)) return true;
        }
      }
    }
    return false;
  }

  /// Whether this item should use the audiobook player experience.
  ///
  /// Jellyfin marks audiobook collections with Type "AudioBook" and audiobook
  /// children with MediaType "Audio" inside an AudioBook parent collection.
  /// We treat anything reporting a top-level AudioBook type, or an audio item
  /// whose collection type / parent indicates audiobooks, as an audiobook.
  bool get isAudiobook {
    final t = (type ?? '').toLowerCase();
    if (t == 'audiobook') return true;
    if (isComic) return false;
    final mediaType = (rawData['MediaType'] as String? ?? '').toLowerCase();
    // A books library holds readable books next to audio, so a Book that is
    // not audio stays a book whatever the collection says below.
    if (t == 'book' && mediaType != 'audio') return false;
    final collectionType =
        (rawData['CollectionType'] as String? ?? '').toLowerCase();
    if (collectionType == 'audiobooks' || collectionType == 'books') {
      return true;
    }
    final parentCollectionType =
        (rawData['ParentCollectionType'] as String? ?? '').toLowerCase();
    if (parentCollectionType == 'audiobooks' || parentCollectionType == 'books') {
      return true;
    }
    if (mediaType == 'audio' && (rawData['Chapters'] as List?)?.isNotEmpty == true) {
      // Audio items with chapter metadata are very likely audiobooks.
      final runtimeTicks = runTimeTicks ?? 0;
      // Treat anything over 30 minutes with chapters as an audiobook.
      if (runtimeTicks > Duration(minutes: 30).inMicroseconds * 10) {
        return true;
      }
    }
    return false;
  }

  String? get videoResolution {
    for (final stream in mediaStreams) {
      if (stream['Type'] == 'Video') {
        final width = _toInt(stream['Width']);
        final height = _toInt(stream['Height']);
        if (width == null || height == null) return null;
        final interlaced = stream['IsInterlaced'] == true;
        final suffix = interlaced ? 'i' : 'p';

        if (width >= 7600 || height >= 4300) return '8K';
        if (width >= 3800 || height >= 2000) return '4K';
        if (width >= 2500 || height >= 1400) return '1440$suffix';
        if (width >= 1800 || height >= 1000) return '1080$suffix';
        if (width >= 1200 || height >= 700) return '720$suffix';
        if (width >= 600 || height >= 400) return '480$suffix';
        return 'SD';
      }
    }
    return null;
  }

  int? get sourceVideoWidth {
    for (final stream in mediaStreams) {
      if (stream['Type'] == 'Video') return _toInt(stream['Width']);
    }

    for (final source in mediaSources) {
      final streams = source['MediaStreams'] as List?;
      if (streams == null) continue;
      for (final raw in streams) {
        if (raw is! Map) continue;
        if (raw['Type'] == 'Video') {
          return _toInt(raw['Width']);
        }
      }
    }

    return null;
  }

  String? get videoCodec {
    for (final stream in mediaStreams) {
      if (stream['Type'] == 'Video') return stream['Codec'] as String?;
    }
    return null;
  }

  Map<String, dynamic>? get _defaultAudioStream {
    Map<String, dynamic>? first;
    for (final stream in mediaStreams) {
      if (stream['Type'] == 'Audio') {
        first ??= stream;
        if (stream['IsDefault'] == true) return stream;
      }
    }
    return first;
  }

  String? get audioCodec => _defaultAudioStream?['Codec'] as String?;

  String? get audioProfile => _defaultAudioStream?['Profile'] as String?;

  int? get audioChannels => _toInt(_defaultAudioStream?['Channels']);

  String? get channelLayout {
    final channels = audioChannels;
    if (channels == null) return null;
    return switch (channels) {
      1 => 'Mono',
      2 => 'Stereo',
      6 => '5.1',
      8 => '7.1',
      _ => '${channels}ch',
    };
  }

  int? get audioSampleRateHz => _toInt(_defaultAudioStream?['SampleRate']);

  int? get audioBitDepth => _toInt(_defaultAudioStream?['BitDepth']);

  int? get audioBitRate {
    final streamRate = _toInt(_defaultAudioStream?['BitRate']);
    if (streamRate != null && streamRate > 0) return streamRate;
    for (final source in mediaSources) {
      final rate = _toInt(source['Bitrate']);
      if (rate != null && rate > 0) return rate;
    }
    return null;
  }

  String? get audioContainer => mediaSources.isNotEmpty
      ? mediaSources.first['Container'] as String?
      : null;

  static const _losslessCodecs = {
    'flac', 'alac', 'wav', 'ape', 'wavpack', 'wv', 'tak', 'tta',
    'dsd', 'dsf', 'mlp', 'truehd', 'pcm',
  };

  bool get isLosslessAudio {
    final codec = (audioCodec ?? audioContainer)?.toLowerCase();
    if (codec == null) return false;
    return _losslessCodecs.contains(codec);
  }

  String get displayTitle {
    if (type == 'Episode') {
      final series = seriesName ?? '';
      final code = seasonEpisodeCode;
      if (series.isNotEmpty && code != null) {
        return '$series - $code - $name';
      }
    }
    return name;
  }

  static List<Map<String, dynamic>> _toListOfMaps(dynamic value) {
    if (value is! List) return const [];
    return value
        .map((e) {
          if (e is Map) return Map<String, dynamic>.from(e);
          return null;
        })
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  static List<String> _toListOfStrings(dynamic value) {
    if (value is! List) return const [];
    return value.map((e) => e?.toString()).whereType<String>().toList();
  }
}
