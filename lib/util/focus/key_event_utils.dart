import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'dpad_keys.dart';

class _SelectKeyUpSuppressor {
  static int _suppressCount = 0;

  static void markPressed() => _suppressCount++;

  static bool consumeIfSuppressed(KeyEvent event) {
    if (event is! KeyUpEvent) return false;
    if (!event.logicalKey.isSelectKey) return false;
    if (_suppressCount == 0) return false;
    _suppressCount--;
    return true;
  }
}

KeyEventResult handleOneShotSelect(KeyEvent event, VoidCallback onSelect) {
  if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
    _SelectKeyUpSuppressor.markPressed();
    onSelect();
    return KeyEventResult.handled;
  }
  if (_SelectKeyUpSuppressor.consumeIfSuppressed(event)) {
    return KeyEventResult.handled;
  }
  return KeyEventResult.ignored;
}

/// Activates whatever holds focus, for a scope that sees enter and select
/// before the framework's own shortcut for them.
///
/// Finding an enabled action is the only thing that says the press landed. A
/// material button activates through a callback that returns nothing, so the
/// invoke result is null even when it fired, and reporting that as ignored
/// lets the framework activate the same widget a second time.
KeyEventResult activateFocusedTarget(BuildContext context) {
  final target = FocusManager.instance.primaryFocus?.context ?? context;
  final action = Actions.maybeFind<ActivateIntent>(target);
  if (action == null || !action.isActionEnabled) {
    return KeyEventResult.ignored;
  }
  Actions.maybeInvoke(target, const ActivateIntent());
  return KeyEventResult.handled;
}

KeyEventResult handleBackKeyAction(KeyEvent event, VoidCallback onBack) {
  if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;
  if (event is KeyDownEvent) {
    onBack();
    return KeyEventResult.handled;
  }
  if (event is KeyUpEvent) return KeyEventResult.handled;
  return KeyEventResult.ignored;
}

