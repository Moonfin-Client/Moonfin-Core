import 'dart:async';
import 'dart:math';

enum RepeatMode { none, repeatOne, repeatAll }

/// Explicit launch classification, not membership of any queued media item.
enum QueueSourceKind { playlist }

/// Minimal live source context. Richer metadata may extend this value without
/// creating a second, independently mutable playlist-session flag.
class QueueSource {
  const QueueSource.playlist() : kind = QueueSourceKind.playlist;

  final QueueSourceKind kind;
}

class QueueService {
  final List<dynamic> _items = [];
  final List<dynamic> _originalOrder = [];
  int _currentIndex = -1;
  RepeatMode _repeatMode = RepeatMode.none;
  bool _shuffled = false;
  QueueSource? _source;
  int _revision = 0;
  int _occurrenceRevision = 0;

  /// Synchronous structural revision; cursor changes are checked separately.
  int get revision => _revision;

  /// Changes when existing occurrences may be replaced or shifted. Tail
  /// appends preserve it; cursor changes must still be checked separately.
  int get occurrenceRevision => _occurrenceRevision;

  void _structureChanged({bool tailAppend = false}) {
    _revision++;
    if (!tailAppend) _occurrenceRevision++;
    _queueChangedController.add(null);
  }

  QueueSource? get source => _source;

  final _queueChangedController = StreamController<void>.broadcast();

  Stream<void> get queueChangedStream => _queueChangedController.stream;

  List<dynamic> get items => List.unmodifiable(_items);

  dynamic get currentItem =>
      (_currentIndex >= 0 && _currentIndex < _items.length)
          ? _items[_currentIndex]
          : null;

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
    if (_currentIndex < _items.length - 1) return _items[_currentIndex + 1];
    if (_repeatMode == RepeatMode.repeatAll && _items.isNotEmpty) return _items[0];
    return null;
  }

  void setQueue(List<dynamic> items, {int startIndex = 0, QueueSource? source}) {
    _source = items.isEmpty ? null : source;
    _items
      ..clear()
      ..addAll(items);
    _originalOrder
      ..clear()
      ..addAll(items);
    _shuffled = false;
    _currentIndex = items.isEmpty ? -1 : startIndex.clamp(0, _items.length - 1);
    _structureChanged();
  }

  void addItems(List<dynamic> items) {
    _items.addAll(items);
    _originalOrder.addAll(items);
    _structureChanged(tailAppend: true);
  }

  void insertNext(dynamic item) {
    final insertAt = _currentIndex + 1;
    _items.insert(insertAt.clamp(0, _items.length), item);
    _originalOrder.add(item);
    _structureChanged();
  }

  void addToQueue(dynamic item) {
    _items.add(item);
    _originalOrder.add(item);
    _structureChanged(tailAppend: true);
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

    final current = currentItem;
    final moved = _items.removeAt(from);
    _items.insert(to.clamp(0, _items.length), moved);

    if (current != null) {
      final idx = _items.indexOf(current);
      if (idx >= 0) _currentIndex = idx;
    }
    _structureChanged();
  }

  void removeAt(int index) {
    if (index < 0 || index >= _items.length) return;
    final removedItem = _items.removeAt(index);
    _originalOrder.remove(removedItem);
    if (_items.isEmpty) {
      _source = null;
      _currentIndex = -1;
    } else if (index < _currentIndex) {
      _currentIndex--;
    } else if (index == _currentIndex) {
      _currentIndex = _currentIndex.clamp(0, _items.length - 1);
    }
    _structureChanged();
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
    _structureChanged();
  }

  void _shuffle() {
    if (_items.length <= 1) return;
    final current = currentItem;
    final rest = List.from(_items)..remove(current);
    rest.shuffle(Random());
    _items
      ..clear()
      ..add(current)
      ..addAll(rest);
    _currentIndex = 0;
    _shuffled = true;
  }

  void _unshuffle() {
    final current = currentItem;
    _items
      ..clear()
      ..addAll(_originalOrder);
    final idx = _items.indexOf(current);
    _currentIndex = idx >= 0 ? idx : 0;
    _shuffled = false;
  }

  void clear() {
    _source = null;
    _items.clear();
    _originalOrder.clear();
    _currentIndex = -1;
    _shuffled = false;
    _repeatMode = RepeatMode.none;
    _structureChanged();
  }

  void dispose() {
    _source = null;
    _queueChangedController.close();
  }
}
