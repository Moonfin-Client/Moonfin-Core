import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/download_quality.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/download_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shaped like the server responses for a movie with a 1080p and a 720p
/// version. Jellyfin's source Id is the version's own item id. Emby
/// prefixes it and names the item in ItemId. The top level MediaStreams are
/// the item's own file, which on Emby isn't its default first source.
Map<String, dynamic> _source(
  String id, {
  String? itemId,
  required String container,
  required int size,
  required int subtitleIndex,
}) => {
  'Id': id,
  'ItemId': ?itemId,
  'Container': container,
  'Size': size,
  'MediaStreams': [
    {'Type': 'Video', 'Index': 0},
    {'Type': 'Subtitle', 'Index': subtitleIndex},
  ],
};

AggregatedItem _movie(
  String id,
  List<Map<String, dynamic>> sources, {
  int ownSource = 0,
}) => AggregatedItem(
  id: id,
  serverId: 's1',
  rawData: {
    'Id': id,
    'Name': 'Version Test',
    'Type': 'Movie',
    'MediaSources': sources,
    'MediaStreams': sources[ownSource]['MediaStreams'],
  },
);

final _jellyfin = _movie('jf1080', [
  _source('jf1080', container: 'mp4', size: 55122, subtitleIndex: 2),
  _source('jf720', container: 'webm', size: 7785066, subtitleIndex: 3),
]);

final _emby = _movie('23', [
  _source(
    'mediasource_24',
    itemId: '24',
    container: 'webm',
    size: 7785066,
    subtitleIndex: 3,
  ),
  _source(
    'mediasource_23',
    itemId: '23',
    container: 'mp4',
    size: 55122,
    subtitleIndex: 2,
  ),
], ownSource: 1);

int _subtitleIndex(AggregatedItem item) =>
    item.mediaStreams.firstWhere((s) => s['Type'] == 'Subtitle')['Index']
        as int;

