import 'dart:math';

import 'package:dio/dio.dart';
import 'package:server_silo/server_silo.dart';

import '../../utils/bounded_concurrency.dart';
import 'seerr_api_models.dart';
import 'seerr_discover_sliders.dart';
import 'seerr_error.dart';
import 'seerr_http_client.dart';
import 'seerr_models.dart';

/// Moonfin's request screens on Silo, through Silo's own requests and issues
/// features (`/api/v2/requests`, `/api/v2/issues`) instead of a Seerr server.
///
/// The screens are written against Seerr's API, so every answer here is
/// Silo's reply rewritten into the JSON Seerr would have sent. What Silo has
/// no counterpart for (people, collections, quotas, Radarr and Sonarr server
/// choices) answers empty, and those parts of the screens stay
/// hidden or show their empty state. The Discover rows an admin adds on
/// Silo come through as sliders.
///
/// Seerr's ids are integers. Silo's request and issue ids are 64-bit numbers
/// sent as text, which a web build can't hold exactly, and its genres and
/// cast have names but no ids. So ids handed to the screens are looked up in tables
/// that map them back to what Silo sent.
class SiloSeerrHttpClient extends SeerrHttpClient {
  SiloSeerrHttpClient(this._silo)
    : super(
        proxyConfig: MoonfinProxyConfig(
          jellyfinBaseUrl: _silo.baseUrl,
          jellyfinToken: '',
        ),
      );

  final SiloMediaServerClient _silo;

  Dio get _dio => _silo.dio;

  /// Silo request id by the integer the screens were given.
  final Map<int, String> _requestIds = {};
  final Map<String, int> _requestKeys = {};

  /// Genre slug by the integer the screens were given.
  final Map<int, String> _genreSlugs = {};

  bool? _admin;
  int? _userId;

  /// Older Silo servers leave this out of the request status.
  bool _removeFailedSupported = false;

  final Random _random = Random();

  /// Pages skipped at the start of a row on this visit, by row key, so the
  /// trending and popular rows don't open on the same titles every time.
  final Map<String, int> _pageShift = {};

  static const _api = '/api/v2';

  // Seerr's media statuses.
  static const _mediaUnknown = 1;
  static const _mediaPending = 2;
  static const _mediaProcessing = 3;
  static const _mediaPartial = 4;
  static const _mediaAvailable = 5;

  // Seerr's request statuses.
  static const _requestPending = 1;
  static const _requestApproved = 2;
  static const _requestDeclined = 3;
  static const _requestFailed = 4;
  static const _requestCompleted = 5;

  int _intId(String id) {
    final n = int.tryParse(id);
    // Silo's ids are 64-bit. On the web one past 2^53 loses its last digits,
    // so two requests could share a number. Those get a key of their own from
    // 2^40 up, written out because a shift on the web is only 32 bits.
    final key = n != null && '$n' == id
        ? n
        : _requestKeys[id] ??= 0x10000000000 + _requestKeys.length;
    _requestIds[key] = id;
    return key;
  }

  String _requestId(int key) => _requestIds[key] ?? '$key';

  static int _nameId(String name) => name.hashCode & 0x3fffffff;

  static String _seerrType(Object? siloType) =>
      siloType == 'series' ? 'tv' : 'movie';

