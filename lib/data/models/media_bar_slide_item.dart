/// Why a slide gets a banner: what aired lately, or a movie that's new.
enum MediaBarNewRelease { newSeries, newSeason, newEpisodes, newMovie }

/// What a slide's banner says, and the detail line under it.
class MediaBarNewReleaseInfo {
  final MediaBarNewRelease kind;

  /// The season the new episodes belong to. 0 for a movie.
  final int season;

  /// The latest new episode, when the season comes out episode by episode.
  final int? episode;

  /// The first episode of a contiguous new-episode range ending at [episode].
  final int? firstEpisode;

  /// How many episodes of [season] aired in the window, for singular vs.
  /// plural labels. Null in labels cached by an older version, which show the
  /// plural.
  final int? episodeCount;

  /// The user hasn't started this multi-season series, so the label counts
  /// its seasons in place of an episode number.
  final bool unstarted;

  /// A new movie's tagline, in the server's metadata language only.
  final String? tagline;

  const MediaBarNewReleaseInfo({
    required this.kind,
    this.season = 0,
    this.episode,
    this.firstEpisode,
    this.episodeCount,
    this.unstarted = false,
    this.tagline,
  });

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'season': season,
    'episode': ?episode,
    'firstEpisode': ?firstEpisode,
    'episodeCount': ?episodeCount,
    if (unstarted) 'unstarted': true,
    'tagline': ?tagline,
  };

  static MediaBarNewReleaseInfo? fromJson(Object? json) {
    if (json is! Map) return null;
    final kind = MediaBarNewRelease.values
        .where((k) => k.name == json['kind'])
        .firstOrNull;
    if (kind == null) return null;
    return MediaBarNewReleaseInfo(
      kind: kind,
      season: json['season'] as int? ?? 0,
      episode: json['episode'] as int?,
      firstEpisode: json['firstEpisode'] as int?,
      episodeCount: json['episodeCount'] as int?,
      unstarted: json['unstarted'] == true,
      tagline: json['tagline'] as String?,
    );
  }
}

class MediaBarSlideItem {
  final String itemId;
  final String serverId;
  final String title;

  /// The title in its own language, when the server has one.
  final String? originalTitle;
  final String? overview;
  final String? backdropUrl;

  /// The landscape thumb, which a theme's bar can show in place of the
  /// backdrop.
  final String? thumbUrl;

  /// The wide banner art, which usually has the title painted into it.
  final String? bannerUrl;
  final String? logoUrl;
  final String? posterUrl;
  final String? officialRating;
  final int? year;
  final List<String> genres;
  final Duration? runtime;

  /// Presentation only; the Play action still resolves fresh playback state.
  final Duration? playbackPosition;

  bool get canResume => !isExternal &&
      (playbackPosition?.inMicroseconds ?? 0) > 0 &&
      (runtime == null || playbackPosition! < runtime!);

  double? get playbackProgress => canResume && (runtime?.inMicroseconds ?? 0) > 0
      ? (playbackPosition!.inMicroseconds / runtime!.inMicroseconds)
          .clamp(0.0, 1.0)
      : null;
  final double? communityRating;
  final int? criticRating;
  final String? tmdbId;
  final String? imdbId;
  final String itemType;
  final List<Map<String, dynamic>> remoteTrailers;

  /// Set on a series whose episodes aired within the chosen window.
  final MediaBarNewReleaseInfo? newRelease;

  /// How many seasons a series has, from the server's ChildCount.
  final int? childCount;
  final bool isFavorite;
  final DateTime? dateAdded;
  final DateTime? releaseDate;

  /// The id outside titles carry in place of a server, as on Home.
  static const externalServerId = 'seerr';

  const MediaBarSlideItem({
    required this.itemId,
    required this.serverId,
    required this.title,
    this.originalTitle,
    this.overview,
    this.backdropUrl,
    this.thumbUrl,
    this.bannerUrl,
    this.logoUrl,
    this.posterUrl,
    this.officialRating,
    this.year,
    this.genres = const [],
    this.runtime,
    this.playbackPosition,
    this.communityRating,
    this.criticRating,
    this.tmdbId,
    this.imdbId,
    this.itemType = 'Movie',
    this.remoteTrailers = const [],
    this.newRelease,
    this.childCount,
    this.isFavorite = false,
    this.dateAdded,
    this.releaseDate,
  });

  /// Whether this title came from an outside list rather than the server, so it
  /// opens in Seerr and has nothing to play.
  bool get isExternal => serverId == externalServerId;

  /// The art the bar shows: the backdrop, or the thumb or banner [image]
  /// names, falling back to the backdrop and then the thumb when the title
  /// lacks it.
  String? artUrl({String? image}) => switch (image) {
    'thumb' => thumbUrl ?? backdropUrl,
    // An outside title's banner is a stand-in thumb, so it keeps its backdrop.
    'banner' when !isExternal => bannerUrl ?? backdropUrl ?? thumbUrl,
    _ => backdropUrl ?? thumbUrl,
  };