void main() {
  group('withPreferredMediaSource', () {
    test('moves the picked version to the front', () {
      final picked = withPreferredMediaSource(_jellyfin, 'jf720');

      expect(picked.mediaSources.map((s) => s['Id']), ['jf720', 'jf1080']);
      expect(picked.id, 'jf1080');
      expect(picked.serverId, 's1');
    });

    test('size, runtime and the top level streams follow the picked version', () {
      final cut = _movie('cuts', [
        {..._source('dc', container: 'mkv', size: 9000, subtitleIndex: 2), 'RunTimeTicks': 72000000000},
        {..._source('th', container: 'mp4', size: 7785066, subtitleIndex: 3), 'RunTimeTicks': 60000000000},
      ]);
      final picked = withPreferredMediaSource(cut, 'th');

      expect(
        estimateDownloadSizeBytes(picked, DownloadQuality.original),
        7785066,
      );
      expect(picked.runtime, const Duration(minutes: 100));
      expect(_subtitleIndex(picked), 3);
    });

    test('an Emby default pick takes its streams from the first source', () {
      final picked = withPreferredMediaSource(_emby, 'mediasource_24');

      expect(picked.mediaSources.map((s) => s['Id']), [
        'mediasource_24',
        'mediasource_23',
      ]);
      expect(_subtitleIndex(_emby), 2);
      expect(_subtitleIndex(picked), 3);
    });

    test('leaves the item alone for a single source or an unknown id', () {
      final single = _movie('solo', [
        _source('solo', container: 'mkv', size: 1, subtitleIndex: 2),
      ]);

      expect(
        identical(withPreferredMediaSource(single, 'solo'), single),
        isTrue,
      );
      expect(
        identical(withPreferredMediaSource(_jellyfin, 'missing'), _jellyfin),
        isTrue,
      );
      expect(
        identical(withPreferredMediaSource(_jellyfin, null), _jellyfin),
        isTrue,
      );
    });

    test("doesn't change the original item", () {
      withPreferredMediaSource(_emby, 'mediasource_23');

      expect(_emby.mediaSources.first['Id'], 'mediasource_24');
    });
  });

  group('mediaSourceItemId', () {
    test('a Jellyfin version is served by its source id', () {
      expect(mediaSourceItemId(_jellyfin), 'jf1080');
      expect(
        mediaSourceItemId(withPreferredMediaSource(_jellyfin, 'jf720')),
        'jf720',
      );
    });

    test('an Emby version is served by its ItemId', () {
      expect(mediaSourceItemId(_emby), '24');
      expect(
        mediaSourceItemId(withPreferredMediaSource(_emby, 'mediasource_23')),
        '23',
      );
    });

    test('a single-version item keeps its own id', () {
      final single = _movie('solo', [
        _source(
          'mediasource_99',
          itemId: '99',
          container: 'mkv',
          size: 1,
          subtitleIndex: 2,
        ),
      ]);

      expect(mediaSourceItemId(single), 'solo');
      expect(
        mediaSourceItemId(
          AggregatedItem(id: 'bare', serverId: 's1', rawData: const {}),
        ),
        'bare',
      );
    });
  });

  group('transcodeAudioStreamIndex', () {
    late UserPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues(const {});
      final store = PreferenceStore();
      await store.init();
      prefs = UserPreferences(store);
    });

    List<Map<String, dynamic>> audioTracks() => [
      {'Type': 'Video', 'Index': 0},
      {'Type': 'Audio', 'Index': 1, 'Language': 'fre', 'IsDefault': true},
      {'Type': 'Audio', 'Index': 2, 'Language': 'jpn'},
    ];

    final audioTest = _movie('audio', [
      {'Id': 'audio', 'MediaStreams': audioTracks()},
    ]);

    test('keeps the track picked on the details page', () {
      expect(transcodeAudioStreamIndex(audioTest, 2, prefs), 2);
    });

    test('follows the default audio language with no pick', () async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'jpn');

      expect(transcodeAudioStreamIndex(audioTest, null, prefs), 2);
    });

    test('takes the flagged default over the first track', () {
      final item = _movie('show', [
        {
          'Id': 'show',
          'MediaStreams': [
            {'Type': 'Audio', 'Index': 1, 'Language': 'fre'},
            {'Type': 'Audio', 'Index': 2, 'Language': 'jpn', 'IsDefault': true},
          ],
        },
      ]);

      expect(transcodeAudioStreamIndex(item, null, prefs), 2);
    });

    test("ignores a pick the version doesn't have", () async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'jpn');

      expect(transcodeAudioStreamIndex(audioTest, 5, prefs), 2);
    });

    test("reads the first source's tracks over the top level ones", () async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'jpn');
      final item = AggregatedItem(
        id: 'other',
        serverId: 's1',
        rawData: {
          'MediaSources': [
            {'Id': 'first', 'MediaStreams': audioTracks()},
          ],
          'MediaStreams': [
            {'Type': 'Audio', 'Index': 1, 'Language': 'jpn'},
          ],
        },
      );

      expect(transcodeAudioStreamIndex(item, null, prefs), 2);
    });
  });

  group('batchDownloadVersionOptions', () {
    Map<String, dynamic> videoSource(
      String id, {
      String? name,
      String? container,
      int? width,
      int? height,
      String? codec,
      String? videoRangeType,
      required int size,
    }) => {
      'Id': id,
      'Name': ?name,
      'Container': ?container,
      'Size': size,
      'MediaStreams': [
        if (width != null || height != null || codec != null)
          {
            'Type': 'Video',
            'Index': 0,
            'Width': ?width,
            'Height': ?height,
            'Codec': ?codec,
            'VideoRangeType': ?videoRangeType,
          },
      ],
    };

    AggregatedItem episode(
      String id,
      String title,
      List<Map<String, dynamic>> sources,
    ) => AggregatedItem(
      id: id,
      serverId: 's1',
      rawData: {
        'Id': id,
        'Name': title,
        'Type': 'Episode',
        'MediaSources': sources,
        'MediaStreams': sources.first['MediaStreams'],
      },
    );

    test('returns empty when every item has only one version', () {
      final items = [
        episode('e1', 'Pilot', [
          videoSource('e1-0', container: 'mkv', width: 1920, height: 1080, size: 100),
        ]),
        episode('e2', 'Second', [
          videoSource('e2-0', container: 'mkv', width: 1920, height: 1080, size: 100),
        ]),
      ];

      expect(batchDownloadVersionOptions(items), isEmpty);
    });

    test('groups multi-version episodes by resolution, codec and container and '
        'reorders chosen sources across the batch', () {
      final items = [
        episode('3953', 'The Magic Xylophone', [
          videoSource(
            '3953-0',
            name: 'Bluey - S01E01 - 1080p',
            container: 'mkv',
            width: 1920,
            height: 1080,
            codec: 'hevc',
            size: 96651501,
          ),
          videoSource(
            '3953-1',
            name: 'Bluey - S01E01 - iPad',
            container: 'mp4',
            width: 1280,
            height: 720,
            codec: 'hevc',
            size: 43402842,
          ),
        ]),
        episode('3954', 'Hospital', [
          videoSource(
            '3954-0',
            name: 'Bluey - S01E02 - 1080p',
            container: 'mkv',
            width: 1920,
            height: 1080,
            codec: 'hevc',
            size: 96678912,
          ),
          videoSource(
            '3954-1',
            name: 'Bluey - S01E02 - iPad',
            container: 'mp4',
            width: 1280,
            height: 720,
            codec: 'hevc',
            size: 41523609,
          ),
        ]),
      ];

      final options = batchDownloadVersionOptions(items);
      expect(options.map((o) => o.label), [
        '1080p • HEVC • MKV',
        '720p • HEVC • MP4',
      ]);
      expect(options[1].matchedItemCount, 2);

      final applied = options[1].apply(items);
      expect(applied[0].mediaSources.first['Id'], '3953-1');
      expect(applied[1].mediaSources.first['Id'], '3954-1');
      expect(sourceSizeBytes(applied[0]), 43402842);
      expect(sourceSizeBytes(applied[1]), 41523609);
    });

    test('distinguishes shared edition tags and mixed single-version items', () {
      final items = [
        _movie('m1', [
          videoSource(
            'm1-dc',
            name: 'Version Test - Director\'s Cut',
            container: 'mkv',
            width: 1920,
            height: 1080,
            codec: 'hevc',
            size: 5000,
          ),
          videoSource(
            'm1-th',
            name: 'Version Test - Theatrical',
            container: 'mkv',
            width: 1920,
            height: 1080,
            codec: 'hevc',
            size: 4000,
          ),
        ]),
        _movie('m2', [
          videoSource(
            'm2-only',
            container: 'mkv',
            width: 1920,
            height: 1080,
            codec: 'hevc',
            size: 3000,
          ),
        ]),
      ];

      final options = batchDownloadVersionOptions(items);
      expect(options.map((o) => o.label), [
        'Director\'s Cut • 1080p • HEVC • MKV',
        'Theatrical • 1080p • HEVC • MKV',
      ]);
      expect(options[1].matchedItemCount, 1);

      final applied = options[1].apply(items);
      expect(applied[0].mediaSources.first['Id'], 'm1-th');
      expect(identical(applied[1], items[1]), isTrue);
    });

    test('does not repeat a shared tag that duplicates a media trait', () {
      final items = [
        episode('e1', 'Ep 1', [
          videoSource('e1-a', name: '1080p', container: 'mkv', width: 1920, height: 1080, size: 200),
          videoSource('e1-b', name: '720p', container: 'mp4', width: 1280, height: 720, size: 100),
        ]),
        episode('e2', 'Ep 2', [
          videoSource('e2-a', name: '1080p', container: 'mkv', width: 1920, height: 1080, size: 200),
          videoSource('e2-b', name: '720p', container: 'mp4', width: 1280, height: 720, size: 100),
        ]),
      ];

      final options = batchDownloadVersionOptions(items);
      expect(options.map((o) => o.label), ['1080p • MKV', '720p • MP4']);
    });

    test('falls back to numbered labels when sources carry no traits or names', () {
      final items = [
        episode('e1', 'Ep 1', [
          videoSource('e1-a', size: 200),
          videoSource('e1-b', size: 100),
        ]),
      ];

      final options = batchDownloadVersionOptions(
        items,
        fallbackVersionLabel: (n) => 'Ver #$n',
      );
      expect(options.map((o) => o.label), ['Ver #1', 'Ver #2']);
      expect(options[1].apply(items).single.mediaSources.first['Id'], 'e1-b');
    });

    test('groups colliding technical traits across episodes by slot rather '
        'than splitting on episode-specific names', () {
      final items = [
        episode('e1', 'Ep 1', [
          videoSource('e1-hi', name: 'Show S01E01 Remux', container: 'mkv', width: 1920, height: 1080, size: 500),
          videoSource('e1-lo', name: 'Show S01E01 Web', container: 'mkv', width: 1920, height: 1080, size: 200),
        ]),
        episode('e2', 'Ep 2', [
          videoSource('e2-hi', name: 'Show S01E02 Remux', container: 'mkv', width: 1920, height: 1080, size: 510),
          videoSource('e2-lo', name: 'Show S01E02 Web', container: 'mkv', width: 1920, height: 1080, size: 210),
        ]),
      ];

      final options = batchDownloadVersionOptions(items);
      expect(options.map((o) => o.label), [
        '1080p • MKV',
        '1080p • MKV (2)',
      ]);
      final applied = options[1].apply(items);
      expect(applied.map((i) => i.mediaSources.first['Id']), ['e1-lo', 'e2-lo']);
    });

    test('structured occurrence key does not collide when a shared name '
        'already ends with #2', () {
      final items = [
        episode('e1', 'Ep 1', [
          videoSource('e1-1', name: 'Cut', size: 300),
          videoSource('e1-2', name: 'Cut#2', size: 200),
          videoSource('e1-3', name: 'Cut', size: 100),
        ]),
        episode('e2', 'Ep 2', [
          videoSource('e2-1', name: 'Cut', size: 300),
          videoSource('e2-2', name: 'Cut#2', size: 200),
          videoSource('e2-3', name: 'Cut', size: 100),
        ]),
      ];

      final options = batchDownloadVersionOptions(items);
      expect(options, hasLength(3));
      expect(options[1].apply(items).first.mediaSources.first['Id'], 'e1-2');
      expect(options[2].apply(items).first.mediaSources.first['Id'], 'e1-3');
    });
  });
}
