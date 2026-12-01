import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/util/subtitle_track_logic.dart';
import 'fixture_loader.dart';

void main() {
  final streams = loadFixture('subtitle_streams.json');
  group('isExternalSubtitleStream', () {
    test('returns true when IsExternal flag is true', () {
      final stream = streams.firstWhere((s) => s['Index'] == 6);
      expect(isExternalSubtitleStream(stream), isTrue);
    });

    test('returns true when DeliveryMethod is external', () {
      final stream = streams.firstWhere((s) => s['Index'] == 7);
      expect(isExternalSubtitleStream(stream), isTrue);
    });

    test('returns false when neither flag is set', () {
      final stream = streams.firstWhere((s) => s['Index'] == 3);
      expect(isExternalSubtitleStream(stream), isFalse);
    });
  });
  group('isSdhSubtitleStream', () {
    test('returns true when IsHearingImpaired flag is true', () {
      final stream = streams.firstWhere((s) => s['Index'] == 4);
      expect(isSdhSubtitleStream(stream), isTrue);
    });

    test('returns true when title contains SDH keyword', () {
      final stream = streams.firstWhere((s) => s['Index'] == 5);
      expect(isSdhSubtitleStream(stream), isTrue);
    });

    test('returns false for a normal track', () {
      final stream = streams.firstWhere((s) => s['Index'] == 3);
      expect(isSdhSubtitleStream(stream), isFalse);
    });
  });
  group('isSpecialSubtitleStream', () {
    test('returns true when IsCommentary flag is true', () {
      expect(isSpecialSubtitleStream({'IsCommentary': true}), isTrue);
    });

    test('returns true when title contains commentary/jump scare keywords', () {
      expect(isSpecialSubtitleStream({'Title': 'Director\'s Commentary'}), isTrue);
      expect(isSpecialSubtitleStream({'DisplayTitle': 'Jump scare warnings'}), isTrue);
    });

    test('returns false for normal tracks', () {
      expect(isSpecialSubtitleStream({'Title': 'English (SDH)'}), isFalse);
    });
  });
  group('isTextSubtitleStream', () {
    test('returns true for IsTextSubtitleStream flag or text codecs', () {
      expect(isTextSubtitleStream({'IsTextSubtitleStream': true}), isTrue);
      expect(isTextSubtitleStream({'Codec': 'subrip'}), isTrue);
      expect(isTextSubtitleStream({'Codec': 'srt'}), isTrue);
      expect(isTextSubtitleStream({'Codec': 'vtt'}), isTrue);
      expect(isTextSubtitleStream({'Codec': 'ass'}), isTrue);
    });

    test('returns false for bitmap codecs even if flag is not set', () {
      expect(isTextSubtitleStream({'Codec': 'pgs'}), isFalse);
      expect(isTextSubtitleStream({'Codec': 'vobsub'}), isFalse);
    });
  });
  group('sortedSubtitleStream', () {
    test('places internal streams before external streams', () {
      final sorted = sortedSubtitleStreams(streams);
      final firstExternal = sorted.indexWhere((s) => isExternalSubtitleStream(s));
      final lastInternal = sorted.lastIndexWhere((s) => !isExternalSubtitleStream(s));
      expect(lastInternal < firstExternal, isTrue);
    });
    test('preserves order within each group', () {
      final internals = streams.where((s) => !isExternalSubtitleStream(s)).toList();
      final sorted = sortedSubtitleStreams(streams);
      final sortedInternals = sorted.where((s) => !isExternalSubtitleStream(s)).toList();
      expect(sortedInternals.map((s) => s['Index']), internals.map((s) => s['Index']));
    });
  });
  group('computeEffectiveSubtitleIndex', () {
    test('returns selectedSubtitleIndex when set', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: 99,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        99,
      );
    });
    test('returns activePlaybackSubtitleIndex when no selection', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: 5,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        5,
      );
    });
    test('returns -1 for SubtitleMode.none', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.none,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        -1,
      );
    });
    // exclude forced track — Index 2 is forced
    final nonForced = streams.where((s) => s['IsForced'] != true).toList();
    test('selects preferred language track', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: nonForced,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        3,
      );
    });
    test('prefers fancy (PGS) SDH track over normal (SRT) SDH track when pgsDirectPlay is true', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        5, // Index 5 is PGS SDH, Index 4 is SRT SDH
      );
    });
    test('prefers normal (SRT) SDH track when pgsDirectPlay is false', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: true,
          pgsDirectPlay: false,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        4, // Index 4 is SRT SDH
      );
    });
    test('prefers external SDH track over internal non-SDH track when preferSdh is true', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - External SDH",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": true,
          "IsExternal": true,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - Internal Normal",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        1,
      );
    });
    test('prefers text (SRT) SDH track over bitmap (PGS) SDH track when preferTextSubtitles is true even with pgsDirectPlay', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: true,
          preferTextSubtitles: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        4, // Index 4 is SRT SDH, beating Index 5 PGS SDH
      );
    });
    test('prefers external subtitle over internal subtitle when preferExternalSubtitles is true', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          preferExternalSubtitles: true,
          pgsDirectPlay: false,
          assDirectPlay: false,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        6, // Index 6 is External SRT, beating Index 3 Internal SRT
      );
    });
    test('prefers external text over internal PGS when both preferTextSubtitles and preferExternalSubtitles are true', () {
      final customStreams = [
        {
          "Codec": "pgs",
          "Language": "eng",
          "DisplayTitle": "English - Internal PGS",
          "IsDefault": true,
          "IsForced": false,
          "IsExternal": false,
          "Index": 1,
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - External SRT",
          "IsDefault": false,
          "IsForced": false,
          "IsExternal": true,
          "Index": 2,
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          preferTextSubtitles: true,
          preferExternalSubtitles: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2, // External SRT beats Internal PGS
      );
    });
    test('prefers internal text over external bitmap when preferTextSubtitles is true even with preferExternalSubtitles true', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - Internal SRT",
          "IsDefault": false,
          "IsForced": false,
          "IsExternal": false,
          "Index": 1,
        },
        {
          "Codec": "pgs",
          "Language": "eng",
          "DisplayTitle": "English - External PGS",
          "IsDefault": false,
          "IsForced": false,
          "IsExternal": true,
          "Index": 2,
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          preferTextSubtitles: true,
          preferExternalSubtitles: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        1, // Internal Text beats External Bitmap
      );
    });
    test('a forced external sidecar does not beat the full internal track when preferExternalSubtitles is true', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - Internal SRT",
          "IsDefault": false,
          "IsForced": false,
          "IsExternal": false,
          "Index": 1,
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English Forced - External SRT",
          "IsDefault": false,
          "IsForced": true,
          "IsExternal": true,
          "Index": 2,
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          preferExternalSubtitles: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        1,
      );
    });
    test('a forced text track does not beat the full default PGS track when preferTextSubtitles is true', () {
      final customStreams = [
        {
          "Codec": "pgssub",
          "Language": "eng",
          "DisplayTitle": "English - PGS",
          "IsDefault": true,
          "IsForced": false,
          "IsExternal": false,
          "Index": 1,
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English Forced - SRT",
          "IsDefault": false,
          "IsForced": true,
          "IsExternal": false,
          "Index": 2,
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.flagged,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          preferTextSubtitles: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        1,
      );
    });
    test('prefers internal SDH track over external non-SDH track when preferSdh is false', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - External Non-SDH",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": true,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English - Internal SDH",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": true,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2,
      );
    });
    test('prefers normal English SDH track over English Jump scare warnings track', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "Jump scare warnings",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English (SDH)",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": true,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2,
      );
    });
    test('deprioritizes an English commentary track over normal English dialogue when preferSdh is true', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English Commentary",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: true,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2,
      );
    });
    test('falls back to English when both preferred and fallback languages are not found', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "jpn",
          "DisplayTitle": "Japanese",
          "IsDefault": true,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'tha',
          fallbackLanguage: 'kor',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2, // English track (Index 2) preferred over default Japanese track due to English fallback rule
      );
    });
    test('falls back to non-default English track in flagged mode when preferred and fallback are unavailable', () {
      final customStreams = [
        {
          "Codec": "subrip",
          "Language": "jpn",
          "DisplayTitle": "Japanese",
          "IsDefault": true,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 1
        },
        {
          "Codec": "subrip",
          "Language": "eng",
          "DisplayTitle": "English",
          "IsDefault": false,
          "IsForced": false,
          "IsHearingImpaired": false,
          "IsExternal": false,
          "Index": 2
        },
      ];
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: customStreams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.flagged,
          preferredLanguage: 'tha',
          fallbackLanguage: 'kor',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2, // English track (Index 2) preferred over default Japanese track in flagged mode
      );
    });
    test('falls back to fallbackSubtitleLanguage when preferred language is not found', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'tha',
          fallbackLanguage: 'ces',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        9, // Index 9 is ces (Czech)
      );
    });
    test('SubtitleMode.forced only selects forced tracks', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.forced,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        2, // Index 2 is forced
      );
    });
    test('SubtitleMode.flagged only selects default or forced tracks', () {
      final cesTracks = streams.where((s) => s['Language'] == 'ces').toList();
      // None of the ces tracks are default or forced, so should return -1
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: cesTracks,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.flagged,
          preferredLanguage: 'ces',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        -1,
      );
    });
    test('SubtitleMode.foreign keeps subtitles off when active audio language matches preferred audio language', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.foreign,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: 'eng',
          activeAudioLanguage: 'eng',
        ),
        -1,
      );
    });
    test('SubtitleMode.foreign selects subtitles when active audio language is foreign', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.foreign,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: 'eng',
          activeAudioLanguage: 'jpn',
        ),
        3, // Index 3 is preferred english track
      );
    });
    test('cs matches ces correctly and prefers it over non-matching languages', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'cs',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        9, // Index 9 is ces (Czech) which matches 'cs'
      );
    });
    test('ces matches ces directly and prefers it over non-matching languages', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: streams,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'ces',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        9, // Index 9 is ces (Czech)
      );
    });
  });
  group('forced only by title', () {
    // The track layout of a real episode: the forced English track carries
    // no IsForced flag and is listed ahead of the full one.
    final episode = <Map<String, dynamic>>[
      {
        'Index': 4,
        'Language': 'rus',
        'Title': 'Forced',
        'DisplayTitle': 'Forced - Russian - Default - SUBRIP',
        'IsDefault': true,
      },
      {
        'Index': 10,
        'Language': 'eng',
        'Title': 'English (Forced)',
        'DisplayTitle': 'English (Forced) - SUBRIP',
      },
      {'Index': 11, 'Language': 'eng', 'DisplayTitle': 'English - SUBRIP'},
    ];

    test('isForcedSubtitleStream reads the title', () {
      expect(isForcedSubtitleStream(episode[1]), isTrue);
      expect(isForcedSubtitleStream(episode[2]), isFalse);
      expect(isForcedSubtitleStream({'Title': 'English (Non-Forced)'}), isFalse);
    });

    test('language preference picks the full track', () {
      expect(
        computeEffectiveSubtitleIndex(
          subtitleStreams: episode,
          selectedSubtitleIndex: null,
          activePlaybackSubtitleIndex: null,
          subtitleMode: SubtitleMode.always,
          preferredLanguage: 'eng',
          fallbackLanguage: '',
          preferSdh: false,
          pgsDirectPlay: true,
          assDirectPlay: true,
          preferredAudioLanguage: '',
          activeAudioLanguage: null,
        ),
        11,
      );
    });

    test('a full track remembered from another episode stays full', () {
      final earlier = <Map<String, dynamic>>[
        {'Index': 10, 'Language': 'eng', 'Title': 'English'},
      ];
      final pref = createSeriesTrackPreferenceFromStream(
        streams: earlier,
        selectedIndex: 10,
      );
      expect(matchSeriesTrackIndex(streams: episode, pref: pref), 11);
    });

    test('a forced track remembered here is still found', () {
      final pref = createSeriesTrackPreferenceFromStream(
        streams: episode,
        selectedIndex: 10,
      );
      expect(matchSeriesTrackIndex(streams: episode, pref: pref), 10);
    });
  });
  group('forced tracks in a language nobody reads', () {
    final foreignForced = <Map<String, dynamic>>[
      {'Index': 1, 'Language': 'ces', 'Title': 'Forced', 'IsForced': true},
      {'Index': 2, 'Language': 'spa', 'Title': 'Latin American (Forced)', 'IsForced': true},
      {'Index': 3, 'Language': 'fra', 'Title': 'European (Forced)', 'IsForced': true},
    ];

    int? pick(
      List<Map<String, dynamic>> streams,
      SubtitleMode mode, {
      String audio = 'deu',
    }) => computeEffectiveSubtitleIndex(
      subtitleStreams: streams,
      selectedSubtitleIndex: null,
      activePlaybackSubtitleIndex: null,
      subtitleMode: mode,
      preferredLanguage: 'deu',
      fallbackLanguage: '',
      preferSdh: false,
      pgsDirectPlay: true,
      assDirectPlay: true,
      preferredAudioLanguage: 'deu',
      activeAudioLanguage: audio,
    );

    test('forced mode turns subtitles off', () {
      expect(pick(foreignForced, SubtitleMode.forced), -1);
    });

    test('flagged mode turns subtitles off', () {
      expect(pick(foreignForced, SubtitleMode.flagged), -1);
    });

    test('a forced track in the subtitle language is picked', () {
      final streams = [
        ...foreignForced,
        {'Index': 4, 'Language': 'deu', 'Title': 'Forced', 'IsForced': true},
      ];
      expect(pick(streams, SubtitleMode.forced), 4);
    });

    test('a forced track in the audio language is picked', () {
      expect(pick(foreignForced, SubtitleMode.forced, audio: 'spa'), 2);
    });

    test('a track tagged with the older ger code still counts as German', () {
      final streams = [
        ...foreignForced,
        {'Index': 5, 'Language': 'ger', 'Title': 'Forced', 'IsForced': true},
      ];
      expect(pick(streams, SubtitleMode.forced), 5);
    });

    test('an untagged forced track is kept', () {
      final streams = [
        ...foreignForced,
        {'Index': 6, 'Title': 'Forced', 'IsForced': true},
      ];
      expect(pick(streams, SubtitleMode.forced), 6);
    });
  });
  group('mapSubtitleResultToStreamIndex', () {
    test('returns -1 when result is 0 (None selected)', () {
      expect(mapSubtitleResultToStreamIndex(0, streams), -1);
    });
    test('returns correct stream index for valid result', () {
      expect(mapSubtitleResultToStreamIndex(1, streams), streams.first['Index']);
    });
    test('returns null when result is out of range', () {
      expect(mapSubtitleResultToStreamIndex(999, streams), null);
    });
    test('returns null when result is negative', () {
      expect(mapSubtitleResultToStreamIndex(-5, streams), null);
    });
  });

  test('SubtitleMode.foreign treats originallanguage like auto (system locale)', () {
    final nativeResult = computeEffectiveSubtitleIndex(
      subtitleStreams: streams,
      selectedSubtitleIndex: null,
      activePlaybackSubtitleIndex: null,
      subtitleMode: SubtitleMode.foreign,
      preferredLanguage: 'eng',
      fallbackLanguage: '',
      preferSdh: false,
      pgsDirectPlay: true,
      assDirectPlay: true,
      preferredAudioLanguage: 'originallanguage',
      activeAudioLanguage: 'eng',
    );
    expect(nativeResult, -1);

    final foreignResult = computeEffectiveSubtitleIndex(
      subtitleStreams: streams,
      selectedSubtitleIndex: null,
      activePlaybackSubtitleIndex: null,
      subtitleMode: SubtitleMode.foreign,
      preferredLanguage: 'eng',
      fallbackLanguage: '',
      preferSdh: false,
      pgsDirectPlay: true,
      assDirectPlay: true,
      preferredAudioLanguage: 'originallanguage',
      activeAudioLanguage: 'fre',
    );
    expect(foreignResult, isNot(-1));
  });
}