  static String _siloType(String seerrType) =>
      seerrType == 'tv' ? 'series' : 'movie';

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, dynamic>? query,
  ]) async {
    final response = await _dio.get<dynamic>(
      '$_api$path',
      queryParameters: query,
    );
    final data = response.data;
    return data is Map ? Map<String, dynamic>.from(data) : const {};
  }

  /// Runs a request mutation, turning Silo's refusals into the errors the
  /// request screens know how to word.
  Future<Response<dynamic>> _mutate(
    Future<Response<dynamic>> Function() send,
  ) async {
    try {
      return await send();
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final message = SiloProblem.of(e)?.toString();
      final kind = switch (status) {
        409 => SeerrRequestErrorKind.duplicate,
        429 => SeerrRequestErrorKind.quotaExceeded,
        403 => SeerrRequestErrorKind.permission,
        _ => null,
      };
      if (kind != null) throw SeerrRequestException(kind, message);
      rethrow;
    }
  }

  /// Whether the viewer can manage Silo's requests, which only Silo's acting
  /// admin can. Asked once per client.
  Future<bool> _isAdmin() async {
    final known = _admin;
    if (known != null) return known;
    try {
      await _dio.get<dynamic>('$_api/admin/requests/capabilities');
      return _admin = true;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) return _admin = false;
      rethrow;
    }
  }

  int get _me => _userId ?? 0;

  /// Silo removes a request only when it failed with nothing delivered. It also
  /// needs the owner or an admin, and these lists only hold the viewer's own
  /// requests unless they're an admin.
  bool _removable(Map r) {
    if (!_removeFailedSupported || r['outcome'] != 'failed') return false;
    final targets = r['targets'];
    return !(targets is List &&
        targets.any((t) => t is Map && t['status'] == 'completed'));
  }

  // Silo's requests name their requester by account id only.
  String? _myName;
  final Map<int, String> _accountNames = {};
  DateTime? _accountNamesReadAt;

  String? _accountName(int id) =>
      _accountNames[id] ?? (id == _userId ? _myName : null);

  /// Puts the requester's name on [requests]. An admin, who sees everyone's,
  /// reads the account names when one isn't known yet, at most once a minute.
  Future<void> _addRequesterNames(List<Map<String, dynamic>> requests) async {
    int? idOf(Map<String, dynamic> r) =>
        (r['requestedBy'] as Map?)?['id'] as int?;
    final unknown = requests.any((r) {
      final id = idOf(r);
      return id != null && _accountName(id) == null;
    });
    final readAt = _accountNamesReadAt;
    if (unknown &&
        (readAt == null ||
            DateTime.now().difference(readAt) > const Duration(minutes: 1)) &&
        await _isAdmin()) {
      _accountNamesReadAt = DateTime.now();
      try {
        String? cursor;
        do {
          final body = await _get('/admin/users', {
            'limit': 100,
            'cursor': ?cursor,
          });
          for (final u in (body['items'] as List? ?? const []).whereType<Map>()) {
            // Silo's ids are strings.
            final id = int.tryParse('${u['id'] ?? ''}');
            final name = u['username'];
            if (id != null && name is String) _accountNames[id] = name;
          }
          final page = body['page'];
          cursor = page is Map ? page['next_cursor'] as String? : null;
        } while (cursor != null && cursor.isNotEmpty);
      } catch (_) {
        // The requests still list, as by an unknown requester.
      }
    }
    for (final r in requests) {
      final by = r['requestedBy'];
      final id = idOf(r);
      final name = id == null ? null : _accountName(id);
      if (by is Map && name != null) by['displayName'] = name;
    }
  }

  // Status and the signed-in user.

  @override
  Future<MoonfinStatusResponse> getMoonfinStatus() async {
    final status = await _get('/requests/status');
    _removeFailedSupported = status['remove_failed_supported'] == true;
    final enabled = status['requests_enabled'] == true;
    final allowed = status['allowed'] != false;
    final user = enabled ? await getCurrentUser() : null;
    return MoonfinStatusResponse(
      enabled: enabled,
      authenticated: enabled && allowed,
      seerrUserId: user?['id'] as int?,
      displayName: user?['displayName'] as String?,
      permissions: (user?['permissions'] as int?) ?? 0,
    );
  }

  @override
  Future<MoonfinValidateResponse> moonfinValidate() async {
    final status = await getMoonfinStatus();
    return MoonfinValidateResponse(valid: status.authenticated);
  }

  @override
  Future<bool> testConnection() async {
    try {
      return (await getMoonfinStatus()).authenticated;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<Map<String, dynamic>> getCurrentUser() async {
    final admin = await _isAdmin();
    // Silo records requests against the account, while Moonfin's user is a
    // profile, so the account's id is the requests user's.
    final account = await _get('/account/me');
    _userId = int.tryParse('${account['id'] ?? ''}');
    _myName = account['username']?.toString();
    var permissions =
        SeerrPermission.request |
        SeerrPermission.requestMovie |
        SeerrPermission.requestTv;
    if (admin) {
      permissions |= SeerrPermission.manageRequests | SeerrPermission.requestView;
      // Shows the admin queue's open count. Silo's issue lists only hold
      // what the viewer may act on, so the actions come with each issue
      // instead of from managing issues, which would also offer Seerr's own
      // report button.
      final issues = await _issuesStatus().catchError(
        (Object _) => SiloIssueStatus.off,
      );
      if (issues.state == 'available') {
        permissions |= SeerrPermission.viewIssues;
      }
    }
    return {
      'id': _me,
      'displayName': account['username'],
      'permissions': permissions,
    };
  }

  // Discovery.

  Map<String, dynamic> _mediaInfo(Map result) {
    final request = result['request'] is Map ? result['request'] as Map : {};
    final tmdbId = result['tmdb_id'];
    final requestId = request['request_id']?.toString();
    final state = request['state']?.toString();
    final requestStatus = _requestStatusOfState(state);
    final status = _mediaStatusOf(result['availability'], state);
    // Silo can report a season request independently of the title. Keep
    // that distinct from an explicitly reset Seerr title.
    final seasonRequested = result['seasons'] is List &&
        (result['seasons'] as List).whereType<Map>().any(
          (s) => s['requested'] == true &&
              s['availability'] != 'available' && s['availability'] != 'partial',
        );
    return {
      'id': tmdbId,
      'tmdbId': tmdbId,
      'status': status == _mediaUnknown && seasonRequested
          ? _mediaProcessing
          : status,
      'jellyfinMediaId': result['library_content_id'],
      'requests': [
        if (requestId != null && requestId.isNotEmpty)
          {
            'id': _intId(requestId),
            'status': requestStatus,
            'type': _seerrType(result['media_type']),
            'is4k': false,
            if (request['requested_by_viewer'] == true)
              'requestedBy': {'id': _me},
          },
      ],
      if (result['seasons'] is List)
        'seasons': [
          for (final s in (result['seasons'] as List).whereType<Map>())
            {
              'seasonNumber': s['season_number'],
              'status': switch (s['availability']) {
                'available' => _mediaAvailable,
                'partial' => _mediaPartial,
                _ => s['requested'] == true ? _mediaProcessing : _mediaUnknown,
              },
            },
        ],
    };
  }

  /// A fulfilled request counts only while the title is still there: a
  /// partly available one stays partial, and one whose files are gone
  /// (`missing`) can be requested again.
  static int _mediaStatusOf(Object? availability, String? state) {
    if (availability == 'available') return _mediaAvailable;
    return switch (state) {
      'pending' => _mediaPending,
      'approved' || 'processing' => _mediaProcessing,
      'partially_available' => _mediaPartial,
      'available' when availability == 'partial' => _mediaPartial,
      'available' when availability == 'missing' => _mediaUnknown,
      'available' => _mediaAvailable,
      _ => availability == 'partial' ? _mediaPartial : _mediaUnknown,
    };
  }

  static int _requestStatusOfState(String? state) => switch (state) {
    'pending' => _requestPending,
    'declined' || 'cancelled' => _requestDeclined,
    'failed' => _requestFailed,
    'available' => _requestCompleted,
    _ => _requestApproved,
  };

  Map<String, dynamic> _discoverItem(Map result) {
    final type = _seerrType(result['media_type']);
    final date = result['release_date'];
    return {
      'id': result['tmdb_id'],
      'mediaType': type,
      if (type == 'tv') 'name': result['title'] else 'title': result['title'],
      'posterPath': result['poster_path'],
      'backdropPath': result['backdrop_path'],
      'overview': result['overview'],
      if (type == 'tv') 'firstAirDate': date else 'releaseDate': date,
      'voteAverage': result['vote_average'],
      'popularity': result['popularity'],
      'genreIds': const <int>[],
      'adult': false,
      'mediaInfo': _mediaInfo(result),
    };
  }

  /// [shift] is how many pages the row was moved on by (see [_row]).
  Map<String, dynamic> _page(Map body, {int shift = 0}) {
    final results = body['results'] is List ? body['results'] as List : [];
    final page = body['page'] is int ? body['page'] as int : 1;
    // Silo names the page to read next when page+1 would repeat titles, and
    // the screens ask for page+1, so report the one before it.
    final next = body['next_page'];
    final total = body['total_pages'] is int ? body['total_pages'] as int : 1;
    return {
      'page': (next is int ? next - 1 : page) - shift,
      'totalPages': max(total - shift, 1),
      'totalResults': body['total_results'] ?? results.length,
      'results': [for (final r in results.whereType<Map>()) _discoverItem(r)],
    };
  }

  static int _pageOf(int limit, int offset) =>
      limit <= 0 ? 1 : (offset ~/ limit) + 1;

  Future<Map<String, dynamic>> _section(String key, int page) async =>
      _page(await _get('/requests/discover/$key', {'page': page}));

  /// One page of a Discover row, from [path]. A [shuffled] row opens a
  /// random one of its first three pages, in a random order, so it's
  /// different on each visit; later pages carry on from there.
  Future<Map<String, dynamic>> _row(
    String key,
    String path,
    int page, {
    bool shuffled = false,
  }) async {
    if (shuffled && page == 1) _pageShift[key] = _random.nextInt(3);
    var shift = shuffled ? _pageShift[key] ?? 0 : 0;
    var body = await _get(path, {'page': page + shift});
    if (shift > 0 && body['results'] is List && (body['results'] as List).isEmpty) {
      // A row shorter than the skip opens on its first page after all.
      _pageShift[key] = shift = 0;
      body = await _get(path, {'page': page});
    }
    final out = _page(body, shift: shift);
    if (shuffled) (out['results'] as List).shuffle(_random);
    return out;
  }

  Future<Map<String, dynamic>> _builtIn(String key, int page) => _row(
    key,
    '/requests/discover/$key',
    page,
    shuffled: true,
  );

  /// Trending films and series together, as Seerr's trending row has them.
  @override
  Future<Map<String, dynamic>> getTrending({
    int limit = 20,
    int offset = 0,
  }) async {
    final page = _pageOf(limit, offset);
    final pages = await Future.wait([
      _builtIn('trending_movies', page),
      _builtIn('trending_series', page),
    ]);
    final results = [
      for (final p in pages) ...p['results'] as List,
    ]..shuffle(_random);
    return {
      'page': pages.map((p) => p['page'] as int).reduce(min),
      'totalPages': pages.map((p) => p['totalPages'] as int).reduce(min),
      'totalResults': results.length,
      'results': results,
    };
  }

  // Seerr's "trending" movie and series calls read its popular lists.
  @override
  Future<Map<String, dynamic>> getTrendingMovies({
    int limit = 20,
    int offset = 0,
  }) => _builtIn('popular_movies', _pageOf(limit, offset));

  @override
  Future<Map<String, dynamic>> getTrendingTv({int limit = 20, int offset = 0}) =>
      _builtIn('popular_series', _pageOf(limit, offset));

  @override
  Future<Map<String, dynamic>> getTopMovies({int limit = 20, int offset = 0}) =>
      _section('popular_movies', _pageOf(limit, offset));

  @override
  Future<Map<String, dynamic>> getTopTv({int limit = 20, int offset = 0}) =>
      _section('popular_series', _pageOf(limit, offset));

  @override
  Future<Map<String, dynamic>> getUpcomingMovies({int page = 1}) =>
      _section('upcoming_movies', page);

  @override
  Future<Map<String, dynamic>> getUpcomingTv({int page = 1}) =>
      _section('on_air_series', page);

  /// Silo's web app asks nothing for a single character.
  @override
  int get minSearchQueryLength => 2;

  /// Titles fully in the library are left out, as Silo's web app does:
  /// search lists them under the library's own results. A partly available
  /// series stays, so its missing seasons can be requested.
  @override
  Future<Map<String, dynamic>> search(
    String query, {
    String? mediaType,
    int limit = 20,
    int offset = 0,
  }) async {
    final body = await _get('/requests/search', {
      'q': query,
      'media_type': mediaType == null ? 'all' : _siloType(mediaType),
      'page': _pageOf(limit, offset),
    });
    final results = body['results'];
    return _page({
      ...body,
      if (results is List)
        'results': [
          for (final r in results.whereType<Map>())
            if (r['availability'] == null
                ? r['library_content_id'] == null
                : r['availability'] != 'available')
              r,
        ],
    });
  }

  /// Silo's six built-in rows are Moonfin's own trending, popular and
  /// upcoming rows.
  static const _builtInRows = {
    'trending_movies',
    'trending_series',
    'popular_movies',
    'popular_series',
    'upcoming_movies',
    'on_air_series',
  };

  /// Title row types Silo serves through getDiscoverRow.
  static const _titleRowTypes = {
    'tmdb_chart',
    'tmdb_discover',
    'tmdb_list',
    'mdblist',
  };

  /// What a slider made from a Silo row carries in its data: a search
  /// slider's query, which Seerr never sends with this prefix.
  static const _rowPrefix = 'silo-row:';

  /// The rows an admin added to Silo's Discover page, as search sliders
  /// whose query names the row. Their ids come from the row key, so a home
  /// row made from one keeps finding it.
  @override
  Future<List<dynamic>> getDiscoverSliders() async {
    final body = await _get('/requests/discover');
    final order = body['row_order'] is List ? body['row_order'] as List : [];
    return [
      for (final row in order.whereType<Map>())
        if (row['key'] case final String key
            when !_builtInRows.contains(key) &&
                _titleRowTypes.contains(row['type']))
          {
            'id': _stableId(key),
            'type': SeerrSliderType.search,
            'title': row['title']?.toString() ?? '',
            'data': '$_rowPrefix$key',
          },
    ];
  }

  /// A 31-bit FNV-1a hash, the same on every platform and run, unlike
  /// String.hashCode.
  static int _stableId(String key) {
    var h = 0x811c9dc5;
    for (final unit in key.codeUnits) {
      h ^= unit;
      // h * 0x01000193 in two parts, so on the web no product passes 2^53.
      h = ((h & 0xff) * 0x1000000 + h * 0x193) & 0xffffffff;
    }
    return h & 0x7fffffff;
  }

  @override
  Future<Map<String, dynamic>> getSliderPage(
    String path,
    Map<String, String> params, {
    int page = 1,
  }) async {
    final query = params['query'] ?? '';
    if (path != 'search' || !query.startsWith(_rowPrefix)) return _emptyPage;
    final key = query.substring(_rowPrefix.length);
    return _row(
      key,
      '/requests/discover/rows/${Uri.encodeComponent(key)}',
      page,
      shuffled: true,
    );
  }

  static const Map<String, dynamic> _emptyPage = {
    'page': 1,
    'totalPages': 0,
    'totalResults': 0,
    'results': <Object>[],
  };

  Future<List<dynamic>> _genres() async {
    final body = await _get('/requests/discover/genres');
    final items = body['items'] is List ? body['items'] as List : [];
    return [
      for (final g in items.whereType<Map>())
        if (g['slug'] is String)
          () {
            final id = _nameId(g['slug'] as String);
            _genreSlugs[id] = g['slug'] as String;
            return {
              'id': id,
              'name': g['display_name'] ?? g['slug'],
              'backdrops': const <String>[],
            };
          }(),
    ];
  }

  @override
  Future<List<dynamic>> getGenreSliderMovies() => _genres();

  @override
  Future<List<dynamic>> getGenreSliderTv() => _genres();

  static String _siloSort(String sortBy) => switch (sortBy.split('.').first) {
    'vote_average' => 'vote_average',
    'primary_release_date' || 'first_air_date' => 'release_date',
    _ => 'popularity',
  };

  Future<Map<String, dynamic>> _browseGenre(
    String? genre,
    String mediaType,
    String sortBy,
    int page,
  ) async {
    final slug = _genreSlugs[int.tryParse(genre ?? '')];
    if (slug == null) {
      return _section(
        mediaType == 'tv' ? 'popular_series' : 'popular_movies',
        page,
      );
    }
    return _page(
      await _get('/requests/discover/browse/genre/${Uri.encodeComponent(slug)}', {
        'media_type': _siloType(mediaType),
        'sort': _siloSort(sortBy),
        'page': page,
      }),
    );
  }

  /// A studio or network by its TMDB id, which is how Moonfin names them,
  /// browsed through the slug Silo lists it under.
  Future<Map<String, dynamic>> _browseBrand(
    String kind,
    int tmdbId,
    String sortBy,
    int page,
  ) async {
    final list = await _get('/requests/discover/${kind}s');
    final items = list['items'] is List ? list['items'] as List : [];
    final brand = items.whereType<Map>().where((b) => b['tmdb_id'] == tmdbId);
    if (brand.isEmpty) return _emptyPage;
    final slug = Uri.encodeComponent(brand.first['slug'].toString());
    return _page(
      await _get('/requests/discover/browse/$kind/$slug', {
        'sort': _siloSort(sortBy),
        'page': page,
      }),
    );
  }

  /// Silo browses by one genre, studio or network at a time. The other
  /// filters (keywords, language, ratings, runtime, dates) have no
  /// counterpart and are left out.
  @override
  Future<Map<String, dynamic>> discoverMovies({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? studio,
    int? keywords,
    String? language,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? primaryReleaseDateGte,
    String? primaryReleaseDateLte,
  }) {
    if (studio != null) return _browseBrand('studio', studio, sortBy, page);
    return _browseGenre(genre, 'movie', sortBy, page);
  }

  @override
  Future<Map<String, dynamic>> discoverTv({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? network,
    int? keywords,
    String? language,
    String? status,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? firstAirDateGte,
    String? firstAirDateLte,
  }) {
    if (network != null) return _browseBrand('network', network, sortBy, page);
    return _browseGenre(genre, 'tv', sortBy, page);
  }

  @override
  Future<List<dynamic>> getLanguages() async => const [];

  @override
  Future<Map<String, dynamic>> getRecentlyAdded({
    int take = 20,
    int skip = 0,
  }) async =>
      const {'results': <Object>[]};

  // Title detail.

  Future<Map<String, dynamic>> _detail(String seerrType, int tmdbId) =>
      _get('/requests/detail/${_siloType(seerrType)}/$tmdbId');

  Map<String, dynamic> _credits(Map detail) {
    final cast = detail['cast'] is List ? detail['cast'] as List : [];
    final director = detail['director'];
    final creators = detail['creators'] is List ? detail['creators'] as List : [];
    return {
      'cast': [
        for (final c in cast.whereType<Map>())
          {
            'id': _personId('${c['name'] ?? ''}', c['profile_path']),
            'name': '${c['name'] ?? ''}',
            'character': c['character'],
            'profilePath': c['profile_path'],
            'order': c['order'],
          },
      ],
      'crew': [
        if (director is String && director.isNotEmpty)
          {
            'id': _personId(director),
            'name': director,
            'job': 'Director',
            'department': 'Directing',
          },
        for (final name in creators.whereType<String>())
          {
            'id': _personId(name),
            'name': name,
            'job': 'Creator',
            'department': 'Writing',
          },
      ],
    };
  }

  // People. Silo's request cast has no person ids, so a cast member is known
  // by name. The person Silo's library has by that exact name gives the
  // biography and the titles; anyone else shows with their name and photo.

  final Map<int, ({String name, String? profilePath})> _people = {};
  final Map<String, Future<String?>> _libraryPeople = {};

  int _personId(String name, [Object? profilePath]) {
    final id = _nameId(name);
    _people[id] = (
      name: name,
      profilePath: profilePath is String
          ? profilePath
          : _people[id]?.profilePath,
    );
    return id;
  }

  /// The library person for a cast member's [personId], or null. Only a find
  /// is remembered, so a search that was down or a person added since is
  /// asked about again.
  Future<String?> _libraryIdFor(int personId) {
    final name = _people[personId]?.name ?? '';
    if (name.isEmpty) return Future.value();
    final key = name.toLowerCase();
    return _libraryPeople[key] ??= () async {
      String? found;
      try {
        final page = await _silo.itemsApi.getPersons(
          searchTerm: name,
          limit: 10,
        );
        final items = page['Items'] is List ? page['Items'] as List : [];
        for (final person in items.whereType<Map>()) {
          if ('${person['Name'] ?? ''}'.toLowerCase() == key) {
            found = person['Id'] as String?;
            break;
          }
        }
      } catch (_) {}
      if (found == null) _libraryPeople.remove(key);
      return found;
    }();
  }

  static String? _dateOnly(Object? date) =>
      date is String && date.length >= 10 ? date.substring(0, 10) : null;

  @override
  Future<Map<String, dynamic>> getPersonDetails(int personId) async {
    final known = _people[personId];
    final details = <String, dynamic>{
      'id': personId,
      'name': known?.name ?? '',
      'profilePath': known?.profilePath,
    };
    final libraryId = await _libraryIdFor(personId);
    if (libraryId == null) return details;
    final Map<String, dynamic> person;
    try {
      person = await _silo.itemsApi.getPerson(libraryId);
    } catch (_) {
      return details;
    }
    final places = person['ProductionLocations'];
    return {
      ...details,
      'biography': person['Overview'],
      'birthday': _dateOnly(person['PremiereDate']),
      'deathday': _dateOnly(person['EndDate']),
      'placeOfBirth': places is List && places.isNotEmpty ? places.first : null,
    };
  }

  @override
  Future<Map<String, dynamic>> getPersonCombinedCredits(int personId) async {
    const none = {'cast': <Object>[], 'crew': <Object>[]};
    final libraryId = await _libraryIdFor(personId);
    if (libraryId == null) return none;
    final Map<String, dynamic> page;
    try {
      page = await _silo.itemsApi.getItems(
        personIds: [libraryId],
        includeItemTypes: const ['Movie', 'Series'],
        recursive: true,
        limit: 100,
      );
    } catch (_) {
      return none;
    }
    final items = page['Items'] is List ? page['Items'] as List : [];
    return {
      'cast': [
        for (final item in items.whereType<Map>()) ?_libraryCredit(item),
      ],
      'crew': <Object>[],
    };
  }

  /// A library title as a Seerr credit, keyed by its TMDB id so it opens the
  /// same request page. Its poster is the library's own.
  Map<String, dynamic>? _libraryCredit(Map item) {
    final providers = item['ProviderIds'];
    final tmdb = int.tryParse(
      providers is Map ? '${providers['Tmdb'] ?? ''}' : '',
    );
    final id = item['Id'];
    if (tmdb == null || id is! String) return null;
    final series = item['Type'] == 'Series';
    final day = _dateOnly(item['PremiereDate']);
    final poster = _silo.imageApi.getPrimaryImageUrl(id, maxWidth: 300);
    return {
      'id': tmdb,
      'mediaType': series ? 'tv' : 'movie',
      if (series) 'name': item['Name'] else 'title': item['Name'],
      if (series) 'firstAirDate': day else 'releaseDate': day,
      'overview': item['Overview'],
      if (poster.isNotEmpty) 'posterPath': poster,
      'mediaInfo': {
        'id': tmdb,
        'tmdbId': tmdb,
        'status': _mediaStatusOf('available', null),
        'jellyfinMediaId': id,
        'requests': <Object>[],
      },
    };
  }

  Map<String, dynamic> _detailCommon(Map d) => {
    'id': d['tmdb_id'],
    'tagline': d['tagline'],
    'posterPath': d['poster_path'],
    'backdropPath': d['backdrop_path'],
    'overview': d['overview'],
    'status': d['status'],
    'contentRating': d['content_rating'],
    'voteAverage': d['vote_average'],
    'voteCount': d['vote_count'],
    'genres': [
      for (final g in (d['genres'] as List? ?? const []).whereType<String>())
        {'id': _nameId(g), 'name': g},
    ],
    'credits': _credits(d),
    'externalIds': {
      'tmdbId': d['tmdb_id'],
      'tvdbId': d['tvdb_id'],
      'imdbId': d['imdb_id'],
    },
    'mediaInfo': _mediaInfo(d),
    'keywords': const <Object>[],
    'relatedVideos': const <Object>[],
    'watchProviders': const <Object>[],
  };

  @override
  Future<Map<String, dynamic>> getMovieDetails(int tmdbId) async {
    final d = await _detail('movie', tmdbId);
    return {
      ..._detailCommon(d),
      'mediaType': 'movie',
      'title': '${d['title'] ?? ''}',
      'releaseDate': d['release_date'],
      'runtime': d['runtime'],
    };
  }

  @override
  Future<Map<String, dynamic>> getTvDetails(int tmdbId) async {
    final d = await _detail('tv', tmdbId);
    final seasons = d['seasons'] is List ? d['seasons'] as List : [];
    final networks = d['networks'] is List ? d['networks'] as List : [];
    return {
      ..._detailCommon(d),
      'mediaType': 'tv',
      'name': d['title'],
      'firstAirDate': d['first_air_date'] ?? d['release_date'],
      'lastAirDate': d['last_air_date'],
      'numberOfSeasons': d['number_of_seasons'],
      'numberOfEpisodes': d['number_of_episodes'],
      'networks': [
        for (final n in networks.whereType<String>())
          {'id': _nameId(n), 'name': n},
      ],
      'seasons': [
        for (final s in seasons.whereType<Map>())
          {
            'seasonNumber': s['season_number'],
            'name': s['name'],
            'episodeCount': s['episode_count'],
            'airDate': s['air_date'],
            'posterPath': s['poster_path'],
          },
      ],
    };
  }

  Future<Map<String, dynamic>> _recommendations(String type, int tmdbId) async {
    final d = await _detail(type, tmdbId);
    final recs = d['recommendations'] is List
        ? d['recommendations'] as List
        : [];
    return _page({
      'page': 1,
      'total_pages': 1,
      'total_results': recs.length,
      'results': recs,
    });
  }

  @override
  Future<Map<String, dynamic>> getSimilarMovies(int tmdbId, {int page = 1}) =>
      page > 1 ? Future.value(_emptyPage) : _recommendations('movie', tmdbId);

  @override
  Future<Map<String, dynamic>> getSimilarTv(int tmdbId, {int page = 1}) =>
      page > 1 ? Future.value(_emptyPage) : _recommendations('tv', tmdbId);

  @override
  Future<Map<String, dynamic>> getMovieRecommendations(
    int tmdbId, {
    int page = 1,
  }) => getSimilarMovies(tmdbId, page: page);

  @override
  Future<Map<String, dynamic>> getTvRecommendations(int tmdbId, {int page = 1}) =>
      getSimilarTv(tmdbId, page: page);

  // Requests.

  Map<String, dynamic> _request(Map r) {
    final type = _seerrType(r['media_type']);
    final state = r['state']?.toString();
    final requested = r['seasons'] is List ? r['seasons'] as List : [];
    final requestStatus = _requestStatusOfState(state);
    final createdAt = r['created_at'];
    final updatedAt = r['updated_at'];
    final requestedBy = int.tryParse('${r['requested_by_user_id'] ?? ''}');
    return {
      'id': _intId('${r['id']}'),
      'status': requestStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'type': type,
      'is4k': false,
      'canRemove': _removable(r),
      'media': {
        'id': r['tmdb_id'],
        'mediaType': type,
        'tmdbId': r['tmdb_id'],
        'tvdbId': r['tvdb_id'],
        'imdbId': r['imdb_id'],
        'status': _mediaStatusOf(null, state),
        if (type == 'tv') 'name': r['title'] else 'title': r['title'],
        'posterPath': r['poster_path'],
        'backdropPath': r['backdrop_path'],
        'overview': r['overview'],
        'jellyfinMediaId': r['library_content_id'],
      },
      if (requestedBy != null) 'requestedBy': <String, Object?>{'id': requestedBy},
      'seasonCount': requested.length,
      'seasons': [
        for (final n in requested.whereType<num>())
          {
            'id': n.toInt(),
            'seasonNumber': n.toInt(),
            'status': requestStatus,
            'createdAt': createdAt,
            'updatedAt': updatedAt,
          },
      ],
    };
  }

  /// Seerr's list filters as Silo's admin queue views.
  static String? _adminView(String? filter) => switch (filter) {
    'pending' => 'needs_approval',
    'approved' || 'processing' => 'in_progress',
    'failed' => 'failed',
    'available' || 'completed' => 'done',
    _ => null,
  };

  /// Whether a request mapped by [_request] passes a Seerr list filter.
  static bool _matches(Map<String, dynamic> request, String? filter) {
    final status = request['status'];
    final media = (request['media'] as Map)['status'];
    return switch (filter) {
      'pending' => status == _requestPending,
      'approved' => status == _requestApproved,
      'processing' => media == _mediaProcessing,
      'available' => media == _mediaAvailable || media == _mediaPartial,
      'unavailable' => media != _mediaAvailable,
      'failed' => status == _requestFailed,
      'completed' => status == _requestCompleted,
      _ => true,
    };
  }

  /// Reads Silo's cursor pages until [count] requests are in hand or there
  /// are no more. Seerr pages by offset, Silo by cursor, and the lists are
  /// short enough to read from the start.
  Future<(List<Map<String, dynamic>>, bool)> _readRequests(
    String path,
    Map<String, dynamic> query,
    int count,
    bool Function(Map<String, dynamic>) keep,
  ) => _readPages(path, query, count, _request, keep);

  Future<(List<Map<String, dynamic>>, bool)> _readPages(
    String path,
    Map<String, dynamic> query,
    int count,
    Map<String, dynamic> Function(Map) map,
    bool Function(Map<String, dynamic>) keep,
  ) async {
    final out = <Map<String, dynamic>>[];
    String? cursor;
    var more = true;
    while (more && out.length < count) {
      final body = await _get(path, {...query, 'limit': 50, 'cursor': ?cursor});
      final items = body['items'] is List ? body['items'] as List : [];
      for (final r in items.whereType<Map>()) {
        final mapped = map(r);
        if (keep(mapped)) out.add(mapped);
      }
      final page = body['page'];
      cursor = page is Map ? page['next_cursor'] as String? : null;
      more = cursor != null && cursor.isNotEmpty && items.isNotEmpty;
    }
    return (out, more);
  }

  @override
  Future<Map<String, dynamic>> getRequests({
    String? filter,
    String? sort,
    int? requestedBy,
    int limit = 50,
    int offset = 0,
  }) async {
    final admin = await _isAdmin();
    final mine = !admin || requestedBy == _me;
    final (requests, more) = mine
        ? await _readRequests(
            '/requests/mine',
            const {},
            offset + limit,
            (r) => _matches(r, filter),
          )
        : await _readRequests(
            '/admin/requests',
            {
              'view': ?_adminView(filter),
              if (requestedBy != null) 'requested_by_user_id': '$requestedBy',
            },
            offset + limit,
            (r) => _matches(r, filter),
          );
    final pageItems = requests.skip(offset).take(limit).toList();
    await _addRequesterNames(pageItems);
    final known = requests.length + (more ? 1 : 0);
    return {
      'pageInfo': {
        'pages': limit <= 0 ? 1 : (known + limit - 1) ~/ limit,
        'pageSize': limit,
        'results': known,
        'page': _pageOf(limit, offset),
      },
      'results': pageItems,
    };
  }

  @override
  Future<Map<String, dynamic>> getRequest(int requestId) async {
    final id = Uri.encodeComponent(_requestId(requestId));
    final request = _request(await _get('/requests/$id'));
    await _addRequesterNames([request]);
    return request;
  }

  /// The badge on the requests screen counts what an admin has to approve.
  @override
  Future<Map<String, dynamic>> getRequestCount() async {
    if (!await _isAdmin()) return const {};
    final counts = await _get('/admin/requests/counts');
    final pending = _intOf(counts['needs_approval']) ?? 0;
    return {'total': pending, 'pending': pending};
  }

  /// Silo's create takes the title and artwork, which Seerr looks up itself,
  /// so the detail is read first. Silo has no 4K requests or per-request
  /// server choice, so those are left out.
  @override
  Future<Map<String, dynamic>> createRequest({
    required int mediaId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons = false,
    bool is4k = false,
    int? profileId,
    String? rootFolder,
    int? serverId,
    int? tvdbId,
  }) async {
    final d = await _detail(mediaType, mediaId);
    final year = d['year'];
    final response = await _mutate(
      () => _dio.post<dynamic>(
        '$_api/requests',
        data: {
          'media_type': _siloType(mediaType),
          'tmdb_id': mediaId,
          'tvdb_id': ?d['tvdb_id'],
          if (d['imdb_id'] is String && (d['imdb_id'] as String).isNotEmpty)
            'imdb_id': d['imdb_id'],
          'title': '${d['title'] ?? ''}',
          if (year is num && year > 0) 'year': year.toInt(),
          'overview': ?d['overview'],
          'poster_path': ?d['poster_path'],
          'backdrop_path': ?d['backdrop_path'],
          if (mediaType == 'tv' && !allSeasons && seasons != null)
            'seasons': seasons,
        },
      ),
    );
    final data = response.data;
    return data is Map ? _request(data) : const {};
  }

  /// Seerr deletes a request; Silo cancels it, which keeps its history.
  @override
  Future<void> deleteRequest(int requestId) async {
    final id = Uri.encodeComponent(_requestId(requestId));
    await _mutate(() => _dio.post<dynamic>('$_api/requests/$id/cancel', data: {}));
  }

  /// A 404 means the request is already gone, which is what was asked for.
  @override
  Future<void> removeFailedRequest(int requestId) async {
    final id = Uri.encodeComponent(_requestId(requestId));
    try {
      await _mutate(() => _dio.delete<dynamic>('$_api/requests/$id'));
    } on DioException catch (e) {
      if (e.response?.statusCode != 404) rethrow;
    }
  }

  Future<void> _adminAction(int requestId, String action) async {
    final id = Uri.encodeComponent(_requestId(requestId));
    await _mutate(
      () => _dio.post<dynamic>('$_api/admin/requests/$id/$action', data: {}),
    );
  }

  @override
  Future<void> approveRequest(int requestId) => _adminAction(requestId, 'approve');

  @override
  Future<void> declineRequest(int requestId) => _adminAction(requestId, 'decline');

  @override
  Future<void> retryRequest(int requestId) => _adminAction(requestId, 'retry');

  // Issues. A user sees their own reports (`/issues`) and an admin the queue
  // (`/admin/issues`), where an issue gathers everyone's reports of the same
  // problem, as requests split between `/requests/mine` and the admin's.

  SiloIssueStatus? _issueStatus;

  /// The admin queue's validators by issue, for the changes Silo guards with
  /// `If-Match`.
  final Map<int, String> _issueEtags = {};

  /// Reports whose thread, as last read, says comments also go to the issue
  /// tracker. List reads leave it alone, so a comment only says the notice
  /// was shown when the open thread showed it.
  final Set<int> _trackerShared = {};

  /// Whether this viewer can see issues: their own reports, or an admin's
  /// queue. Silo keeps issues apart from requests, so they may be on while
  /// requests are off.
  Future<bool> issuesUsable() async {
    final status = await _issuesStatus(refresh: true);
    return status.state == 'available' && status.allowed;
  }

  /// Read again with each first page, so issues turned off or on show on the
  /// next visit. A failed read throws, so the list shows its error and not
  /// an empty list.
  Future<SiloIssueStatus> _issuesStatus({bool refresh = false}) async {
    final known = _issueStatus;
    if (known != null && !refresh) return known;
    return _issueStatus = await _silo.issuesApi.status();
  }

  static int _issueTypeOf(Object? category) => switch (category) {
    'video' => SeerrIssue.typeVideo,
    'audio' => SeerrIssue.typeAudio,
    'subtitles' => SeerrIssue.typeSubtitles,
    _ => SeerrIssue.typeOther,
  };

  static int? _positive(Object? n) => n is num && n > 0 ? n.toInt() : null;

  Map<String, Object?> get _meAsAuthor => {'id': _me, 'displayName': ?_myName};

  /// Null without a name (a tracker or the server), which the thread words
  /// in the viewer's language.
  Map<String, Object?>? _author(String? name) => name == null || name.isEmpty
      ? null
      : {'id': _nameId(name), 'displayName': name};

  /// A timeline entry as a Seerr comment, or null for one with nothing to
  /// read (a status change without a note).
  Map<String, Object?>? _activityComment(Map a) {
    final body = a['body']?.toString() ?? '';
    if (body.isEmpty) return null;
    final name = a['author_name']?.toString();
    return {
      'user': a['author'] == 'you' ? _meAsAuthor : _author(name),
      'message': body,
      'createdAt': a['created_at'],
    };
  }

  /// A report (the user's view) or an admin issue ([queue]) as Seerr's issue.
  /// The first comment is the description, as on Seerr. An admin issue's
  /// detail brings every reporter's words, in time order with the timeline.
  /// [thread] marks a single issue's answer, which the open thread shows.
  Map<String, dynamic> _issue(
    Map r, {
    required bool queue,
    bool thread = false,
  }) {
    final id = _intId('${r['id']}');
    final etag = r['etag'];
    if (queue && etag is String && etag.isNotEmpty) _issueEtags[id] = etag;
    final shared = !queue && r['comments_shared_with_tracker'] == true;
    if (thread) {
      if (shared) {
        _trackerShared.add(id);
      } else {
        _trackerShared.remove(id);
      }
    }

    final target = r['target'] is Map ? r['target'] as Map : const {};
    final kind = target['kind'];
    final type = kind == 'movie' ? 'movie' : 'tv';
    final contentId = target['content_id']?.toString();
    // A season or episode shows its series' poster, which fits the card.
    final posterId = kind == 'season' || kind == 'episode'
        ? (target['series_id'] ?? contentId)?.toString()
        : contentId;
    final poster = posterId == null || posterId.isEmpty
        ? ''
        : _silo.imageApi.getPrimaryImageUrl(posterId, maxWidth: 300);
    final title = target['title']?.toString();
    final activity = r['activity'] is List
        ? (r['activity'] as List).whereType<Map>()
        : const <Map>[];

    final reports = r['reports'] is List
        ? (r['reports'] as List).whereType<Map>().toList()
        : const <Map>[];
    final first = reports.firstOrNull;
    final List<Map<String, Object?>> comments;
    if (queue) {
      comments = [
        for (final report in reports)
          if ('${report['description'] ?? ''}'.isNotEmpty)
            {
              'user': _author(report['reporter_name']?.toString()),
              'message': report['description'],
              'createdAt': report['created_at'],
            },
        for (final a in activity) ?_activityComment(a),
      ]..sort(
          (a, b) =>
              '${a['createdAt'] ?? ''}'.compareTo('${b['createdAt'] ?? ''}'),
        );
    } else {
      final description = r['description']?.toString() ?? '';
      comments = [
        if (description.isNotEmpty)
          {
            'user': _meAsAuthor,
            'message': description,
            'createdAt': r['created_at'],
          },
        for (final a in activity) ?_activityComment(a),
      ];
    }

    final status = r['status'];
    return {
      'id': id,
      'issueType': _issueTypeOf(r['category']),
      'category': r['category'],
      'status': status == 'open'
          ? SeerrIssue.statusOpen
          : SeerrIssue.statusResolved,
      'dismissed': status == 'dismissed',
      'problemSeason': _positive(target['season_number']) ?? 0,
      'problemEpisode': _positive(target['episode_number']) ?? 0,
      'media': {
        'id': 0,
        'mediaType': type,
        if (type == 'tv') 'name': ?title else 'title': ?title,
        if (poster.isNotEmpty) 'posterPath': poster,
      },
      'createdBy': !queue
          ? _meAsAuthor
          : first == null
          ? null
          : {
              'id': int.tryParse('${first['user_id'] ?? ''}') ?? 0,
              'displayName': ?first['reporter_name']?.toString(),
            },
      'comments': [
        for (final (i, c) in comments.indexed) {'id': i + 1, ...c},
      ],
      'createdAt': r['created_at'],
      'updatedAt': r['updated_at'],
      'siloScope': queue ? 'issue' : 'report',
      'reportCount': _positive(r['report_count']) ?? 0,
      'commentsClosed': !queue && _issueStatus?.commentsSupported != true,
      'commentsSharedWithTracker': shared,
    };
  }

  Future<String> _issuePath(int issueId) async {
    final id = Uri.encodeComponent(_requestId(issueId));
    return await _isAdmin() ? '/admin/issues/$id' : '/issues/$id';
  }

  /// Seerr's open, resolved and all lists. Resolved holds dismissed issues
  /// too, as Seerr has only the two states.
  @override
  Future<Map<String, dynamic>> getIssues({
    String? filter,
    String? sort,
    int limit = 20,
    int offset = 0,
  }) async {
    final status = await _issuesStatus(refresh: offset == 0);
    final admin = await _isAdmin();
    var issues = const <Map<String, dynamic>>[];
    var more = false;
    if (status.state == 'available' && (admin || status.allowed)) {
      try {
        (issues, more) = await _readPages(
          admin ? '/admin/issues' : '/issues',
          {if (filter == 'open') 'status': 'open'},
          offset + limit,
          (r) => _issue(r, queue: admin),
          (i) => filter != 'resolved' || i['status'] != SeerrIssue.statusOpen,
        );
      } on DioException catch (e) {
        // Turned off since the status was read.
        if (e.response?.statusCode != 409) rethrow;
        _issueStatus = SiloIssueStatus.off;
      }
    }
    final known = issues.length + (more ? 1 : 0);
    return {
      'pageInfo': {
        'pages': limit <= 0 ? 1 : (known + limit - 1) ~/ limit,
        'pageSize': limit,
        'results': known,
        'page': _pageOf(limit, offset),
      },
      'results': issues.skip(offset).take(limit).toList(),
    };
  }

  /// The admin queue's counts, for the Open chip.
  @override
  Future<Map<String, dynamic>> getIssueCount() async {
    if (!await _isAdmin()) return const {};
    final counts = await _get('/admin/issues/counts');
    final open = _intOf(counts['open']) ?? 0;
    final closed =
        (_intOf(counts['resolved']) ?? 0) + (_intOf(counts['dismissed']) ?? 0);
    return {'total': open + closed, 'open': open, 'closed': closed};
  }

  @override
  Future<Map<String, dynamic>> getIssue(int issueId) async {
    final path = await _issuePath(issueId);
    final admin = await _isAdmin();
    // Whether reporters may comment.
    if (!admin) await _issuesStatus();
    return _issue(await _get(path), queue: admin, thread: true);
  }

  /// An admin's reply goes to every reporter.
  @override
  Future<Map<String, dynamic>> commentOnIssue(
    int issueId,
    String message,
  ) async {
    final admin = await _isAdmin();
    final path = await _issuePath(issueId);
    await _dio.post<dynamic>(
      '$_api$path/${admin ? 'replies' : 'comments'}',
      data: {
        'body': message,
        // The thread shows the tracker notice whenever this is set. Silo
        // before #5828 refuses the field, and false is its default.
        if (!admin && _trackerShared.contains(issueId))
          'tracker_disclosure_shown': true,
      },
    );
    return getIssue(issueId);
  }

  /// [status] is Seerr's `resolved` or `open`. A user's resolve is Silo's
  /// "fixed for me", which only leaves the admins a note when others
  /// reported the same problem. An admin's change Silo refuses as stale is
  /// sent once more after a fresh read (see [_guarded]).
  @override
  Future<Map<String, dynamic>> setIssueStatus(int issueId, String status) async {
    final path = await _issuePath(issueId);
    if (!await _isAdmin()) {
      final action = status == 'open' ? 'reopen' : 'resolve';
      final response = await _dio.post<dynamic>('$_api$path/$action', data: {});
      final data = response.data;
      return data is Map
          ? _issue(data, queue: false, thread: true)
          : getIssue(issueId);
    }
    try {
      await _guarded(
        issueId,
        (options) => _dio.patch<dynamic>(
          '$_api$path',
          data: {'status': status == 'open' ? 'open' : 'resolved'},
          options: options,
        ),
      );
    } on DioException catch (e) {
      // Silo refuses a change the issue already has, like one another admin
      // made after this admin's list loaded. That's done, not a failure.
      if (e.response?.statusCode != 409) rethrow;
      final now = await getIssue(issueId);
      final wanted = status == 'open'
          ? SeerrIssue.statusOpen
          : SeerrIssue.statusResolved;
      if (now['status'] != wanted) rethrow;
      return now;
    }
    // The answer leaves out the reports and timeline the thread shows.
    return getIssue(issueId);
  }

  /// A user withdraws their report; an admin deletes the issue with every
  /// report.
  @override
  Future<void> deleteIssue(int issueId) async {
    final path = await _issuePath(issueId);
    try {
      if (await _isAdmin()) {
        await _guarded(
          issueId,
          (options) => _dio.delete<dynamic>('$_api$path', options: options),
        );
      } else {
        await _dio.delete<dynamic>('$_api$path');
      }
    } on DioException catch (e) {
      // Already gone, which is what was asked for.
      if (e.response?.statusCode != 404) rethrow;
    }
    _issueEtags.remove(issueId);
  }

  /// Sends an admin change with the issue's last-read validator (Silo answers
  /// 412 when it moved). Every comment or report moves it, so on a 412 the
  /// issue is read again and the change sent once more.
  Future<void> _guarded(
    int issueId,
    Future<Response<dynamic>> Function(Options options) send,
  ) async {
    if (!_issueEtags.containsKey(issueId)) await getIssue(issueId);
    try {
      await send(Options(headers: {'If-Match': ?_issueEtags[issueId]}));
    } on DioException catch (e) {
      if (e.response?.statusCode != 412) rethrow;
      await getIssue(issueId);
      await send(Options(headers: {'If-Match': ?_issueEtags[issueId]}));
    }
  }

  // Watchlist.

  @override
  Future<Map<String, dynamic>> getWatchlist({int page = 1}) async {
    if (page > 1) return _emptyPage;
    final body = await _get('/watchlist/titles', const {'limit': 100});
    final items = body['items'] is List ? body['items'] as List : [];
    final results = [
      for (final t in items.whereType<Map>())
        {
          ..._discoverItem({
            ...t,
            'availability': 'missing',
            'release_date': t['release_date'],
          }),
          'contentRating': t['content_rating'],
        },
    ];
    return {
      'page': 1,
      'totalPages': 1,
      'totalResults': results.length,
      'results': results,
    };
  }

  @override
  Future<void> addToWatchlist({
    required int tmdbId,
    required String mediaType,
  }) async {
    await _dio.put<dynamic>(
      '$_api/watchlist/titles/${_siloType(mediaType)}/$tmdbId',
    );
  }

  @override
  Future<void> removeFromWatchlist({
    required int tmdbId,
    required String mediaType,
  }) async {
    await _dio.delete<dynamic>(
      '$_api/watchlist/titles/${_siloType(mediaType)}/$tmdbId',
    );
  }

  // What Silo has no counterpart for.

  @override
  Future<Map<String, dynamic>> getUserQuota(int userId) async => const {};

  @override
  Future<Map<String, dynamic>> getPublicSettings() async => const {};

  @override
  Future<SeerrStatus> getStatus() async => const SeerrStatus();

  @override
  Future<List<dynamic>> getRadarrServers() async => const [];

  @override
  Future<List<dynamic>> getSonarrServers() async => const [];

  /// Silo adds series itself, so there is no Sonarr match to pick. Throwing
  /// rather than answering empty keeps the request sheet from reading it as a
  /// series that has no match.
  @override
  Future<List<dynamic>> lookupSonarrSeries(int tmdbId) async =>
      throw UnsupportedError('Silo has no Sonarr lookup');

  @override
  Future<List<dynamic>> getRadarrSettings() async => const [];

  @override
  Future<List<dynamic>> getSonarrSettings() async => const [];

  // Calendar. Radarr's and Sonarr's are both read from Silo's own calendar
  // (`GET /calendar`), which lists the airings and releases of what the
  // server holds.

  /// Movie releases, as Radarr's calendar lists them.
  @override
  Future<List<dynamic>> getRadarrCalendar({String? start, String? end}) async {
    final events = await _calendar(start, end, 'movie');
    final titles = await _calendarTitles(events, (e) => e['content_id']);
    return [
      for (final e in events)
        if (titles[e['content_id']] case final t?)
          if (_intOf(t['tmdb_id']) case final tmdbId?)
            {
              'tmdbId': tmdbId,
              'title': e['title'],
              'overview': t['overview'],
              'year': t['year'],
              'digitalRelease': _calendarInstant(e),
              'images': _calendarImages(e['poster_url'], t['backdrop_url']),
            },
    ];
  }

  /// Episode airings, as Sonarr's calendar lists them.
  @override
  Future<List<dynamic>> getSonarrCalendar({String? start, String? end}) async {
    final events = await _calendar(start, end, 'episode');
    final shows = await _calendarTitles(events, (e) => e['series_id']);
    return [
      for (final e in events)
        if (shows[e['series_id']] case final s?)
          if (_intOf(s['tvdb_id']) case final tvdbId?)
            {
              'series': {
                'tvdbId': tvdbId,
                'tmdbId': ?_intOf(s['tmdb_id']),
                'title': e['title'],
                'overview': s['overview'],
                'images': _calendarImages(e['poster_url'], s['backdrop_url']),
              },
              'title': e['episode_title'],
              'seasonNumber': e['season_number'],
              'episodeNumber': e['episode_number'],
              'airDateUtc': _calendarInstant(e),
            },
    ];
  }

  /// The calendar's events of [type] from [start] to [end] (`YYYY-MM-DD`).
  /// Silo answers at most 31 days at a time, so a longer window is asked in
  /// parts.
  Future<List<Map<String, dynamic>>> _calendar(
    String? start,
    String? end,
    String type,
  ) async {
    // Days are counted in UTC, where every day is 24 hours long.
    DateTime? day(String? d) => switch (DateTime.tryParse(d ?? '')) {
      final t? => DateTime.utc(t.year, t.month, t.day),
      null => null,
    };
    final now = DateTime.now();
    var from = day(start) ?? DateTime.utc(now.year, now.month, now.day);
    final last = day(end) ?? from.add(const Duration(days: 30));
    final events = <Map<String, dynamic>>[];
    while (!from.isAfter(last)) {
      var to = from.add(const Duration(days: 30));
      if (to.isAfter(last)) to = last;
      final body = await _get('/calendar', {
        'start': _day(from),
        'end': _day(to),
      });
      for (final day in body['events'] as List? ?? const []) {
        for (final e in (day as Map)['items'] as List? ?? const []) {
          if (e is Map && e['type'] == type) {
            events.add(Map<String, dynamic>.from(e));
          }
        }
      }
      from = to.add(const Duration(days: 1));
    }
    return events;
  }

  static String _day(DateTime d) => d.toIso8601String().substring(0, 10);

  /// The catalog entries the events point at through [idOf], for their TMDB
  /// and TVDB ids, overview and backdrop. Each is read once.
  Future<Map<String, Map<String, dynamic>>> _calendarTitles(
    List<Map<String, dynamic>> events,
    Object? Function(Map<String, dynamic>) idOf,
  ) async {
    final ids = {
      for (final e in events)
        if (idOf(e) case final String id) id,
    }.toList();
    final found = await mapBounded(ids, 5, (id) async {
      try {
        return await _get('/catalog/items/${Uri.encodeComponent(id)}');
      } on DioException {
        return null;
      }
    });
    return {for (var i = 0; i < ids.length; i++) ids[i]: ?found[i]};
  }

  static int? _intOf(Object? v) => v is int ? v : int.tryParse('${v ?? ''}');

  /// When the event airs, in UTC. Silo gives the instant when it knows the
  /// network's time, else only the day, read as the start of the viewer's
  /// day.
  static String? _calendarInstant(Map<String, dynamic> e) {
    final at = DateTime.tryParse('${e['air_at'] ?? ''}');
    if (at != null) return at.toUtc().toIso8601String();
    return DateTime.tryParse('${e['air_date'] ?? ''}')
        ?.toUtc()
        .toIso8601String();
  }

  /// Poster and backdrop as an arr's `images`. Silo's artwork links are
  /// signed, so they load without the session.
  List<Map<String, String>> _calendarImages(Object? poster, Object? backdrop) =>
      [
        if (poster case final String p when p.isNotEmpty)
          {'coverType': 'poster', 'remoteUrl': _absolute(p)},
        if (backdrop case final String b when b.isNotEmpty)
          {'coverType': 'fanart', 'remoteUrl': _absolute(b)},
      ];

  String _absolute(String url) =>
      url.startsWith('http') ? url : '${_silo.baseUrl}$url';

  /// Signing in to Seerr has no meaning on Silo: the Silo session is the
  /// requests session.
  @override
  Future<MoonfinLoginResponse> moonfinLogin({
    required String username,
    required String password,
    String authType = 'jellyfin',
    String? authToken,
  }) async {
    final status = await getMoonfinStatus();
    return MoonfinLoginResponse(
      success: status.authenticated,
      seerrUserId: status.seerrUserId,
      displayName: status.displayName,
      permissions: status.permissions,
    );
  }

  @override
  Future<MoonfinSsoResult> moonfinQuickConnectLogin({
    String? username,
  }) async {
    final status = await getMoonfinStatus();
    return MoonfinSsoResult(
      success: status.authenticated,
      seerrUserId: status.seerrUserId,
      displayName: status.displayName,
    );
  }

  @override
  Future<void> moonfinLogout() async {}

}
