import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/playback/queue_source.dart';
import 'package:playback_core/playback_core.dart';

void main() {
  for (final server in ['plex', 'jellyfin', 'emby']) {
    test('$server normalized saved-playlist fixture classifies only explicit launch', () {
      final playlist = AggregatedItem(id: '$server-playlist', serverId: server,
        rawData: {'Id': '$server-playlist', 'Type': 'Playlist', 'Name': 'Same name'});
      final queue = QueueService();
      addTearDown(queue.dispose);
      queue.setQueue([{'Id': 'single', 'Type': 'Movie'}], source: queueSourceFor(playlist));
      expect(queue.source?.kind, QueueSourceKind.playlist);
      final independentlyPlayedMember = AggregatedItem(id: 'single', serverId: server,
        rawData: {'Type': 'Movie', 'Name': 'Same name', 'PlaylistId': playlist.id});
      queue.setQueue([independentlyPlayedMember], source: queueSourceFor(independentlyPlayedMember));
      expect(queue.source, isNull);
    });
  }
  test('missing parent, virtual library, and BoxSet collection order stay unclassified', () {
    expect(queueSourceFor(null), isNull);
    for (final type in ['CollectionFolder', 'BoxSet', 'Series', 'Season', 'Episode', 'Audio']) {
      expect(queueSourceFor(AggregatedItem(id: 'id', serverId: 'fixture', rawData: {'Type': type})), isNull);
    }
    expect(queueSourceFor(AggregatedItem(id: '', serverId: 'fixture', rawData: {'Type': 'Playlist'})), isNull);
  });
}
