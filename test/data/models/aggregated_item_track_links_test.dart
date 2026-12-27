import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';

AggregatedItem trackWith(Map<String, dynamic> raw) => AggregatedItem(
  id: 't1',
  serverId: 'srv',
  rawData: {'Type': 'Audio', ...raw},
);

void main() {
  group('albumLinkId', () {
    test('reads the album id, numeric ids included', () {
      expect(trackWith({'AlbumId': 'a1'}).albumLinkId, 'a1');
      expect(trackWith({'AlbumId': 42}).albumLinkId, '42');
    });

    test('a missing, empty or interpolated null id is no link', () {
      expect(trackWith(const {}).albumLinkId, isNull);
      expect(trackWith({'AlbumId': ''}).albumLinkId, isNull);
      expect(trackWith({'AlbumId': 'null'}).albumLinkId, isNull);
    });

    test('the parent folder is not taken for the album', () {
      expect(trackWith({'ParentId': 'folder'}).albumLinkId, isNull);
    });
  });

  group('artistLinks', () {
    test('lists the track artists before the album artists, each once', () {
      final track = trackWith({
        'ArtistItems': [
          {'Name': 'Daft Punk', 'Id': 'ar1'},
          {'Name': 'Pharrell Williams', 'Id': 'ar2'},
        ],
        'AlbumArtists': [
          {'Name': 'Daft Punk', 'Id': 'ar1'},
        ],
      });

      expect(track.artistLinks, [
        (id: 'ar1', name: 'Daft Punk'),
        (id: 'ar2', name: 'Pharrell Williams'),
      ]);
    });

    test('falls back to the album artists', () {
      // Plex only sends the album artist.
      final track = trackWith({
        'AlbumArtists': [
          {'Name': 'Radiohead', 'Id': '1234'},
        ],
      });

      expect(track.artistLinks, [(id: '1234', name: 'Radiohead')]);
    });

    test('leaves out entries without an id or a name', () {
      final track = trackWith({
        'ArtistItems': [
          {'Name': 'No Id'},
          {'Name': 'Null Id', 'Id': 'null'},
          {'Name': '', 'Id': 'ar3'},
          {'Id': 'ar4'},
          'not a map',
        ],
      });

      expect(track.artistLinks, isEmpty);
    });

    test('a track with no artist data has no links', () {
      expect(trackWith(const {}).artistLinks, isEmpty);
    });
  });
}
