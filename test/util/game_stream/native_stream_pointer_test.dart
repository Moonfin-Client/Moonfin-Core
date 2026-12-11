import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/native_stream_pointer.dart';

int _nowMs = 0;
Duration _t() => Duration(milliseconds: ++_nowMs);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final PointerRouter router = RendererBinding.instance.pointerRouter;

  late List<String> sent;
  late NativeStreamPointer ptr;

  setUp(() {
    sent = <String>[];
    ptr = NativeStreamPointer(sent.add);
    ptr.start();
  });

  tearDown(() async {
    await ptr.dispose();
  });

  PointerHoverEvent hover(Offset offset, [Offset? delta]) => PointerHoverEvent(
        position: offset,
        delta: delta ?? Offset.zero,
        timeStamp: _t(),
        kind: PointerDeviceKind.mouse,
      );

  PointerDownEvent mouseDown(Offset offset, int buttons) => PointerDownEvent(
        position: offset,
        timeStamp: _t(),
        kind: PointerDeviceKind.mouse,
        buttons: buttons,
      );

  PointerUpEvent mouseUp(Offset offset, int buttons) => PointerUpEvent(
        position: offset,
        timeStamp: _t(),
        kind: PointerDeviceKind.mouse,
        buttons: buttons,
      );

  PointerScrollEvent wheel(Offset scrollDelta) => PointerScrollEvent(
        position: Offset.zero,
        timeStamp: _t(),
        scrollDelta: scrollDelta,
        kind: PointerDeviceKind.mouse,
      );

  group('motion', () {
    test('hover deltas ride m2 with a raised sequence', () {
      router.route(hover(Offset.zero));
      router.route(hover(const Offset(10, -3), const Offset(10, -3)));
      expect(sent, const ['m2,0,0,0,0,1', 'm2,10,-3,0,0,2']);
    });

    test('a button chorded mid-drag is sent with the motion', () {
      router.route(mouseDown(Offset.zero, kPrimaryButton));
      router.route(PointerMoveEvent(
        position: Offset.zero,
        timeStamp: _t(),
        kind: PointerDeviceKind.mouse,
        buttons: kPrimaryButton | kSecondaryButton,
      ));
      // Secondary (platform bit 1) is wire bit 2.
      expect(sent.last, startsWith('m2,0,0,5,'));
    });

    test('slow motion adds up instead of rounding away', () {
      for (var i = 0; i < 4; i++) {
        router.route(hover(const Offset(1, 1), const Offset(0.3, 0)));
      }
      expect(sent, hasLength(1));
      expect(sent.single, startsWith('m2,1,0,0,'));
    });

    test('Back and Forward never reach the wheel bits', () {
      router.route(mouseDown(Offset.zero, kBackMouseButton | kForwardMouseButton));
      expect(sent, everyElement(contains(',0,0,0,')));
    });

    test('a drag moves the cursor while a button is held', () {
      router.route(mouseDown(Offset.zero, kPrimaryButton));
      router.route(PointerMoveEvent(
        position: const Offset(4, 5),
        delta: const Offset(4, 5),
        timeStamp: _t(),
        kind: PointerDeviceKind.mouse,
        buttons: kPrimaryButton,
      ));
      expect(sent.last, startsWith('m2,4,5,1,'));
    });

    test('a paused pointer sends nothing and lets go of held buttons', () {
      router.route(mouseDown(Offset.zero, kPrimaryButton));
      ptr.paused = true;
      expect(sent.last, startsWith('m2,0,0,0,'));
      final count = sent.length;
      router.route(hover(const Offset(3, 3), const Offset(3, 3)));
      expect(sent, hasLength(count));
    });

    test('touch pointers are never forwarded', () {
      router.route(PointerDownEvent(
        position: Offset.zero,
        timeStamp: _t(),
        buttons: 1,
      ));
      expect(sent, isEmpty);
    });
  });

  group('buttons', () {
    test('the mask tracks the held buttons', () {
      router.route(mouseDown(Offset.zero, kPrimaryButton));
      expect(sent.last, 'm2,0,0,1,0,1');
    });

    test('the middle and auxiliary bits are swapped to the wire order',
        () {
      // Flutter reports middle as bit 2 (0x04), the wire as bit 1.
      router.route(mouseDown(Offset.zero, kPrimaryButton | kTertiaryButton));
      expect(sent.last, 'm2,0,0,3,0,1');
      router.route(mouseUp(Offset.zero, kTertiaryButton));
      expect(sent.last, 'm2,0,0,2,0,2');
    });

    test('disposal releases held buttons', () {
      router.route(mouseDown(Offset.zero, kPrimaryButton));
      ptr.dispose();
      expect(sent.last, startsWith('m2,0,0,0,'));
    });
  });

  group('wheel', () {
    test('travel accumulates until a notch is full', () {
      router.route(wheel(const Offset(0, 12)));
      expect(sent, isEmpty);
      router.route(wheel(const Offset(0, 12)));
      expect(sent, const [
        'm2,0,0,0,1,1',
        'm2,0,0,8,1,2',
        'm2,0,0,0,1,3',
      ]);
      router.route(wheel(const Offset(0, 12)));
      expect(sent.length, 3);
    });

    test('a wheel up rides bit 4', () {
      router.route(wheel(const Offset(0, -24)));
      expect(sent[1], 'm2,0,0,16,1,2');
    });

    test('a horizontal turn rides bits 6 and 7', () {
      // Two messages per notch: raise, restore.
      router.route(wheel(const Offset(24, 0)));
      expect(sent[0], 'm2,0,0,128,1,1');
      router.route(wheel(const Offset(-24, 0)));
      expect(sent.length, 4);
      expect(sent[2], 'm2,0,0,64,1,3');
    });
  });
}
