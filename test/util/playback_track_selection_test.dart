import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/series_track_preference.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/language_matching.dart';
import 'package:moonfin/util/playback_track_selection.dart';

import 'media_segment_fakes.dart';

const _series = 'series-1';

/// An anime episode with the Italian dub flagged default and the original
/// Japanese next to it, and one full Italian subtitle.
final _audio = <Map<String, dynamic>>[
  {'Type': 'Audio', 'Index': 1, 'Language': 'ita', 'IsDefault': true},
  {'Type': 'Audio', 'Index': 2, 'Language': 'jpn'},
];
final _subtitles = <Map<String, dynamic>>[
  {'Type': 'Subtitle', 'Index': 3, 'Language': 'ita', 'Codec': 'subrip'},
];

void main() {
  late UserPreferences prefs;

  setUp(() async {
    prefs = await testPrefs();
    await prefs.set(UserPreferences.defaultAudioLanguage, 'ita');
    await prefs.set(UserPreferences.defaultSubtitleLanguage, 'ita');
    await prefs.set(UserPreferences.subtitleMode, SubtitleMode.foreign);
  });

  group('subtitles only for foreign audio', () {
    test('stay off when the episode plays in the viewer\'s language', () {
      expect(
        selectPlaybackAudioIndex(
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
        ),
        1,
      );
      expect(
        selectPlaybackSubtitleIndex(
          subtitleStreams: _subtitles,
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
        ),
        -1,
      );
    });

    test('come on when the series remembers foreign audio', () async {
      await prefs.setSeriesAudioPreference(
        _series,
        const SeriesTrackPreference(language: 'jpn'),
      );

      expect(
        selectPlaybackAudioIndex(
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
        ),
        2,
      );
      // The audio that plays is Japanese, so the Italian subtitle belongs on,
      // even though the global audio language is Italian.
      expect(
        selectPlaybackSubtitleIndex(
          subtitleStreams: _subtitles,
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
        ),
        3,
      );
    });

    test('come on when the foreign audio was picked for this item', () {
      expect(
        selectPlaybackSubtitleIndex(
          subtitleStreams: _subtitles,
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
          session: const SessionTrackChoices(explicitAudioIndex: 2),
        ),
        3,
      );
    });

    test('a pick for this item beats the series\' remembered audio', () async {
      await prefs.setSeriesAudioPreference(
        _series,
        const SeriesTrackPreference(language: 'jpn'),
      );
      expect(
        selectPlaybackSubtitleIndex(
          subtitleStreams: _subtitles,
          audioStreams: _audio,
          prefs: prefs,
          seriesId: _series,
          session: const SessionTrackChoices(explicitAudioIndex: 1),
        ),
        -1,
      );
    });
  });

  group('audio language left to the server', () {
    // Japanese and English, flagged the way dubbed releases often are.
    final audio = <Map<String, dynamic>>[
      {'Type': 'Audio', 'Index': 1, 'Language': 'eng', 'IsDefault': true},
      {'Type': 'Audio', 'Index': 2, 'Language': 'jpn'},
    ];
    final subtitles = <Map<String, dynamic>>[
      {'Type': 'Subtitle', 'Index': 3, 'Language': 'eng', 'Codec': 'subrip'},
    ];

    setUp(() async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'auto');
      await prefs.set(UserPreferences.defaultSubtitleLanguage, 'eng');
    });

    int? audioFor(int? server) => selectPlaybackAudioIndex(
      audioStreams: audio,
      prefs: prefs,
      seriesId: _series,
      serverAudioIndex: server,
    );
    // Playback settles the audio first and hands it to the subtitles.
    int? subtitlesFor(int? server) => selectPlaybackSubtitleIndex(
      subtitleStreams: subtitles,
      audioStreams: audio,
      prefs: prefs,
      seriesId: _series,
      session: SessionTrackChoices(explicitAudioIndex: audioFor(server)),
    );

    test('starts on the server\'s track', () {
      expect(audioFor(2), 2);
      expect(audioFor(1), 1);
    });

    test('foreign only subtitles follow the track that plays', () {
      expect(subtitlesFor(1), -1);
      expect(subtitlesFor(2), 3);
    });

    test('the series\' remembered audio still wins', () async {
      await prefs.setSeriesAudioPreference(
        _series,
        const SeriesTrackPreference(language: 'eng'),
      );
      expect(audioFor(2), 1);
    });

    test('a chosen language ignores the server', () async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'eng');
      expect(audioFor(2), 1);
      // Missing from the file, so English as before rather than the server.
      await prefs.set(UserPreferences.defaultAudioLanguage, 'kor');
      expect(audioFor(2), 1);
    });
  });

  group('Kids Mode words', () {
    final subtitles = <Map<String, dynamic>>[
      {'Type': 'Subtitle', 'Index': 3, 'Language': 'jpn'},
      {'Type': 'Subtitle', 'Index': 4, 'Language': 'eng', 'IsForced': true},
      {'Type': 'Subtitle', 'Index': 5, 'Language': 'eng'},
      {'Type': 'Subtitle', 'Index': 6, 'Language': 'spa'},
    ];

    setUp(() async {
      await prefs.set(UserPreferences.defaultAudioLanguage, 'eng');
      await prefs.set(UserPreferences.defaultSubtitleLanguage, 'spa');
      await prefs.set(UserPreferences.fallbackSubtitleLanguage, '');
    });

    int? pick(String? spoken, {String app = 'en'}) => selectKidsSubtitleIndex(
      subtitleStreams: subtitles,
      spokenLanguage: spoken,
      appLanguage: app,
      prefs: prefs,
    );

    test('match the voices when the home speaks that language', () {
      expect(pick('eng'), 5);
    });

    test('use the profile language when the voices are foreign', () {
      expect(pick('jpn'), 6);
    });

    test('fall back to the app language, skipping signs-only tracks', () async {
      await prefs.set(UserPreferences.defaultSubtitleLanguage, 'fra');
      expect(pick('jpn'), 5);
    });

    test('are left out when nothing matches the home', () async {
      await prefs.set(UserPreferences.defaultSubtitleLanguage, 'fra');
      expect(pick('jpn', app: 'de'), isNull);
    });
  });

  group('Kids Mode languages', () {
    test('one track per language, without commentary', () {
      final choices = kidsAudioLanguageChoices([
        {'Type': 'Audio', 'Index': 1, 'Language': 'jpn'},
        {'Type': 'Audio', 'Index': 2, 'Language': 'eng'},
        {'Type': 'Audio', 'Index': 3, 'Language': 'eng', 'Title': 'Commentary'},
        {'Type': 'Audio', 'Index': 4, 'Language': 'jpn'},
      ]);
      expect(choices.map((c) => c.index), [1, 2]);
    });

    test('nothing to choose with one language', () {
      expect(
        kidsAudioLanguageChoices([
          {'Type': 'Audio', 'Index': 1, 'Language': 'eng'},
          {'Type': 'Audio', 'Index': 2, 'Language': 'en'},
        ]),
        isEmpty,
      );
    });

    test('are named in their own language', () {
      expect(languageOwnName('eng'), 'English');
      expect(languageOwnName('spa'), 'Español');
      expect(languageOwnName('ger'), 'Deutsch');
    });
  });
}