  Map<String, dynamic> toJson() => {
    'itemId': itemId,
    'serverId': serverId,
    'title': title,
    'originalTitle': ?originalTitle,
    'overview': ?overview,
    'backdropUrl': ?backdropUrl,
    'thumbUrl': ?thumbUrl,
    'bannerUrl': ?bannerUrl,
    'logoUrl': ?logoUrl,
    'posterUrl': ?posterUrl,
    'officialRating': ?officialRating,
    'year': ?year,
    'genres': genres,
    'runtimeUs': ?runtime?.inMicroseconds,
    'playbackPositionUs': ?playbackPosition?.inMicroseconds,
    'communityRating': ?communityRating,
    'criticRating': ?criticRating,
    'tmdbId': ?tmdbId,
    'imdbId': ?imdbId,
    'itemType': itemType,
    'remoteTrailers': remoteTrailers,
    'newRelease': ?newRelease?.toJson(),
    'childCount': ?childCount,
    'isFavorite': isFavorite,
    'dateAdded': ?dateAdded?.toIso8601String(),
    'releaseDate': ?releaseDate?.toIso8601String(),
  };

  static MediaBarSlideItem? fromJson(Object? json) {
    if (json is! Map) return null;
    final itemId = json['itemId'];
    final serverId = json['serverId'];
    final title = json['title'];
    if (itemId is! String || serverId is! String || title is! String) {
      return null;
    }
    final runtimeUs = json['runtimeUs'];
    return MediaBarSlideItem(
      itemId: itemId,
      serverId: serverId,
      title: title,
      originalTitle: json['originalTitle'] as String?,
      overview: json['overview'] as String?,
      backdropUrl: json['backdropUrl'] as String?,
      thumbUrl: json['thumbUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      logoUrl: json['logoUrl'] as String?,
      posterUrl: json['posterUrl'] as String?,
      officialRating: json['officialRating'] as String?,
      year: json['year'] as int?,
      genres: [...?(json['genres'] as List?)?.whereType<String>()],
      runtime: runtimeUs is int ? Duration(microseconds: runtimeUs) : null,
      playbackPosition: json['playbackPositionUs'] is int
          ? Duration(microseconds: json['playbackPositionUs'] as int)
          : null,
      communityRating: (json['communityRating'] as num?)?.toDouble(),
      criticRating: json['criticRating'] as int?,
      tmdbId: json['tmdbId'] as String?,
      imdbId: json['imdbId'] as String?,
      itemType: json['itemType'] as String? ?? 'Movie',
      remoteTrailers: [
        for (final trailer in (json['remoteTrailers'] as List?) ?? const [])
          if (trailer is Map) trailer.cast<String, dynamic>(),
      ],
      newRelease: MediaBarNewReleaseInfo.fromJson(json['newRelease']),
      childCount: json['childCount'] as int?,
      isFavorite: json['isFavorite'] == true,
      dateAdded: DateTime.tryParse(json['dateAdded'] as String? ?? ''),
      releaseDate: DateTime.tryParse(json['releaseDate'] as String? ?? ''),
    );
  }

  /// The same title with [release] as its banner.
  MediaBarSlideItem withNewRelease(MediaBarNewReleaseInfo? release) =>
      _copy(newRelease: release);

  /// The same title with its description dropped, for previews of the
  /// settings that hide it.
  MediaBarSlideItem withoutOverview() => _copy(dropOverview: true);

  /// The same title as another type or with another name, for a preview with
  /// no title of its own to show a setting on.
  MediaBarSlideItem standingIn({String? itemType, String? originalTitle}) =>
      _copy(itemType: itemType, originalTitle: originalTitle);

  MediaBarSlideItem _copy({
    Object? newRelease = _keep,
    bool dropOverview = false,
    String? itemType,
    String? originalTitle,
  }) => MediaBarSlideItem(
    itemId: itemId,
    serverId: serverId,
    title: title,
    originalTitle: originalTitle ?? this.originalTitle,
    overview: dropOverview ? null : overview,
    backdropUrl: backdropUrl,
    thumbUrl: thumbUrl,
    bannerUrl: bannerUrl,
    logoUrl: logoUrl,
    posterUrl: posterUrl,
    officialRating: officialRating,
    year: year,
    genres: genres,
    runtime: runtime,
    playbackPosition: playbackPosition,
    communityRating: communityRating,
    criticRating: criticRating,
    tmdbId: tmdbId,
    imdbId: imdbId,
    itemType: itemType ?? this.itemType,
    remoteTrailers: remoteTrailers,
    newRelease: identical(newRelease, _keep)
        ? this.newRelease
        : newRelease as MediaBarNewReleaseInfo?,
    childCount: childCount,
    isFavorite: isFavorite,
    dateAdded: dateAdded,
    releaseDate: releaseDate,
  );

  static const _keep = Object();
}
