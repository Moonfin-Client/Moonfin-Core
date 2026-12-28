import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:playback_core/playback_core.dart';

import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../media_kit_player_backend.dart';
import '../mpv_client_certificate.dart';
import '../mpv_player_registry.dart';

enum MultiviewPlayerEvent {
  /// The picture moved on.
  progress,

  /// The stream couldn't be opened, or it ended. A live channel has no end,
  /// so both mean it's gone.
  failed,
}

/// The player behind one multiview tile. It starts silent and stays silent
/// until [setVolume] raises it.
abstract class MultiviewPlayer {
  Stream<MultiviewPlayerEvent> get events;

  Duration get position;

  Future<void> open(StreamResolutionResult resolution);

  /// From 0, which is silent, to 100 or the platform's boost limit.
  Future<void> setVolume(double volume);

  /// Closes the stream and keeps the player for the next one.
  Future<void> stop();

  Future<void> dispose();

  Widget buildView();
}

class MpvMultiviewPlayer implements MultiviewPlayer {
  /// Tests pass their own [player], since a real one needs libmpv.
  MpvMultiviewPlayer(UserPreferences prefs, {@visibleForTesting Player? player})
    : _player =
          player ??
          MpvPlayerRegistry.instance.create(
            configuration: const PlayerConfiguration(libass: false),
          ) {
    _controller = VideoController(
      _player,
      configuration: VideoControllerConfiguration(
        hwdec: MediaKitPlayerBackend.controllerHwdec(
          prefs.get(UserPreferences.hardwareDecoding),
        ),
      ),
    );
    unawaited(_player.setPlaylistMode(PlaylistMode.none));
    _ready = _configure();
    _subs = [
      picturePositions(_player.stream.position).listen((_) => _emit(.progress)),
      _player.stream.completed.listen((completed) {
        if (completed) _emit(.failed);
      }),
      _player.stream.error.listen((message) {
        // mpv reports plenty it plays through. The text holds the stream's
        // URL, so it must not reach the log.
        if (message.startsWith('Failed to open')) _emit(.failed);
      }),
    ];
  }

  /// Per tile, where the main player takes 256MiB on desktop. Four of those
  /// would hold a gigabyte, and a live stream has little to read ahead.
  static const _demuxerBytes = '32MiB';
  static const _demuxerBackBytes = '8MiB';

  final Player _player;
  late final VideoController _controller;
  late final Future<void> _ready;
  late final List<StreamSubscription<void>> _subs;
  final _events = StreamController<MultiviewPlayerEvent>.broadcast();

  /// False while nothing should be playing, so what a closing stream still
  /// reports isn't taken for the next one's.
  bool _open = false;

  /// Goes up with every open, stop and dispose, so an open still preparing
  /// can tell that it's no longer wanted.
  int _request = 0;

  /// The certificate setup of the latest open. The next one waits for it, so
  /// it can't put an earlier host's certificate back.
  Future<void> _certificate = Future<void>.value();

  /// The positions that show the picture moved. Opening a stream reports zero
  /// before there is one, and mpv takes its position from the video for as
  /// long as there is any, so one that stands still means a frozen picture.
  @visibleForTesting
  static Stream<Duration> picturePositions(Stream<Duration> positions) =>
      positions.where((position) => position != Duration.zero).distinct();

  @override
  Stream<MultiviewPlayerEvent> get events => _events.stream;

  @override
  Duration get position => _player.state.position;

  void _emit(MultiviewPlayerEvent event) {
    if (_open && !_events.isClosed) _events.add(event);
  }

  Future<void> _configure() async {
    await _set('mute', 'yes');
    for (final MapEntry(:key, :value)
        in MediaKitPlayerBackend.mpvNetworkOptions.entries) {
      await _set(key, value);
    }
    await _set('demuxer-max-bytes', _demuxerBytes);
    await _set('demuxer-max-back-bytes', _demuxerBackBytes);
    await _set('sid', 'no');
    await _set(
      'volume-max',
      MediaKitPlayerBackend.maxVolume.toStringAsFixed(0),
    );
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      await _set('ao', 'audiotrack');
    }
  }

  Future<void> _set(String key, String value) async {
    final platform = _player.platform;
    if (platform is! NativePlayer) return;
    try {
      // NativePlayer's web stub has no setProperty, so the web build needs
      // dynamic here.
      final dynamic native = platform;
      await native.setProperty(key, value);
    } catch (_) {}
  }

  @override
  Future<void> open(StreamResolutionResult resolution) async {
    final request = ++_request;
    await _ready;
    final earlier = _certificate;
    final certificate = earlier.then((_) async {
      if (request != _request) return;
      await applyMpvClientCertificate(_player, resolution.streamUrl);
    });
    _certificate = certificate.catchError((_) {});
    await certificate;
    if (request != _request) return;
    _open = true;
    final headers = resolution.requestHeaders;
    await _player.open(
      headers.isEmpty
          ? Media(resolution.streamUrl)
          : Media(resolution.streamUrl, httpHeaders: headers),
    );
  }

  @override
  Future<void> setVolume(double volume) async {
    await _ready;
    if (volume <= 0) {
      await _set('mute', 'yes');
      return;
    }
    await _player.setVolume(volume);
    await _set('mute', 'no');
  }

  @override
  Future<void> stop() {
    _request++;
    _open = false;
    return _player.stop();
  }

  @override
  Future<void> dispose() async {
    _request++;
    _open = false;
    for (final sub in _subs) {
      await sub.cancel();
    }
    await _events.close();
    await MpvPlayerRegistry.instance.dispose(_player);
  }

  @override
  Widget buildView() => Video(
    controller: _controller,
    wakelock: false,
    controls: NoVideoControls,
    fit: BoxFit.contain,
    fill: const Color(0xFF000000),
    pauseUponEnteringBackgroundMode: false,
    subtitleViewConfiguration: const SubtitleViewConfiguration(visible: false),
  );
}
