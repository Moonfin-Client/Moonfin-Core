import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/audio_track_logic.dart';

void main() {
  group('isCommentaryAudioStream', () {
    test('returns true when IsCommentary is true', () {
      expect(
        isCommentaryAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'IsCommentary': true,
        }),
        isTrue,
      );
    });

    test('returns true when DisplayTitle/Title/Name contains commentary keyword', () {
      expect(
        isCommentaryAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Title': 'Director\'s Commentary',
        }),
        isTrue,
      );
      expect(
        isCommentaryAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'DisplayTitle': 'Commentary by Director',
        }),
        isTrue,
      );
      expect(
        isCommentaryAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Name': 'commentary',
        }),
        isTrue,
      );
    });

    test('returns false for normal stream', () {
      expect(
        isCommentaryAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Title': 'Feature Audio',
        }),
        isFalse,
      );
    });
  });

  group('computeEffectiveAudioIndex', () {
    final List<Map<String, dynamic>> testStreams = [
      {
        'Type': 'Audio',
        'Index': 0,
        'Language': 'fre',
        'IsDefault': true,
        'Channels': 2,
      },
      {
        'Type': 'Audio',
        'Index': 1,
        'Language': 'eng',
        'IsDefault': false,
        'Channels': 6,
      },
      {
        'Type': 'Audio',
        'Index': 2,
        'Language': 'spa',
        'IsDefault': false,
        'Channels': 2,
      },
      {
        'Type': 'Audio',
        'Index': 3,
        'Language': 'eng',
        'IsDefault': false,
        'Title': 'Director Commentary',
        'Channels': 2,
      },
    ];

    test('returns explicit index if valid and exists', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        explicitAudioIndex: 2,
      );
      expect(index, 2);
    });

    test('returns null when streams are empty', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: [],
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'spa',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, isNull);
    });

    test('filters out commentary tracks if non-commentary exists', () {
      // spanish preferred, but spain commentary has 'spa'.
      final streamsWithCommentary = [
        {
          'Type': 'Audio',
          'Index': 0,
          'Language': 'spa',
          'Title': 'Spanish Commentary',
          'Channels': 2,
        },
        {
          'Type': 'Audio',
          'Index': 1,
          'Language': 'spa',
          'Title': 'Spanish Feature Audio',
          'Channels': 2,
        },
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: streamsWithCommentary,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'eng',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 1);
    });

    test('returns commentary if only commentary tracks exist', () {
      final commentaryOnly = [
        {
          'Type': 'Audio',
          'Index': 0,
          'Language': 'spa',
          'Title': 'Commentary 1',
          'Channels': 2,
        },
        {
          'Type': 'Audio',
          'Index': 1,
          'Language': 'spa',
          'Title': 'Commentary 2',
          'Channels': 2,
        },
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: commentaryOnly,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'eng',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 0);
    });

    test('matches preferred language first', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 2); // spa is Index 2
    });

    test('matches fallback language if preferred not found', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'jpn',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 0); // fre is Index 0
    });

    test('falls back to English if preferred and fallback not found', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'jpn',
        fallbackAudioLanguage: 'ger',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 1); // eng is Index 1
    });

    test('falls back to default/first track if nothing matched', () {
      final unmatchedStreams = [
        {
          'Type': 'Audio',
          'Index': 0,
          'Language': 'jpn',
          'IsDefault': false,
          'Channels': 2,
        },
        {
          'Type': 'Audio',
          'Index': 1,
          'Language': 'ger',
          'IsDefault': true,
          'Channels': 2,
        },
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: unmatchedStreams,
        preferredAudioLanguage: 'fre',
        fallbackAudioLanguage: 'spa',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 1); // default track Index 1
    });

    test('preferDefaultAudioTrack = true prioritizes IsDefault track regardless of language match', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: true,
        preferAudioDescription: false,
      );
      expect(index, 0); // fre has IsDefault == true, SPA does not.
    });

    test('preferDefaultAudioTrack = false prioritizes language match over default track', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: testStreams,
        preferredAudioLanguage: 'spa',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 2); // Spanish (Index 2) preferred over French default (Index 0)
    });

    test('breaks ties using higher channel count (surround sound)', () {
      final sameLangStreams = [
        {
          'Type': 'Audio',
          'Index': 0,
          'Language': 'eng',
          'Channels': 2,
        },
        {
          'Type': 'Audio',
          'Index': 1,
          'Language': 'eng',
          'Channels': 6,
        },
        {
          'Type': 'Audio',
          'Index': 2,
          'Language': 'eng',
          'Channels': 2,
        },
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: sameLangStreams,
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 1); // 6 channels is Index 1
    });

    test('breaks ties of channel count using original index order', () {
      final sameLangSameChannel = [
        {
          'Type': 'Audio',
          'Index': 2,
          'Language': 'eng',
          'Channels': 6,
        },
        {
          'Type': 'Audio',
          'Index': 0,
          'Language': 'eng',
          'Channels': 6,
        },
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: sameLangSameChannel,
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 0); // original index order (0 before 2)
    });

    final List<Map<String, dynamic>> rememberedStreams = [
      {'Type': 'Audio', 'Index': 0, 'Language': 'jpn', 'Title': 'Stereo', 'Channels': 2},
      {'Type': 'Audio', 'Index': 1, 'Language': 'jpn', 'Title': 'Surround', 'Channels': 6},
      {'Type': 'Audio', 'Index': 2, 'Language': 'spa', 'Channels': 2},
    ];

    test('remembered index wins over ranking', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: rememberedStreams,
        preferredAudioLanguage: 'jpn',
        fallbackAudioLanguage: 'spa',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        lastExplicitAudioIndex: 0,
      );
      expect(index, 0);
    });

    test('remembered index outside the matched language is ignored', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: rememberedStreams,
        preferredAudioLanguage: 'jpn',
        fallbackAudioLanguage: 'spa',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        lastExplicitAudioIndex: 2,
      );
      expect(index, 1); // surround jpn, not the spa track
    });

    test('remembered title matches trimmed and case-insensitive when the index moved', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: rememberedStreams,
        preferredAudioLanguage: 'jpn',
        fallbackAudioLanguage: 'spa',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        lastExplicitAudioIndex: 5,
        lastExplicitAudioTitle: ' STEREO ',
      );
      expect(index, 0);
    });
  });

  group('isAudioDescriptionAudioStream', () {
    test('returns true when IsAudioDescription is true', () {
      expect(
        isAudioDescriptionAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'IsAudioDescription': true,
        }),
        isTrue,
      );
    });

    test('returns true when DisplayTitle/Title/Name contains AD keywords', () {
      expect(
        isAudioDescriptionAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Title': 'Descriptive Audio',
        }),
        isTrue,
      );
      expect(
        isAudioDescriptionAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'DisplayTitle': 'Audio Description',
        }),
        isTrue,
      );
      expect(
        isAudioDescriptionAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Name': 'English AD',
        }),
        isTrue,
      );
    });

    test('returns false for normal stream', () {
      expect(
        isAudioDescriptionAudioStream({
          'Type': 'Audio',
          'Index': 1,
          'Title': 'Feature Audio',
        }),
        isFalse,
      );
    });
  });

  group('computeEffectiveAudioIndex with preferAudioDescription', () {
    final adStreams = [
      {
        'Type': 'Audio',
        'Index': 0,
        'Language': 'eng',
        'Title': 'English Normal',
        'Channels': 2,
      },
      {
        'Type': 'Audio',
        'Index': 1,
        'Language': 'eng',
        'Title': 'English Descriptive Audio',
        'Channels': 2,
      },
    ];

    test('preferAudioDescription = false filters out AD tracks if normal exists', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: adStreams,
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 0);
    });

    test('preferAudioDescription = false does not filter out AD tracks if only AD exists', () {
      final onlyAd = [
        {
          'Type': 'Audio',
          'Index': 1,
          'Language': 'eng',
          'Title': 'English Descriptive Audio',
          'Channels': 2,
        }
      ];
      final index = computeEffectiveAudioIndex(
        audioStreams: onlyAd,
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 1);
    });

    test('preferAudioDescription = true ranks AD tracks higher', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: adStreams,
        preferredAudioLanguage: 'eng',
        fallbackAudioLanguage: 'fre',
        preferDefaultAudioTrack: false,
        preferAudioDescription: true,
      );
      expect(index, 1);
    });
  });

  group('computeEffectiveAudioIndex with originallanguage', () {
    final frenchFilmStreams = [
      {
        'Type': 'Audio',
        'Index': 2,
        'Language': 'pol',
        'Title': 'Polish AC3 5.1',
        'Channels': 6,
        'IsDefault': true,
      },
      {
        'Type': 'Audio',
        'Index': 3,
        'Language': 'fre',
        'Title': 'French DTS-HD MA 5.1',
        'Channels': 6,
        'IsOriginal': true,
      },
      {
        'Type': 'Audio',
        'Index': 4,
        'Language': 'fre',
        'Title': 'French AC3 5.1',
        'Channels': 6,
        'IsOriginal': true,
      },
      {
        'Type': 'Audio',
        'Index': 5,
        'Language': 'eng',
        'Title': 'Komentarz reżysera',
        'Channels': 2,
      },
    ];

    test('prefers IsOriginal track over IsDefault and English fallback', () {
      final index = computeEffectiveAudioIndex(
        audioStreams: frenchFilmStreams,
        preferredAudioLanguage: 'originallanguage',
        fallbackAudioLanguage: '',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        originalLanguage: 'fr',
      );
      expect(index, 3);
    });

    test('matches item originalLanguage when no stream is flagged IsOriginal', () {
      final unflagged = frenchFilmStreams
          .map((s) => Map<String, dynamic>.from(s)..remove('IsOriginal'))
          .toList();
      final index = computeEffectiveAudioIndex(
        audioStreams: unflagged,
        preferredAudioLanguage: 'OriginalLanguage',
        fallbackAudioLanguage: '',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
        originalLanguage: 'fr',
      );
      expect(index, 3);
    });

    test('falls back to fallbackAudioLanguage when no original metadata exists', () {
      final unflagged = frenchFilmStreams
          .map((s) => Map<String, dynamic>.from(s)..remove('IsOriginal'))
          .toList();
      final index = computeEffectiveAudioIndex(
        audioStreams: unflagged,
        preferredAudioLanguage: 'originallanguage',
        fallbackAudioLanguage: 'pol',
        preferDefaultAudioTrack: false,
        preferAudioDescription: false,
      );
      expect(index, 2);
    });
  });

  group("computeEffectiveAudioIndex with the server's pick", () {
    Map<String, dynamic> audio(
      int index,
      String language, {
      bool isDefault = false,
      String? title,
      int channels = 2,
    }) => {
      'Type': 'Audio',
      'Index': index,
      'Language': language,
      'IsDefault': isDefault,
      'Channels': channels,
      'Title': ?title,
    };

    int? pick(
      List<Map<String, dynamic>> streams, {
      int? server,
      String preferred = 'auto',
      String fallback = '',
      bool preferDefault = false,
      bool described = false,
    }) => computeEffectiveAudioIndex(
      audioStreams: streams,
      preferredAudioLanguage: preferred,
      fallbackAudioLanguage: fallback,
      preferDefaultAudioTrack: preferDefault,
      preferAudioDescription: described,
      serverAudioIndex: server,
    );

    final dual = [
      audio(1, 'eng', isDefault: true, channels: 6),
      audio(2, 'jpn'),
    ];

    test('takes it over English and the flagged default', () {
      expect(pick(dual, server: 2), 2);
      expect(pick(dual, server: 1), 1);
    });

    test('falls back to English without one, or with one not in the file', () {
      expect(pick(dual), 1);
      expect(pick(dual, server: 9), 1);
    });

    test('comes after the viewer\'s languages and default track setting', () {
      expect(pick(dual, server: 2, preferred: 'eng'), 1);
      expect(pick(dual, server: 2, fallback: 'eng'), 1);
      expect(pick(dual, server: 2, preferDefault: true), 1);
    });

    final withDescribed = [
      audio(1, 'eng', isDefault: true),
      audio(2, 'eng', title: 'Audio Description'),
      audio(3, 'jpn'),
      audio(4, 'jpn', title: 'Audio Description'),
    ];

    group('with described audio preferred', () {
      int? pick(
        String? serverLanguage, {
        String? describedLanguage = 'eng',
        String fallback = '',
        bool described = true,
      }) => computeEffectiveAudioIndex(
        audioStreams: [
          {'Type': 'Audio', 'Index': 1, 'Language': serverLanguage},
          {
            'Type': 'Audio',
            'Index': 2,
            'Language': describedLanguage,
            'Title': 'Audio Description',
          },
        ],
        preferredAudioLanguage: 'auto',
        fallbackAudioLanguage: fallback,
        preferDefaultAudioTrack: false,
        preferAudioDescription: described,
        serverAudioIndex: 1,
      );

      test('takes it when the server pick has no language', () {
        expect(pick(null), 2);
        expect(pick(null, describedLanguage: null), 2);
        expect(pick('und'), 2);
        expect(pick(null, described: false), 1);
      });

      test('keeps a server pick that is already described', () {
        for (final language in [null, 'eng']) {
          final streams = [
            {
              'Type': 'Audio',
              'Index': 1,
              'Language': language,
              'Title': 'Audio Description',
              'Channels': 2,
            },
            {
              'Type': 'Audio',
              'Index': 2,
              'Language': language ?? 'fre',
              'Title': 'Audio Description',
              'Channels': 6,
            },
          ];
          expect(
            computeEffectiveAudioIndex(
              audioStreams: streams,
              preferredAudioLanguage: 'auto',
              fallbackAudioLanguage: '',
              preferDefaultAudioTrack: false,
              preferAudioDescription: true,
              serverAudioIndex: 1,
            ),
            1,
          );
        }
      });

      test('keeps the server language over described audio in another', () {
        expect(pick('jpn'), 1);
      });

      test('takes it in the fallback language', () {
        expect(pick('jpn', fallback: 'eng'), 2);
      });
    });

    test('finds described audio in its language when that is preferred', () {
      expect(pick(withDescribed, server: 3, described: true), 4);
      expect(pick(withDescribed, server: 1, described: true), 2);
      expect(pick(dual, server: 2, described: true), 2);
    });

    test('swaps a described or commentary pick for a plain track', () {
      expect(pick(withDescribed, server: 4), 3);
      expect(
        pick([
          audio(1, 'eng'),
          audio(2, 'jpn', title: 'Commentary'),
          audio(3, 'jpn'),
        ], server: 2),
        3,
      );
    });

    test('keeps a track without a language', () {
      expect(
        pick([
          audio(1, 'eng'),
          {'Type': 'Audio', 'Index': 2},
        ], server: 2),
        2,
      );
    });
  });
}
