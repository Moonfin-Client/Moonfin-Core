import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamepads/gamepads.dart';
import 'package:moonfin/util/game_stream/native_stream_input.dart';

KeyEvent _down(PhysicalKeyboardKey key) => KeyDownEvent(
      physicalKey: key,
      logicalKey: LogicalKeyboardKey.keyA,
      timeStamp: Duration.zero,
    );

KeyEvent _up(PhysicalKeyboardKey key) => KeyUpEvent(
      physicalKey: key,
      logicalKey: LogicalKeyboardKey.keyA,
      timeStamp: Duration.zero,
    );

KeyEvent _repeat(PhysicalKeyboardKey key) => KeyRepeatEvent(
      physicalKey: key,
      logicalKey: LogicalKeyboardKey.keyA,
      timeStamp: Duration.zero,
    );

NormalizedGamepadEvent _padEvent(
  String id,
  Object? buttonOrAxis,
  double value, {
  KeyType type = KeyType.button,
}) {
  final button = buttonOrAxis is GamepadButton ? buttonOrAxis : null;
  return NormalizedGamepadEvent(
    gamepadId: id,
    timestamp: 0,
    value: value,
    button: button,
    axis: button == null ? buttonOrAxis as GamepadAxis : null,
    rawEvent: GamepadEvent(
      gamepadId: id,
      timestamp: 0,
      type: type,
      key: button == null ? 'axis' : 'button',
      value: value,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('keyboard', () {
    late List<String> sent;
    late NativeStreamInput input;

    setUp(() {
      sent = <String>[];
      input = NativeStreamInput(
        sent.add,
        numLock: () => true,
        menuChordHeld: () => false,
      );
    });

    tearDown(() async {
      await input.dispose();
    });

    test('a press and release ride kd and ku with decimal keysyms', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyA));
      input.handleKeyEvent(_up(PhysicalKeyboardKey.keyA));
      expect(sent, ['kd,97', 'ku,97']);
    });

    test('repeats do not re-send the down', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyA));
      input.handleKeyEvent(_repeat(PhysicalKeyboardKey.keyA));
      input.handleKeyEvent(_repeat(PhysicalKeyboardKey.keyA));
      expect(sent, ['kd,97']);
    });

    test('the held-key heartbeat runs at 100 ms while keys are held',
        () async {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyA));
      await Future<void>.delayed(const Duration(milliseconds: 250));
      expect(sent, containsAllInOrder(<String>['kd,97', 'kh,97']));
      final beats = sent.where((l) => l == 'kh,97').length;
      expect(beats, greaterThanOrEqualTo(1));
      input.handleKeyEvent(_up(PhysicalKeyboardKey.keyA));
      await Future<void>.delayed(const Duration(milliseconds: 150));
      final after = sent.where((l) => l == 'kh,97').length;
      expect(after, lessThanOrEqualTo(beats + 1),
          reason: 'the heartbeat stops once nothing is held');
    });

    test('a release closes one key; the other stays held', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyA));
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyB));
      input.handleKeyEvent(_up(PhysicalKeyboardKey.keyA));
      expect(sent, const ['kd,97', 'kd,98', 'ku,97']);
    });

    test('a numpad key releases what it pressed when NumLock flips mid-hold',
        () async {
      var numLock = true;
      final flipping = NativeStreamInput(sent.add, numLock: () => numLock);
      flipping.handleKeyEvent(_down(PhysicalKeyboardKey.numpad1));
      numLock = false;
      flipping.handleKeyEvent(_up(PhysicalKeyboardKey.numpad1));
      expect(sent, hasLength(2));
      expect(sent[1], sent[0].replaceFirst('kd,', 'ku,'));
      await flipping.dispose();
    });

    test('a keysym two keys share stays down until both are released', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.digit7));
      input.handleKeyEvent(_down(PhysicalKeyboardKey.numpad7));
      input.handleKeyEvent(_up(PhysicalKeyboardKey.digit7));
      expect(sent, const ['kd,55']);
      input.handleKeyEvent(_up(PhysicalKeyboardKey.numpad7));
      expect(sent, const ['kd,55', 'ku,55']);
    });

    test('plain Escape goes to the game', () {
      expect(input.handleKeyEvent(_down(PhysicalKeyboardKey.escape)), isTrue);
      expect(input.handleKeyEvent(_up(PhysicalKeyboardKey.escape)), isTrue);
      expect(sent, const ['kd,65307', 'ku,65307']);
    });

    test('Ctrl+Alt+Escape is left to the screen', () async {
      final chorded = NativeStreamInput(
        sent.add,
        numLock: () => true,
        menuChordHeld: () => true,
      );
      expect(chorded.handleKeyEvent(_down(PhysicalKeyboardKey.escape)), isFalse);
      expect(chorded.handleKeyEvent(_up(PhysicalKeyboardKey.escape)), isFalse);
      expect(sent, isEmpty);
      await chorded.dispose();
    });

    test('an Escape the game holds is released to it under the chord', () async {
      var chord = false;
      final input = NativeStreamInput(
        sent.add,
        numLock: () => true,
        menuChordHeld: () => chord,
      );
      expect(input.handleKeyEvent(_down(PhysicalKeyboardKey.escape)), isTrue);
      chord = true;
      expect(input.handleKeyEvent(_up(PhysicalKeyboardKey.escape)), isTrue);
      expect(sent, const ['kd,65307', 'ku,65307']);
      await input.dispose();
    });

    test('a key sent to the game is marked handled, repeats included', () {
      // Left unhandled, Enter reached the focus tree, where the game page
      // under the stream still held focus, and pressed its Play again.
      expect(input.handleKeyEvent(_down(PhysicalKeyboardKey.enter)), isTrue);
      expect(input.handleKeyEvent(_repeat(PhysicalKeyboardKey.enter)), isTrue);
      expect(input.handleKeyEvent(_up(PhysicalKeyboardKey.enter)), isTrue);
      expect(sent, const ['kd,65293', 'ku,65293']);
    });

    test('keys the game does not take stay unhandled', () {
      expect(input.handleKeyEvent(_repeat(PhysicalKeyboardKey.enter)), isFalse);
      expect(input.handleKeyEvent(_up(PhysicalKeyboardKey.enter)), isFalse);
      expect(input.handleKeyEvent(_down(PhysicalKeyboardKey.launchMail)), isFalse);
      input.keysPaused = true;
      expect(input.handleKeyEvent(_down(PhysicalKeyboardKey.enter)), isFalse);
    });

    test('paused keys release what is held and send nothing more', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyA));
      input.keysPaused = true;
      input.handleKeyEvent(_down(PhysicalKeyboardKey.keyB));
      expect(sent, const ['kd,97', 'ku,97']);
    });

    test('keys without a wire lane are dropped', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.launchMail));
      expect(sent, isEmpty);
    });
  });

  group('gamepads', () {
    late List<String> sent;
    late NativeStreamInput input;
    late Set<String> roster;

    setUp(() {
      sent = <String>[];
      roster = <String>{};
      input = NativeStreamInput(
        sent.add,
        numLock: () => true,
        listPadIds: () async => roster,
      );
      input.start();
    });

    tearDown(() async {
      await input.dispose();
    });

    test('a first press announces the pad on the next free slot', () {
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      expect(sent, ['js,c,0,cGFkMQ==,4,17', 'js,b,0,0,1']);
    });

    test('buttons diff against the last sent value', () {
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 0));
      expect(sent, ['js,c,0,cGFkMQ==,4,17', 'js,b,0,0,1', 'js,b,0,0,0']);
    });

    test('sticks snap inside the deadzone', () {
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickX, 0.03,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,0,0');
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickX, 0.5,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,0,0.5');
    });

    test('a stick pushed up leaves as -1, what up means on the wire', () {
      // `gamepads` hands over up = +1.0; the wire is the W3C standard pad the
      // Selkies web client sends, where axes 1 and 3 run -1 up to 1 down.
      // Passing the package's number through unconverted flipped the stick's
      // vertical axis in every emulator behind the station.
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickY, 1.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,1,-1');
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickY, -0.5,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,1,0.5');
      input.padNormalized(_padEvent('pad1', GamepadAxis.rightStickY, 1.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,3,-1');
      // Only the Y axes cross. Horizontal travel keeps its sign, and the
      // deadzone measures distance, so it reads the same either way.
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickX, 1.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,0,1');
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickY, -0.03,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,1,0');
    });

    test('triggers ride buttons 6 and 7 with their analog travel', () {
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftTrigger, 0.75,
          type: KeyType.analog));
      expect(sent.last, 'js,b,0,6,0.75');
      // The digital edge of the same trigger says nothing new.
      input.padNormalized(_padEvent('pad1', GamepadButton.leftTrigger, 1));
      expect(sent.last, 'js,b,0,6,0.75');
    });

    test('a pad with digital triggers presses buttons 6 and 7', () {
      input.padNormalized(_padEvent('pad1', GamepadButton.leftTrigger, 1));
      expect(sent.last, 'js,b,0,6,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.rightTrigger, 1));
      expect(sent.last, 'js,b,0,7,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.leftTrigger, 0));
      expect(sent.last, 'js,b,0,6,0');
    });

    test('a stick deflection does not swallow the button at the same index',
        () {
      // The wire's namespaces overlap: buttons 0-3 are A/B/X/Y and axes 0-3
      // are the two sticks. A shared last-sent map deduped the face button
      // against the stick, so only a stick at rest let the button through.
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickX, 1.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,0,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      expect(sent.last, 'js,b,0,0,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 0));
      expect(sent.last, 'js,b,0,0,0');
      input.padNormalized(_padEvent('pad1', GamepadAxis.leftStickX, 0.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,0,0');

      input.padNormalized(_padEvent('pad1', GamepadAxis.rightStickY, 1.0,
          type: KeyType.analog));
      expect(sent.last, 'js,a,0,3,-1');
      input.padNormalized(_padEvent('pad1', GamepadButton.y, 1));
      expect(sent.last, 'js,b,0,3,1');
    });

    test('the held-pad heartbeat beats while a control is off rest',
        () async {
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      await Future<void>.delayed(const Duration(milliseconds: 250));
      expect(sent, contains('js,h,0'));
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 0));
      await Future<void>.delayed(const Duration(milliseconds: 150));
      final beats = sent.where((l) => l == 'js,h,0').length;
      await Future<void>.delayed(const Duration(milliseconds: 250));
      expect(sent.where((l) => l == 'js,h,0').length, lessThanOrEqualTo(beats + 1),
          reason: 'the heartbeat stops once the pad is at rest');
    });

    test('the pad that acts first owns slot 0, the next takes slot 1', () {
      input.padNormalized(_padEvent('pad-b', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      expect(sent, [
        'js,c,0,cGFkLWI=,4,17',
        'js,b,0,0,1',
        'js,c,1,cGFkLWE=,4,17',
        'js,b,1,0,1',
      ]);
    });

    test('four pads ride the four slots, and a fifth is dropped', () {
      // Selkies has four uinput gamepads (js0-js3); the wire's slots are the
      // same four, and a token may grant all of them.
      input.setSlots(const [0, 1, 2, 3]);
      input.padNormalized(_padEvent('p1', GamepadButton.a, 1));
      input.padNormalized(_padEvent('p2', GamepadButton.a, 1));
      input.padNormalized(_padEvent('p3', GamepadButton.a, 1));
      input.padNormalized(_padEvent('p4', GamepadButton.a, 1));
      expect(sent, [
        'js,c,0,cDE=,4,17',
        'js,b,0,0,1',
        'js,c,1,cDI=,4,17',
        'js,b,1,0,1',
        'js,c,2,cDM=,4,17',
        'js,b,2,0,1',
        'js,c,3,cDQ=,4,17',
        'js,b,3,0,1',
      ]);

      // A fifth pad has no lane at all: its presses go nowhere.
      sent.clear();
      input.padNormalized(_padEvent('p5', GamepadButton.a, 1));
      expect(sent, isEmpty);
    });

    test('a pad past the granted slots drives nothing', () {
      // The token holds one slot, so the second pad has none: the web client
      // sends nothing for it rather than piling it onto player 1.
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-b', GamepadButton.b, 1));
      expect(sent, [
        'js,c,0,cGFkLWE=,4,17',
        'js,b,0,0,1',
      ]);
    });

    test('a grant that moves pads re-announces them', () {
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-b', GamepadButton.b, 1));
      sent.clear();
      input.setSlots(const [1, 0]);
      // Every pad is let go of its old slot first -- held buttons released,
      // then the pad retired -- before the new mapping is announced, and the
      // buttons still held are pressed again on the new slot.
      expect(sent, [
        'js,b,0,0,0',
        'js,d,0',
        'js,b,1,1,0',
        'js,d,1',
        'js,c,1,cGFkLWE=,4,17',
        'js,b,1,0,1',
        'js,c,0,cGFkLWI=,4,17',
        'js,b,0,1,1',
      ]);
    });

    test('a pad that joins after the game still takes an advertised slot',
        () {
      input.setSlots(const [0, 1]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      expect(sent, ['js,c,0,cGFkLWE=,4,17', 'js,b,0,0,1']);
      sent.clear();
      // The second pad arrives later and is announced on its slot.
      input.padNormalized(_padEvent('pad-b', GamepadButton.b, 1));
      expect(sent, ['js,c,1,cGFkLWI=,4,17', 'js,b,1,1,1']);
    });

    test('a replacement pad lands on the dead pad\'s slot', () async {
      input.setSlots(const [0, 1]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-b', GamepadButton.b, 1));
      sent.clear();
      // pad-a dies: the roster only lists pad-b now.
      roster = {'pad-b'};
      await input.sweepPads();
      expect(sent, ['js,b,0,0,0', 'js,d,0']);
      sent.clear();
      // Its replacement takes the freed slot, and pad-b never moves.
      input.padNormalized(_padEvent('pad-c', GamepadButton.x, 1));
      expect(sent, ['js,c,0,cGFkLWM=,4,17', 'js,b,0,2,1']);
    });

    test('a waiting pad takes a slot the moment one frees', () async {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-b', GamepadButton.b, 1));
      expect(sent, ['js,c,0,cGFkLWE=,4,17', 'js,b,0,0,1']);
      sent.clear();
      roster = {'pad-b'};
      await input.sweepPads();
      // pad-b held B while it waited, so its new slot starts with B down.
      expect(sent, [
        'js,b,0,0,0',
        'js,d,0',
        'js,c,0,cGFkLWI=,4,17',
        'js,b,0,1,1',
      ]);
    });

    test('a pad with no granted slot drives nothing until one is granted', () {
      input.setSlots(const []);
      input.padNormalized(_padEvent('pad-a', GamepadButton.b, 1));
      expect(sent, isEmpty);
      // It held B while it waited, so its slot starts with B down.
      input.setSlots(const [2]);
      expect(sent, ['js,c,2,cGFkLWE=,4,17', 'js,b,2,1,1']);
    });

    test('a roster that cannot be read keeps every pad in place', () async {
      await input.dispose();
      input = NativeStreamInput(
        sent.add,
        numLock: () => true,
        listPadIds: () async => throw StateError('no plugin'),
      );
      input.start();
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      sent.clear();
      await input.sweepPads();
      expect(sent, isEmpty, reason: 'unknown presence must not retire a pad');
    });

    test('the same grant twice changes nothing', () {
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.setSlots(const [0, 1]);
      sent.clear();
      input.setSlots(const [0, 1]);
      expect(sent, isEmpty, reason: 'the pad is left undisturbed');
    });

    test('a grant that grows leaves a pad on its slot alone', () {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      sent.clear();
      input.setSlots(const [0, 1]);
      expect(sent, isEmpty, reason: 'pad-a keeps slot 0 and its held A');
    });

    test('a pad held through a new grant keeps its held controls', () {
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      sent.clear();
      input.setSlots(const [1]);
      expect(sent, [
        'js,b,0,0,0',
        'js,d,0',
        'js,c,1,cGFkLWE=,4,17',
        'js,b,1,0,1',
      ]);
    });

    test('releasePads leaves a waiting pad at rest for a later grant', () {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-b', GamepadButton.x, 1));
      input.padNormalized(_padEvent('pad-b', GamepadAxis.leftStickX, 0.5,
          type: KeyType.analog));
      // The host's menu opens. It takes the pads, so pad-b letting go while it
      // is up is never reported here.
      input.releasePads();
      sent.clear();
      input.setSlots(const [0, 1]);
      expect(sent, ['js,c,1,cGFkLWI=,4,17']);
      // The next press is a new one.
      input.padNormalized(_padEvent('pad-b', GamepadButton.x, 1));
      expect(sent.last, 'js,b,1,2,1');
    });

    test('a pad that loses its slot and gets it back keeps its held controls',
        () {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.padNormalized(_padEvent('pad-a', GamepadAxis.leftStickX, 0.5,
          type: KeyType.analog));
      sent.clear();
      input.setSlots(const []);
      expect(sent, ['js,b,0,0,0', 'js,a,0,0,0', 'js,d,0']);
      sent.clear();
      input.setSlots(const [0]);
      expect(sent, ['js,c,0,cGFkLWE=,4,17', 'js,b,0,0,1', 'js,a,0,0,0.5']);
    });

    test('a control released while the pad had no slot stays released', () {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.setSlots(const []);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 0));
      sent.clear();
      input.setSlots(const [0]);
      expect(sent, ['js,c,0,cGFkLWE=,4,17']);
    });

    test('releasePads while a pad has lost its slot leaves it at rest', () {
      input.setSlots(const [0]);
      input.padNormalized(_padEvent('pad-a', GamepadButton.a, 1));
      input.setSlots(const []);
      input.releasePads();
      sent.clear();
      input.setSlots(const [0]);
      expect(sent, ['js,c,0,cGFkLWE=,4,17']);
    });

    test('releasePads returns held controls to rest without retiring', () {
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      input.releasePads();
      expect(sent.last, 'js,b,0,0,0');
      input.padNormalized(_padEvent('pad1', GamepadButton.b, 1));
      expect(sent.last, 'js,b,0,1,1');
    });

    test('the normalized vocabulary pins the W3C standard layout', () {
      // Sticks click at 10 and 11, the d-pad at 12-15, Guide at 16.
      input.padNormalized(_padEvent('pad1', GamepadButton.leftStick, 1));
      expect(sent.last, 'js,b,0,10,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.rightStick, 1));
      expect(sent.last, 'js,b,0,11,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.dpadUp, 1));
      expect(sent.last, 'js,b,0,12,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.dpadDown, 1));
      expect(sent.last, 'js,b,0,13,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.dpadLeft, 1));
      expect(sent.last, 'js,b,0,14,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.dpadRight, 1));
      expect(sent.last, 'js,b,0,15,1');
      input.padNormalized(_padEvent('pad1', GamepadButton.home, 1));
      expect(sent.last, 'js,b,0,16,1');
    });

    test('tearing down releases buttons and retires the slot', () async {
      input.padNormalized(_padEvent('pad1', GamepadButton.a, 1));
      await input.dispose();
      expect(sent, containsAllInOrder(<String>['js,b,0,0,0', 'js,d,0']));
    });
  });
}
