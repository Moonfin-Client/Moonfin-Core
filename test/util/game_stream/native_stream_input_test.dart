import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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
    });

    test('keys without a wire lane are dropped', () {
      input.handleKeyEvent(_down(PhysicalKeyboardKey.launchMail));
      expect(sent, isEmpty);
    });
  });
}
