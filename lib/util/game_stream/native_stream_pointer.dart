/// The pointer lane: the stick's mouse and wheel onto the server's `pointer`
/// data channel.
///
/// The web client sends motion as text on that channel (`web/selkies-web-core/
/// lib/input.ts`): relative deltas ``m2,<dx>,<dy>,<mask>,<magnitude>,<seq>``
/// in server pixels, a monotonically raised sequence, and a button mask whose
/// low bits are primary/right/middle. Wheel turns ride the mask's high bits as
/// rising edges: a vertical notch clears bit 3 (down) or 4 (up), raises it,
/// and restores the mask; a horizontal one sets bit 6 (left) or 7 (right) and
/// restores. The stick's view of the stream is the stream's size, so a
/// pointer pixel is a server pixel and no window math stands in the way.
/// Touch pointers are never forwarded: the screen is a surface, not a mouse.
library;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';

import 'native_stream_diag.dart';

class NativeStreamPointer {
  NativeStreamPointer(this._send);

  /// One wire line for the pointer data channel.
  final void Function(String line) _send;

  int _seq = 0;
  int _buttonMask = 0;
  PointerRoute? _listener;

  /// Unspent wheel travel, in pointer pixels, toward the next notch.
  double _wheelX = 0;
  double _wheelY = 0;

  /// Pointer pixels one wheel notch stands for; the detent a typical
  /// computer mouse reports per flutter of the wheel.
  static const double _notchPixels = 24;

  /// Arms the global pointer route. Idempotent.
  void start() {
    final route = _onPointer;
    _listener = route;
    RendererBinding.instance.pointerRouter.addGlobalRoute(route);
  }

  /// Drops the route and releases any held buttons.
  Future<void> dispose() async {
    final route = _listener;
    _listener = null;
    if (route != null) {
      RendererBinding.instance.pointerRouter.removeGlobalRoute(route);
    }
    if (_buttonMask != 0) {
      _buttonMask = 0;
      _emit(0, 0);
    }
  }

  bool _paused = false;
  double _carryX = 0;
  double _carryY = 0;

  /// While the host's own menu is open the mouse belongs to the menu: nothing
  /// reaches the game, and buttons held when it opens are released.
  set paused(bool paused) {
    if (_paused == paused) return;
    _paused = paused;
    if (paused && _buttonMask != 0) {
      _buttonMask = 0;
      _emit(0, 0);
    }
  }

  void _onPointer(PointerEvent event) {
    if (event.kind != PointerDeviceKind.mouse || _paused) return;
    // A drag reports as a move, a free motion as a hover; both move the cursor.
    if (event is PointerHoverEvent || event is PointerMoveEvent) {
      // A second button pressed or released mid-drag arrives as a move on
      // some embedders, so the mask is read from every motion event.
      final mask = _wireMask(event.buttons);
      final chord = mask != _buttonMask;
      _buttonMask = mask;
      // Deltas are fractional logical pixels: carry the unspent part so slow
      // motion on a scaled display still moves the remote cursor.
      _carryX += event.delta.dx;
      _carryY += event.delta.dy;
      final dx = _carryX.truncate();
      final dy = _carryY.truncate();
      if (dx == 0 && dy == 0 && event.delta != Offset.zero && !chord) return;
      _carryX -= dx;
      _carryY -= dy;
      _emit(dx, dy);
    } else if (event is PointerDownEvent || event is PointerUpEvent) {
      _buttonMask = _wireMask(event.buttons);
      _emit(0, 0);
    } else if (event is PointerScrollEvent) {
      _wheel(event.scrollDelta);
    }
  }

  void _wheel(Offset delta) {
    _wheelY += delta.dy;
    _wheelX += delta.dx;
    var notches = _wheelY ~/ _notchPixels;
    if (notches != 0) {
      _wheelY -= notches * _notchPixels;
      _vertical(notches);
    }
    notches = _wheelX ~/ _notchPixels;
    if (notches != 0) {
      _wheelX -= notches * _notchPixels;
      _horizontal(notches);
    }
  }

  /// A vertical notch: the server scrolls on the bit's rising edge, so the
  /// pulse is clear, raise, restore. Positive dy is a wheel down.
  void _vertical(int notches) {
    final bit = notches > 0 ? 0x08 : 0x10;
    final magnitude = notches.abs();
    final cleared = _buttonMask & ~bit;
    _emit(0, 0, cleared, magnitude);
    _emit(0, 0, cleared | bit, magnitude);
    _emit(0, 0, _buttonMask, magnitude);
  }

  /// A horizontal notch: bits 6 and 7 are scroll-only, so set and restore.
  void _horizontal(int notches) {
    final bit = notches < 0 ? 0x40 : 0x80;
    final magnitude = notches.abs();
    _emit(0, 0, _buttonMask | bit, magnitude);
    _emit(0, 0, _buttonMask, magnitude);
  }

  void _emit(int dx, int dy, [int? mask, int magnitude = 0]) {
    _seq++;
    final line = 'm2,$dx,$dy,${mask ?? _buttonMask},$magnitude,$_seq';
    diag('pointer: $line');
    _send(line);
  }

  /// The web client's button-mask translation: the platform and wire number
  /// the middle and auxiliary buttons in opposite orders, so those two bits
  /// swap. Only the three buttons pass: the wire spends the higher bits on
  /// wheel pulses, where Flutter puts Back and Forward.
  int _wireMask(int buttons) =>
      (buttons & 0x1) | ((buttons & 0x2) << 1) | ((buttons & 0x4) >> 1);
}
