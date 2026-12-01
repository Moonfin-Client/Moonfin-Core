import 'dart:async';

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import 'fixture_server.dart';

const _device = DeviceInfo(
  id: 'd',
  name: 'Test',
  appName: 'Moonfin',
  appVersion: '1',
);

/// Answers each request with [answer], which may hold it back.
class _HeldAdapter implements HttpClientAdapter {
  _HeldAdapter(this.answer);

  final Future<ResponseBody> Function(RequestOptions) answer;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => answer(options);

  @override
  void close({bool force = false}) {}
}

SiloMediaServerClient _client(FixtureServer server) => SiloMediaServerClient(
  baseUrl: 'https://silo.example',
  deviceInfo: _device,
  httpClientAdapter: server,
);

void main() {
  group('placeholder URLs', () {
    test('round trip', () {
      final url = siloImagePlaceholderUrl(
        'https://silo.example/',
        'movie-imdb-tt0295701',
        SiloImageType.backdrop,
        index: 2,
      );
      expect(
        url,
        'https://silo.example/api/v2/__moonfin/image'
        '?item=movie-imdb-tt0295701&type=backdrop&index=2',
      );
      final r = parseSiloImagePlaceholder(url)!;
      expect(r.itemId, 'movie-imdb-tt0295701');
      expect(r.type, SiloImageType.backdrop);
      expect(r.index, 2);
    });

    test('ordinary URLs are not placeholders', () {
      expect(parseSiloImagePlaceholder('https://silo.example/a.webp'), isNull);
      expect(
        parseSiloImagePlaceholder(
          'https://silo.example/api/v2/__moonfin/image?type=primary',
        ),
        isNull,
      );
    });

    test('app-wide: ordinary URLs answer null synchronously', () {
      expect(SiloImageResolution.resolve('https://emby.example/a.jpg'), isNull);
    });
  });

  group('the image API hands them out only for unseen items', () {
    test('unseen → placeholder; seen without that image → empty', () {
      final client = _client(FixtureServer({}));
      final api = client.imageApi;
      expect(
        parseSiloImagePlaceholder(api.getLogoImageUrl('movie-x')),
        isNotNull,
      );
      siloItemToBaseItemDto({
        'type': 'movie',
        'content_id': 'movie-x',
        'poster_url': '/api/v2/artwork/p.webp?sig=1',
      }, images: client.images);
      expect(api.getLogoImageUrl('movie-x'), '');
      expect(api.getPrimaryImageUrl('movie-x'), contains('/artwork/p.webp'));
      client.dispose();
    });
  });

  group('resolving through the client', () {
    test('a catalog item is loaded once, at the large size', () async {
      final server = FixtureServer({
        '/api/v2/catalog/items/movie-imdb-tt0295701': FixtureServer.file(
          'silo/catalog_item_movie.json',
        ),
      });
      final client = _client(server);
      final poster = client.imageApi.getPrimaryImageUrl('movie-imdb-tt0295701');
      final logo = client.imageApi.getLogoImageUrl('movie-imdb-tt0295701');

      final results = await Future.wait([
        SiloImageResolution.resolve(poster)!,
        SiloImageResolution.resolve(logo)!,
      ]);

      expect(results[0], startsWith('https://silo.example/api/v2/artwork/'));
      expect(results[1], isNotNull);
      expect(server.requests, hasLength(1));
      expect(server.requests.single.uri.queryParameters['image_size'], 'large');
      // Now known: the API answers directly.
      expect(
        client.imageApi.getPrimaryImageUrl('movie-imdb-tt0295701'),
        results[0],
      );
      client.dispose();
    });

    test('a library poster, from the library list', () async {
      final server = FixtureServer({
        '/api/v2/user/libraries': FixtureServer.file(
          'silo/user_libraries.json',
        ),
      });
      final client = _client(server);
      final url = client.imageApi.getPrimaryImageUrl('3');

      expect(
        await SiloImageResolution.resolve(url),
        contains('/library-posters/3.png'),
      );
      client.dispose();
    });

    test('a person, when no library has the id', () async {
      final server = FixtureServer({
        '/api/v2/user/libraries': FixtureServer.file(
          'silo/user_libraries.json',
        ),
        '/api/v2/catalog/people/146552272560604468': FixtureServer.file(
          'silo/person.json',
        ),
      });
      final client = _client(server);
      final url = client.imageApi.getPrimaryImageUrl('146552272560604468');

      expect(await SiloImageResolution.resolve(url), startsWith('http'));
      expect(
        server.requests.last.uri.path,
        endsWith('/people/146552272560604468'),
      );
      client.dispose();
    });

    test('a profile avatar, from the profile list', () async {
      final server = FixtureServer({
        '/api/v2/user/libraries': FixtureServer.file(
          'silo/user_libraries.json',
        ),
        '/api/v2/profiles': (_) => FixtureServer.json(
          200,
          '{"items":[{"id":"aaaa-bbbb","name":"P","is_primary":true,'
          '"avatar_url":"/avatars/presets/fox.png"}]}',
        ),
      });
      final client = _client(server);

      expect(
        await SiloImageResolution.resolve(
          client.imageApi.getUserImageUrl('aaaa-bbbb'),
        ),
        'https://silo.example/avatars/presets/fox.png',
      );
      client.dispose();
    });

    test('a profile avatar skips the library list', () async {
      final server = FixtureServer({
        '/api/v2/profiles': (_) => FixtureServer.json(
          200,
          '{"items":[{"id":"aaaa-bbbb","name":"P","is_primary":true,'
          '"avatar_url":"/avatars/presets/fox.png"}]}',
        ),
      });
      final client = _client(server);

      await SiloImageResolution.resolve(
        client.imageApi.getUserImageUrl('aaaa-bbbb'),
      );
      expect(server.requests.map((r) => r.uri.path), ['/api/v2/profiles']);
      client.dispose();
    });

    test('an expired avatar URL is read again', () async {
      final server = FixtureServer({
        '/api/v2/profiles': (_) => FixtureServer.json(
          200,
          '{"items":[{"id":"aaaa-bbbb","name":"P","is_primary":true,'
          '"avatar_url":"/profile-avatars/u/aaaa-bbbb/a.webp'
          '?exp=4102444800&sig=new"}]}',
        ),
      });
      final client = _client(server);
      client.images.note('aaaa-bbbb');
      client.images.register(
        'aaaa-bbbb',
        SiloImageType.primary,
        '/profile-avatars/u/aaaa-bbbb/a.webp?exp=1000&sig=old',
      );

      final url = client.imageApi.getUserImageUrl('aaaa-bbbb');
      expect(parseSiloImagePlaceholder(url)?.itemId, 'aaaa-bbbb');
      // Asked again before the new read: still the placeholder, not ''.
      expect(client.imageApi.getUserImageUrl('aaaa-bbbb'), url);
      expect(
        await SiloImageResolution.resolve(url),
        'https://silo.example/profile-avatars/u/aaaa-bbbb/a.webp'
        '?exp=4102444800&sig=new',
      );
      client.dispose();
    });

    test('a profile read from before a switch isn\'t joined after it', () async {
      final held = Completer<ResponseBody>();
      var calls = 0;
      final client = SiloMediaServerClient(
        baseUrl: 'https://silo.example',
        deviceInfo: _device,
        httpClientAdapter: _HeldAdapter((_) {
          calls++;
          if (calls == 1) return held.future;
          return Future.value(
            FixtureServer.json(
              200,
              '{"items":[{"id":"bbbb-cccc","name":"B","is_primary":true,'
              '"avatar_url":"/avatars/presets/owl.png"}]}',
            ),
          );
        }),
      )..session.setAccessToken('first');
      addTearDown(client.dispose);

      final old = SiloImageResolution.resolve(
        client.imageApi.getUserImageUrl('aaaa-bbbb'),
      );
      client.session.setAccessToken('second');
      expect(
        await SiloImageResolution.resolve(
          client.imageApi.getUserImageUrl('bbbb-cccc'),
        ),
        'https://silo.example/avatars/presets/owl.png',
      );
      held.complete(FixtureServer.json(200, '{"items":[]}'));
      expect(await old, isNull);
    });

    test('genre and studio ids load nothing', () async {
      final server = FixtureServer({});
      final client = _client(server);
      addTearDown(client.dispose);

      expect(
        await SiloImageResolution.resolve(
          client.imageApi.getPrimaryImageUrl('silo-genre:Action'),
        ),
        isNull,
      );
      expect(server.requests, isEmpty);
    });

    test('a failed load gives null and is not retried for a while', () async {
      final server = FixtureServer({});
      final client = _client(server);
      final url = client.imageApi.getPrimaryImageUrl('movie-gone');

      expect(await SiloImageResolution.resolve(url), isNull);
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(1));
      client.dispose();
    });

    test('another login, profile or PIN proof tries failed items again', () async {
      final server = FixtureServer({});
      final client = _client(server)..session.setAccessToken('first');
      addTearDown(client.dispose);
      final url = client.imageApi.getPrimaryImageUrl('movie-gone');

      expect(await SiloImageResolution.resolve(url), isNull);
      client.session.setAccessToken('second');
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(2));

      // The first profile picked, another one, then a PIN proof.
      client.profileId = 'a';
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(3));
      client.profileId = 'b';
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(4));
      client.profileToken = 'proof';
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(5));
      // Nothing changed: the failure is still remembered.
      expect(await SiloImageResolution.resolve(url), isNull);
      expect(server.requests, hasLength(5));
    });

    test('an item without that image gives null', () async {
      final server = FixtureServer({
        '/api/v2/catalog/items/movie-y': (_) => FixtureServer.json(
          200,
          '{"type":"movie","content_id":"movie-y","title":"Y"}',
        ),
      });
      final client = _client(server);

      expect(
        await SiloImageResolution.resolve(
          client.imageApi.getBannerImageUrl('movie-y'),
        ),
        isNull,
      );
      client.dispose();
    });

    test('a disposed client\'s placeholders resolve to null', () async {
      final client = _client(FixtureServer({}));
      final url = client.imageApi.getPrimaryImageUrl('movie-z');
      client.dispose();
      expect(await SiloImageResolution.resolve(url), isNull);
    });
  });

  group('SiloImageResolver', () {
    test('retries after the wait', () async {
      var now = DateTime.utc(2026);
      var calls = 0;
      final registry = SiloImageRegistry(() => 'https://silo.example');
      final resolver = SiloImageResolver(
        registry: registry,
        baseUrl: () => 'https://silo.example',
        load: (_) async {
          calls++;
          throw StateError('offline');
        },
        clock: () => now,
      );
      final url = siloImagePlaceholderUrl(
        'https://silo.example',
        'm',
        SiloImageType.primary,
      );
      await resolver.resolve(url);
      await resolver.resolve(url);
      expect(calls, 1);
      now = now.add(const Duration(minutes: 11));
      await resolver.resolve(url);
      expect(calls, 2);
    });

    test('a load that fails after forget() records no failure', () async {
      var calls = 0;
      final pending = Completer<void>();
      final registry = SiloImageRegistry(() => 'https://silo.example');
      final resolver = SiloImageResolver(
        registry: registry,
        baseUrl: () => 'https://silo.example',
        load: (_) {
          calls++;
          return calls == 1 ? pending.future : Future<void>.value();
        },
      );
      final url = siloImagePlaceholderUrl(
        'https://silo.example',
        'm',
        SiloImageType.primary,
      );
      final old = resolver.resolve(url);
      resolver.forget();
      pending.completeError(StateError('401'));
      expect(await old, isNull);
      // That failure belonged to the previous login: asking again loads.
      await resolver.resolve(url);
      expect(calls, 2);
    });

    test('an expired registered URL is read again', () async {
      var calls = 0;
      final registry = SiloImageRegistry(() => 'https://silo.example');
      final resolver = SiloImageResolver(
        registry: registry,
        baseUrl: () => 'https://silo.example',
        load: (id) async {
          calls++;
          registry.register(id, SiloImageType.primary, '/a.webp?exp=4102444800');
        },
      );
      registry.register('m', SiloImageType.primary, '/a.webp?exp=1000');
      final url = siloImagePlaceholderUrl(
        'https://silo.example',
        'm',
        SiloImageType.primary,
      );
      expect(await resolver.resolve(url), 'https://silo.example/a.webp?exp=4102444800');
      expect(calls, 1);
    });

    test('retryAfterFor shortens the wait for some items', () async {
      var now = DateTime.utc(2026);
      final calls = <String>[];
      final resolver = SiloImageResolver(
        registry: SiloImageRegistry(() => 'https://silo.example'),
        baseUrl: () => 'https://silo.example',
        load: (id) async {
          calls.add(id);
          throw StateError('offline');
        },
        retryAfterFor: (id) =>
            id == 'avatar' ? const Duration(seconds: 15) : null,
        clock: () => now,
      );
      String url(String id) => siloImagePlaceholderUrl(
        'https://silo.example',
        id,
        SiloImageType.primary,
      );
      await resolver.resolve(url('avatar'));
      await resolver.resolve(url('movie'));
      now = now.add(const Duration(seconds: 16));
      await resolver.resolve(url('avatar'));
      await resolver.resolve(url('movie'));
      expect(calls, ['avatar', 'movie', 'avatar']);
    });

    test('owns only its own server\'s placeholders', () {
      final resolver = SiloImageResolver(
        registry: SiloImageRegistry(() => 'https://a.example'),
        baseUrl: () => 'https://a.example/',
        load: (_) async {},
      );
      expect(
        resolver.owns(
          siloImagePlaceholderUrl('https://a.example', 'm', SiloImageType.logo),
        ),
        isTrue,
      );
      expect(
        resolver.owns(
          siloImagePlaceholderUrl('https://b.example', 'm', SiloImageType.logo),
        ),
        isFalse,
      );
    });
  });
}
