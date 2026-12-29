import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/download_quality.dart';
import 'package:moonfin/data/services/download_notification_service.dart';
import 'package:moonfin/data/services/download_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/download_progress_bar.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

// A film downloaded in the browser to watch offline arrived without its other
// audio tracks and subtitles. With Moonbase's one-file download the server
// makes one file with all of them first, which takes a while: the Download
// button shows it being prepared, can cancel it, and a refusal still saves
// the usual download.

const _check = Duration(milliseconds: 500);

/// Moonbase making one file per download, each released by the test.
class _Moonbase implements BrowserDownloadsApi {
  final asked = <String>[];
  final gates = <String, Completer<void>>{};
  final reports = <String, ServerDownloadPreparation>{};
  Object? refusal;

  Uri link(String itemId) =>
      Uri.parse('http://jf.test/Moonfin/Downloads/$itemId/File?ApiKey=token');

  @override
  Future<Uri?> browserDownloadUrl(
    ServerDownloadRequest request, {
    void Function(ServerDownloadPreparation preparation)? onPreparing,
    bool Function()? isCancelled,
  }) async {
    asked.add(request.itemId);
    if (refusal case final error?) throw error;
    final gate = gates[request.itemId] ??= Completer<void>();
    while (!gate.isCompleted) {
      onPreparing?.call(
        reports[request.itemId] ?? const ServerDownloadPreparation(progress: 0),
      );
      // Checks on the file like Moonbase's client, which hears of a cancel
      // only at its next check.
      await Future.any([gate.future, Future<void>.delayed(_check)]);
      if (isCancelled?.call() ?? false) throw const ServerDownloadCancelled();
    }
    return link(request.itemId);
  }
}

