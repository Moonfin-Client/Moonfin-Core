import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/playback/local_aware_player_service.dart';

class _Server extends Fake implements PlayerService {
  _Server(this.events, {this.fail = false});

  final List<String> events;
  final bool fail;

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    events.add('reported');
    if (fail) throw StateError('server down');
  }
}

class _Offline extends Fake implements OfflineRepository {
  _Offline(this.events);

  final List<String> events;

  @override
  Future<void> updatePlaybackPosition(String itemId, int positionTicks) async {
    events.add('recorded');
  }
}

DioException _failure({DioExceptionType? type, int? status}) => DioException(
  requestOptions: RequestOptions(),
  type: type ?? DioExceptionType.badResponse,
  response: status == null
      ? null
      : Response(requestOptions: RequestOptions(), statusCode: status),
);

/// A server that can't be reached until [answers].
class _LostServer extends Fake implements PlayerService {
  final events = <String>[];
  bool answers = false;
  void Function()? whileLost;
  DioException failure = _failure(type: DioExceptionType.connectionError);

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async => events.add('start ${mediaItem['Id']}');

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    if (!answers) {
      events.add('lost');
      whileLost?.call();
      throw failure;
    }
    events.add(
      'stop ${mediaItem['Id']} at ${position.inSeconds}s'
      '${releaseLiveStream ? ' with its stream' : ''}',
    );
  }
}

StreamResolutionResult _resolution({required bool local}) =>
    StreamResolutionResult(
      streamUrl: local
          ? 'file:///downloads/episode.mkv'
          : 'http://server.test/stream',
      mediaSourceId: 'source-1',
      playMethod: StreamPlayMethod.directPlay,
      isLocalMedia: local,
    );

void main() {
  const item = {'Id': 'episode-1'};
  late List<String> events;

  setUp(() => events = []);

  LocalAwarePlayerService service({bool reachable = true, bool fail = false}) =>
      LocalAwarePlayerService(
        _Server(events, fail: fail),
        _Offline(events),
        canReachServer: () => reachable,
        userId: () => 'viewer',
        onStopped: (stopped, resolution, position) => events.add(
          'stopped ${stopped['Id']}'
          '${resolution.isLocalMedia ? ' from its download' : ''}'
          ' at ${position.inSeconds}s',
        ),
      );

  test('a streamed stop is reported before anything hears of it', () async {
    await service().onPlaybackStop(
      item,
      _resolution(local: false),
      Duration.zero,
    );

    expect(events, ['reported', 'stopped episode-1 at 0s']);
  });

  test('a downloaded stop is recorded and reported first', () async {
    await service().onPlaybackStop(
      item,
      _resolution(local: true),
      const Duration(minutes: 40),
    );

    expect(events, [
      'recorded',
      'reported',
      'stopped episode-1 from its download at 2400s',
    ]);
  });

  test('a downloaded stop offline still tells the listener', () async {
    await service(reachable: false).onPlaybackStop(
      item,
      _resolution(local: true),
      const Duration(minutes: 40),
    );

    expect(events, [
      'recorded',
      'stopped episode-1 from its download at 2400s',
    ]);
  });

  test('a downloaded stop at 0:00 keeps the recorded position', () async {
    await service().onPlaybackStop(
      item,
      _resolution(local: true),
      Duration.zero,
    );

    expect(events, ['reported', 'stopped episode-1 from its download at 0s']);
  });

  test('a failed streamed report still tells the listener', () async {
    await expectLater(
      service(fail: true).onPlaybackStop(
        item,
        _resolution(local: false),
        Duration.zero,
      ),
      throwsStateError,
    );

    expect(events, ['reported', 'stopped episode-1 at 0s']);
  });

  group('a stop the server never got', () {
    late _LostServer server;
    late LocalAwarePlayerService lost;
    late String userId;

    setUp(() {
      server = _LostServer();
      userId = 'viewer';
      lost = LocalAwarePlayerService(
        server,
        _Offline([]),
        canReachServer: () => true,
        userId: () => userId,
      );
    });

    void stop(FakeAsync async) {
      lost
          .onPlaybackStop(
            item,
            _resolution(local: false),
            const Duration(seconds: 994),
          )
          .ignore();
      async.flushMicrotasks();
      expect(server.events, ['lost']);
      server.events.clear();
    }

    for (final (name, failure) in [
      ('out of reach', _failure(type: DioExceptionType.connectionError)),
      ('cut off mid-answer', _failure(type: DioExceptionType.unknown)),
      ('starting behind a proxy', _failure(status: 503)),
    ]) {
      test('is sent again once the server answers, only once, $name', () {
        fakeAsync((async) {
          server.failure = failure;
          stop(async);
          async.elapse(const Duration(seconds: 25));
          expect(server.events, ['lost', 'lost']);
          server
            ..events.clear()
            ..answers = true;
          async.elapse(const Duration(minutes: 30));
          expect(server.events, ['stop episode-1 at 994s']);
        });
      });
    }

    test("isn't sent again when the server turned it down", () {
      fakeAsync((async) {
        server.failure = _failure(status: 401);
        stop(async);
        async.elapse(const Duration(minutes: 30));
        expect(server.events, isEmpty);
      });
    });

    test("isn't sent once someone else is signed in", () {
      fakeAsync((async) {
        stop(async);
        userId = 'someone else';
        server.answers = true;
        async.elapse(const Duration(minutes: 30));
        expect(server.events, isEmpty);
      });
    });

    test("isn't sent when someone else signed in during the first try", () {
      fakeAsync((async) {
        server.whileLost = () => userId = 'someone else';
        stop(async);
        server.answers = true;
        async.elapse(const Duration(minutes: 30));
        expect(server.events, isEmpty);
      });
    });

    test('is dropped when the same item plays again', () {
      fakeAsync((async) {
        stop(async);
        server.answers = true;
        lost.onPlaybackStart(item, _resolution(local: false));
        async.elapse(const Duration(minutes: 30));
        expect(server.events, ['start episode-1']);
      });
    });

    test('goes out ahead of the next item', () {
      fakeAsync((async) {
        stop(async);
        server.answers = true;
        lost.onPlaybackStart(const {
          'Id': 'episode-2',
        }, _resolution(local: false));
        async.elapse(const Duration(minutes: 30));
        expect(server.events, ['stop episode-1 at 994s', 'start episode-2']);
      });
    });

    test('is let go of after ten minutes', () {
      fakeAsync((async) {
        stop(async);
        async.elapse(const Duration(minutes: 11));
        server
          ..events.clear()
          ..answers = true;
        async.elapse(const Duration(hours: 1));
        expect(server.events, isEmpty);
      });
    });
  });
}
