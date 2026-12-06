import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/playback/subtitle_sync_controller.dart';
import 'package:moonfin/ui/widgets/playback/subtitle_sync_panel.dart';
import 'package:server_silo/server_silo.dart';

const _path = '/api/v2/subtitles/4598/sync/stored-17';

/// Answers the subtitle's route from [reads] in turn (the last one repeats),
/// a sync with [started] and a timing change with the original timing.
class _Silo implements HttpClientAdapter {
  _Silo(this.reads, {this.started, this.failAfter});

  final List<Map<String, dynamic>> reads;
  final Map<String, dynamic>? started;

  /// Reads after this many answer 500.
  final int? failAfter;
  final List<String> calls = [];
  var _read = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls.add('${options.method} ${options.uri.path}');
    final Map<String, dynamic> body;
    if (options.uri.path == '$_path/timing') {
      body = _state();
    } else if (options.method == 'POST') {
      body = started!;
    } else {
      final limit = failAfter;
      if (limit != null && _read >= limit) {
        return ResponseBody.fromString('{}', 500);
      }
      body = reads[_read < reads.length ? _read++ : reads.length - 1];
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        'etag': ['"t1"'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _state({int offsetMs = 0, String? status, String? phase}) =>
    {
      'subtitle': {
        'key': 'stored-17',
        'timing': {'offset_ms': offsetMs, 'scale': 1},
        if (status != null)
          'sync': {
            'id': '9',
            'status': status,
            'phase': ?phase,
            'progress': phase == null ? null : 0.5,
            'result': status == 'synced'
                ? {'offset_ms': offsetMs, 'scale': 1}
                : null,
          },
      },
    };

SubtitleSyncController _controller(
  _Silo silo,
  List<String> applied, {
  bool Function()? keepGoing,
  Duration maxWait = const Duration(minutes: 15),
}) {
  final dio = Dio(BaseOptions(baseUrl: 'https://silo.example'))
    ..httpClientAdapter = silo;
  return SubtitleSyncController(
    api: SiloSubtitleSyncApi(dio),
    fileId: '4598',
    syncKey: 'stored-17',
    onApplied: () async => applied.add('reload'),
    keepGoing: keepGoing,
    pollInterval: Duration.zero,
    maxWait: maxWait,
  );
}

void main() {
  test('a sync is followed until Silo applied it, then the track reloads',
      () async {
    final applied = <String>[];
    final silo = _Silo(
      [
        _state(),
        _state(status: 'running', phase: 'analyzing'),
        _state(offsetMs: 1200, status: 'synced'),
      ],
      started: _state(status: 'pending', phase: 'queued'),
    );
    final controller = _controller(silo, applied);

    await controller.load();
    expect(controller.canSync, isTrue);
    expect(controller.canReset, isFalse);
    await controller.sync();

    expect(controller.outcome, SubtitleSyncOutcome.synced);
    expect(controller.state?.timing.offsetMs, 1200);
    expect(controller.canReset, isTrue);
    expect(applied, ['reload']);
    expect(silo.calls.where((c) => c.startsWith('POST')), hasLength(1));
  });

  test('no match leaves the track as it is', () async {
    final applied = <String>[];
    final controller = _controller(
      _Silo([_state(), _state(status: 'no_match')],
          started: _state(status: 'pending', phase: 'queued')),
      applied,
    );

    await controller.load();
    await controller.sync();

    expect(controller.outcome, SubtitleSyncOutcome.noMatch);
    expect(applied, isEmpty);
  });

  test('a job already running when the panel opens is followed', () async {
    final applied = <String>[];
    final controller = _controller(
      _Silo([
        _state(status: 'running', phase: 'analyzing'),
        _state(offsetMs: -800, status: 'synced'),
      ]),
      applied,
    );

    await controller.load();
    expect(controller.jobActive, isTrue);
    expect(controller.canSync, isFalse);
    await controller.done;

    expect(controller.outcome, SubtitleSyncOutcome.synced);
    expect(applied, ['reload']);
  });

  test('a reset puts the original timing back and reloads the track',
      () async {
    final applied = <String>[];
    final silo = _Silo([_state(offsetMs: 1200, status: 'synced')]);
    final controller = _controller(silo, applied);

    await controller.load();
    // An earlier sync's result is shown while it still applies.
    expect(controller.outcome, SubtitleSyncOutcome.synced);
    expect(controller.canReset, isTrue);
    await controller.reset();

    expect(controller.state?.timing.isOriginal, isTrue);
    expect(controller.outcome, SubtitleSyncOutcome.reset);
    expect(applied, ['reload']);
    expect(silo.calls.last, 'PUT $_path/timing');
  });

  test('a sync is under way from the press, before Silo answers', () async {
    final applied = <String>[];
    final controller = _controller(
      _Silo([_state(), _state(offsetMs: 500, status: 'synced')],
          started: _state(status: 'pending', phase: 'queued')),
      applied,
    );
    await controller.load();

    final run = controller.sync();
    // The panel may close now; the caller still sees it running.
    expect(controller.inProgress, isTrue);
    expect(controller.done, isNotNull);
    await run;

    expect(controller.inProgress, isFalse);
    expect(applied, ['reload']);
  });

  test('a job given up on shows the error and can be synced again',
      () async {
    final controller = _controller(
      _Silo(
        [_state(status: 'running', phase: 'analyzing')],
        started: _state(status: 'running', phase: 'analyzing'),
        failAfter: 1,
      ),
      [],
    );
    await controller.load();
    await controller.done;

    expect(controller.error, isNotNull);
    expect(controller.following, isFalse);
    expect(controller.canSync, isTrue);
  });

  test('stops following once the file stopped playing', () async {
    final applied = <String>[];
    var playing = true;
    final silo = _Silo([_state(status: 'running', phase: 'analyzing')]);
    final controller = _controller(silo, applied, keepGoing: () => playing);
    await controller.load();
    playing = false;
    await controller.done;

    expect(controller.following, isFalse);
    expect(applied, isEmpty);
    expect(silo.calls, hasLength(1));
  });

  test('a job running past the time limit says so', () async {
    final controller = _controller(
      _Silo([_state(status: 'running', phase: 'analyzing')]),
      [],
      maxWait: Duration.zero,
    );
    await controller.load();
    await controller.done;

    expect(controller.error, isNotNull);
    expect(controller.canSync, isTrue);
    expect(controller.done, isNull);
  });

  test('a failed read leaves Sync pressable', () async {
    final controller = _controller(
      _Silo([_state()], started: _state(status: 'no_match'), failAfter: 0),
      [],
    );
    await controller.load();
    expect(controller.error, isNotNull);
    expect(controller.canSync, isTrue);
    await controller.sync();
    expect(controller.outcome, SubtitleSyncOutcome.noMatch);
  });

  test('one note per run, and disposable once the last holder lets go',
      () async {
    final controller = _controller(
      _Silo([_state(), _state(status: 'already_synced')],
          started: _state(status: 'pending', phase: 'queued')),
      [],
    );
    controller
      ..retain()
      ..retain();
    await controller.load();
    await controller.sync();

    expect(controller.claimNote(), isTrue);
    expect(controller.claimNote(), isFalse);
    expect(controller.release(), isFalse);
    expect(controller.release(), isTrue);
    controller.dispose();
  });

  testWidgets('the panel shows the result, and Sync keeps focus while a '
      'job runs', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    Future<SubtitleSyncController> show(Map<String, dynamic> state) async {
      final controller = _controller(_Silo([state]), []);
      await tester.runAsync(controller.load);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SubtitleSyncPanel(
              controller: controller,
              trackLabel: 'English',
            ),
          ),
        ),
      );
      await tester.pump();
      return controller;
    }

    bool syncFocused() =>
        Focus.of(tester.element(find.text(l10n.subtitleSyncAction))).hasFocus;

    final synced = await show(_state(offsetMs: -338, status: 'synced'));
    expect(find.text('-338 ms'), findsOneWidget);
    expect(find.text(l10n.subtitleSyncSynced('-338 ms')), findsOneWidget);
    expect(find.text(l10n.subtitleSyncReset), findsOneWidget);
    synced.dispose();

    // A remote's focus stays on Sync while it can't be pressed.
    final running = await show(_state(status: 'running', phase: 'analyzing'));
    expect(running.canSync, isFalse);
    expect(find.textContaining(l10n.subtitleSyncAnalyzing), findsOneWidget);
    expect(syncFocused(), isTrue);
    running.dispose();
  });
}
