import 'dart:ui' as ui;

import 'package:flutter/services.dart';

extension KeyEventActionable on KeyEvent {
  bool get isActionable => this is KeyDownEvent || this is KeyRepeatEvent;
}

/// Whether this key event came from a game controller or TV remote rather
/// than a keyboard.
///
/// Android tags key events with the originating InputDevice source, so a real
/// pad's d-pad and face buttons are distinguishable from a hardware keyboard.
/// On desktop the pad is synthesised into keys by GamepadNavigationScope and
/// carries a private physical-key range instead.
bool isGamepadKeyEvent(KeyEvent event) {
  final type = event.deviceType;
  return type == ui.KeyEventDeviceType.gamepad ||
      type == ui.KeyEventDeviceType.joystick ||
      type == ui.KeyEventDeviceType.directionalPad;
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
  bool get isSelectKey => _selectKeys.contains(this);
  bool get isBackKey => _backKeys.contains(this);
  bool get isContextMenuKey => _contextMenuKeys.contains(this);
  bool get isRecordingsKey => _recordingsKeys.contains(this);
  bool get isDirectional => isUpKey || isDownKey || isLeftKey || isRightKey;
  bool get isGameButtonA => this == LogicalKeyboardKey.gameButtonA;
  bool get isGameButtonB => this == LogicalKeyboardKey.gameButtonB;
  bool get isGameButtonX => this == LogicalKeyboardKey.gameButtonX;
  bool get isGameButtonY => this == LogicalKeyboardKey.gameButtonY;
  bool get isLeftBumper => this == LogicalKeyboardKey.gameButtonLeft1;
  bool get isRightBumper => this == LogicalKeyboardKey.gameButtonRight1;
  bool get isLeftTrigger => this == LogicalKeyboardKey.gameButtonLeft2;
  bool get isRightTrigger => this == LogicalKeyboardKey.gameButtonRight2;
  bool get isStartButton => this == LogicalKeyboardKey.gameButtonStart;
  bool get isSelectButton => this == LogicalKeyboardKey.gameButtonSelect;

  /// 1 pages a viewport forward, -1 back, 0 when the key doesn't page.
  int get pageDirection {
    if (_pageForwardKeys.contains(this)) return 1;
    if (_pageBackKeys.contains(this)) return -1;
    return 0;
  }
}
