import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/cast_session_reporter.dart';
import 'package:playback_core/playback_core.dart';

/// Records what the reporter tells the server.
class _Service extends PlayerService {
  final calls = <String>[];

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {}

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {
    onProgress?.call(resolution);
    calls.add(
      'progress ${(mediaItem as AggregatedItem).id} ${position.inSeconds}'
      '${isPaused ? ' paused' : ''}',
    );
  }

  void Function(StreamResolutionResult)? onProgress;

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    calls.add('stop ${(mediaItem as AggregatedItem).id} ${position.inSeconds}');
    await stopGate?.future;
  }

  /// Holds each Stop request until completed.
  Completer<void>? stopGate;

  @override
  void dispose() {}
}

final _film = AggregatedItem(
  id: 'movie-imdb-tt0295701',
  serverId: 's',
  rawData: const {'Id': 'movie-imdb-tt0295701', 'Type': 'Movie'},
);

/// A remux cut at 9:53 for a resume.
const _resolution = StreamResolutionResult(
  streamUrl: 'https://silo.example/api/v2/stream/s?token=t',
  mediaSourceId: '4598',
  playSessionId: 's',
  playMethod: StreamPlayMethod.directStream,
  timelineOffset: Duration(minutes: 9, seconds: 53),
);

void main() {
  late _Service service;
  late CastReceiverState receiver;
  late CastSessionReporter reporter;

  setUp(() {
    service = _Service();
    receiver = (active: true, itemId: _film.id, state: null, positionTicks: 0);
    reporter = CastSessionReporter(
      read: () => receiver,
      interval: const Duration(hours: 1),
    );
  });

  Future<void> begin() =>
      reporter.begin(service: service, item: _film, resolution: _resolution);

  test('the receiver\'s position on the film\'s timeline, paused or not',
      () async {
    await begin();
    // Nothing heard from the receiver yet: kept alive at the start.
    await reporter.tick();
    expect(service.calls, ['progress ${_film.id} 593']);
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 70 * 10000000,
    );
    await reporter.tick();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'paused',
      positionTicks: 80 * 10000000,
    );
    await reporter.tick();
    expect(service.calls.skip(1), [
      'progress ${_film.id} 663',
      'progress ${_film.id} 673 paused',
    ]);
  });

  test('a receiver on the film\'s timeline gets no second offset', () async {
    await reporter.begin(
      service: service,
      item: _film,
      resolution: _resolution,
      positionsOnMediaTimeline: true,
    );
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 663 * 10000000,
    );
    await reporter.tick();
    expect(service.calls, ['progress ${_film.id} 663']);
  });

  // A DLNA seek on a remux replaces the stream in the same session.
  test('follows a replaced stream, through the idle while it loads', () async {
    var current = _resolution;
    var replacing = false;
    await reporter.begin(
      service: service,
      item: _film,
      resolution: _resolution,
      currentResolution: () => current,
      replacing: () => replacing,
      positionsOnMediaTimeline: true,
    );
    final reported = <StreamResolutionResult>[];
    service.onProgress = reported.add;
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 600 * 10000000,
    );
    await reporter.tick();
    current = const StreamResolutionResult(
      streamUrl: 'https://silo.example/api/v2/stream/s?seek=1800',
      mediaSourceId: '4598',
      playSessionId: 's',
      playMethod: StreamPlayMethod.directStream,
      timelineOffset: Duration(minutes: 30),
    );
    replacing = true;
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'idle',
      positionTicks: 1800 * 10000000,
    );
    await reporter.tick();
    expect(reporter.reporting, isTrue);
    expect(reported, [_resolution, current]);
    expect(service.calls.last, 'progress ${_film.id} 1800');
    // A stream that never plays: idle ends the cast once it isn't loading.
    replacing = false;
    await reporter.tick();
    expect(reporter.reporting, isFalse);
    expect(service.calls.last, 'stop ${_film.id} 1800');
  });

  test('a stop right after a seek saves where the seek went', () async {
    var current = _resolution;
    await reporter.begin(
      service: service,
      item: _film,
      resolution: _resolution,
      currentResolution: () => current,
      positionsOnMediaTimeline: true,
    );
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 600 * 10000000,
    );
    await reporter.tick();
    current = const StreamResolutionResult(
      streamUrl: 'https://silo.example/api/v2/stream/s?seek=1800',
      mediaSourceId: '4598',
      playSessionId: 's',
      playMethod: StreamPlayMethod.directStream,
      timelineOffset: Duration(minutes: 30),
      seeksThroughServer: true,
    );
    await reporter.end();
    expect(service.calls.last, 'stop ${_film.id} 1800');
  });

  // Bug #81: a resumed cast stopped before the receiver played reported
  // the stream's start, and Silo saved that over the resume point.
  test('a resumed cast stopped before it plays keeps the resume point',
      () async {
    const fromStart = StreamResolutionResult(
      streamUrl: 'https://silo.example/api/v2/stream/s?token=t',
      mediaSourceId: '4598',
      playSessionId: 's',
      playMethod: StreamPlayMethod.directPlay,
    );
    await reporter.begin(
      service: service,
      item: _film,
      resolution: fromStart,
      startPosition: const Duration(minutes: 42),
    );
    // Loading, then buffering at 0 while it seeks to the start.
    await reporter.tick();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'buffering',
      positionTicks: 0,
    );
    await reporter.tick();
    await reporter.end();
    expect(service.calls, [
      'progress ${_film.id} 2520',
      'progress ${_film.id} 2520',
      'stop ${_film.id} 2520',
    ]);
  });

  test('once the receiver plays, its position stands, before the start too',
      () async {
    const fromStart = StreamResolutionResult(
      streamUrl: 'https://silo.example/api/v2/stream/s?token=t',
      mediaSourceId: '4598',
      playSessionId: 's',
      playMethod: StreamPlayMethod.directPlay,
    );
    await reporter.begin(
      service: service,
      item: _film,
      resolution: fromStart,
      startPosition: const Duration(minutes: 42),
    );
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'paused',
      positionTicks: 2530 * 10000000,
    );
    await reporter.tick();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 60 * 10000000,
    );
    await reporter.tick();
    await reporter.end();
    expect(service.calls, [
      'progress ${_film.id} 2530 paused',
      'progress ${_film.id} 60',
      'stop ${_film.id} 60',
    ]);
  });

  test('a seek while paused stands, though the receiver was never seen '
      'playing', () async {
    const fromStart = StreamResolutionResult(
      streamUrl: 'https://silo.example/api/v2/stream/s?token=t',
      mediaSourceId: '4598',
      playSessionId: 's',
      playMethod: StreamPlayMethod.directPlay,
    );
    await reporter.begin(
      service: service,
      item: _film,
      resolution: fromStart,
      startPosition: const Duration(minutes: 42),
    );
    reporter.seeked();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'paused',
      positionTicks: 600 * 10000000,
    );
    await reporter.tick();
    await reporter.end();
    expect(service.calls.last, 'stop ${_film.id} 600');
  });

  test('a seek before the receiver played doesn\'t make idle end the cast',
      () async {
    await begin();
    reporter.seeked();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'idle',
      positionTicks: 0,
    );
    await reporter.tick();
    expect(reporter.reporting, isTrue);
  });

  test('a seek while the last cast\'s Stop is sent stands', () async {
    await begin();
    service.stopGate = Completer<void>();
    final next = reporter.begin(
      service: service,
      item: _film,
      resolution: _resolution,
      startPosition: const Duration(minutes: 42),
    );
    reporter.seeked();
    service.stopGate!.complete();
    await next;
    // Paused at the stream's start, before the 42 minutes it was cast at.
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'paused',
      positionTicks: 0,
    );
    await reporter.tick();
    await reporter.end();
    expect(service.calls.last, 'stop ${_film.id} 593');
  });

  test('stops when the cast ends, at the last position', () async {
    await begin();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 10 * 10000000,
    );
    await reporter.tick();
    receiver = (active: false, itemId: null, state: null, positionTicks: 0);
    await reporter.tick();
    expect(service.calls.last, 'stop ${_film.id} 603');
    expect(reporter.reporting, isFalse);
    // Nothing more after the stop.
    await reporter.tick();
    expect(service.calls, hasLength(2));
  });

  test('stops when the receiver goes idle after playing, or plays another '
      'item', () async {
    await begin();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'idle',
      positionTicks: 0,
    );
    // Idle before it played: still loading.
    await reporter.tick();
    expect(reporter.reporting, isTrue);
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'playing',
      positionTicks: 0,
    );
    await reporter.tick();
    receiver = (
      active: true,
      itemId: _film.id,
      state: 'idle',
      positionTicks: 0,
    );
    await reporter.tick();
    expect(reporter.reporting, isFalse);

    await begin();
    receiver = (
      active: true,
      itemId: 'episode-other',
      state: 'playing',
      positionTicks: 0,
    );
    await reporter.tick();
    expect(reporter.reporting, isFalse);
    expect(service.calls.where((c) => c.startsWith('stop')), hasLength(2));
  });

  test('a new cast stops the one before', () async {
    await begin();
    await begin();
    expect(service.calls, ['stop ${_film.id} 593']);
  });

  test('a cast begun while the last Stop is sent is not replaced by one '
      'begun before it', () async {
    final episode = AggregatedItem(
      id: 'episode-1',
      serverId: 's',
      rawData: const {'Id': 'episode-1', 'Type': 'Episode'},
    );
    await begin();
    service.stopGate = Completer<void>();
    final older = begin();
    final newer = reporter.begin(
      service: service,
      item: episode,
      resolution: _resolution,
    );
    await newer;
    service.stopGate!.complete();
    await older;
    receiver = (
      active: true,
      itemId: episode.id,
      state: 'playing',
      positionTicks: 0,
    );
    await reporter.tick();
    expect(service.calls.last, startsWith('progress ${episode.id}'));
  });

  test('a cast stopped while its reporter begins isn\'t reported', () async {
    await begin();
    service.stopGate = Completer<void>();
    final next = begin();
    final stop = reporter.end();
    service.stopGate!.complete();
    await next;
    await stop;
    expect(reporter.reporting, isFalse);
  });
}
