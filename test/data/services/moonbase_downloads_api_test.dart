import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/moonbase_downloads_api.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:shared_preferences/shared_preferences.dart';

// A film downloaded in the browser to watch offline arrived without its other
// audio tracks and subtitles (Jellyfin's converter keeps one audio track, and
// its download leaves out the subtitle files beside the video). Moonbase's
// one-file download makes the file with all of them. The answers below are
// the ones Moonbase gave for the test film on a Jellyfin 12.4 server.

const _device = DeviceInfo(
  id: 'device',
  name: 'Device',
  appName: 'Moonfin',
  appVersion: '1.0.0',
);

const _film = '3632e0ac6007d572721e94f625d3ab14';
const _job = 'a6cf0172ee0e48818cb996c151db124a';

Map<String, Object?> _preparing(double progress, {int? remaining}) => {
  'id': _job,
  'status': 'preparing',
  'progress': progress,
  'remainingSeconds': ?remaining,
  'fileName': 'Test Film (2020).mkv',
  'fileUrl': '/Moonfin/Downloads/$_job/File',
};

const _ready = {
  'id': _job,
  'status': 'ready',
  'progress': 1,
  'remainingSeconds': 0,
  'sizeBytes': 15154648,
  'fileName': 'Test Film (2020).mkv',
  'fileUrl': '/Moonfin/Downloads/$_job/File',
};

/// Moonbase on a Jellyfin server: answers each request with the next answer
/// queued for its method and path, and keeps every request.
class _Moonbase extends Interceptor {
  final answers = <String, List<(int, Object?)>>{};
  final requests = <RequestOptions>[];

  void on(String method, String path, List<(int, Object?)> replies) =>
      answers['$method $path'] = replies;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler h) {
    requests.add(options);
    final queue = answers['${options.method} ${options.uri.path}'];
    final (status, body) = queue == null || queue.isEmpty
        ? (404, null)
        : queue.length == 1
        ? queue.first
        : queue.removeAt(0);
    final response = Response<Object?>(
      requestOptions: options,
      statusCode: status,
      data: body,
    );
    if (status >= 400) {
      h.reject(
        DioException.badResponse(
          statusCode: status,
          requestOptions: options,
          response: response,
        ),
      );
    } else {
      h.resolve(response);
    }
  }
}

