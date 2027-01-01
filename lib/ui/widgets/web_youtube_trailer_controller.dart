/// Lets the page around an embedded YouTube trailer pause, seek and stop it. The
/// player's own controls only answer a finger or a mouse, so a remote or a
/// keyboard goes through here.
class WebYouTubeTrailerController {
  Object? _owner;
  void Function()? _togglePause;
  void Function(Duration offset)? _seekBy;
  void Function()? _stop;

  /// Pauses a playing trailer, or plays a paused one.
  void togglePause() => _togglePause?.call();

  /// Moves the trailer by [offset], kept within the video.
  void seekBy(Duration offset) => _seekBy?.call(offset);

  /// Silences the trailer for good, before its page goes away.
  void stop() => _stop?.call();
}

/// Hooks the trailer widget [owner] up to [controller]. For the trailer
/// widget's own use.
void bindWebYouTubeTrailerController(
  WebYouTubeTrailerController controller, {
  required Object owner,
  required void Function() togglePause,
  required void Function(Duration offset) seekBy,
  required void Function() stop,
}) {
  controller
    .._owner = owner
    .._togglePause = togglePause
    .._seekBy = seekBy
    .._stop = stop;
}

/// Unhooks [owner] from [controller], unless another trailer has taken it
/// over since: a replaced player is let go after its successor is built.
void unbindWebYouTubeTrailerController(
  WebYouTubeTrailerController controller, {
  required Object owner,
}) {
  if (!identical(controller._owner, owner)) return;
  controller
    .._owner = null
    .._togglePause = null
    .._seekBy = null
    .._stop = null;
}
