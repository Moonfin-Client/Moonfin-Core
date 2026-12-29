import 'package:flutter/foundation.dart';

/// A player whose video the browser can float in a window of its own.
abstract interface class BrowserPictureInPicture {
  bool get supportsPictureInPicture;

  /// True while the video plays in that window.
  ValueNotifier<bool> get inPictureInPicture;

  /// Needs a recent click, so call it straight from the button's handler.
  Future<void> enterPictureInPicture();

  Future<void> exitPictureInPicture();
}