FocusOnKeyEventCallback dpadKeyHandler({
  VoidCallback? onUp,
  VoidCallback? onDown,
  VoidCallback? onLeft,
  VoidCallback? onRight,
  VoidCallback? onSelect,
}) {
  return (FocusNode node, KeyEvent event) {
    if (onSelect != null) {
      final r = handleOneShotSelect(event, onSelect);
      if (r != KeyEventResult.ignored) return r;
    }
    if (!event.isActionable) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (k.isUpKey && onUp != null) {
      onUp();
      return KeyEventResult.handled;
    }
    if (k.isDownKey && onDown != null) {
      onDown();
      return KeyEventResult.handled;
    }
    if (k.isLeftKey && onLeft != null) {
      onLeft();
      return KeyEventResult.handled;
    }
    if (k.isRightKey && onRight != null) {
      onRight();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  };
}

KeyEventResult consumeIfEdge(
  KeyEvent event, {
  bool atLeftEdge = false,
  bool atRightEdge = false,
  bool atTopEdge = false,
  bool atBottomEdge = false,
}) {
  if (!event.isActionable) return KeyEventResult.ignored;
  final k = event.logicalKey;
  if (atLeftEdge && k.isLeftKey) return KeyEventResult.handled;
  if (atRightEdge && k.isRightKey) return KeyEventResult.handled;
  if (atTopEdge && k.isUpKey) return KeyEventResult.handled;
  if (atBottomEdge && k.isDownKey) return KeyEventResult.handled;
  return KeyEventResult.ignored;
}

const _remoteHoldDuration = Duration(milliseconds: 500);

/// A guide gesture can move focus or remove its own row before key-up. Capture
/// repeats and release for this physical key until the original press ends.
class FocusedKeyHold {
  PhysicalKeyboardKey? _key;
  FocusNode? _origin;
  Timer? _timer;
  VoidCallback? _tap;

  /// [onPress] runs immediately. [onTap] runs on release unless the hold
  /// triggers [onHold] instead. [stillFocused] guards callbacks.
  KeyEventResult start(
    KeyEvent event, {
    required FocusNode origin,
    required bool Function() stillFocused,
    VoidCallback? onPress,
    VoidCallback? onTap,
    required VoidCallback onHold,
  }) {
    assert((onPress == null) != (onTap == null));
    if (event.synthesized) return KeyEventResult.handled;
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    _clear();
    _key = event.physicalKey;
    _origin = origin..addListener(_onFocusChange);
    if (onTap != null) {
      _tap = () {
        if (stillFocused()) onTap();
      };
    }
    _timer = Timer(_remoteHoldDuration, () {
      _tap = null;
      if (stillFocused()) onHold();
    });
    FocusManager.instance.addEarlyKeyEventHandler(_finish);
    onPress?.call();
    return KeyEventResult.handled;
  }

  void _onFocusChange() {
    if (_origin?.hasPrimaryFocus != true) cancelAction();
  }

  /// Drop the action but keep consuming events until the held key is released.
  void cancelAction() {
    _timer?.cancel();
    _tap = null;
  }

  KeyEventResult _finish(KeyEvent event) {
    if (event.physicalKey != _key) return KeyEventResult.ignored;
    if (event is KeyRepeatEvent) return KeyEventResult.handled;
    final tap = _tap;
    _clear();
    if (event is! KeyUpEvent) return KeyEventResult.ignored;
    if (!event.synthesized) tap?.call();
    return KeyEventResult.handled;
  }

  void dispose() {
    final key = _key;
    _clear();
    if (key == null || !HardwareKeyboard.instance.physicalKeysPressed.contains(key)) return;

    // The previous screen can take focus before the viewer releases this key.
    // Retain only its identity, without any callbacks into the disposed route.
    final manager = FocusManager.instance;
    KeyEventResult finishRelease(KeyEvent event) {
      if (event.physicalKey != key) return KeyEventResult.ignored;
      if (event is KeyRepeatEvent) return KeyEventResult.handled;
      manager.removeEarlyKeyEventHandler(finishRelease);
      return event is KeyUpEvent ? KeyEventResult.handled : KeyEventResult.ignored;
    }

    manager.addEarlyKeyEventHandler(finishRelease);
  }

  void _clear() {
    _origin?.removeListener(_onFocusChange);
    _origin = null;
    if (_key != null) FocusManager.instance.removeEarlyKeyEventHandler(_finish);
    _key = null;
    cancelAction();
  }
}

class LongPressSelectKeyHandler {
  bool _selectDownSeen = false;
  bool _longPressFired = false;
  Timer? _longPressTimer;

  void dispose() {
    _longPressTimer?.cancel();
  }

  KeyEventResult handleKeyEvent(
    KeyEvent event, {
    required VoidCallback onTap,
    required VoidCallback onLongPress,
  }) {
    final key = event.logicalKey;

    if (key.isSelectKey) {
      if (event is KeyDownEvent) {
        _selectDownSeen = true;
        _longPressFired = false;
        _longPressTimer?.cancel();
        _longPressTimer = Timer(_remoteHoldDuration, () {
          _longPressFired = true;
          onLongPress();
        });
        return KeyEventResult.handled;
      }
      if (event is KeyRepeatEvent) {
        return _selectDownSeen
            ? KeyEventResult.handled
            : KeyEventResult.ignored;
      }
      if (event is KeyUpEvent) {
        if (!_selectDownSeen) return KeyEventResult.ignored;
        _selectDownSeen = false;
        _longPressTimer?.cancel();
        _longPressTimer = null;
        if (!_longPressFired) {
          onTap();
        }
        _longPressFired = false;
        return KeyEventResult.handled;
      }
    }

    if (key.isContextMenuKey && event is KeyDownEvent) {
      onLongPress();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }
}

/// A Focus handler that scrolls [controller] by [step] on the up and down
/// keys, for dialogs and panels whose rows take no focus of their own.
FocusOnKeyEventCallback arrowScrollHandler(
  ScrollController controller, {
  double step = 120,
}) {
  void scrollBy(double delta) {
    if (!controller.hasClients) return;
    final position = controller.position;
    final target = (position.pixels + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    unawaited(
      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
      ),
    );
  }

  return dpadKeyHandler(
    onUp: () => scrollBy(-step),
    onDown: () => scrollBy(step),
  );
}
