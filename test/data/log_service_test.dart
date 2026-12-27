import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/log_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/run_log_file.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:server_plex/server_plex.dart';
import 'package:server_silo/server_silo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  _FakeClientFactory([this.active]);

  final MediaServerClient? active;

  @override
  MediaServerClient getActiveClient() =>
      active ?? (throw StateError('No active server clients'));
}

class _FakeSync extends Fake implements PluginSyncService {
  @override
  bool clientLogSupported = false;
}

const _device = DeviceInfo(
  id: 'dev-1',
  name: 'Test Device',
  appName: 'Moonfin',
  appVersion: '0.0.0',
);

Future<LogService> _service({
  bool loggingEnabled = false,
  MediaServerClient? active,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    if (loggingEnabled) 'pref_diagnostic_logging_enabled': true,
  });
  final store = PreferenceStore();
  await store.init();
  return LogService(
    UserPreferences(store),
    _FakeClientFactory(active),
    _device,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a crash is recorded even while diagnostic logging is off', () async {
    final logs = await _service();

    logs.log(LogCategory.general, 'routine chatter');
    expect(logs.entryCount, 0, reason: 'ordinary logging stays gated');

    logs.logCrash('Uncaught: boom', 'boom\n#0 main (main.dart:1)');
    expect(logs.entryCount, 1);
    expect(logs.entries.single.level, LogLevel.error);
  });

  group('redaction logic', () {
    late LogService logs;

    setUp(() async {
      logs = await _service(loggingEnabled: true);
    });

    void assertRedacted(String input, String expectedSubstring) {
      logs.clear();
      logs.log(LogCategory.general, input);
      final text = logs.entries.single.message;
      expect(text, contains(expectedSubstring));
    }

    test('redacts a signed token wherever the address carries it', () {
      assertRedacted(
        '/transcode/9e/st/eyJhbGc.eyJzaWQ-_.s1g-_/master.m3u8',
        '/transcode/9e/st/[REDACTED]/master.m3u8',
      );
      assertRedacted(
        '/stream/9e?st=eyJhbGc.eyJzaWQ-_.s1g-_&a=b',
        '/stream/9e?st=[REDACTED]&a=b',
      );
    });

    test('redacts logCrash entries (message and error)', () async {
      logs.clear();
      logs.logCrash(
        'Uncaught: bad response at https://myserver.example',
        'DioException for https://myserver.example:8096/Items',
      );

      final entry = logs.entries.single;
      expect(entry.message, contains('https://[REDACTED]'));
      expect(entry.error, contains('https://[REDACTED]'));
      expect(entry.message, isNot(contains('myserver.example')));
      expect(entry.error, isNot(contains('myserver.example')));
    });

    test('redacts URLs and preserves delimiters', () {
      assertRedacted(
        'Connected to https://my-server.com, status 200',
        'Connected to https://[REDACTED], status 200',
      );
      assertRedacted(
        'URL is <https://example.com>',
        'URL is <https://[REDACTED]>',
      );
    });

    test('redacts the host but keeps the endpoint', () {
      assertRedacted(
        'URL is <https://example.com/path>',
        'URL is <https://[REDACTED]/path>',
      );
      assertRedacted(
        'POST https://my-server.com/Items/abc/PlaybackInfo?maxStreamingBitrate=4000000',
        'POST https://[REDACTED]/Items/abc/PlaybackInfo?maxStreamingBitrate=4000000',
      );
    });

    test('keeps the endpoint of a URL given as a labelled value', () {
      logs.clear();
      logs.logCrash(
        'Uncaught: HttpException',
        'HttpException: Invalid statusCode: 500, uri = '
            'https://my-server.com/Items/abc/Images/Primary'
            '?maxWidth=420&api_key=deadbeefcafe',
      );
      final error = logs.entries.single.error!;
      expect(
        error,
        contains('uri = https://[REDACTED]/Items/abc/Images/Primary'),
      );
      expect(error, contains('api_key=[REDACTED]'));
      expect(error, isNot(contains('my-server.com')));
      expect(error, isNot(contains('deadbeefcafe')));
    });

    test('redacts a credential left in a query string', () {
      assertRedacted(
        'GET https://my-server.com/Videos/abc/stream?MediaSourceId=abc'
        '&ApiKey=f3eebe84a7f443569c352dd45cf4521b',
        'MediaSourceId=abc&ApiKey=[REDACTED]',
      );
      assertRedacted(
        'GET https://my-server.com/Items?api_key=deadbeefcafe&limit=10',
        'api_key=[REDACTED]&limit=10',
      );
    });

    test('redacts passwords, refresh tokens, secrets and signatures', () {
      assertRedacted(
        'POST /token refresh_token=abc123&client_secret=s3cr3t',
        'refresh_token=[REDACTED]&client_secret=[REDACTED]',
      );
      assertRedacted('login password=hunter2', 'password=[REDACTED]');
      assertRedacted(
        'GET https://connect.emby.media/service/user/authenticate'
        '?nameOrEmail=me%40example.com&rawpw=hunter2',
        'nameOrEmail=[REDACTED]&rawpw=[REDACTED]',
      );
      assertRedacted(
        'GET /Videos/1/stream?expires=99&sig=a1b2c3',
        'expires=99&sig=[REDACTED]',
      );
    });

    test('redacts emails and home folder names', () {
      assertRedacted('signed in as jane.doe@example.com', 'as [REDACTED]');
      assertRedacted(
        'switch to 1920x1080@23.976 for 23.976fps content',
        'switch to 1920x1080@23.976 for',
      );
      assertRedacted(
        'open /home/jane/Videos/x.mkv failed',
        '/home/[REDACTED]/Videos/x.mkv',
      );
      assertRedacted(
        r'open C:\Users\jane\Videos\x.mkv failed',
        r'\Users\[REDACTED]\Videos',
      );
      assertRedacted(
        'GET /Users/0123456789abcdef0123456789abcdef/Items',
        '/Users/0123456789abcdef0123456789abcdef/Items',
      );
      assertRedacted(
        'GET /Users/01234567-89ab-cdef-0123-456789abcdef/Views',
        '/Users/01234567-89ab-cdef-0123-456789abcdef/Views',
      );
    });

    test('redacts a credential sent as a header', () {
      assertRedacted('X-Emby-Token: deadbeefcafe', 'X-Emby-Token: [REDACTED]');
      assertRedacted(
        'Authorization: Bearer deadbeefcafe',
        'Authorization: [REDACTED]',
      );
      assertRedacted(
        'Authorization: MediaBrowser Client="Moonfin", Token="deadbeefcafe"',
        'Token="[REDACTED]"',
      );
    });

    test('keeps a header name that carries no value', () {
      assertRedacted(
        'play http://my-server.com/Videos/abc/stream '
        'headers=Authorization,X-Emby-Token autoPlay=true',
        'headers=Authorization,X-Emby-Token autoPlay=true',
      );
    });

    test('redacts Dart host lookup failures', () {
      assertRedacted(
        "SocketException: Failed host lookup: 'my.host.name' (OS Error: ...)",
        "SocketException: Failed host lookup: '[REDACTED]'",
      );
    });

    test('redacts Android native host lookup failures', () {
      assertRedacted(
        'Unable to resolve host "moonfin.io": No address associated',
        'Unable to resolve host "[REDACTED]": No address associated',
      );
    });

    test('redacts international domain names', () {
      assertRedacted(
        "Failed host lookup: 'münchen.de'",
        "Failed host lookup: '[REDACTED]'",
      );
    });

    test('redacts generic host and address labels', () {
      assertRedacted('Connecting to host: moonfin.io', 'Connecting to host: [REDACTED]');
      assertRedacted('Server address = 1.2.3.4', 'Server address = [REDACTED]');
      assertRedacted('Client ip: 127.0.0.1', 'Client ip: [REDACTED]');
    });

    test('redacts JSON-style keys and values with different spacing', () {
      assertRedacted('"host":"moonfin.io"', '"host":"[REDACTED]"');
      assertRedacted('"server": "1.2.3.4"', '"server": "[REDACTED]"');
      assertRedacted('{"domain":"example.com"}', '{"domain":"[REDACTED]"}');
    });

    test('handles multiple field replacements and case sensitivity', () {
      assertRedacted(
        'SERVER: 1.1.1.1, ORIGIN: https://moonfin.io',
        'SERVER: [REDACTED], ORIGIN: https://[REDACTED]',
      );
      assertRedacted(
        'host: a.com and ip: 1.2.3.4',
        'host: [REDACTED] and ip: [REDACTED]',
      );
    });

    test('respects keyword boundaries to avoid false positives (e.g. ghost, stripping, addressable)', () {
      // Each keyword from the regex embedded in another word followed by a separator
      assertRedacted('ghost: value', 'ghost: value'); // host
      assertRedacted('ghostname: value', 'ghostname: value'); // hostname
      assertRedacted('addressable: true', 'addressable: true'); // address
      assertRedacted('description: text', 'description: text'); // ip
      assertRedacted('serverless: cloud', 'serverless: cloud'); // server
      assertRedacted('surly: value', 'surly: value'); // url
      assertRedacted('purify: water', 'purify: water'); // uri
      assertRedacted('predominate: factor', 'predominate: factor'); // domain
      assertRedacted('original: source', 'original: source'); // origin
    });

    test('redacts specific values after keywords but ignores friendly names and empty values', () {
      // Redacts if it contains a dot or digit
      assertRedacted('server: 1.2.3.4', 'server: [REDACTED]');
      assertRedacted('domain=moonfin.io', 'domain=[REDACTED]');
      assertRedacted('host: server7', 'host: [REDACTED]');

      // Should NOT match because they don't contain a dot or digit (friendly names)
      assertRedacted('server: Production', 'server: Production');
      assertRedacted('domain=Development', 'domain=Development');

      // Should NOT match because there is no value after the separator
      assertRedacted('Connecting to host: ', 'Connecting to host: ');
    });

    test('redacts standalone IPv4 and IPv6 addresses', () {
      assertRedacted('Error connecting to 192.168.1.1', 'Error connecting to [REDACTED]');
      assertRedacted(
        'IPv6 failure at 2001:0db8:85a3:0000:0000:8a2e:0370:7334',
        'IPv6 failure at [REDACTED]',
      );
      assertRedacted('Compressed IPv6: fe80::1', 'Compressed IPv6: [REDACTED]');
      assertRedacted('Loopback: ::1', 'Loopback: [REDACTED]');
      assertRedacted('Common shorthand: 2001:db8::1', 'Common shorthand: [REDACTED]');
    });

    test('does not redact version numbers, UUIDs, clock times, or codec strings', () {
      assertRedacted('App version 1.2.3', 'App version 1.2.3');
      assertRedacted('Playback at 0:00:15.000000', 'Playback at 0:00:15.000000');
      assertRedacted('UUID is 550e8400-e29b-41d4-a716-446655440000', 'UUID is 550e8400-e29b-41d4-a716-446655440000');
      assertRedacted('Version with port v1.2.3:8080', 'Version with port v1.2.3:8080');
      assertRedacted('Simple sentence.', 'Simple sentence.');
      assertRedacted(
        'codec=av01.0.12M.10.0.110.09.16.09.0,mp4a.40.2',
        'codec=av01.0.12M.10.0.110.09.16.09.0,mp4a.40.2',
      );
    });
  });

  group('exportText', () {
    test('produces a formatted report with headers', () async {
      final logs = await _service(loggingEnabled: true);
      logs.clear();
      logs.log(LogCategory.general, 'routine event', level: LogLevel.info);
      logs.logCrash('Uncaught: boom', 'stack trace');

      final text = logs.exportText();
      expect(text, contains('Moonfin diagnostic report'));
      expect(text, contains('App: Moonfin 0.0.0'));
      expect(text, contains('Device: Test Device (dev-1)'));
      expect(text, contains('INFO  [general] routine event'));
      expect(text, contains('ERROR [general] Uncaught: boom'));
      expect(text, contains('└─ stack trace'));
    });

    test('includes the system uptime only once it is known', () async {
      final logs = await _service(loggingEnabled: true);
      addTearDown(() => PlatformDetection.setSystemUptime(null));

      PlatformDetection.setSystemUptime(null);
      expect(logs.exportText(), isNot(contains('System uptime')));

      PlatformDetection.setSystemUptime(
        const Duration(days: 25, hours: 3, minutes: 7).inMilliseconds,
      );
      expect(
        logs.exportText(),
        matches(RegExp(r'System uptime: 25d 3h 7m \(21712\d{5} ms\)')),
      );
    });

    test('includes the renderer only once it is known', () async {
      final logs = await _service(loggingEnabled: true);
      addTearDown(() => PlatformDetection.setRenderer(null));

      PlatformDetection.setRenderer(null);
      expect(logs.exportText(), isNot(contains('Renderer:')));

      PlatformDetection.setRenderer('Impeller (auto, GPU Mali-G31)');
      expect(
        logs.exportText(),
        contains('Renderer: Impeller (auto, GPU Mali-G31)'),
      );
    });

    test(
      'names the CPU architecture on Windows and Linux only',
      () async {
        final logs = await _service(loggingEnabled: true);
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        expect(logs.exportText(), isNot(contains('Architecture:')));

        debugDefaultTargetPlatformOverride = Platform.isWindows
            ? TargetPlatform.windows
            : TargetPlatform.linux;
        expect(
          logs.exportText(),
          matches(RegExp(r'Architecture: (x64|arm64)')),
        );
      },
      skip: !Platform.isWindows && !Platform.isLinux,
    );

    test('can be bounded to the newest entries', () async {
      final logs = await _service(loggingEnabled: true);
      logs.clear();
      for (var i = 0; i < 10; i++) {
        logs.log(LogCategory.general, 'entry $i');
      }

      final text = logs.exportText(maxEntries: 3);
      expect(text, contains('entry 9'));
      expect(text, contains('entry 7'));
      expect(text, isNot(contains('entry 6')));
      expect(text, contains('Entries: 3'));
    });
  });

  group('the previous run', () {
    late Directory folder;
    late File file;

    setUp(() {
      folder = Directory.systemTemp.createTempSync('run_log_test');
      file = File('${folder.path}/run.log');
    });
    tearDown(() => folder.deleteSync(recursive: true));

    Future<void> saved(bool Function(String text) done) async {
      while (!file.existsSync() || !done(file.readAsStringSync())) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
    }

    test('is in the next report, with what it logged before saving', () async {
      final killed = await _service(loggingEnabled: true);
      killed.log(LogCategory.general, 'first');
      await killed.saveIn(folder);
      killed.log(LogCategory.general, 'token=abc123 last');
      await saved((text) => text.contains('last'));

      final next = await _service(loggingEnabled: true);
      await next.saveIn(folder);
      final report = next.exportText();
      expect(report, contains('lines of the previous run:'));
      expect(report, contains('first'));
      expect(report, contains('token=[REDACTED] last'));
      final short = next.exportText(maxEntries: 1);
      expect(short, contains('The last 1 lines of the previous run:'));
      expect(short, isNot(contains('first')));

      // The run after that only has the one before it.
      await saved((text) => text.contains('Diagnostic logging enabled'));
      final later = await _service();
      await later.saveIn(folder);
      expect(later.exportText(), isNot(contains('first')));
    });

    test('goes when the logs are cleared', () async {
      file.writeAsStringSync('old line\n');
      final logs = await _service(loggingEnabled: true);
      await logs.saveIn(folder);
      expect(logs.exportText(), contains('old line'));
      logs.clear();
      expect(logs.exportText(), isNot(contains('previous run')));
      await saved((text) => text.isEmpty);
      logs.log(LogCategory.general, 'fresh');
      await saved((text) => text.contains('fresh'));
      expect(file.readAsLinesSync(), hasLength(1));
    });

    test('keeps to its newest entries', () async {
      final log = RunLogFile(file);
      for (var i = 0; i < 1000; i++) {
        log.add('entry $i.');
        if (i % 50 == 0) await saved((text) => text.contains('entry $i.'));
      }
      await saved((text) => text.contains('entry 999.'));
      expect(file.readAsLinesSync().length, lessThanOrEqualTo(600));

      // Half a character, as a write that was cut short leaves.
      file.writeAsBytesSync([0xc3], mode: FileMode.append);
      final last = await RunLogFile(file).takeLastRun();
      expect(last, hasLength(300));
      expect(last[298], 'entry 999.');
      expect(file.existsSync(), isFalse);
    });

    test('is empty where nothing can be saved', () async {
      final logs = await _service(loggingEnabled: true);
      await logs.saveIn(Directory('${folder.path}/gone'));
      logs.log(LogCategory.general, 'still logged');
      expect(logs.exportText(), contains('still logged'));
    });
  });

  group('uploading to the server', () {
    tearDown(() => GetIt.instance.reset());

    test('Plex and Silo take reports once Moonbase says it does', () async {
      final sync = _FakeSync();
      GetIt.instance.registerSingleton<PluginSyncService>(sync);

      for (final client in <MediaServerClient>[
        PlexMediaServerClient(baseUrl: 'http://plex:32400', deviceInfo: _device),
        SiloMediaServerClient(baseUrl: 'https://silo', deviceInfo: _device),
      ]) {
        final logs = await _service(active: client);
        sync.clientLogSupported = false;
        expect(logs.canUploadToServer, isFalse, reason: '${client.serverType}');
        expect(logs.uploadUnavailableReason, contains('Moonbase'));
        sync.clientLogSupported = true;
        expect(logs.canUploadToServer, isTrue, reason: '${client.serverType}');
      }
    });

    test('Jellyfin takes reports without Moonbase', () async {
      GetIt.instance.registerSingleton<PluginSyncService>(_FakeSync());
      final logs = await _service(
        active: JellyfinMediaServerClient(
          baseUrl: 'https://jf',
          deviceInfo: _device,
        ),
      );

      expect(logs.canUploadToServer, isTrue);
    });
  });
}
