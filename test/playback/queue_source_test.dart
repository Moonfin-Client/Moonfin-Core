import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

void main() {
  test('playlist classification is committed with queue and released with it', () {
    final queue = QueueService();
    addTearDown(queue.dispose);
    const source = QueueSource.playlist();
    queue.setQueue(['single'], source: source);
    expect(queue.source?.kind, QueueSourceKind.playlist);
    queue.addItems(['second']);
    queue.next();
    queue.previous();
    queue.toggleShuffle();
    queue.toggleRepeat();
    expect(queue.source, same(source));
    queue.setQueue(['ordinary']);
    expect(queue.source, isNull);
    queue.setQueue([], source: source);
    expect(queue.source, isNull);
    queue.setQueue(['single'], source: source);
    queue.removeAt(0);
    expect(queue.source, isNull);
    queue.setQueue(['single'], source: source);
    queue.clear();
    expect(queue.source, isNull);
  });
}
