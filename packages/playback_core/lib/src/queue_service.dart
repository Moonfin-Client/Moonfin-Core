import 'dart:async';
import 'dart:math';

enum RepeatMode { none, repeatOne, repeatAll }

// A queue entry is not its payload: the same media object may be queued more
// than once, so shuffle and unshuffle track entries, not equal items. Private;
// the public API still deals in items.
class _QueueOccurrence {
  _QueueOccurrence(this.item);
  final dynamic item;
}

class QueueService {
  final List<_QueueOccurrence> _items = [];
  final List<_QueueOccurrence> _originalOrder = [];
  int _currentIndex = -1;
  RepeatMode _repeatMode = RepeatMode.none;
  bool _shuffled = false;

  final _queueChangedController = StreamController<void>.broadcast();

  Stream<void> get queueChangedStream => _queueChangedController.stream;

  List<dynamic> get items =>
      List<dynamic>.unmodifiable(_items.map((entry) => entry.item));

  _QueueOccurrence? get _currentOccurrence =>
      (_currentIndex >= 0 && _currentIndex < _items.length)
          ? _items[_currentIndex]
          : null;

  dynamic get currentItem => _currentOccurrence?.item;

  /// Opaque, in-memory identity of the selected entry (not its item or index).
  /// It survives shuffle, repeat and appends, and differs between two entries
  /// holding the same item. Never serialize it.
  Object? get currentOccurrenceIdentity => _currentOccurrence;

  /// Opaque identity of the entry at [index], or null if it no longer exists.
  Object? occurrenceIdentityAt(int index) =>
      index >= 0 && index < _items.length ? _items[index] : null;

  /// Current position of an occurrence, or -1 after removal or replacement.
  int indexOfOccurrence(Object identity) =>
      identity is _QueueOccurrence ? _items.indexOf(identity) : -1;

  int get currentIndex => _currentIndex;
  int get length => _items.length;
  RepeatMode get repeatMode => _repeatMode;
  bool get isShuffled => _shuffled;

  bool get hasNext {
    if (_repeatMode == RepeatMode.repeatAll) return _items.isNotEmpty;
    return _currentIndex < _items.length - 1;
  }

  bool get hasPrevious {
    if (_repeatMode == RepeatMode.repeatAll) return _items.isNotEmpty;
    return _currentIndex > 0;
  }

  dynamic get peekNext {
    if (_currentIndex < _items.length - 1) {
      return _items[_currentIndex + 1].item;
    }
    if (_repeatMode == RepeatMode.repeatAll && _items.isNotEmpty) {
      return _items[0].item;
    }
    return null;
  }

  void setQueue(List<dynamic> items, {int startIndex = 0}) {
    _items
      ..clear()
      ..addAll(items.map(_QueueOccurrence.new));
    _originalOrder
      ..clear()
      ..addAll(_items);
    _shuffled = false;
    _currentIndex = items.isEmpty ? -1 : startIndex.clamp(0, _items.length - 1);
    _queueChangedController.add(null);
  }

  void addItems(List<dynamic> items) {
    final entries = items.map(_QueueOccurrence.new).toList();
    _items.addAll(entries);
    _originalOrder.addAll(entries);
    _queueChangedController.add(null);
  }

  void insertNext(dynamic item) {
    final insertAt = _currentIndex + 1;
    final current = _currentOccurrence;
    final originalInsertAt = current == null
        ? 0
        : _originalOrder.indexOf(current) + 1;
    final entry = _QueueOccurrence(item);
    _items.insert(insertAt.clamp(0, _items.length), entry);
    _originalOrder.insert(originalInsertAt, entry);
    _queueChangedController.add(null);
  }

  void addToQueue(dynamic item) {
    final entry = _QueueOccurrence(item);
    _items.add(entry);
    _originalOrder.add(entry);
    _queueChangedController.add(null);
  }

  bool next() {
    if (_items.isEmpty) return false;
    if (_repeatMode == RepeatMode.repeatOne) return true;
    if (_currentIndex < _items.length - 1) {
      _currentIndex++;
      _queueChangedController.add(null);
      return true;
    }
    if (_repeatMode == RepeatMode.repeatAll) {
      _currentIndex = 0;
      _queueChangedController.add(null);
      return true;
    }
    return false;
  }

  bool previous() {
    if (_items.isEmpty) return false;
    if (_currentIndex > 0) {
      _currentIndex--;
      _queueChangedController.add(null);
      return true;
    }
    if (_repeatMode == RepeatMode.repeatAll) {
      _currentIndex = _items.length - 1;
      _queueChangedController.add(null);
      return true;
    }
    return false;
  }

  void jumpTo(int index) {
    if (index >= 0 && index < _items.length) {
      _currentIndex = index;
      _queueChangedController.add(null);
    }
  }

  /// Moves the item at [oldIndex] to [newIndex], keeping [currentIndex]
  /// pointing at the same item. Indices are clamped to the queue bounds.
  void reorder(int oldIndex, int newIndex) {
    if (_items.isEmpty) return;
    final from = oldIndex.clamp(0, _items.length - 1);
    var to = newIndex.clamp(0, _items.length);
    if (to > from) to -= 1;
    if (from == to) return;

    final current = _currentOccurrence;
    final moved = _items.removeAt(from);
    _items.insert(to.clamp(0, _items.length), moved);

    if (current != null) {
      final idx = _items.indexOf(current);
      if (idx >= 0) _currentIndex = idx;
    }
    _queueChangedController.add(null);
  }

  void removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    final removedItem = _items.removeAt(index);
    _originalOrder.remove(removedItem);
    if (_items.isEmpty) {
      _currentIndex = -1;
    } else if (index < _currentIndex) {
      _currentIndex--;
    } else if (index == _currentIndex) {
      _currentIndex = _currentIndex.clamp(0, _items.length - 1);
    }
    _queueChangedController.add(null);
  }

  void toggleRepeat() {
    switch (_repeatMode) {
      case RepeatMode.none:
        _repeatMode = RepeatMode.repeatAll;
      case RepeatMode.repeatAll:
        _repeatMode = RepeatMode.repeatOne;
      case RepeatMode.repeatOne:
        _repeatMode = RepeatMode.none;
    }
    _queueChangedController.add(null);
  }

  void toggleShuffle() {
    if (_shuffled) {
      _unshuffle();
    } else {
      _shuffle();
    }
    _queueChangedController.add(null);
  }

  void _shuffle() {
    if (_items.length <= 1) return;
    final current = _currentOccurrence;
    if (current == null) return;
    final rest = List<_QueueOccurrence>.from(_items)..removeAt(_currentIndex);
    rest.shuffle(Random());
    _items
      ..clear()
      ..add(current)
      ..addAll(rest);
    _currentIndex = 0;
    _shuffled = true;
  }

  void _unshuffle() {
    final current = _currentOccurrence;
    _items
      ..clear()
      ..addAll(_originalOrder);
    final idx = current == null ? -1 : _items.indexOf(current);
    _currentIndex = idx >= 0 ? idx : 0;
    _shuffled = false;
  }

  void clear() {
    _items.clear();
    _originalOrder.clear();
    _currentIndex = -1;
    _shuffled = false;
    _repeatMode = RepeatMode.none;
    _queueChangedController.add(null);
  }

  void dispose() {
    _queueChangedController.close();
  }
}
