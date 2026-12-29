import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/download_quality.dart';
import 'package:moonfin/data/services/download_notification_service.dart';
import 'package:moonfin/data/services/download_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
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

class _Client implements MediaServerClient {
  @override
  String? get accessToken => 'token';

  @override
  String get baseUrl => 'http://jf.test';

  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AggregatedItem _film(String id, String name) => AggregatedItem(
  id: id,
  serverId: 'http://jf.test',
  rawData: {
    'Id': id,
    'Type': 'Movie',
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
  late _Moonbase moonbase;
  final film = _film('3632e0ac6007d572721e94f625d3ab14', 'Test Film');

  setUp(() async {
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    service = DownloadService(_Client(), DownloadNotificationService());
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

  test('a conversion waiting for a free slot on the server shows Queued', () async {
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
  });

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
}
