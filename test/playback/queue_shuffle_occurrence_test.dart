import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

void main() {
  for (final selected in [0, 2]) {
    test('shuffle restores the selected repeated item occurrence $selected', () {
      final a = {'Id': 'a'};
      final b = {'Id': 'b'};
      final queue = QueueService()..setQueue([a, b, a], startIndex: selected);
      addTearDown(queue.dispose);
      queue.toggleShuffle();
      expect(queue.currentItem, same(a));
      expect(queue.currentIndex, 0);
      expect(queue.items.where((item) => identical(item, a)), hasLength(2));
      queue.toggleShuffle();
      expect(queue.items, [a, b, a]);
      expect(queue.currentIndex, selected);
      expect(queue.currentItem, same(a));
    });
  }

  test('Play Next remains next after unshuffling a duplicate occurrence', () {
    final duplicate = Object();
    final other = Object();
    final inserted = Object();
    final queue = QueueService()
      ..setQueue([duplicate, duplicate, other], startIndex: 1);
    addTearDown(queue.dispose);
    final selected = queue.currentOccurrenceIdentity;

    queue.toggleShuffle();
    queue.insertNext(inserted);
    expect(queue.peekNext, same(inserted));
    queue.toggleShuffle();

    expect(queue.currentOccurrenceIdentity, same(selected));
    expect(queue.items, [duplicate, duplicate, inserted, other]);
    expect(queue.peekNext, same(inserted));
  });

  test('mutations keep the playing occurrence and the original order', () {
    final a = {'Id': 'a'};
    final b = {'Id': 'b'};
    final c = {'Id': 'c'};
    final queue = QueueService()..setQueue([a, b, a], startIndex: 2);
    addTearDown(queue.dispose);
    queue.reorder(0, 3);
    expect(queue.currentIndex, 1);
    expect(queue.currentItem, same(a));
    queue.toggleShuffle();
    queue.addItems([c]);
    queue.insertNext(b);
    queue.removeAt(queue.length - 1);
    expect(queue.currentItem, same(a));
    queue.toggleShuffle();
    expect(queue.currentItem, same(a));
    expect(queue.items.where((item) => identical(item, a)).length, 2);
  });

  test('removing one of two equal entries leaves the other in the original order', () {
    final a = {'Id': 'a'};
    final b = {'Id': 'b'};
    final queue = QueueService()..setQueue([a, b, a], startIndex: 1);
    addTearDown(queue.dispose);
    queue.toggleShuffle();
    final shuffledAtLast = queue.items.indexWhere((i) => identical(i, a));
    queue.removeAt(shuffledAtLast);
    queue.toggleShuffle();
    expect(queue.items.length, 2);
    expect(queue.items.where((i) => identical(i, a)).length, 1);
    expect(queue.items.where((i) => identical(i, b)).length, 1);
    expect(queue.currentItem, same(b));
  });

  for (final appendOne in [false, true]) {
    test('shuffle ignores a queue with no selected entry single=$appendOne', () {
      final queue = QueueService();
      addTearDown(queue.dispose);
      if (appendOne) {
        queue.addToQueue('a');
        queue.addToQueue('b');
      } else {
        queue.addItems(['a', 'b']);
      }
      expect(queue.currentIndex, -1);
      expect(queue.toggleShuffle, returnsNormally);
      expect(queue.items, ['a', 'b']);
      expect(queue.currentItem, isNull);
      expect(queue.isShuffled, isFalse);
    });
  }

  for (final count in [0, 1]) {
    test('shuffle and repeat boundaries size=$count', () {
      final queue = QueueService()..setQueue(List.generate(count, (i) => i));
      addTearDown(queue.dispose);
      queue.toggleShuffle();
      expect(queue.isShuffled, isFalse);
      expect(queue.length, count);
      for (final mode in [
        RepeatMode.repeatAll,
        RepeatMode.repeatOne,
        RepeatMode.none,
      ]) {
        queue.toggleRepeat();
        expect(queue.repeatMode, mode);
      }
      expect(queue.currentIndex, count == 0 ? -1 : 0);
    });
  }
}