/// The server's item reads, which wait for [loaded] when it's set.
class _Items implements ItemsApi {
  Completer<void>? loaded;

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? mediaSourceId,
    String? fields,
  }) async {
    await loaded?.future;
    // The item as the list had it is enough here.
    throw StateError('no full item');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Client implements MediaServerClient {
  final items = _Items();

  @override
  ItemsApi get itemsApi => items;

  @override
  String? accessToken = 'token';

  @override
  String get baseUrl => 'http://jf.test';

  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AggregatedItem _film(String id, String name, {String type = 'Movie'}) =>
    AggregatedItem(
      id: id,
      serverId: 'http://jf.test',
      rawData: {
        'Id': id,
        'Type': type,
        'Name': name,
        'MediaSources': [
          {'Id': id, 'Container': 'mkv'},
        ],
      },
    );

Future<void> _waitFor(bool Function() condition) async {
  for (var attempt = 0; attempt < 300; attempt++) {
    if (condition()) return;
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  fail('Condition was not met in time.');
}

void main() {
  late DownloadService service;
  late _Client client;
  late _Moonbase moonbase;
  final film = _film('3632e0ac6007d572721e94f625d3ab14', 'Test Film');

  setUp(() async {
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    client = _Client();
    service = DownloadService(client, DownloadNotificationService());
    moonbase = _Moonbase();
  });

  tearDown(() async {
    service.dispose();
    await GetIt.instance.reset();
  });

  test("the Download button shows the server's progress while it makes the "
      'file, then the browser takes over', () async {
    moonbase.reports[film.id] = const ServerDownloadPreparation(
      progress: 0.283,
      remainingSeconds: 8,
    );

    final link = service.prepareBrowserDownload(
      film,
      DownloadQuality.medium720p,
      moonbase,
    );
    await _waitFor(
      () => service.activeDownloads[film.id]?.isPreparing ?? false,
    );
    final shown = service.activeDownloads[film.id]!;
    expect(shown.progress, 0.283);
    expect(shown.etaSeconds, 8);
    expect(shown.isQueued, isFalse);

    moonbase.gates[film.id]!.complete();
    expect(await link, moonbase.link(film.id));
    expect(service.activeDownloads, isEmpty);
  });

  test(
    'a conversion waiting for a free slot on the server shows Queued',
    () async {
      moonbase.reports[film.id] = const ServerDownloadPreparation(
        queuePosition: 1,
      );

      final link = service.prepareBrowserDownload(
        film,
        DownloadQuality.medium720p,
        moonbase,
      );
      await _waitFor(() => moonbase.asked.isNotEmpty);
      final shown = service.activeDownloads[film.id]!;
      expect(shown.isQueued, isTrue);
      expect(shown.isPreparing, isFalse);

      moonbase.gates[film.id]!.complete();
      await link;
    },
  );

  test('Cancel frees the button at once and ends the wait', () async {
    final link = service.prepareBrowserDownload(
      film,
      DownloadQuality.original,
      moonbase,
    );
    await _waitFor(
      () => service.activeDownloads[film.id]?.isPreparing ?? false,
    );

    final ended = expectLater(link, throwsA(isA<ServerDownloadCancelled>()));
    service.cancelDownload(film.id);
    await Future<void>.delayed(Duration.zero);

    expect(service.activeDownloads, isEmpty);
    await ended;
  });

  test('a refusal saves the usual download instead, with a notice', () async {
    moonbase.refusal = const ServerDownloadRefused(
      'Moonbase refused this download (507).',
      reason: 'not_enough_space',
    );
    final notices = <String>[];
    final sub = service.errors.listen(notices.add);

    final link = await service.prepareBrowserDownload(
      film,
      DownloadQuality.original,
      moonbase,
    );
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(link, isNull);
    expect(notices, [
      "Test Film: the server couldn't make one file with every audio track "
          'and subtitle, so the browser saves its usual download.',
    ]);
    expect(service.activeDownloads, isEmpty);
  });

  test("a season's episodes take turns, since Moonbase makes one file per "
      'person at a time', () async {
    final first = _film('e1', 'Pilot');
    final second = _film('e2', 'Second Episode');

    final links = [
      service.prepareBrowserDownload(first, DownloadQuality.original, moonbase),
      service.prepareBrowserDownload(
        second,
        DownloadQuality.original,
        moonbase,
      ),
    ];
    await _waitFor(() => moonbase.asked.isNotEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(moonbase.asked, ['e1']);
    expect(service.activeDownloads['e2']!.isQueued, isTrue);

    moonbase.gates['e1']!.complete();
    await _waitFor(() => moonbase.asked.length == 2);
    moonbase.gates['e2']!.complete();

    expect(await Future.wait(links), [
      moonbase.link('e1'),
      moonbase.link('e2'),
    ]);
  });

  group('pressing Download in the browser', () {
    final saved = <String>[];
    setUp(saved.clear);

    Future<void> press(AggregatedItem item, {DownloadQuality? quality}) =>
        service.downloadInBrowser(
          item,
          quality: quality ?? DownloadQuality.original,
          moonbase: moonbase,
          save: (url, _) => saved.add(url),
        );

    test('twice while the server makes the file asks for one file, and '
        'Cancel stops it', () async {
      final first = press(film);
      await _waitFor(() => moonbase.asked.isNotEmpty);
      final second = press(film);

      service.cancelDownload(film.id);
      moonbase.gates[film.id]!.complete();
      await Future.wait([first, second]);

      expect(moonbase.asked, [film.id]);
      expect(saved, isEmpty);
    });

    test('Cancel All reaches an episode still loading', () async {
      client.items.loaded = Completer<void>();
      final episode = _film('e1', 'Pilot', type: 'Episode');

      final pressed = press(episode);
      await Future<void>.delayed(Duration.zero);
      expect(service.activeDownloads['e1']?.isQueued, isTrue);
      service.cancelAll();
      client.items.loaded!.complete();
      await pressed;

      expect(moonbase.asked, isEmpty);
      expect(saved, isEmpty);
    });

    test('a cancel answered with nothing to make saves nothing', () async {
      final pressed = service.downloadInBrowser(
        film,
        quality: DownloadQuality.original,
        moonbase: _NothingToMakeAfter(moonbase),
        save: (url, _) => saved.add(url),
      );
      await _waitFor(() => moonbase.gates.isNotEmpty);

      service.cancelDownload(film.id);
      moonbase.gates[film.id]!.complete();
      await pressed;

      expect(saved, isEmpty);
    });

    test("each file handed to the browser counts toward a season's "
        'progress', () async {
      for (final id in ['e1', 'e2']) {
        moonbase.gates[id] = Completer<void>()..complete();
        await press(_film(id, id, type: 'Episode'));
      }

      expect(service.completedCount, 2);
    });

    test('the usual download keeps the token of the person who pressed '
        'Download, after a switch to another account', () async {
      final pressed = service.downloadInBrowser(
        film,
        quality: DownloadQuality.original,
        moonbase: _RefusingAfter(moonbase),
        save: (url, _) => saved.add(url),
      );
      await _waitFor(() => moonbase.gates.isNotEmpty);

      client.accessToken = 'other-person';
      moonbase.gates[film.id]!.complete();
      await pressed;

      expect(saved, ['http://jf.test/Items/${film.id}/Download?ApiKey=token']);
    });

    test("a music track keeps the server's own download", () async {
      final track = _film('a1', 'Song', type: 'Audio');

      await press(track, quality: DownloadQuality.original);

      expect(moonbase.asked, isEmpty);
      expect(saved, ['http://jf.test/Items/a1/Download?ApiKey=token']);
    });
  });

  test(
    'a refusal that lands after Cancel saves nothing and says nothing',
    () async {
      final notices = <String>[];
      final sub = service.errors.listen(notices.add);
      final link = service.prepareBrowserDownload(
        film,
        DownloadQuality.medium720p,
        _RefusingAfter(moonbase),
      );
      await _waitFor(
        () => service.activeDownloads[film.id]?.isPreparing ?? false,
      );

      final ended = expectLater(link, throwsA(isA<ServerDownloadCancelled>()));
      service.cancelDownload(film.id);
      moonbase.gates[film.id]!.complete();
      await ended;
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(notices, isEmpty);
    },
  );

  testWidgets('the bar shows the time left of an Original-size file too', (
    tester,
  ) async {
    GetIt.instance.registerSingleton<DownloadService>(service);
    moonbase.reports[film.id] = const ServerDownloadPreparation(
      progress: 0.4,
      remainingSeconds: 8,
    );
    await tester.runAsync(() async {
      unawaited(
        service.prepareBrowserDownload(
          film,
          DownloadQuality.original,
          moonbase,
        ),
      );
      await _waitFor(
        () => service.activeDownloads[film.id]?.isPreparing ?? false,
      );
    });

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: DownloadProgressBar()),
      ),
    );
    await tester.pump();

    expect(find.text('8s remaining'), findsOneWidget);
    await tester.runAsync(() async {
      moonbase.gates[film.id]!.complete();
      await _waitFor(() => service.activeDownloads.isEmpty);
    });
  });
}

/// Moonbase answering, once the test releases it, that it won't make the file.
class _RefusingAfter implements BrowserDownloadsApi {
  _RefusingAfter(this.moonbase);
  final _Moonbase moonbase;

  @override
  Future<Uri?> browserDownloadUrl(
    ServerDownloadRequest request, {
    void Function(ServerDownloadPreparation preparation)? onPreparing,
    bool Function()? isCancelled,
  }) async {
    onPreparing?.call(const ServerDownloadPreparation(progress: 0.1));
    await (moonbase.gates[request.itemId] ??= Completer<void>()).future;
    throw const ServerDownloadRefused(
      'Moonbase refused this download (409).',
      reason: 'busy',
    );
  }
}

/// Moonbase answering, once the test releases it, that the server's own
/// download is already the whole file.
class _NothingToMakeAfter implements BrowserDownloadsApi {
  _NothingToMakeAfter(this.moonbase);
  final _Moonbase moonbase;

  @override
  Future<Uri?> browserDownloadUrl(
    ServerDownloadRequest request, {
    void Function(ServerDownloadPreparation preparation)? onPreparing,
    bool Function()? isCancelled,
  }) async {
    await (moonbase.gates[request.itemId] ??= Completer<void>()).future;
    return null;
  }
}
