import 'package:json_annotation/json_annotation.dart';

part 'seerr_api_models.g.dart';

/// Seerr media status codes, as the server reports them on `mediaInfo.status`
/// and `mediaInfo.status4k`.
abstract final class SeerrMediaStatus {
  static const unknown = 1;
  static const pending = 2;
  static const processing = 3;
  static const partiallyAvailable = 4;
  static const available = 5;
  static const blocklisted = 6;
  static const deleted = 7;

  /// The statuses worth a marker. Anything else has nothing useful to say on
  /// a card corner.
  static bool hasDot(int? status) =>
      status == pending ||
      status == processing ||
      status == partiallyAvailable ||
      status == available;

  /// Whether the library actually holds this, in full or in part.
  ///
  /// [deleted] and [blocklisted] sort above [available], so a `>=` test quietly
  /// reads a season that has been removed as one that is still there.
  static bool isAvailable(int? status) =>
      status == available || status == partiallyAvailable;
}

@JsonSerializable()
class SeerrRequest {
  static const statusPending = 1;
  static const statusApproved = 2;
  static const statusDeclined = 3;
  static const statusFailed = 4;
  static const statusCompleted = 5;

  final int id;
  final int status;
  final String? createdAt;
  final String? updatedAt;
  final String type;
  final SeerrMedia? media;
  final SeerrUser? requestedBy;
  final SeerrUser? modifiedBy;
  final int? seasonCount;
  final String? externalId;
  final bool is4k;
  final List<SeerrSeasonRequest>? seasons;

  /// A failed Silo request with nothing delivered, which the viewer may delete.
  final bool canRemove;

  const SeerrRequest({
    required this.id,
    required this.status,
    this.createdAt,
    this.updatedAt,
    required this.type,
    this.media,
    this.requestedBy,
    this.modifiedBy,
    this.seasonCount,
    this.externalId,
    this.is4k = false,
    this.seasons,
    this.canRemove = false,
  });

  factory SeerrRequest.fromJson(Map<String, dynamic> json) =>
      _$SeerrRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrRequestToJson(this);
}

@JsonSerializable()
class SeerrSeasonRequest {
  final int id;
  final int seasonNumber;
  final int status;
  final String? createdAt;
  final String? updatedAt;

