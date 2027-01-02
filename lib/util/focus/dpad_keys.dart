import 'package:flutter/services.dart';

extension KeyEventActionable on KeyEvent {
  bool get isActionable => this is KeyDownEvent || this is KeyRepeatEvent;
}

bool isActivateKey(KeyEvent event) =>
    event is KeyDownEvent && _selectKeys.contains(event.logicalKey);

final Set<LogicalKeyboardKey> _selectKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.select,
  LogicalKeyboardKey.enter,
  LogicalKeyboardKey.numpadEnter,
  LogicalKeyboardKey.gameButtonA,
  LogicalKeyboardKey.accept,
  LogicalKeyboardKey.space,
};

final Set<LogicalKeyboardKey> _backKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.escape,
  LogicalKeyboardKey.goBack,
  LogicalKeyboardKey.browserBack,
  LogicalKeyboardKey.gameButtonB,
  LogicalKeyboardKey.backspace,
};

final Set<LogicalKeyboardKey> _contextMenuKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.contextMenu,
  LogicalKeyboardKey.gameButtonX,
};

/// The transport keys a TV remote offers for paging a list or grid.
final Set<LogicalKeyboardKey> _pageForwardKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.mediaFastForward,
  LogicalKeyboardKey.mediaTrackNext,
  LogicalKeyboardKey.pageDown,
};

final Set<LogicalKeyboardKey> _pageBackKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.mediaRewind,
  LogicalKeyboardKey.mediaTrackPrevious,
  LogicalKeyboardKey.pageUp,
};

final Set<LogicalKeyboardKey> _playKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.play,
  LogicalKeyboardKey.mediaPlay,
  LogicalKeyboardKey.mediaPlayPause,
};

/// Keys that open Recordings. CEC's Contents Menu is the "title list" in
/// Android's KeyEvent docs, which a TV remote may send for its DVR button.
final Set<LogicalKeyboardKey> _recordingsKeys = <LogicalKeyboardKey>{
  LogicalKeyboardKey.dvr,
  LogicalKeyboardKey.tvContentsMenu,
};

extension DpadKeyExtension on LogicalKeyboardKey {
  bool get isUpKey => this == LogicalKeyboardKey.arrowUp;
  bool get isDownKey => this == LogicalKeyboardKey.arrowDown;
  bool get isLeftKey => this == LogicalKeyboardKey.arrowLeft;
  bool get isRightKey => this == LogicalKeyboardKey.arrowRight;
  bool isTowardStart(TextDirection direction) =>
      direction == TextDirection.ltr ? isLeftKey : isRightKey;
  bool isTowardEnd(TextDirection direction) =>
      direction == TextDirection.ltr ? isRightKey : isLeftKey;
  bool get isSelectKey => _selectKeys.contains(this);
  bool get isBackKey => _backKeys.contains(this);
  bool get isContextMenuKey => _contextMenuKeys.contains(this);
  bool get isPlayKey => _playKeys.contains(this);
  bool get isRecordingsKey => _recordingsKeys.contains(this);
  bool get isDirectional => isUpKey || isDownKey || isLeftKey || isRightKey;

  /// 1 pages a viewport forward, -1 back, 0 when the key doesn't page.
  int get pageDirection {
    if (_pageForwardKeys.contains(this)) return 1;
    if (_pageBackKeys.contains(this)) return -1;
    return 0;
  }
}
