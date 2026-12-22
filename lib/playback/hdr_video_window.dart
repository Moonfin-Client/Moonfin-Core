import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../util/platform_detection.dart';
import 'hdr_composition.dart';

/// Dart side of `windows/runner/hdr_video_window.cpp`: the window HDR video is
/// drawn in, which the players share.
///
/// The runner owns nothing but the window's lifetime and geometry. The player
/// that's handed the HWND makes its own D3D11 swapchain on it.
///
/// On Linux, where only mpv uses it, the window is media_kit_video's surface
/// output instead: a Wayland subsurface below the Flutter view, tagged for the
/// compositor's preferred description, that mpv's render context draws into in
/// place of the texture. [bindSurface] hands it the controller, and [handle] is
/// only a token there.
class HdrVideoWindow {
  HdrVideoWindow() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'monitorChanged') {
        onMonitorChanged?.call();
      }
    });
  }

  static const MethodChannel _channel = MethodChannel('moonfin/hdr_video');

  /// Fired by the runner when the window crosses onto another monitor.
  ///
  /// mpv negotiates its swapchain colorspace once, at creation, against the
  /// display it is created on - so a window dragged from an SDR screen to an
  /// HDR one keeps outputting SDR until the renderer is recreated. The
  /// backend hooks this to cycle the renderer.
  void Function()? onMonitorChanged;

  int? _handle;
  Rect? _geometry;
  bool _visible = false;
  bool _unavailable = false;

  /// Linux only: the controller whose surface output this window stands for.
  VideoController? _surface;

  /// Linux only: gives the window the controller it moves the video for.
  void bindSurface(VideoController controller) => _surface = controller;

  /// Linux only: the view showing the video on the texture, and where.
  Object? _textureView;
  Rect? _textureRect;

  /// Linux only: [view] shows the video on the texture at [rect].
  void textureShown(Object view, Rect rect) {
    _textureView = view;
    _textureRect = rect;
  }

  /// Linux only: [view] no longer shows the texture.
  void textureGone(Object view) {
    if (!identical(_textureView, view)) return;
    _textureView = null;
    _textureRect = null;
  }

  /// The HWND, once created. Null until [create] succeeds.
  int? get handle => _handle;

  /// The player with its picture in the window, or null.
  Object? _player;

  /// Whether a player other than [player] has the window.
  bool isTakenFrom(Object player) =>
      _player != null && !identical(_player, player);

  /// Lets another player have the window, which stays up.
  void leave(Object player) {
    if (identical(_player, player)) _player = null;
  }

  /// Creates the window for [player] and returns its HWND, or null if it
  /// couldn't be created or another player has it. Asking again returns the
  /// same handle.
  Future<int?> create(Object player) async {
    if (isTakenFrom(player)) return null;
    _player = player;
    final handle = await _create();
    if (handle == null) leave(player);
    return handle;
  }

  Future<int?> _create() async {
    if (_handle != null) return _handle;
    if (_unavailable) return null;
    if (PlatformDetection.isLinux) {
      // The surface comes up with [attach]; this only checks it can.
      if (_surface == null) return null;
      if (!await VideoController.surfaceOutputSupported()) {
        _unavailable = true;
        return null;
      }
      return _handle = 1;
    }
    try {
      // The arrangement rides along; MOONFIN_HDR_DWM is parsed once, in
      // hdr_composition_io.dart.
      final handle = await _channel.invokeMethod<int>('create', {
        'dwmMode': HdrComposition.dwmMode,
      });
      if (handle == null || handle == 0) return null;
      _handle = handle;
      return handle;
    } on MissingPluginException {
      // Not a Windows build, or the runner predates the channel.
      _unavailable = true;
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Whether HDR can reach the screen through the window. On Linux, whether
  /// the compositor takes PQ; the Windows window always can.
  Future<bool> carriesHdr() async {
    if (!PlatformDetection.isLinux) return true;
    return VideoController.surfaceOutputHdrSupported();
  }

  /// Linux only: moves the video onto the surface. Answers once the surface
  /// has a frame, so the texture is never left blank; false leaves it on the
  /// texture.
  Future<bool> attach() async {
    final surface = _surface;
    if (_handle == null || surface == null) return false;
    // A surface with no size, or hidden, has no frame to wait for: the switch
    // would answer at once, and nothing would show until the presenter
    // claims a rect. Claimed first for the view showing the texture, it
    // answers after a frame, with the backdrop already out of the way.
    final view = _textureView;
    final rect = _textureRect;
    if (view != null && rect != null) await claim(view, rect);
    var ok = false;
    try {
      ok = await surface.setSurfaceOutput(true);
    } on PlatformException {
      ok = false;
    }
    if (!ok && view != null) await release(view);
    return ok;
  }

  /// Linux only: moves the video back onto the texture. Answers once the
  /// texture has a frame and the surface is gone.
  Future<void> detach() async {
    try {
      await _surface?.setSurfaceOutput(false);
    } on PlatformException {
      // The surface goes with the controller either way.
    }
  }

  /// Linux only: has media_kit set mpv's target-* options for the surface
  /// again, after a custom mpv.conf was applied over them.
  Future<void> retarget() async {
    if (_handle == null) return;
    try {
      await _surface?.retargetSurface();
    } on PlatformException {
      // Nothing is on the surface any more.
    }
  }

  /// Moves the window to [rect], in physical pixels relative to the top-level
  /// window's client area.
  Future<void> setGeometry(Rect rect) async {
    if (_handle == null) return;
    if (_geometry == rect) return;
    _geometry = rect;
    try {
      if (PlatformDetection.isLinux) {
        await _surface?.setSurfaceGeometry(rect);
        return;
      }
      await _channel.invokeMethod<void>('setGeometry', {
        'x': rect.left.round(),
        'y': rect.top.round(),
        'width': rect.width.round(),
        'height': rect.height.round(),
      });
    } on PlatformException {
      // Geometry is pushed again on the next layout, so a dropped update
      // corrects itself.
    }
  }

  Future<void> setVisible(bool visible) async {
    if (_handle == null || _visible == visible) return;
    _visible = visible;
    try {
      if (PlatformDetection.isLinux) {
        await _surface?.setSurfaceVisible(visible);
        return;
      }
      await _channel.invokeMethod<void>('setVisible', {'visible': visible});
    } on PlatformException {
      _visible = !visible;
    }
  }

  /// Whoever is currently presenting the video, so a departing presenter
  /// cannot hide a window its successor has already claimed.
  ///
  /// The player screen is rebuilt on route changes, and the incoming state
  /// mounts before the outgoing one disposes - so a plain `setVisible(false)`
  /// in `dispose` lands last and wins, leaving mpv rendering into a window
  /// nobody can see. Claiming by identity makes the ordering irrelevant.
  ///
  /// A notifier because the app's backdrop has to clear while the full player
  /// holds the window, or it covers the video behind it.
  final ValueNotifier<Object?> claimedBy = ValueNotifier<Object?>(null);

  Future<void> claim(Object presenter, Rect rect) async {
    claimedBy.value = presenter;
    await setGeometry(rect);
    await setVisible(true);
  }

  /// Gives the window to [to] where it stands, so the departing presenter's
  /// release no longer hides it. The window keeps its place until the new
  /// owner claims a rect.
  void transferOwnership({required Object from, required Object to}) {
    if (identical(claimedBy.value, from)) claimedBy.value = to;
  }

  Future<void> release(Object presenter) async {
    if (!identical(claimedBy.value, presenter)) return;
    claimedBy.value = null;
    await setVisible(false);
  }

  /// Takes the window down for [player], unless another player has it.
  Future<void> destroy(Object player) async {
    if (isTakenFrom(player)) return;
    _player = null;
    if (_handle == null) return;
    _handle = null;
    _geometry = null;
    _visible = false;
    if (PlatformDetection.isLinux) {
      // Already off after a hand-back; this covers an engagement that failed
      // part way.
      await detach();
      return;
    }
    try {
      await _channel.invokeMethod<void>('destroy');
    } on PlatformException {
      // The window goes with the runner either way.
    }
  }
}