  const SeerrSeasonRequest({
    required this.id,
    required this.seasonNumber,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory SeerrSeasonRequest.fromJson(Map<String, dynamic> json) =>
      _$SeerrSeasonRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrSeasonRequestToJson(this);
}

@JsonSerializable()
class SeerrMedia {
  final int id;
  final String? mediaType;
  final int? tmdbId;
  final int? tvdbId;
  final String? imdbId;
  final int? status;
  final int? status4k;
  final List<SeerrDownloadingItem>? downloadStatus;
  final List<SeerrDownloadingItem>? downloadStatus4k;
  final String? mediaAddedAt;
  final int? serviceId;
  final int? serviceId4k;
  final int? externalServiceId;
  final int? externalServiceId4k;
  final String? externalServiceSlug;
  final String? externalServiceSlug4k;
  final String? ratingKey;
  final String? ratingKey4k;
  final String? title;
  final String? name;
  final String? posterPath;
  final String? backdropPath;
  final String? overview;
  final String? releaseDate;
  final String? firstAirDate;
  final String? originalLanguage;
  final List<int>? genreIds;
  final double? voteAverage;
  final SeerrExternalIds? externalIds;
  @JsonKey(name: 'requests')
  final List<SeerrRequest>? requestList;

  const SeerrMedia({
    required this.id,
    this.mediaType,
    this.tmdbId,
    this.tvdbId,
    this.imdbId,
    this.status,
    this.status4k,
    this.downloadStatus,
    this.downloadStatus4k,
    this.mediaAddedAt,
    this.serviceId,
    this.serviceId4k,
    this.externalServiceId,
    this.externalServiceId4k,
    this.externalServiceSlug,
    this.externalServiceSlug4k,
    this.ratingKey,
    this.ratingKey4k,
    this.title,
    this.name,
    this.posterPath,
    this.backdropPath,
    this.overview,
    this.releaseDate,
    this.firstAirDate,
    this.originalLanguage,
    this.genreIds,
    this.voteAverage,
    this.externalIds,
    this.requestList,
  });

  factory SeerrMedia.fromJson(Map<String, dynamic> json) =>
      _$SeerrMediaFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrMediaToJson(this);
}

/// One Radarr/Sonarr queue entry, reported by Seerr while a request downloads.
/// Only what the progress bars need: the byte counts, the download id to
/// count a season pack once, and the queue status and time left.
@JsonSerializable()
class SeerrDownloadingItem {
  final int? size;
  final int? sizeLeft;

  /// The download client's id. Sonarr lists a season pack once per episode,
  /// all with the same id and the whole pack's size. Null for a release held
  /// back by a delay profile, which is not downloading yet.
  final String? downloadId;

  /// The queue status as Radarr/Sonarr report it, such as "downloading",
  /// "warning" for a stalled torrent, "paused" or "completed". Older Sonarr
  /// capitalises it.
  final String? status;

  /// Time left as a .NET TimeSpan, "hh:mm:ss" or "d.hh:mm:ss". Missing when
  /// the client can't estimate it, such as for a torrent with no peers.
  final String? timeLeft;

  const SeerrDownloadingItem({
    this.size,
    this.sizeLeft,
    this.downloadId,
    this.status,
    this.timeLeft,
  });

  factory SeerrDownloadingItem.fromJson(Map<String, dynamic> json) =>
      _$SeerrDownloadingItemFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrDownloadingItemToJson(this);
}

@JsonSerializable()
class SeerrExternalIds {
  final int? tvdbId;
  final int? tmdbId;
  final String? imdbId;

  const SeerrExternalIds({this.tvdbId, this.tmdbId, this.imdbId});

  factory SeerrExternalIds.fromJson(Map<String, dynamic> json) =>
      _$SeerrExternalIdsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrExternalIdsToJson(this);
}

@JsonSerializable()
class SeerrUser {
  final int id;
  final String? displayName;
  final String? username;
  final String? email;
  final String? avatar;
  final String? apiKey;
  final int? permissions;
  @JsonKey(readValue: _readUserSetting)
  final String? streamingRegion;
  @JsonKey(readValue: _readUserSetting)
  final String? discoverRegion;

  const SeerrUser({
    required this.id,
    this.displayName,
    this.username,
    this.email,
    this.avatar,
    this.apiKey,
    this.permissions,
    this.streamingRegion,
    this.discoverRegion,
  });

  String get bestName => displayName ?? username ?? email ?? 'Unknown';

  /// Mirrors Seerr's own bitmask check. There is deliberately no shortcut for
  /// user id 1, since Seerr grants the owner nothing beyond their bits.
  bool hasPermission(int permission) {
    final perms = permissions ?? 0;
    if (perms & SeerrPermission.admin != 0) return true;
    return perms & permission != 0;
  }

  bool get isAdmin => hasPermission(SeerrPermission.admin);

  bool get canRequest4k =>
      hasPermission(SeerrPermission.request4k) ||
      hasPermission(SeerrPermission.request4kMovie) ||
      hasPermission(SeerrPermission.request4kTv);

  bool get canRequest4kMovies =>
      hasPermission(SeerrPermission.request4k) ||
      hasPermission(SeerrPermission.request4kMovie);

  bool get canRequest4kTv =>
      hasPermission(SeerrPermission.request4k) ||
      hasPermission(SeerrPermission.request4kTv);

  bool get hasAdvancedRequestPermission =>
      hasPermission(SeerrPermission.requestAdvanced) ||
      hasPermission(SeerrPermission.manageRequests);

  bool get canViewAllRequests =>
      hasPermission(SeerrPermission.manageRequests) ||
      hasPermission(SeerrPermission.requestView);

  bool get canManageIssues => hasPermission(SeerrPermission.manageIssues);

  bool get canCreateIssues =>
      hasPermission(SeerrPermission.createIssues) ||
      hasPermission(SeerrPermission.manageIssues);

  bool get canViewAllIssues =>
      hasPermission(SeerrPermission.manageIssues) ||
      hasPermission(SeerrPermission.viewIssues);

  factory SeerrUser.fromJson(Map<String, dynamic> json) =>
      _$SeerrUserFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrUserToJson(this);
}

// auth/me nests the user's own settings under settings, but toJson writes them
// flat, so a key is read from either place.
Object? _readUserSetting(Map<dynamic, dynamic> json, String key) =>
    json[key] ?? (json['settings'] as Map?)?[key];

abstract final class SeerrPermission {
  static const none = 0;
  static const admin = 2;
  static const manageSettings = 4;
  static const manageUsers = 8;
  static const manageRequests = 16;
  static const request = 32;
  static const autoApprove = 128;
  static const request4k = 1024;
  static const request4kMovie = 2048;
  static const request4kTv = 4096;
  static const requestAdvanced = 8192;
  static const requestView = 16384;
  static const requestMovie = 262144;
  static const requestTv = 524288;
  static const manageIssues = 1048576;
  static const viewIssues = 2097152;
  static const createIssues = 4194304;
  static const recentView = 67108864;
}

@JsonSerializable()
class SeerrDiscoverPage {
  final List<SeerrDiscoverItem> results;
  final int totalPages;
  final int totalResults;
  final int page;

  const SeerrDiscoverPage({
    this.results = const [],
    this.totalPages = 0,
    this.totalResults = 0,
    this.page = 1,
  });

  factory SeerrDiscoverPage.fromJson(Map<String, dynamic> json) =>
      _$SeerrDiscoverPageFromJson(json);

  /// Allseerr mixes books and artists with string IDs into a page of TMDB
  /// results. Skip those rows without losing the movies, shows or people.
  factory SeerrDiscoverPage.fromSearchJson(Map<String, dynamic> json) {
    final results = json['results'];
    if (results is! List) return SeerrDiscoverPage.fromJson(json);
    return SeerrDiscoverPage.fromJson({
      ...json,
      'results': results
          .whereType<Map<String, dynamic>>()
          .where((item) => item['id'] is num)
          .toList(),
    });
  }

  Map<String, dynamic> toJson() => _$SeerrDiscoverPageToJson(this);
}

final _nsfwPatterns = [
  r'\bsex\b', 'sexual', r'\bporn\b', 'erotic', r'\bnude\b', 'nudity',
  r'\bxxx\b', 'adult film', 'prostitute', 'stripper', r'\bescort\b',
  'seduction', r'\baffair\b', 'threesome', r'\borgy\b', 'kinky',
  'fetish', r'\bbdsm\b', 'dominatrix',
].map((k) => RegExp(k, caseSensitive: false)).toList();

@JsonSerializable()
class SeerrDiscoverItem {
  final int id;
  final String? mediaType;
  final String? title;
  final String? name;
  final String? originalTitle;
  final String? originalName;
  final String? posterPath;
  final String? backdropPath;
  final String? overview;
  final String? releaseDate;
  final String? firstAirDate;
  final String? originalLanguage;
  final List<int> genreIds;
  final double? voteAverage;
  final int? voteCount;
  final double? popularity;
  final bool adult;

  /// The US age rating. Only Silo's watchlist carries one.
  final String? contentRating;
  final SeerrMediaInfo? mediaInfo;
  final String? character;
  final String? job;
  final String? department;

  /// The request a requests row card stands for, so a title requested twice
  /// keeps a card for each request. Never part of an API response.
  @JsonKey(includeFromJson: false, includeToJson: false)
  final int? requestId;

  const SeerrDiscoverItem({
    required this.id,
    this.mediaType,
    this.title,
    this.name,
    this.originalTitle,
    this.originalName,
    this.posterPath,
    this.backdropPath,
    this.overview,
    this.releaseDate,
    this.firstAirDate,
    this.originalLanguage,
    this.genreIds = const [],
    this.voteAverage,
    this.voteCount,
    this.popularity,
    this.adult = false,
    this.contentRating,
    this.mediaInfo,
    this.character,
    this.job,
    this.department,
    this.requestId,
  });

  String get displayTitle => title ?? name ?? '';

  bool get isAvailable => SeerrMediaStatus.isAvailable(mediaInfo?.status);

  bool get isBlacklisted =>
      mediaInfo?.status == SeerrMediaStatus.blocklisted;

  /// Whether this is adult content, by TMDB's flag or by a title or overview
  /// that trips the keyword list. Every Seerr path asks this, so "hide adult
  /// content" means one thing everywhere.
  bool get isNsfw {
    if (adult) return true;
    final text = '$displayTitle ${overview ?? ''}';
    return _nsfwPatterns.any((p) => p.hasMatch(text));
  }

  factory SeerrDiscoverItem.fromJson(Map<String, dynamic> json) =>
      _$SeerrDiscoverItemFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrDiscoverItemToJson(this);
}

@JsonSerializable()
class SeerrMovieDetails {
  final int id;
  final String? mediaType;
  final String title;
  final String? tagline;
  final String? posterPath;
  final String? backdropPath;
  final String? overview;
  final String? releaseDate;
  final String? status;
  final int? runtime;

  /// The US age rating. Only Silo's detail carries one.
  final String? contentRating;
  final SeerrMovieReleases? releases;
  final int? budget;
  final int? revenue;
  final double? voteAverage;
  final int? voteCount;
  final double? popularity;
  final List<SeerrGenre> genres;
  final SeerrCredits? credits;
  final SeerrExternalIds? externalIds;
  final SeerrMediaInfo? mediaInfo;
  final List<SeerrKeyword> keywords;
  final List<SeerrVideo> relatedVideos;
  final SeerrCollectionRef? collection;
  final List<SeerrWatchRegion> watchProviders;
  final List<SeerrStudio> productionCompanies;

  const SeerrMovieDetails({
    required this.id,
    this.mediaType = 'movie',
    required this.title,
    this.tagline,
    this.posterPath,
    this.backdropPath,
    this.overview,
    this.releaseDate,
    this.status,
    this.runtime,
    this.contentRating,
    this.releases,
    this.budget,
    this.revenue,
    this.voteAverage,
    this.voteCount,
    this.popularity,
    this.genres = const [],
    this.credits,
    this.externalIds,
    this.mediaInfo,
    this.keywords = const [],
    this.relatedVideos = const [],
    this.collection,
    this.watchProviders = const [],
    this.productionCompanies = const [],
  });

  factory SeerrMovieDetails.fromJson(Map<String, dynamic> json) =>
      _$SeerrMovieDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrMovieDetailsToJson(this);
}

@JsonSerializable()
class SeerrTvDetails {
  final int id;
  final String? mediaType;
  final String? name;
  final String? title;
  final String? posterPath;
  final String? backdropPath;
  final String? overview;
  final String? tagline;
  final String? firstAirDate;
  final String? lastAirDate;
  final String? status;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;

  /// The US age rating. Only Silo's detail carries one.
  final String? contentRating;
  final SeerrContentRatings? contentRatings;
  final double? voteAverage;
  final int? voteCount;
  final double? popularity;
  final List<SeerrGenre> genres;
  final SeerrCredits? credits;
  final List<SeerrNetwork> networks;
  final SeerrExternalIds? externalIds;
  final SeerrMediaInfo? mediaInfo;
  final List<SeerrKeyword> keywords;
  final List<SeerrVideo> relatedVideos;
  final List<SeerrSeason> seasons;
  final List<SeerrWatchRegion> watchProviders;

  const SeerrTvDetails({
    required this.id,
    this.mediaType = 'tv',
    this.name,
    this.title,
    this.posterPath,
    this.backdropPath,
    this.overview,
    this.tagline,
    this.firstAirDate,
    this.lastAirDate,
    this.status,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.contentRating,
    this.contentRatings,
    this.voteAverage,
    this.voteCount,
    this.popularity,
    this.genres = const [],
    this.credits,
    this.networks = const [],
    this.externalIds,
    this.mediaInfo,
    this.keywords = const [],
    this.relatedVideos = const [],
    this.seasons = const [],
    this.watchProviders = const [],
  });

  String get displayTitle => name ?? title ?? '';

  factory SeerrTvDetails.fromJson(Map<String, dynamic> json) =>
      _$SeerrTvDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrTvDetailsToJson(this);
}

/// Movie certifications are nested by country, then by release. Seerr keeps
/// TMDB's snake_case keys inside these objects.
@JsonSerializable()
class SeerrMovieReleases {
  final List<SeerrReleaseRegion> results;

  const SeerrMovieReleases({this.results = const []});

  factory SeerrMovieReleases.fromJson(Map<String, dynamic> json) =>
      _$SeerrMovieReleasesFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrMovieReleasesToJson(this);
}

@JsonSerializable()
class SeerrReleaseRegion {
  @JsonKey(name: 'iso_3166_1')
  final String region;
  @JsonKey(name: 'release_dates')
  final List<SeerrReleaseCertification> releaseDates;

  const SeerrReleaseRegion({required this.region, this.releaseDates = const []});

  factory SeerrReleaseRegion.fromJson(Map<String, dynamic> json) =>
      _$SeerrReleaseRegionFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrReleaseRegionToJson(this);
}

@JsonSerializable()
class SeerrReleaseCertification {
  final String? certification;

  const SeerrReleaseCertification({this.certification});

  factory SeerrReleaseCertification.fromJson(Map<String, dynamic> json) =>
      _$SeerrReleaseCertificationFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrReleaseCertificationToJson(this);
}

@JsonSerializable()
class SeerrContentRatings {
  final List<SeerrContentRating> results;

  const SeerrContentRatings({this.results = const []});

  factory SeerrContentRatings.fromJson(Map<String, dynamic> json) =>
      _$SeerrContentRatingsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrContentRatingsToJson(this);
}

@JsonSerializable()
class SeerrContentRating {
  @JsonKey(name: 'iso_3166_1')
  final String region;
  final String? rating;

  const SeerrContentRating({required this.region, this.rating});

  factory SeerrContentRating.fromJson(Map<String, dynamic> json) =>
      _$SeerrContentRatingFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrContentRatingToJson(this);
}

@JsonSerializable()
class SeerrGenre {
  final int id;
  final String name;
  final List<String> backdrops;

  const SeerrGenre({
    required this.id,
    required this.name,
    this.backdrops = const [],
  });

  factory SeerrGenre.fromJson(Map<String, dynamic> json) =>
      _$SeerrGenreFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrGenreToJson(this);
}

@JsonSerializable()
class SeerrNetwork {
  final int id;
  final String name;
  final String? logoPath;
  final String? originCountry;

  const SeerrNetwork({
    required this.id,
    required this.name,
    this.logoPath,
    this.originCountry,
  });

  factory SeerrNetwork.fromJson(Map<String, dynamic> json) =>
      _$SeerrNetworkFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrNetworkToJson(this);
}

@JsonSerializable()
class SeerrStudio {
  final int id;
  final String name;
  final String? logoPath;

  const SeerrStudio({required this.id, required this.name, this.logoPath});

  factory SeerrStudio.fromJson(Map<String, dynamic> json) =>
      _$SeerrStudioFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrStudioToJson(this);
}

/// The services streaming a title in one country, which TMDB gets from
/// JustWatch.
@JsonSerializable()
class SeerrWatchRegion {
  @JsonKey(name: 'iso_3166_1')
  final String region;
  final List<SeerrWatchProvider> flatrate;

  const SeerrWatchRegion({required this.region, this.flatrate = const []});

  factory SeerrWatchRegion.fromJson(Map<String, dynamic> json) =>
      _$SeerrWatchRegionFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrWatchRegionToJson(this);
}

@JsonSerializable()
class SeerrWatchProvider {
  final int id;
  final String name;
  final String? logoPath;

  const SeerrWatchProvider({
    required this.id,
    required this.name,
    this.logoPath,
  });

  factory SeerrWatchProvider.fromJson(Map<String, dynamic> json) =>
      _$SeerrWatchProviderFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrWatchProviderToJson(this);
}

@JsonSerializable()
class SeerrKeyword {
  final int id;
  final String name;

  const SeerrKeyword({required this.id, required this.name});

  factory SeerrKeyword.fromJson(Map<String, dynamic> json) =>
      _$SeerrKeywordFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrKeywordToJson(this);
}

@JsonSerializable()
class SeerrVideo {
  final String? url;
  final String? key;
  final String? name;
  final int? size;
  final String? type;
  final String? site;

  const SeerrVideo({
    this.url,
    this.key,
    this.name,
    this.size,
    this.type,
    this.site,
  });

  factory SeerrVideo.fromJson(Map<String, dynamic> json) =>
      _$SeerrVideoFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrVideoToJson(this);
}

@JsonSerializable()
class SeerrCredits {
  final List<SeerrCastMember> cast;
  final List<SeerrCrewMember> crew;

  const SeerrCredits({this.cast = const [], this.crew = const []});

  factory SeerrCredits.fromJson(Map<String, dynamic> json) =>
      _$SeerrCreditsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCreditsToJson(this);
}

@JsonSerializable()
class SeerrCastMember {
  final int id;
  final String name;
  final String? character;
  final String? profilePath;
  final int? order;

  const SeerrCastMember({
    required this.id,
    required this.name,
    this.character,
    this.profilePath,
    this.order,
  });

  factory SeerrCastMember.fromJson(Map<String, dynamic> json) =>
      _$SeerrCastMemberFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCastMemberToJson(this);
}

@JsonSerializable()
class SeerrCrewMember {
  final int id;
  final String name;
  final String? department;
  final String? job;
  final String? profilePath;

  const SeerrCrewMember({
    required this.id,
    required this.name,
    this.department,
    this.job,
    this.profilePath,
  });

  factory SeerrCrewMember.fromJson(Map<String, dynamic> json) =>
      _$SeerrCrewMemberFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCrewMemberToJson(this);
}

/// Per-season availability, as Seerr reports it on a series' media info. The
/// request list can only approximate this, so it is what the season markers
/// read.
///
/// Season numbers here are TMDB's. A series that TVDB splits differently, which
/// is common for anime, can disagree with the library's own season numbering.
@JsonSerializable()
class SeerrSeasonAvailability {
  final int seasonNumber;
  final int? status;
  final int? status4k;

  const SeerrSeasonAvailability({
    required this.seasonNumber,
    this.status,
    this.status4k,
  });

  factory SeerrSeasonAvailability.fromJson(Map<String, dynamic> json) =>
      _$SeerrSeasonAvailabilityFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrSeasonAvailabilityToJson(this);
}

@JsonSerializable()
class SeerrMediaInfo {
  final int? id;
  final int? tmdbId;
  final int? tvdbId;
  final int? status;
  final int? status4k;
  final List<SeerrDownloadingItem>? downloadStatus;
  final List<SeerrDownloadingItem>? downloadStatus4k;
  final List<SeerrRequest>? requests;
  final List<SeerrSeasonAvailability>? seasons;
  final String? jellyfinMediaId;
  final String? jellyfinMediaId4k;

  const SeerrMediaInfo({
    this.id,
    this.tmdbId,
    this.tvdbId,
    this.status,
    this.status4k,
    this.downloadStatus,
    this.downloadStatus4k,
    this.requests,
    this.seasons,
    this.jellyfinMediaId,
    this.jellyfinMediaId4k,
  });

  factory SeerrMediaInfo.fromJson(Map<String, dynamic> json) =>
      _$SeerrMediaInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrMediaInfoToJson(this);
}

@JsonSerializable()
class SeerrPersonDetails {
  final int id;
  final String name;
  final String? biography;
  final String? birthday;
  final String? deathday;
  final String? placeOfBirth;
  final String? profilePath;
  final String? knownForDepartment;
  final double? popularity;

  const SeerrPersonDetails({
    required this.id,
    required this.name,
    this.biography,
    this.birthday,
    this.deathday,
    this.placeOfBirth,
    this.profilePath,
    this.knownForDepartment,
    this.popularity,
  });

  factory SeerrPersonDetails.fromJson(Map<String, dynamic> json) =>
      _$SeerrPersonDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrPersonDetailsToJson(this);
}

@JsonSerializable()
class SeerrPersonCombinedCredits {
  final List<SeerrDiscoverItem> cast;
  final List<SeerrDiscoverItem> crew;

  const SeerrPersonCombinedCredits({
    this.cast = const [],
    this.crew = const [],
  });

  factory SeerrPersonCombinedCredits.fromJson(Map<String, dynamic> json) =>
      _$SeerrPersonCombinedCreditsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrPersonCombinedCreditsToJson(this);
}

@JsonSerializable()
class SeerrPageInfo {
  final int pages;
  final int pageSize;
  final int results;
  final int page;

  const SeerrPageInfo({
    required this.pages,
    required this.pageSize,
    required this.results,
    required this.page,
  });

  factory SeerrPageInfo.fromJson(Map<String, dynamic> json) =>
      _$SeerrPageInfoFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrPageInfoToJson(this);
}

@JsonSerializable()
class SeerrRequestListResponse {
  final SeerrPageInfo? pageInfo;
  final List<SeerrRequest> results;

  const SeerrRequestListResponse({this.pageInfo, this.results = const []});

  factory SeerrRequestListResponse.fromJson(Map<String, dynamic> json) =>
      _$SeerrRequestListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrRequestListResponseToJson(this);
}

@JsonSerializable()
class SeerrCreateRequest {
  final int mediaId;
  final String mediaType;
  @JsonKey(toJson: _seasonsToJson, fromJson: _seasonsFromJson)
  final Object? seasons;
  final int? tvdbId;
  final String? imdbId;
  final bool is4k;
  final int? profileId;
  final int? rootFolderId;
  final int? serverId;

  const SeerrCreateRequest({
    required this.mediaId,
    required this.mediaType,
    this.seasons,
    this.tvdbId,
    this.imdbId,
    this.is4k = false,
    this.profileId,
    this.rootFolderId,
    this.serverId,
  });

  factory SeerrCreateRequest.allSeasons({
    required int mediaId,
    required String mediaType,
    bool is4k = false,
    int? profileId,
    int? rootFolderId,
    int? serverId,
  }) =>
      SeerrCreateRequest(
        mediaId: mediaId,
        mediaType: mediaType,
        seasons: 'all',
        is4k: is4k,
        profileId: profileId,
        rootFolderId: rootFolderId,
        serverId: serverId,
      );

  factory SeerrCreateRequest.specificSeasons({
    required int mediaId,
    required String mediaType,
    required List<int> seasonNumbers,
    bool is4k = false,
    int? profileId,
    int? rootFolderId,
    int? serverId,
  }) =>
      SeerrCreateRequest(
        mediaId: mediaId,
        mediaType: mediaType,
        seasons: seasonNumbers,
        is4k: is4k,
        profileId: profileId,
        rootFolderId: rootFolderId,
        serverId: serverId,
      );

  factory SeerrCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$SeerrCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCreateRequestToJson(this);
}

Object? _seasonsToJson(Object? seasons) => seasons;

Object? _seasonsFromJson(Object? json) => json;

@JsonSerializable()
class SeerrMainSettingsDto {
  final String apiKey;
  final String? appLanguage;
  final String? applicationTitle;
  final String? applicationUrl;
  final bool? hideAvailable;
  final bool? partialRequestsEnabled;
  final bool? localLogin;
  final int? mediaServerType;
  final bool? newPlexLogin;
  final int? defaultPermissions;
  final bool? enableSpecialEpisodes;

  const SeerrMainSettingsDto({
    required this.apiKey,
    this.appLanguage,
    this.applicationTitle,
    this.applicationUrl,
    this.hideAvailable,
    this.partialRequestsEnabled,
    this.localLogin,
    this.mediaServerType,
    this.newPlexLogin,
    this.defaultPermissions,
    this.enableSpecialEpisodes,
  });

  factory SeerrMainSettingsDto.fromJson(Map<String, dynamic> json) =>
      _$SeerrMainSettingsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrMainSettingsDtoToJson(this);
}

@JsonSerializable()
class SeerrStatusDto {
  final SeerrAppData? appData;

  const SeerrStatusDto({this.appData});

  factory SeerrStatusDto.fromJson(Map<String, dynamic> json) =>
      _$SeerrStatusDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrStatusDtoToJson(this);
}

@JsonSerializable()
class SeerrAppData {
  final String? version;
  final bool initialized;

  const SeerrAppData({this.version, this.initialized = false});

  factory SeerrAppData.fromJson(Map<String, dynamic> json) =>
      _$SeerrAppDataFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrAppDataToJson(this);
}

@JsonSerializable()
class SeerrRadarrSettings {
  final int id;
  final String name;
  final String hostname;
  final int port;
  final String apiKey;
  final bool useSsl;
  final String? baseUrl;
  final int activeProfileId;
  final String activeProfileName;
  final String activeDirectory;
  final int? activeAnimeProfileId;
  final String? activeAnimeProfileName;
  final String? activeAnimeDirectory;
  final bool is4k;
  final String minimumAvailability;
  final bool isDefault;
  final String? externalUrl;
  final bool syncEnabled;
  final bool preventSearch;
  final bool tagRequests;
  final List<int> tags;
  final List<SeerrQualityProfile> profiles;
  final List<SeerrRootFolder> rootFolders;

  const SeerrRadarrSettings({
    required this.id,
    required this.name,
    required this.hostname,
    required this.port,
    required this.apiKey,
    this.useSsl = false,
    this.baseUrl,
    required this.activeProfileId,
    required this.activeProfileName,
    required this.activeDirectory,
    this.activeAnimeProfileId,
    this.activeAnimeProfileName,
    this.activeAnimeDirectory,
    this.is4k = false,
    required this.minimumAvailability,
    this.isDefault = false,
    this.externalUrl,
    this.syncEnabled = false,
    this.preventSearch = false,
    this.tagRequests = false,
    this.tags = const [],
    this.profiles = const [],
    this.rootFolders = const [],
  });

  factory SeerrRadarrSettings.fromJson(Map<String, dynamic> json) =>
      _$SeerrRadarrSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrRadarrSettingsToJson(this);
}

@JsonSerializable()
class SeerrSonarrSettings {
  final int id;
  final String name;
  final String hostname;
  final int port;
  final String apiKey;
  final bool useSsl;
  final String? baseUrl;
  final int activeProfileId;
  final String activeProfileName;
  final String activeDirectory;
  final int? activeAnimeProfileId;
  final String? activeAnimeProfileName;
  final String? activeAnimeDirectory;
  final int? activeLanguageProfileId;
  final bool is4k;
  final bool enableSeasonFolders;
  final bool isDefault;
  final String? externalUrl;
  final bool syncEnabled;
  final bool preventSearch;
  final bool tagRequests;
  final List<int> tags;
  final List<SeerrQualityProfile> profiles;
  final List<SeerrRootFolder> rootFolders;

  const SeerrSonarrSettings({
    required this.id,
    required this.name,
    required this.hostname,
    required this.port,
    required this.apiKey,
    this.useSsl = false,
    this.baseUrl,
    required this.activeProfileId,
    required this.activeProfileName,
    required this.activeDirectory,
    this.activeAnimeProfileId,
    this.activeAnimeProfileName,
    this.activeAnimeDirectory,
    this.activeLanguageProfileId,
    this.is4k = false,
    this.enableSeasonFolders = false,
    this.isDefault = false,
    this.externalUrl,
    this.syncEnabled = false,
    this.preventSearch = false,
    this.tagRequests = false,
    this.tags = const [],
    this.profiles = const [],
    this.rootFolders = const [],
  });

  factory SeerrSonarrSettings.fromJson(Map<String, dynamic> json) =>
      _$SeerrSonarrSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrSonarrSettingsToJson(this);
}

@JsonSerializable()
class SeerrQualityProfile {
  final int id;
  final String name;

  const SeerrQualityProfile({required this.id, required this.name});

  factory SeerrQualityProfile.fromJson(Map<String, dynamic> json) =>
      _$SeerrQualityProfileFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrQualityProfileToJson(this);
}

@JsonSerializable()
class SeerrRootFolder {
  final int id;
  final String path;
  final int? freeSpace;
  final int? totalSpace;

  const SeerrRootFolder({
    required this.id,
    required this.path,
    this.freeSpace,
    this.totalSpace,
  });

  factory SeerrRootFolder.fromJson(Map<String, dynamic> json) =>
      _$SeerrRootFolderFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrRootFolderToJson(this);
}

@JsonSerializable()
class SeerrTag {
  final int id;
  final String label;

  const SeerrTag({required this.id, required this.label});

  factory SeerrTag.fromJson(Map<String, dynamic> json) =>
      _$SeerrTagFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrTagToJson(this);
}

@JsonSerializable()
class SeerrServiceServer {
  final int id;
  final String name;
  final bool is4k;
  final bool isDefault;
  final int activeProfileId;
  final String activeDirectory;
  final int? activeAnimeProfileId;
  final String? activeAnimeDirectory;
  final int? activeLanguageProfileId;
  final int? activeAnimeLanguageProfileId;
  final List<int> activeTags;
  final List<int>? activeAnimeTags;

  const SeerrServiceServer({
    required this.id,
    required this.name,
    this.is4k = false,
    this.isDefault = false,
    required this.activeProfileId,
    required this.activeDirectory,
    this.activeAnimeProfileId,
    this.activeAnimeDirectory,
    this.activeLanguageProfileId,
    this.activeAnimeLanguageProfileId,
    this.activeTags = const [],
    this.activeAnimeTags,
  });

  factory SeerrServiceServer.fromJson(Map<String, dynamic> json) =>
      _$SeerrServiceServerFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrServiceServerToJson(this);
}

@JsonSerializable()
class SeerrServiceServerDetails {
  final SeerrServiceServer server;
  final List<SeerrQualityProfile> profiles;
  final List<SeerrRootFolder> rootFolders;
  final List<SeerrLanguageProfile>? languageProfiles;
  final List<SeerrTag> tags;

  const SeerrServiceServerDetails({
    required this.server,
    this.profiles = const [],
    this.rootFolders = const [],
    this.languageProfiles,
    this.tags = const [],
  });

  factory SeerrServiceServerDetails.fromJson(Map<String, dynamic> json) =>
      _$SeerrServiceServerDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrServiceServerDetailsToJson(this);
}

@JsonSerializable()
class SeerrLanguageProfile {
  final int id;
  final String name;

  const SeerrLanguageProfile({required this.id, required this.name});

  factory SeerrLanguageProfile.fromJson(Map<String, dynamic> json) =>
      _$SeerrLanguageProfileFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrLanguageProfileToJson(this);
}

/// One series Sonarr offers for a TMDB id, from Seerr's
/// `service/sonarr/lookup`. Seerr's own request modal lists these when TMDB
/// has no TVDB id for a series, because Sonarr can't add a series without one.
@JsonSerializable()
class SeerrSonarrSeries {
  final int tvdbId;
  final String title;
  final int? year;
  final String? overview;
  final String? remotePoster;

  const SeerrSonarrSeries({
    required this.tvdbId,
    required this.title,
    this.year,
    this.overview,
    this.remotePoster,
  });

  factory SeerrSonarrSeries.fromJson(Map<String, dynamic> json) =>
      _$SeerrSonarrSeriesFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrSonarrSeriesToJson(this);
}

@JsonSerializable()
class SeerrSeason {
  final int? id;
  final int seasonNumber;
  final int? episodeCount;
  final String? name;
  final String? airDate;
  final String? posterPath;

  const SeerrSeason({
    this.id,
    required this.seasonNumber,
    this.episodeCount,
    this.name,
    this.airDate,
    this.posterPath,
  });

  factory SeerrSeason.fromJson(Map<String, dynamic> json) =>
      _$SeerrSeasonFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrSeasonToJson(this);
}

@JsonSerializable()
class SeerrRequestCounts {
  final int total;
  final int movie;
  final int tv;
  final int pending;
  final int approved;
  final int declined;
  final int processing;
  final int available;
  final int completed;

  const SeerrRequestCounts({
    this.total = 0,
    this.movie = 0,
    this.tv = 0,
    this.pending = 0,
    this.approved = 0,
    this.declined = 0,
    this.processing = 0,
    this.available = 0,
    this.completed = 0,
  });

  factory SeerrRequestCounts.fromJson(Map<String, dynamic> json) =>
      _$SeerrRequestCountsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrRequestCountsToJson(this);
}

@JsonSerializable()
class SeerrQuotaDetail {
  final int? days;
  final int? limit;
  final int used;
  final int? remaining;
  final bool restricted;

  const SeerrQuotaDetail({
    this.days,
    this.limit,
    this.used = 0,
    this.remaining,
    this.restricted = false,
  });

  bool get isUnlimited => limit == null || limit == 0;

  factory SeerrQuotaDetail.fromJson(Map<String, dynamic> json) =>
      _$SeerrQuotaDetailFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrQuotaDetailToJson(this);
}

@JsonSerializable()
class SeerrQuota {
  final SeerrQuotaDetail? movie;
  final SeerrQuotaDetail? tv;

  const SeerrQuota({this.movie, this.tv});

  factory SeerrQuota.fromJson(Map<String, dynamic> json) =>
      _$SeerrQuotaFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrQuotaToJson(this);
}

@JsonSerializable()
class SeerrCollectionRef {
  final int id;
  final String? name;
  final String? posterPath;
  final String? backdropPath;

  const SeerrCollectionRef({
    required this.id,
    this.name,
    this.posterPath,
    this.backdropPath,
  });

  factory SeerrCollectionRef.fromJson(Map<String, dynamic> json) =>
      _$SeerrCollectionRefFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCollectionRefToJson(this);
}

@JsonSerializable()
class SeerrCollection {
  final int id;
  final String? name;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final List<SeerrDiscoverItem> parts;

  const SeerrCollection({
    required this.id,
    this.name,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.parts = const [],
  });

  factory SeerrCollection.fromJson(Map<String, dynamic> json) =>
      _$SeerrCollectionFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrCollectionToJson(this);
}

@JsonSerializable()
class SeerrIssue {
  static const typeVideo = 1;
  static const typeAudio = 2;
  static const typeSubtitles = 3;
  static const typeOther = 4;

  static const statusOpen = 1;
  static const statusResolved = 2;

  final int id;
  final int issueType;
  final int status;
  final int problemSeason;
  final int problemEpisode;
  final SeerrMedia? media;
  final SeerrUser? createdBy;
  final SeerrUser? modifiedBy;
  final List<SeerrIssueComment> comments;
  final String? createdAt;
  final String? updatedAt;

  /// Silo's category, which also names ones Seerr's types don't have
  /// (`metadata`, `version`). Null on Seerr.
  final String? category;

  /// Closed on Silo without a fix, which Seerr counts as resolved.
  final bool dismissed;

  /// Set on Silo, whose lists only hold what the viewer may act on: `report`
  /// for the viewer's own report, `issue` for an issue in the admin queue,
  /// which gathers everyone's reports of the same problem.
  final String? siloScope;

  /// People who reported a Silo admin issue.
  final int reportCount;

  /// Silo without comments on reports.
  final bool commentsClosed;

  /// Comments also go to the issue tracker the Silo admins use.
  final bool commentsSharedWithTracker;

  const SeerrIssue({
    required this.id,
    required this.issueType,
    required this.status,
    this.problemSeason = 0,
    this.problemEpisode = 0,
    this.media,
    this.createdBy,
    this.modifiedBy,
    this.comments = const [],
    this.createdAt,
    this.updatedAt,
    this.category,
    this.dismissed = false,
    this.siloScope,
    this.reportCount = 0,
    this.commentsClosed = false,
    this.commentsSharedWithTracker = false,
  });

  bool get isOpen => status == statusOpen;

  factory SeerrIssue.fromJson(Map<String, dynamic> json) =>
      _$SeerrIssueFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrIssueToJson(this);
}

@JsonSerializable()
class SeerrIssueComment {
  final int id;
  final SeerrUser? user;
  final String? message;
  final String? createdAt;
  final String? updatedAt;

  const SeerrIssueComment({
    required this.id,
    this.user,
    this.message,
    this.createdAt,
    this.updatedAt,
  });

  factory SeerrIssueComment.fromJson(Map<String, dynamic> json) =>
      _$SeerrIssueCommentFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrIssueCommentToJson(this);
}

@JsonSerializable()
class SeerrIssueCounts {
  final int total;
  final int video;
  final int audio;
  final int subtitles;
  final int others;
  final int open;
  final int closed;

  const SeerrIssueCounts({
    this.total = 0,
    this.video = 0,
    this.audio = 0,
    this.subtitles = 0,
    this.others = 0,
    this.open = 0,
    this.closed = 0,
  });

  factory SeerrIssueCounts.fromJson(Map<String, dynamic> json) =>
      _$SeerrIssueCountsFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrIssueCountsToJson(this);
}

@JsonSerializable()
class SeerrIssueListResponse {
  final SeerrPageInfo? pageInfo;
  final List<SeerrIssue> results;

  const SeerrIssueListResponse({this.pageInfo, this.results = const []});

  factory SeerrIssueListResponse.fromJson(Map<String, dynamic> json) =>
      _$SeerrIssueListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SeerrIssueListResponseToJson(this);
}

/// One language from seerr's languages endpoint. Parsed by hand since the
/// endpoint's field names come straight from TMDB.
class SeerrLanguage {
  final String code;
  final String name;

  const SeerrLanguage({required this.code, required this.name});

  factory SeerrLanguage.fromJson(Map<String, dynamic> json) {
    final code = json['iso_639_1']?.toString() ?? '';
    final english = json['english_name']?.toString() ?? '';
    final native = json['name']?.toString() ?? '';
    return SeerrLanguage(
      code: code,
      name: english.isNotEmpty ? english : (native.isNotEmpty ? native : code),
    );
  }
}
