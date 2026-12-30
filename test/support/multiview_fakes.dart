import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart' show Fake;
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/playback/multiview/multiview_controller.dart';
import 'package:moonfin/playback/multiview/multiview_player.dart';
import 'package:playback_core/playback_core.dart';

GuideChannel channel(String id) => GuideChannel(
  id: id,
  name: 'Channel $id',
  rawData: {'Id': id, 'Type': 'TvChannel'},
);

/// A server with a fixed number of tuners that keeps count of its streams,
/// so a leak or a release too many shows up as it would on a real one.
class FakeTvServer extends Fake implements MediaStreamResolver, PlayerService {
  FakeTvServer({this.tuners = 4});

  final int tuners;
  String address = 'http://server';

  /// Shared by every multiview on this server, as the app's own is.
  final tunerUse = MultiviewTuners();
  final log = <String>[];
  final busy = <String>{};

  /// How often each stream was given back.
  final releases = <String, int>{};
  final failing = <String>{};
  final directPlayAsked = <String, List<bool>>{};
  final bitrateAsked = <String, int?>{};
  StreamPlayMethod method = StreamPlayMethod.directStream;
  bool transcodes = true;

  /// Where streams are read from: the channel's own address, unless a test has
  /// the server pass them on.
  String streamHost = 'http://channel';

  /// Holds a channel's tune until completed, for closing a tile meanwhile.
  final holds = <String, Completer<void>>{};

  /// How long a tuner stays busy after its stream was given back.
  Duration tunerDelay = Duration.zero;

  /// Holds every report of a kind until completed.
  Completer<void>? startHold;
  Completer<void>? progressHold;
  Completer<void>? stopHold;
  Completer<void>? closeHold;
  Completer<void>? encoderHold;
  bool stopFails = false;
  var _opened = 0;

  List<String> get openedChannels => [
    for (final line in log)
      if (line.startsWith('open ')) line.split(' ')[1].split('#').first,
  ];

  void _release(String id) {
    log.add('release $id');
    releases.update(id, (count) => count + 1, ifAbsent: () => 1);
    if (tunerDelay == Duration.zero) {
      busy.remove(id);
    } else {
      Timer(tunerDelay, () => busy.remove(id));
    }
  }

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    final channelId = mediaItem.id as String;
    (directPlayAsked[channelId] ??= []).add(enableDirectPlay);
    bitrateAsked[channelId] = maxStreamingBitrate;
    if (failing.contains(channelId)) throw StateError('no such channel');
    if (busy.length >= tuners) {
      log.add('refused $channelId');
      throw StateError('simultaneous stream limit has been reached');
    }
    final id = '$channelId#${++_opened}';
    log.add('open $id');
    busy.add(id);
    await holds[channelId]?.future;
    return StreamResolutionResult(
      streamUrl: '$streamHost/$id',
      mediaSourceId: channelId,
      liveStreamId: id,
      playSessionId: 'session-$id',
      playMethod: enableDirectStream || !transcodes
          ? method
          : StreamPlayMethod.transcode,
    );
  }

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    await startHold?.future;
    log.add('start ${resolution.liveStreamId}');
  }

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
    await progressHold?.future;
    log.add('progress ${resolution.liveStreamId}');
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    log.add('stop ${resolution.liveStreamId}');
    // As slow as a server that has to wait for its encoder.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await stopHold?.future;
    if (releaseLiveStream) _release(resolution.liveStreamId!);
    if (stopFails) throw StateError('stop refused');
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    await closeHold?.future;
    _release(liveStreamId);
  }

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    log.add('encoder ${resolution.liveStreamId}');
    await encoderHold?.future;
  }
}

class FakeMultiviewPlayer implements MultiviewPlayer {
  final _events = StreamController<MultiviewPlayerEvent>.broadcast(sync: true);
  double volume = 0;
  String? url;
  var opens = 0;
  var disposals = 0;

  /// Channels start on their own unless a test wants to say when.
  bool autoStart = true;

  /// Hold every open or stop until completed.
  Completer<void>? openHold;
  Completer<void>? stopHold;

  void emit(MultiviewPlayerEvent event) => _events.add(event);

  @override
  Stream<MultiviewPlayerEvent> get events => _events.stream;

  @override
  Duration get position => const Duration(seconds: 3);

  @override
  Future<void> open(StreamResolutionResult resolution) async {
    opens++;
    url = resolution.streamUrl;
    await openHold?.future;
    if (autoStart) emit(MultiviewPlayerEvent.progress);
  }

  @override
  Future<void> setVolume(double volume) async => this.volume = volume;

  @override
  Future<void> stop() async {
    await stopHold?.future;
    url = null;
  }

  @override
  Future<void> dispose() async {
    disposals++;
    unawaited(_events.close());
  }

  @override
  Widget buildView() => const SizedBox.expand();
}

class MultiviewHarness {
  MultiviewHarness({
    int tuners = 4,
    this.directPlay = true,
    FakeTvServer? server,
    PlaybackArbiter? arbiter,
  }) : server = server ?? FakeTvServer(tuners: tuners),
       arbiter = arbiter ?? PlaybackArbiter() {
    server = this.server;
    controller = LiveTvMultiviewController(
      streams: MultiviewStreams(
        resolver: server,
        service: server,
        serverId: server.address,
        deviceProfile: ({required forceTranscode}) => {},
        directPlayEnabled: () => directPlay,
      ),
      createPlayer: () {
        final player = FakeMultiviewPlayer()..autoStart = autoStart;
        players.add(player);
        return player;
      },
      arbiter: this.arbiter,
      log: messages.add,
      tuners: server.tunerUse,
    );
  }

  final FakeTvServer server;
  final bool directPlay;
  final PlaybackArbiter arbiter;
  final players = <FakeMultiviewPlayer>[];
  final messages = <String>[];
  bool autoStart = true;
  late final LiveTvMultiviewController controller;

  List<FakeMultiviewPlayer> get audible => [
    for (final player in players)
      if (player.volume > 0) player,
  ];

  FakeMultiviewPlayer playerOf(int index) =>
      controller.tiles[index].player as FakeMultiviewPlayer;
}
