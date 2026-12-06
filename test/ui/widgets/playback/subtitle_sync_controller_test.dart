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
  _Silo(this.reads, {this.started});

  final List<Map<String, dynamic>> reads;
  final Map<String, dynamic>? started;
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

SubtitleSyncController _controller(_Silo silo, List<String> applied) {
  final dio = Dio(BaseOptions(baseUrl: 'https://silo.example'))
    ..httpClientAdapter = silo;
  return SubtitleSyncController(
    api: SiloSubtitleSyncApi(dio),
    fileId: '4598',
    syncKey: 'stored-17',
    onApplied: () async => applied.add('reload'),
    pollInterval: Duration.zero,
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
    await controller.following;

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