class _Session extends Mock implements SessionRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the Ping flag', () {
    tearDown(() => GetIt.instance.reset());

    Future<bool> offeredAfterPing(Map<String, Object?> ping) async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      await prefs.set(UserPreferences.pluginSyncEnabled, true);
      final session = _Session();
      when(() => session.activeUserId).thenReturn('me');
      GetIt.instance.registerSingleton<SeerrPreferences>(
        SeerrPreferences(store, session),
      );
      final server = _Moonbase()..on('GET', '/Moonfin/Ping', [(200, ping)]);
      final sync = PluginSyncService(
        prefs,
        store,
        dio: Dio()..interceptors.add(server),
      );
      await sync.refreshAvailability(
        JellyfinMediaServerClient(
          baseUrl: 'http://jf.test',
          deviceInfo: _device,
          interceptors: [server],
        )..accessToken = 'token',
      );
      final offered = sync.preparedDownloadsSupported;
      sync.dispose();
      return offered;
    }

    test('Moonbase offers the one-file download', () async {
      expect(
        await offeredAfterPing({
          'installed': true,
          'settingsSyncEnabled': true,
          'preparedDownloadsSupported': true,
        }),
        isTrue,
      );
    });

    test('an admin switched it off', () async {
      expect(
        await offeredAfterPing({
          'installed': true,
          'settingsSyncEnabled': true,
          'preparedDownloadsSupported': false,
        }),
        isFalse,
      );
    });

    test('an older plugin leaves the flag out, which is off', () async {
      expect(
        await offeredAfterPing({
          'installed': true,
          'settingsSyncEnabled': true,
        }),
        isFalse,
      );
    });
  });

  late _Moonbase server;
  late JellyfinMediaServerClient client;
  late MoonbaseDownloadsApi api;

  setUp(() {
    server = _Moonbase();
    client = JellyfinMediaServerClient(
      baseUrl: 'http://jf.test',
      deviceInfo: _device,
      interceptors: [server],
    )..accessToken = 'token';
    api = MoonbaseDownloadsApi(
      client,
      dio: Dio()..interceptors.add(server),
      pollInterval: Duration.zero,
    );
  });

  const medium = ServerDownloadRequest(
    itemId: _film,
    mediaSourceId: _film,
    maxVideoBitrate: 2000000,
    maxWidth: 1280,
    audioBitrate: 128000,
  );

  test('asks for the size, follows the progress and saves the file with the '
      'token in its link', () async {
    server
      ..on('POST', '/Moonfin/Downloads', [(202, _preparing(0))])
      ..on('GET', '/Moonfin/Downloads/$_job', [
        (200, _preparing(0.283, remaining: 8)),
        (200, _preparing(0.958, remaining: 1)),
        (200, _ready),
      ]);
    final seen = <(double?, int?)>[];

    final link = await api.browserDownloadUrl(
      medium,
      onPreparing: (p) => seen.add((p.progress, p.remainingSeconds)),
    );

    expect(
      link.toString(),
      'http://jf.test/Moonfin/Downloads/$_job/File?ApiKey=token',
    );
    expect(seen, [(0.0, null), (0.283, 8), (0.958, 1)]);
    final start = server.requests.first;
    expect(start.data, {
      'itemId': _film,
      'mediaSourceId': _film,
      'maxVideoBitrate': 2000000,
      'maxWidth': 1280,
      'audioBitrate': 128000,
    });
    expect(start.headers['Authorization'], contains('Token="token"'));
  });

  test('Original asks with no size at all', () async {
    server.on('POST', '/Moonfin/Downloads', [(202, _ready)]);

    await api.browserDownloadUrl(
      const ServerDownloadRequest(itemId: _film, mediaSourceId: _film),
    );

    expect(server.requests.single.data, {
      'itemId': _film,
      'mediaSourceId': _film,
    });
  });

  test("nothing to make answers null, for the server's own download", () async {
    server.on('POST', '/Moonfin/Downloads', [
      (
        200,
        {
          'status': 'ready',
          'progress': 1,
          'remainingSeconds': 0,
          'sizeBytes': 49631231,
          'fileName': 'Plain Film (2021).mkv',
          'fileUrl': '/Items/36ca940e6db17cc8104a231e9c1076b5/Download',
        },
      ),
    ]);

    expect(
      await api.browserDownloadUrl(
        const ServerDownloadRequest(itemId: '36ca940e6db17cc8104a231e9c1076b5'),
      ),
      isNull,
    );
  });

  test('a refusal carries its reason', () async {
    server.on('POST', '/Moonfin/Downloads', [
      (409, {'reason': 'busy', 'jobId': _job}),
    ]);

    await expectLater(
      api.browserDownloadUrl(medium),
      throwsA(
        isA<ServerDownloadRefused>().having((e) => e.reason, 'reason', 'busy'),
      ),
    );
  });

  test('a file the server failed to make is a refusal', () async {
    server
      ..on('POST', '/Moonfin/Downloads', [(202, _preparing(0))])
      ..on('GET', '/Moonfin/Downloads/$_job', [
        (200, {..._preparing(0.4), 'status': 'failed', 'error': 'ffmpeg'}),
      ]);

    await expectLater(
      api.browserDownloadUrl(medium),
      throwsA(
        isA<ServerDownloadRefused>().having(
          (e) => e.reason,
          'reason',
          'failed',
        ),
      ),
    );
  });

  test('cancelling stops the server making the file', () async {
    server
      ..on('POST', '/Moonfin/Downloads', [(202, _preparing(0))])
      ..on('GET', '/Moonfin/Downloads/$_job', [(200, _preparing(0.3))])
      ..on('DELETE', '/Moonfin/Downloads/$_job', [(204, null)]);
    var cancelled = false;

    await expectLater(
      api.browserDownloadUrl(
        medium,
        onPreparing: (_) => cancelled = true,
        isCancelled: () => cancelled,
      ),
      throwsA(isA<ServerDownloadCancelled>()),
    );

    expect(server.requests.map((r) => '${r.method} ${r.uri.path}'), [
      'POST /Moonfin/Downloads',
      'DELETE /Moonfin/Downloads/$_job',
    ]);
  });


  test('a cancel while the server answers "ready" saves nothing', () async {
    server
      ..on('POST', '/Moonfin/Downloads', [(202, _preparing(0))])
      ..on('GET', '/Moonfin/Downloads/$_job', [(200, _ready)])
      ..on('DELETE', '/Moonfin/Downloads/$_job', [(204, null)]);

    await expectLater(
      api.browserDownloadUrl(
        medium,
        // Pressed while the status read was out.
        isCancelled: () => server.requests.any((r) => r.method == 'GET'),
      ),
      throwsA(isA<ServerDownloadCancelled>()),
    );
    expect(server.requests.last.method, 'DELETE');
  });

  test('a file link that leaves the server is refused, so the token stays '
      'home', () async {
    server.on('POST', '/Moonfin/Downloads', [
      (202, {..._ready, 'fileUrl': '@attacker.example/file'}),
    ]);

    await expectLater(
      api.browserDownloadUrl(medium),
      throwsA(isA<ServerDownloadRefused>()),
    );
  });

  test('the link carries the token of the person who started the download, '
      'after a switch to another account', () async {
    server
      ..on('POST', '/Moonfin/Downloads', [(202, _preparing(0))])
      ..on('GET', '/Moonfin/Downloads/$_job', [(200, _ready)]);

    final link = await api.browserDownloadUrl(
      medium,
      onPreparing: (_) => client.accessToken = 'other-person',
    );

    expect(link!.queryParameters['ApiKey'], 'token');
  });
}
