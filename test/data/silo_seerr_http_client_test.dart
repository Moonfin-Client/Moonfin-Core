import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/services/seerr/seerr_discover_sliders.dart';
import 'package:moonfin/data/services/seerr/seerr_error.dart';
import 'package:moonfin/data/services/seerr/silo_seerr_http_client.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';

/// Answers Silo routes from [routes] ("METHOD /path" to status and body) and
/// records each request.
class _Silo implements HttpClientAdapter {
  _Silo(this.routes, {this.onFetch});

  final Map<String, (int, Object?)> routes;

  /// Runs before each request is answered, so a test can change a route.
  final void Function(String key)? onFetch;
  final List<String> calls = [];
  final Map<String, Object?> bodies = {};
  final Map<String, Map<String, dynamic>> headers = {};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final key = '${options.method} ${options.uri.path}';
    calls.add('$key${options.uri.hasQuery ? '?${options.uri.query}' : ''}');
    headers[key] = options.headers;
    onFetch?.call(key);
    if (requestStream != null) {
      final bytes = await requestStream.expand((b) => b).toList();
      if (bytes.isNotEmpty) bodies[key] = jsonDecode(utf8.decode(bytes));
    }
    final (status, body) =
        routes[key] ??
        (
          404,
          {
            'type': 'https://siloserver.org/docs/api/v2/problems/not_found',
            'status': 404,
          },
        );
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

const _device = DeviceInfo(
  id: 'device',
  name: 'Device',
  appName: 'Moonfin',
  appVersion: '1.0.0',
);

SiloSeerrHttpClient _client(
  _Silo silo, {
  bool Function()? isAdministrator,
}) {
  final now = DateTime.now().toUtc();
  final client =
      SiloMediaServerClient(
          baseUrl: 'https://silo.example',
          deviceInfo: _device,
          httpClientAdapter: silo,
        )
        ..session.setTokens(
          SiloTokens(
            accessToken: 'access',
            refreshToken: 'refresh',
            expiresAt: now.add(const Duration(hours: 1)),
            lifetime: const Duration(hours: 1),
          ),
        )
        ..profileId = 'p1';
  return SiloSeerrHttpClient(client, isAdministrator: isAdministrator);
}

(int, Object?) _problem(int status, String code) => (
  status,
  {
    'type': 'https://siloserver.org/docs/api/v2/problems/$code',
    'title': code,
    'status': status,
  },
);

const _heat = {
  'media_type': 'movie',
  'tmdb_id': 949,
  'title': 'Heat',
  'year': 1995,
  'poster_path': '/heat.jpg',
  'release_date': '1995-12-15',
  'availability': 'available',
  'library_content_id': 'movie-imdb-tt0113277',
  'request': {'requestable': false, 'following': false},
  'in_watchlist': false,
};

const _severance = {
  'media_type': 'series',
  'tmdb_id': 95396,
  'title': 'Severance',
  'availability': 'missing',
  'request': {
    'requestable': false,
    'status': 'pending',
    'state': 'pending',
    'request_id': '7390012345678901234',
    'requested_by_viewer': true,
    'following': true,
  },
  'in_watchlist': true,
};

Map<String, (int, Object?)> _base({bool admin = false}) => {
  'GET /api/v2/requests/status': (
    200,
    {'state': 'enabled', 'allowed': true, 'requests_enabled': true},
  ),
  'GET /api/v2/admin/requests/capabilities': admin
      ? (200, {'state': 'enabled'})
      : _problem(403, 'permission_denied'),
  'GET /api/v2/account/me': (200, {'id': 7, 'username': 'pat'}),
};

void main() {
  test('status and user come from Silo, with request permissions only',
      () async {
    final silo = _Silo(_base());
    final status = await _client(silo).getMoonfinStatus();

    expect(status.enabled, isTrue);
    expect(status.authenticated, isTrue);
    expect(status.seerrUserId, 7);
    final user = SeerrUser(id: 7, permissions: status.permissions);
    expect(user.hasPermission(SeerrPermission.request), isTrue);
    expect(user.hasPermission(SeerrPermission.manageRequests), isFalse);
  });

  test('an acting admin may manage requests', () async {
    final status = await _client(_Silo(_base(admin: true))).getMoonfinStatus();
    expect(
      SeerrUser(id: 7, permissions: status.permissions)
          .hasPermission(SeerrPermission.manageRequests),
      isTrue,
    );
  });

  test('search results read as Seerr items with their state', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/search': (
        200,
        {
          'page': 1,
          'total_pages': 1,
          'total_results': 2,
          'results': [_heat, _severance],
        },
      ),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();
    final page = SeerrDiscoverPage.fromJson(
      await client.search('heat', mediaType: 'tv'),
    );

    expect(silo.calls.last, contains('media_type=series'));
    expect(
      page.results.map((r) => r.id),
      [95396],
      reason: 'a title already in the library shows only with the library',
    );
    final severance = page.results.single;
    expect(severance.mediaType, 'tv');
    expect(severance.name, 'Severance');
    expect(severance.mediaInfo!.status, 2);
    expect(severance.mediaInfo!.requests!.single.requestedBy!.id, 7);
  });

  test('search keeps what Silo\'s web app offers to request', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/search': (
        200,
        {
          'page': 1,
          'total_pages': 1,
          'total_results': 3,
          'results': [
            _heat,
            {
              'media_type': 'series',
              'tmdb_id': 456,
              'title': 'The Simpsons',
              'availability': 'partial',
              'library_content_id': 'series-tvdb-71663',
              'request': {'requestable': true, 'following': false},
            },
            {..._heat, 'tmdb_id': 950, 'availability': null},
            {
              'media_type': 'series',
              'tmdb_id': 457,
              'title': 'Futurama',
              'availability': 'partial',
              'library_content_id': 'series-tvdb-73871',
              'request': {'state': 'available', 'request_id': '12'},
            },
            {
              'media_type': 'movie',
              'tmdb_id': 458,
              'title': 'Gone Film',
              'availability': 'missing',
              'library_content_id': 'movie-tmdb-458',
              'request': {'state': 'available', 'request_id': '13'},
            },
          ],
        },
      ),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();
    final page = SeerrDiscoverPage.fromJson(await client.search('the'));

    expect(
      page.results.map((r) => r.id),
      [456, 457, 458],
      reason: 'a partly available series stays for its missing seasons',
    );
    expect(
      page.results.map((r) => r.mediaInfo!.status),
      [4, 4, 1],
      reason: 'partial after an earlier request was fulfilled, and a title '
          'whose files are gone can be requested again',
    );
  });

  test('the search screen sends Silo two letters or more, as its web app', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/search': (200, {'page': 1, 'results': <Object>[]}),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();

    expect(client.minSearchQueryLength, 2);
    // A detail lookup by a one-letter title still asks Silo.
    await client.search('M');
    expect(silo.calls.where((c) => c.contains('/requests/search')), hasLength(1));
  });

  test('an admin row on Silo is a slider that reads that row', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/discover': (
        200,
        {
          'items': [],
          'row_order': [
            {'key': 'trending_movies', 'type': 'tmdb_chart', 'title': 'Trending Movies'},
            {'key': 'r_cozy', 'type': 'mdblist', 'title': 'Cozy Picks'},
            {'key': 'studios', 'type': 'studios', 'title': 'Studios'},
          ],
        },
      ),
      'GET /api/v2/requests/discover/rows/r_cozy': (
        200,
        {'key': 'r_cozy', 'page': 1, 'total_pages': 1, 'results': [_heat, _severance]},
      ),
    });
    final client = _client(silo);
    final sliders = await client.getDiscoverSliders();
    expect(sliders, hasLength(1));
    final slider = SeerrDiscoverSlider.tryFromJson(sliders.single)!;
    expect(slider.title, 'Cozy Picks');
    expect(slider.isSupported, isTrue);
    expect(
      SeerrDiscoverSlider.tryFromJson((await client.getDiscoverSliders()).single)!.id,
      slider.id,
      reason: 'a home row made from it finds it again',
    );

    final query = slider.query!;
    final page = SeerrDiscoverPage.fromJson(
      await client.getSliderPage(query.path, query.params),
    );
    expect(page.results.map((r) => r.id).toSet(), {949, 95396});
  });

  test('trending mixes films and series, popular reads the popular rows, '
      'and load more follows next_page', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/discover/trending_movies': (
        200,
        {'page': 1, 'total_pages': 1, 'results': [_heat]},
      ),
      'GET /api/v2/requests/discover/trending_series': (
        200,
        {'page': 1, 'total_pages': 1, 'results': [_severance]},
      ),
      'GET /api/v2/requests/discover/popular_movies': (
        200,
        {'page': 1, 'total_pages': 9, 'next_page': 3, 'results': [_heat]},
      ),
    });
    final client = _client(silo);
    final trending = SeerrDiscoverPage.fromJson(await client.getTrending());
    expect(trending.results.map((r) => r.mediaType).toSet(), {'movie', 'tv'});

    silo.routes['GET /api/v2/requests/discover/popular_movies'] = (
      200,
      {'page': 1, 'total_pages': 9, 'next_page': 3, 'results': [_heat]},
    );
    final popular = await client.getTrendingMovies();
    expect(silo.calls.last, contains('/popular_movies'));
    final asked = int.parse(Uri.parse('x:${silo.calls.last.split(' ').last}').queryParameters['page']!);
    expect(
      popular['page'],
      2 - (asked - 1),
      reason: 'the screens ask for page+1, which must be Silo\'s next_page',
    );
  });

  test('a series detail reads as Seerr detail with its seasons', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/detail/series/95396': (
        200,
        {
          ..._severance,
          'genres': ['Drama'],
          'content_rating': 'TV-MA',
          'networks': ['Apple TV+'],
          'cast': [
            {'name': 'Adam Scott', 'character': 'Mark', 'order': 0},
          ],
          'creators': ['Dan Erickson'],
          'recommendations': [_heat],
          'production_companies': [],
          'seasons': [
            {'season_number': 1, 'episode_count': 9, 'availability': 'available', 'requested': false},
            {'season_number': 2, 'episode_count': 10, 'availability': 'missing', 'requested': true},
          ],
        },
      ),
    });
    final client = _client(silo);
    final tv = SeerrTvDetails.fromJson(await client.getTvDetails(95396));

    expect(tv.name, 'Severance');
    expect(tv.seasons.map((s) => s.seasonNumber), [1, 2]);
    expect(tv.mediaInfo!.seasons!.map((s) => s.status), [5, 3]);
    expect(tv.genres.single.name, 'Drama');
    expect(tv.contentRating, 'TV-MA');
    expect(tv.credits!.cast.single.name, 'Adam Scott');
    final similar = SeerrDiscoverPage.fromJson(await client.getSimilarTv(95396));
    expect(similar.results.single.id, 949);
  });

  test('a watchlist title keeps its age rating and release year', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/watchlist/titles': (
        200,
        {
          'items': [
            {
              ..._severance,
              'content_rating': 'TV-MA',
              'release_date': '2022-02-18',
            },
          ],
        },
      ),
    });
    final page = SeerrDiscoverPage.fromJson(
      await _client(silo).getWatchlist(),
    );

    final item = page.results.single;
    expect(item.contentRating, 'TV-MA');
    expect(item.firstAirDate, '2022-02-18');
  });

  test('a request carries the title Silo needs, and keeps Silo ids exact',
      () async {
    final created = {
      'id': '7390012345678901234',
      'media_type': 'series',
      'tmdb_id': 95396,
      'title': 'Severance',
      'status': 'pending',
      'outcome': 'active',
      'state': 'pending',
      'seasons': [2],
      'requested_by_user_id': '7',
      'targets': [],
      'created_at': '2026-01-02T03:04:05.000Z',
      'updated_at': '2026-01-02T03:04:05.000Z',
    };
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/detail/series/95396': (
        200,
        {..._severance, 'tvdb_id': 371980, 'year': 2022},
      ),
      'POST /api/v2/requests': (201, created),
      'POST /api/v2/requests/7390012345678901234/cancel': (200, created),
    });
    final client = _client(silo);

    final request = SeerrRequest.fromJson(
      await client.createRequest(
        mediaId: 95396,
        mediaType: 'tv',
        seasons: [2],
      ),
    );
    expect(silo.bodies['POST /api/v2/requests'], {
      'media_type': 'series',
      'tmdb_id': 95396,
      'tvdb_id': 371980,
      'title': 'Severance',
      'year': 2022,
      'seasons': [2],
    });
    expect(request.status, 1);
    expect(request.seasons!.single.seasonNumber, 2);

    await client.deleteRequest(request.id);
    expect(
      silo.calls.last,
      'POST /api/v2/requests/7390012345678901234/cancel',
    );
  });

  test('a refused request reads as the error the screens word', () async {
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/detail/movie/949': (200, _heat),
      'POST /api/v2/requests': _problem(409, 'conflict'),
    });

    await expectLater(
      _client(silo).createRequest(mediaId: 949, mediaType: 'movie'),
      throwsA(
        isA<SeerrRequestException>().having(
          (e) => e.kind,
          'kind',
          SeerrRequestErrorKind.duplicate,
        ),
      ),
    );
  });

  test('my requests page by offset over Silo cursors', () async {
    Map<String, Object> req(int n) => {
      'id': 'r-$n',
      'media_type': 'movie',
      'tmdb_id': n,
      'title': 'Movie $n',
      'status': 'pending',
      'outcome': 'active',
      'state': n.isEven ? 'pending' : 'available',
      'seasons': [],
      'requested_by_user_id': '7',
      'targets': [],
      'created_at': '2026-01-02T03:04:05.000Z',
      'updated_at': '2026-01-02T03:04:05.000Z',
    };
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/mine': (
        200,
        {
          'items': [for (var n = 1; n <= 4; n++) req(n)],
        },
      ),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();

    final all = SeerrRequestListResponse.fromJson(
      await client.getRequests(limit: 3),
    );
    expect(all.results.map((r) => r.media!.tmdbId), [1, 2, 3]);
    final pending = SeerrRequestListResponse.fromJson(
      await client.getRequests(filter: 'pending', limit: 3),
    );
    expect(pending.results.map((r) => r.media!.tmdbId), [2, 4]);
  });

  test('a failed request that delivered nothing can be removed, where Silo '
      'offers it', () async {
    Map<String, Object> req(String id, String outcome, List<String> targets) => {
      'id': id,
      'media_type': 'movie',
      'tmdb_id': id.length,
      'title': id,
      'status': 'queued',
      'outcome': outcome,
      'state': outcome == 'failed' ? 'failed' : 'processing',
      'seasons': [],
      'requested_by_user_id': '7',
      'targets': [
        for (final t in targets) {'id': '1', 'quality': '1080p', 'status': t},
      ],
      'created_at': '2026-01-02T03:04:05.000Z',
      'updated_at': '2026-01-02T03:04:05.000Z',
    };
    final mine = (
      200,
      {
        'items': [
          req('7390012345678901234', 'failed', ['failed']),
          req('r-partial', 'failed', ['completed', 'failed']),
          req('r-active', 'active', ['queued']),
        ],
      },
    );
    final supported = (
      200,
      {
        'state': 'enabled',
        'allowed': true,
        'requests_enabled': true,
        'remove_failed_supported': true,
      },
    );
    final silo = _Silo({
      ..._base(),
      'GET /api/v2/requests/status': supported,
      'GET /api/v2/requests/mine': mine,
      'DELETE /api/v2/requests/7390012345678901234': (204, null),
      'DELETE /api/v2/requests/r-partial': _problem(409, 'conflict'),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();

    final list = SeerrRequestListResponse.fromJson(await client.getRequests());
    expect(list.results.map((r) => r.canRemove), [true, false, false]);

    await client.removeFailedRequest(list.results.first.id);
    expect(silo.calls.last, 'DELETE /api/v2/requests/7390012345678901234');
    await expectLater(
      client.removeFailedRequest(list.results[1].id),
      throwsA(isA<SeerrRequestException>()),
    );

    // Already gone (removed on another device) is what was asked for.
    await client.removeFailedRequest(list.results.last.id);
    expect(silo.calls.last, 'DELETE /api/v2/requests/r-active');

    // An older Silo doesn't say it has the route, so nothing offers it.
    final old = _client(_Silo({..._base(), 'GET /api/v2/requests/mine': mine}));
    await old.getMoonfinStatus();
    final oldList = SeerrRequestListResponse.fromJson(await old.getRequests());
    expect(oldList.results.any((r) => r.canRemove), isFalse);
  });

  test('an admin sees who made each request', () async {
    // Silo sends its ids as strings.
    Map<String, Object> req(int n, String by) => {
      'id': 'r-$n',
      'media_type': 'movie',
      'tmdb_id': n,
      'title': 'Movie $n',
      'state': 'pending',
      'seasons': [],
      'requested_by_user_id': by,
      'created_at': '2026-01-02T03:04:05.000Z',
      'updated_at': '2026-01-02T03:04:05.000Z',
    };
    final silo = _Silo({
      ..._base(admin: true),
      'GET /api/v2/admin/requests': (
        200,
        {
          'items': [req(1, '9'), req(2, '7')],
        },
      ),
      'GET /api/v2/admin/users': (
        200,
        {
          'items': [
            {'id': '9', 'username': 'sam'},
            {'id': '7', 'username': 'pat'},
          ],
        },
      ),
    });
    final client = _client(silo);
    await client.getMoonfinStatus();

    final list = SeerrRequestListResponse.fromJson(
      await client.getRequests(requestedBy: 9),
    );
    expect(list.results.map((r) => r.requestedBy?.bestName), ['sam', 'pat']);
    // The names are read once, not on every page.
    await client.getRequests(requestedBy: 9);
    expect(silo.calls.where((c) => c.startsWith('GET /api/v2/admin/users')).length, 1);
  });

  test('the badge counts what waits for approval without reading the queue',
      () async {
    final silo = _Silo({
      ..._base(admin: true),
      'GET /api/v2/admin/requests/counts': (
        200,
        {'needs_approval': 120, 'in_progress': 3, 'failed': 0, 'done': 9},
      ),
    });
    final counts = SeerrRequestCounts.fromJson(
      await _client(silo).getRequestCount(),
    );
    expect(counts.pending, 120);
    expect(silo.calls.where((c) => c.startsWith('GET /api/v2/admin/requests?')), isEmpty);
  });

  test('the arr calendars read Silo\'s calendar, with TMDB and TVDB ids '
      'from the catalog', () async {
    final silo = _Silo({
      'GET /api/v2/calendar': (
        200,
        {
          'events': [
            {
              'date': '2026-11-02',
              'items': [
                {
                  'content_id': 'episode-s-1-2',
                  'type': 'episode',
                  'title': 'Severance',
                  'episode_title': 'Goodbye',
                  'series_id': 'series-s',
                  'season_number': 1,
                  'episode_number': 2,
                  'air_date': '2026-11-02',
                  'air_at': '2026-11-03T02:00:00Z',
                  'poster_url': '/api/v2/artwork/s.webp?sig=x',
                },
                {
                  'content_id': 'movie-heat',
                  'type': 'movie',
                  'title': 'Heat',
                  'air_date': '2026-11-02',
                },
                {
                  'content_id': 'episode-u-1-1',
                  'type': 'episode',
                  'title': 'No ids',
                  'series_id': 'series-u',
                  'air_date': '2026-11-02',
                },
              ],
            },
          ],
        },
      ),
      'GET /api/v2/catalog/items/series-s': (
        200,
        {'tvdb_id': '371980', 'tmdb_id': '95396', 'overview': 'Work.'},
      ),
      'GET /api/v2/catalog/items/movie-heat': (
        200,
        {'tmdb_id': '949', 'year': 1995},
      ),
      'GET /api/v2/catalog/items/series-u': (200, {'tmdb_id': '1'}),
    });
    final client = _client(silo);

    final shows = await client.getSonarrCalendar(
      start: '2026-11-01',
      end: '2026-11-20',
    );
    expect(shows, hasLength(1), reason: 'Sonarr rows need a TVDB id');
    final ep = shows.single as Map;
    expect(ep['series'], containsPair('tvdbId', 371980));
    expect(ep['series'], containsPair('tmdbId', 95396));
    expect(ep['airDateUtc'], '2026-11-03T02:00:00.000Z');
    expect(ep['seasonNumber'], 1);
    expect(ep['episodeNumber'], 2);
    expect((ep['series'] as Map)['images'], [
      {
        'coverType': 'poster',
        'remoteUrl': 'https://silo.example/api/v2/artwork/s.webp?sig=x',
      },
    ]);

    final movies = await client.getRadarrCalendar(
      start: '2026-11-01',
      end: '2026-11-20',
    );
    expect(movies, hasLength(1));
    expect(movies.single, containsPair('tmdbId', 949));
    expect(
      DateTime.parse((movies.single as Map)['digitalRelease'] as String)
          .toLocal(),
      DateTime(2026, 11, 2),
      reason: 'a release without a time is the start of the viewer\'s day',
    );

    silo.calls.clear();
    await client.getRadarrCalendar(start: '2026-11-01', end: '2027-01-29');
    final windows = silo.calls
        .where((c) => c.startsWith('GET /api/v2/calendar'))
        .map((c) => Uri.parse('x:${c.split(' ').last}').queryParameters)
        .map((q) => '${q['start']}..${q['end']}')
        .toList();
    expect(windows, [
      '2026-11-01..2026-12-01',
      '2026-12-02..2027-01-01',
      '2027-01-02..2027-01-29',
    ], reason: 'Silo answers at most 31 days at a time');
  });

  group('a request title\'s cast', () {
    Map<String, (int, Object?)> routes({List<Object> people = const []}) => {
      ..._base(),
      'GET /api/v2/requests/detail/series/95396': (
        200,
        {
          ..._severance,
          'cast': [
            {'name': 'Adam Scott', 'character': 'Mark', 'profile_path': '/adam.jpg'},
            {'name': 'Britt Lower', 'character': 'Helly', 'profile_path': '/britt.jpg'},
          ],
          'recommendations': [],
        },
      ),
      'GET /api/v2/catalog/search/capabilities': (
        200,
        {'state': 'available', 'allowed': true, 'people_media_scope': false},
      ),
      'GET /api/v2/catalog/people': (200, {'items': people}),
      'GET /api/v2/catalog/people/42': (
        200,
        {
          'id': '42',
          'name': 'Adam Scott',
          'bio': 'An American actor.',
          'birth_date': '1973-04-03',
          'birthplace': 'Santa Cruz, California, USA',
          'tmdb_id': '55536',
        },
      ),
      'GET /api/v2/user/libraries': (
        200,
        {
          'items': [
            {'id': '1', 'name': 'Movies', 'type': 'movies', 'sort_order': 1},
          ],
        },
      ),
      'GET /api/v2/settings/values/effective': (
        200,
        {'revision': 1, 'items': []},
      ),
      'GET /api/v2/catalog': (
        200,
        {
          'items': [
            {
              'content_id': 'series-tvdb-371980',
              'type': 'series',
              'title': 'Severance',
              'tmdb_id': '95396',
              'poster_url': '/api/v2/artwork/posters/severance.jpg',
            },
            {
              'content_id': 'movie-heat',
              'type': 'movie',
              'title': 'Heat',
              'tmdb_id': '949',
            },
            {'content_id': 'movie-x', 'type': 'movie', 'title': 'No Tmdb Id'},
          ],
          'page': {'has_more': false},
        },
      ),
    };

    Future<int> castId(SiloSeerrHttpClient client, String name) async {
      final tv = SeerrTvDetails.fromJson(await client.getTvDetails(95396));
      return tv.credits!.cast.singleWhere((c) => c.name == name).id;
    }

    test('someone in the library brings their biography and titles', () async {
      final silo = _Silo(
        routes(
          people: [
            {'id': '43', 'name': 'Adam Scottish'},
            {'id': '42', 'name': 'Adam Scott'},
          ],
        ),
      );
      final client = _client(silo);
      final id = await castId(client, 'Adam Scott');

      final person = SeerrPersonDetails.fromJson(
        await client.getPersonDetails(id),
      );
      expect(person.name, 'Adam Scott');
      expect(person.profilePath, '/adam.jpg');
      expect(person.biography, 'An American actor.');
      expect(person.birthday, '1973-04-03');
      expect(person.placeOfBirth, 'Santa Cruz, California, USA');

      final credits = SeerrPersonCombinedCredits.fromJson(
        await client.getPersonCombinedCredits(id),
      );
      // A title without a TMDB id can't open a request page, so it's left out.
      expect(credits.cast.map((c) => (c.id, c.mediaType, c.displayTitle)), [
        (95396, 'tv', 'Severance'),
        (949, 'movie', 'Heat'),
      ]);
      // The library's own poster, and none for a title without one.
      expect(credits.cast.first.posterPath, startsWith('https://silo.example'));
      expect(credits.cast.last.posterPath, isNull);
      // They're in the library, so their cards show as available.
      expect(credits.cast.map((c) => c.mediaInfo?.status), [5, 5]);
    });

    test('a person whose id is also a library\'s brings the person', () async {
      final silo = _Silo({
        ...routes(
          people: [
            {'id': '1', 'name': 'Adam Scott'},
          ],
        ),
        'GET /api/v2/catalog/people/1': (
          200,
          {'id': '1', 'name': 'Adam Scott', 'bio': 'An American actor.'},
        ),
      });
      final client = _client(silo);
      final id = await castId(client, 'Adam Scott');

      final person = SeerrPersonDetails.fromJson(
        await client.getPersonDetails(id),
      );
      expect(person.biography, 'An American actor.');
    });

    test('a failed library read still shows name and photo', () async {
      final silo = _Silo({
        ...routes(
          people: [
            {'id': '42', 'name': 'Adam Scott'},
          ],
        ),
        'GET /api/v2/catalog/people/42': (500, {'status': 500}),
        'GET /api/v2/catalog': (500, {'status': 500}),
      });
      final client = _client(silo);
      final id = await castId(client, 'Adam Scott');

      final person = SeerrPersonDetails.fromJson(
        await client.getPersonDetails(id),
      );
      expect(person.name, 'Adam Scott');
      expect(person.profilePath, '/adam.jpg');
      expect(person.biography, isNull);
      final credits = SeerrPersonCombinedCredits.fromJson(
        await client.getPersonCombinedCredits(id),
      );
      expect(credits.cast, isEmpty);
    });

    test('someone the library doesn\'t have shows with name and photo', () async {
      final client = _client(
        _Silo(
          routes(
            people: [
              {'id': '43', 'name': 'Adam Scottish'},
            ],
          ),
        ),
      );
      final id = await castId(client, 'Britt Lower');

      final person = SeerrPersonDetails.fromJson(
        await client.getPersonDetails(id),
      );
      expect(person.name, 'Britt Lower');
      expect(person.profilePath, '/britt.jpg');
      expect(person.biography, isNull);
      final credits = SeerrPersonCombinedCredits.fromJson(
        await client.getPersonCombinedCredits(id),
      );
      expect(credits.cast, isEmpty);
    });
  });

  group('issues', () {
    const statusOn = {
      'state': 'available',
      'allowed': true,
      'categories': ['video', 'audio', 'subtitles', 'metadata', 'version', 'other'],
      'comments_supported': true,
    };

    Map<String, Object?> report(
      String id,
      String status, {
      String category = 'audio',
      Map<String, Object?> target = const {
        'kind': 'movie',
        'content_id': 'movie-1',
        'title': 'Heat',
      },
    }) => {
      'id': id,
      'issue_id': 'i-$id',
      'status': status,
      'category': category,
      'receipt': false,
      'target': target,
      'description': 'Out of sync.',
      'created_at': '2026-01-02T03:04:05Z',
      'updated_at': '2026-01-02T03:04:05Z',
    };

    Map<String, (int, Object?)> routes({
      bool admin = false,
      Object status = statusOn,
    }) => {
      ..._base(admin: admin),
      'GET /api/v2/issues/status': (200, status),
    };

    test('issues stay usable with requests off', () async {
      final requestsOff = <String, (int, Object?)>{
        'GET /api/v2/requests/status': (
          200,
          {'state': 'disabled', 'allowed': true, 'requests_enabled': false},
        ),
      };
      final user = _client(_Silo({...routes(), ...requestsOff}));
      expect((await user.getMoonfinStatus()).authenticated, isFalse);
      expect(await user.issuesUsable(), isTrue);

      final notAllowed = {...statusOn, 'allowed': false};
      expect(
        await _client(
          _Silo({...routes(status: notAllowed), ...requestsOff}),
        ).issuesUsable(),
        isFalse,
      );
      expect(
        await _client(
          _Silo({...routes(status: {...statusOn, 'state': 'disabled'})}),
        ).issuesUsable(),
        isFalse,
      );
    });

    test('a user lists their own reports, with Silo\'s categories and states',
        () async {
      final silo = _Silo({
        ...routes(),
        'GET /api/v2/issues': (
          200,
          {
            'items': [
              report('1', 'open'),
              report(
                '2',
                'dismissed',
                category: 'metadata',
                target: {
                  'kind': 'episode',
                  'content_id': 'ep-1',
                  'series_id': 'series-1',
                  'season_number': 1,
                  'episode_number': 3,
                  'title': 'Severance',
                },
              ),
              report('3', 'resolved', category: 'version'),
            ],
            'page': {'next_cursor': null},
          },
        ),
      });
      final client = _client(silo);
      await client.getMoonfinStatus();

      final resolved = SeerrIssueListResponse.fromJson(
        await client.getIssues(filter: 'resolved'),
      ).results;
      expect(resolved.map((i) => i.id), [2, 3]);
      final episode = resolved.first;
      expect(episode.status, SeerrIssue.statusResolved);
      expect(episode.dismissed, isTrue);
      expect(episode.category, 'metadata');
      expect(episode.issueType, SeerrIssue.typeOther);
      expect((episode.problemSeason, episode.problemEpisode), (1, 3));
      expect(episode.media?.name, 'Severance');
      // The card is a poster, so an episode shows its series'.
      expect(episode.media?.posterPath, contains('series-1'));
      expect(episode.siloScope, 'report');
      expect(episode.createdBy?.bestName, 'pat');

      await client.getIssues(filter: 'open');
      expect(silo.calls.last, contains('status=open'));
      expect(silo.calls.any((c) => c.startsWith('GET /api/v2/admin/issues')), isFalse);
    });

    test('issues turned off list nothing, without reading them', () async {
      final silo = _Silo(routes(status: const {'state': 'disabled', 'allowed': false}));
      final client = _client(silo);
      final list = SeerrIssueListResponse.fromJson(await client.getIssues());
      expect(list.results, isEmpty);
      expect(silo.calls.where((c) => c.startsWith('GET /api/v2/issues?')), isEmpty);
    });

    test('a failed status read shows as an error, not as no issues', () async {
      final silo = _Silo({
        ..._base(),
        'GET /api/v2/issues/status': _problem(500, 'internal'),
      });
      await expectLater(_client(silo).getIssues(), throwsA(isA<DioException>()));
    });

    test('issues turned off after the status read list nothing', () async {
      final silo = _Silo({
        ...routes(),
        'GET /api/v2/issues': _problem(409, 'capability_disabled'),
      });
      final list = SeerrIssueListResponse.fromJson(
        await _client(silo).getIssues(),
      );
      expect(list.results, isEmpty);
    });

    test('a report\'s thread starts with its description, then the timeline',
        () async {
      final silo = _Silo({
        ...routes(status: {...statusOn, 'comments_supported': false}),
        'GET /api/v2/issues/1': (
          200,
          {
            ...report('1', 'open'),
            'comments_shared_with_tracker': true,
            'activity': [
              {'kind': 'comment', 'author': 'admin', 'author_name': 'Sam', 'body': 'Replaced the file.'},
              {'kind': 'comment', 'author': 'admin', 'author_name': '', 'body': 'Tracker note.'},
              {'kind': 'status', 'author': 'system', 'body': '', 'status_to': 'resolved'},
              {'kind': 'comment', 'author': 'you', 'body': 'Thanks!'},
            ],
          },
        ),
      });
      final client = _client(silo);
      await client.getMoonfinStatus();

      final issue = SeerrIssue.fromJson(await client.getIssue(1));
      expect(
        issue.comments.map((c) => '${c.user?.bestName}: ${c.message}'),
        ['pat: Out of sync.', 'Sam: Replaced the file.', 'null: Tracker note.', 'pat: Thanks!'],
      );
      expect(issue.commentsClosed, isTrue);
      expect(issue.commentsSharedWithTracker, isTrue);
    });

    test('a user comments, resolves, reopens and withdraws their report',
        () async {
      final silo = _Silo({
        ...routes(),
        'GET /api/v2/issues/1': (
          200,
          {...report('1', 'open'), 'comments_shared_with_tracker': true},
        ),
        'POST /api/v2/issues/1/comments': (201, {'id': 'a1'}),
        'POST /api/v2/issues/1/resolve': (200, report('1', 'resolved')),
        'POST /api/v2/issues/1/reopen': (200, report('1', 'open')),
        'DELETE /api/v2/issues/1': (204, null),
        'GET /api/v2/issues/2': (200, report('2', 'open')),
        'POST /api/v2/issues/2/comments': (201, {'id': 'a2'}),
      });
      final client = _client(silo);
      await client.getIssue(1);

      // Only sent when set: older Silo refuses the field.
      await client.getIssue(2);
      await client.commentOnIssue(2, 'Hello.');
      expect(silo.bodies['POST /api/v2/issues/2/comments'], {'body': 'Hello.'});

      await client.commentOnIssue(1, 'Still broken.');
      expect(silo.bodies['POST /api/v2/issues/1/comments'], {
        'body': 'Still broken.',
        'tracker_disclosure_shown': true,
      });
      final resolved = SeerrIssue.fromJson(await client.setIssueStatus(1, 'resolved'));
      expect(resolved.isOpen, isFalse);
      final reopened = SeerrIssue.fromJson(await client.setIssueStatus(1, 'open'));
      expect(reopened.isOpen, isTrue);
      await client.deleteIssue(1);
      expect(silo.calls, contains('DELETE /api/v2/issues/1'));
    });

    test('a comment says the tracker notice was shown only when its thread '
        'showed it', () async {
      final silo = _Silo({
        ...routes(),
        'GET /api/v2/issues/1': (200, report('1', 'open')),
        'GET /api/v2/issues': (
          200,
          {
            'items': [
              {...report('1', 'open'), 'comments_shared_with_tracker': true},
            ],
            'page': {'next_cursor': null},
          },
        ),
        'POST /api/v2/issues/1/comments': (201, {'id': 'a1'}),
      });
      final client = _client(silo);
      await client.getIssue(1);
      // Sharing turned on after the thread was read.
      await client.getIssues();

      await client.commentOnIssue(1, 'Hello.');
      expect(silo.bodies['POST /api/v2/issues/1/comments'], {'body': 'Hello.'});
    });

    group('an admin', () {
      Map<String, Object?> adminIssue(String status) => {
        'id': '10',
        'etag': '"v1"',
        'status': status,
        'category': 'video',
        'target': {'kind': 'movie', 'content_id': 'movie-1', 'title': 'Heat'},
        'report_count': 3,
        'created_at': '2026-01-02T03:04:05Z',
        'updated_at': '2026-01-02T03:04:05Z',
      };

      test('sees the queue, with how many reported each issue', () async {
        final silo = _Silo({
          ...routes(admin: true),
          'GET /api/v2/admin/issues': (
            200,
            {
              'items': [adminIssue('open')],
            },
          ),
          'GET /api/v2/admin/issues/counts': (
            200,
            {'enabled': true, 'open': 4, 'resolved': 2, 'dismissed': 1},
          ),
        });
        final client = _client(silo);
        final status = await client.getMoonfinStatus();
        final user = SeerrUser(id: 7, permissions: status.permissions);
        // The count, without Seerr's own report button.
        expect(user.canViewAllIssues, isTrue);
        expect(user.canCreateIssues, isFalse);

        final issue = SeerrIssueListResponse.fromJson(
          await client.getIssues(filter: 'open'),
        ).results.single;
        expect(issue.siloScope, 'issue');
        expect(issue.reportCount, 3);
        expect(issue.createdBy, isNull);
        expect(silo.calls.any((c) => c.startsWith('GET /api/v2/issues?')), isFalse);

        final counts = SeerrIssueCounts.fromJson(await client.getIssueCount());
        expect((counts.open, counts.closed), (4, 3));
      });

      test('reads every report into the thread, in time order', () async {
        final silo = _Silo({
          ...routes(admin: true),
          'GET /api/v2/admin/issues/10': (
            200,
            {
              ...adminIssue('open'),
              'reports': [
                {'id': 'r1', 'user_id': '9', 'reporter_name': 'sam', 'description': 'Green frames.', 'created_at': '2026-01-02T03:00:00Z'},
                {'id': 'r2', 'user_id': '7', 'reporter_name': 'pat', 'description': 'Same here.', 'created_at': '2026-01-02T05:00:00Z'},
              ],
              'activity': [
                {'kind': 'comment', 'author': 'admin', 'author_name': 'ana', 'body': 'Looking.', 'created_at': '2026-01-02T04:00:00Z'},
              ],
            },
          ),
        });
        final issue = SeerrIssue.fromJson(await _client(silo).getIssue(10));
        expect(issue.createdBy?.bestName, 'sam');
        expect(
          issue.comments.map((c) => '${c.user?.bestName}: ${c.message}'),
          ['sam: Green frames.', 'ana: Looking.', 'pat: Same here.'],
        );
        expect(issue.commentsClosed, isFalse);
      });

      test('replies to every reporter and changes the issue with its validator',
          () async {
        final silo = _Silo({
          ...routes(admin: true),
          'GET /api/v2/admin/issues/10': (200, adminIssue('open')),
          'POST /api/v2/admin/issues/10/replies': (201, {'id': 'a1'}),
          'PATCH /api/v2/admin/issues/10': (200, adminIssue('resolved')),
          'DELETE /api/v2/admin/issues/10': (204, null),
        });
        final client = _client(silo);
        await client.getMoonfinStatus();

        await client.commentOnIssue(10, 'Fixed the file.');
        expect(silo.bodies['POST /api/v2/admin/issues/10/replies'], {
          'body': 'Fixed the file.',
        });
        await client.setIssueStatus(10, 'resolved');
        expect(silo.bodies['PATCH /api/v2/admin/issues/10'], {'status': 'resolved'});
        expect(silo.headers['PATCH /api/v2/admin/issues/10']?['If-Match'], '"v1"');
        await client.deleteIssue(10);
        expect(silo.headers['DELETE /api/v2/admin/issues/10']?['If-Match'], '"v1"');
      });

      test('a stale change reads the issue again and is sent once more', () async {
        var version = 1;
        late _Silo silo;
        // Answers a change only when it names the issue's current version.
        silo = _Silo(
          {
            ...routes(admin: true),
            'GET /api/v2/admin/issues/10': (200, adminIssue('open')),
          },
          onFetch: (key) {
            if (key.startsWith('GET')) return;
            silo.routes[key] = silo.headers[key]?['If-Match'] == '"v$version"'
                ? (200, adminIssue('resolved'))
                : _problem(412, 'precondition_failed');
          },
        );
        void commentArrives() {
          version++;
          silo.routes['GET /api/v2/admin/issues/10'] = (
            200,
            {...adminIssue('open'), 'etag': '"v$version"'},
          );
        }

        final client = _client(silo);
        await client.getIssue(10);
        commentArrives();

        await client.setIssueStatus(10, 'resolved');
        expect(
          silo.calls.where((c) => c == 'PATCH /api/v2/admin/issues/10'),
          hasLength(2),
        );
        expect(silo.headers['PATCH /api/v2/admin/issues/10']?['If-Match'], '"v2"');

        commentArrives();
        await client.deleteIssue(10);
        expect(
          silo.calls.where((c) => c == 'DELETE /api/v2/admin/issues/10'),
          hasLength(2),
        );
        expect(silo.headers['DELETE /api/v2/admin/issues/10']?['If-Match'], '"v3"');
      });

      test('a change still stale after one more read fails', () async {
        final silo = _Silo({
          ...routes(admin: true),
          'GET /api/v2/admin/issues/10': (200, adminIssue('open')),
          'PATCH /api/v2/admin/issues/10': _problem(412, 'precondition_failed'),
        });
        final client = _client(silo);

        await expectLater(
          client.setIssueStatus(10, 'resolved'),
          throwsA(isA<DioException>()),
        );
        expect(
          silo.calls.where((c) => c == 'PATCH /api/v2/admin/issues/10'),
          hasLength(2),
        );
      });

      test('a change the issue already has reads as done', () async {
        final silo = _Silo({
          ...routes(admin: true),
          'GET /api/v2/admin/issues/10': (200, adminIssue('resolved')),
          'PATCH /api/v2/admin/issues/10': _problem(409, 'conflict'),
        });
        final client = _client(silo);

        final now = SeerrIssue.fromJson(await client.setIssueStatus(10, 'resolved'));
        expect(now.isOpen, isFalse);

        // Refused for another reason, it still fails.
        await expectLater(
          client.setIssueStatus(10, 'open'),
          throwsA(isA<DioException>()),
        );
      });
    });

    test('maps cancelled requests to statusCancelled, distinct from declined', () async {
      final silo = _Silo({
        ..._base(admin: false),
        'GET /api/v2/requests/mine': (
          200,
          {
            'items': [
              {
                'id': '101',
                'media_type': 'movie',
                'tmdb_id': 949,
                'title': 'Heat',
                'state': 'cancelled',
                'created_at': '2026-12-08T10:00:00Z',
                'updated_at': '2026-12-08T10:05:00Z',
              },
              {
                'id': '102',
                'media_type': 'movie',
                'tmdb_id': 950,
                'title': 'Other',
                'state': 'declined',
                'created_at': '2026-12-08T10:00:00Z',
                'updated_at': '2026-12-08T10:05:00Z',
              },
            ],
            'next_cursor': null,
          },
        ),
      });
      final client = _client(silo, isAdministrator: () => false);
      final page = await client.getRequests();
      final results = (page['results'] as List).cast<Map<String, dynamic>>();
      expect(results[0]['status'], SeerrRequest.statusCancelled);
      expect(results[1]['status'], SeerrRequest.statusDeclined);
    });

    test('skips /admin/requests/capabilities probe when user is not an admin', () async {
      var admin = false;
      final silo = _Silo({
        ..._base(admin: true),
        'GET /api/v2/requests/mine': (200, {'items': [], 'next_cursor': null}),
      });
      final client = _client(silo, isAdministrator: () => admin);

      await client.getCurrentUser();
      await client.getRequests();
      expect(
        silo.calls.where((c) => c == 'GET /api/v2/admin/requests/capabilities'),
        isEmpty,
      );

      // Mid-session promotion probes once.
      admin = true;
      await client.getCurrentUser();
      await client.getCurrentUser();
      expect(
        silo.calls.where((c) => c == 'GET /api/v2/admin/requests/capabilities'),
        hasLength(1),
      );
    });
  });
}
