import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/inline_preview_engine.dart';

void main() {
  group('previewClipStart', () {
    test('starts at the resume point', () {
      expect(
        previewClipStart(
          resume: const Duration(minutes: 70),
          runtime: const Duration(minutes: 120),
        ),
        const Duration(minutes: 70),
      );
    });

    test('starts three minutes in without one', () {
      const runtime = Duration(minutes: 120);
      const threeMinutes = Duration(minutes: 3);
      expect(previewClipStart(resume: null, runtime: runtime), threeMinutes);
      expect(previewClipStart(resume: null, runtime: null), threeMinutes);
    });

    test('shows subtitles unless the audio is in a known language', () {
      bool shows(String? audio, List<String> known) =>
          previewShowsSubtitles(audioLanguage: audio, knownLanguages: known);
      expect(shows('jpn', ['eng', '']), isTrue);
      expect(shows('eng', ['en', '']), isFalse);
      expect(shows('ger', ['eng', 'deu']), isFalse);
      expect(shows('und', ['eng']), isTrue);
      expect(shows(null, ['eng', '']), isTrue);
    });

    test('finds the audio language when no track is marked selected', () {
      Map<String, dynamic> audio(int index, String lang, {bool main = false}) =>
          {
            'Type': 'Audio',
            'Index': index,
            'Language': lang,
            'IsDefault': main,
          };
      final both = [audio(1, 'eng', main: true), audio(2, 'jpn')];
      expect(previewAudioLanguage(both, 2), 'jpn');
      expect(previewAudioLanguage(both, null), 'eng');
      expect(previewAudioLanguage([audio(2, 'jpn')], null), 'jpn');
      expect(
        previewAudioLanguage([audio(1, 'eng'), audio(2, 'jpn')], null),
        isNull,
      );
      expect(previewAudioLanguage(const [], null), isNull);
    });

    test('stays inside the first file of a split movie', () {
      const twoMinutes = Duration(minutes: 2);
      expect(
        previewClipStart(
          resume: const Duration(seconds: 45),
          runtime: twoMinutes,
        ),
        const Duration(seconds: 45),
      );
      expect(
        previewClipStart(
          resume: const Duration(minutes: 70),
          runtime: twoMinutes,
        ),
        Duration.zero,
      );
      expect(
        previewClipStart(
          resume: const Duration(minutes: 70),
          runtime: const Duration(minutes: 60),
        ),
        const Duration(minutes: 3),
      );
    });

    test('plays a short title from the top', () {
      expect(
        previewClipStart(resume: null, runtime: const Duration(minutes: 14)),
        Duration.zero,
      );
    });
  });

  group('previewAdvancedPast', () {
    const start = Duration(minutes: 3);

    test('waits for a position past the start', () async {
      final positions = StreamController<Duration>.broadcast();
      var done = false;
      final advanced = previewAdvancedPast(
        positions.stream,
        start,
        timeout: const Duration(seconds: 5),
      )..then((_) => done = true);

      positions
        ..add(Duration.zero)
        ..add(start);
      await pumpEventQueue();
      expect(done, isFalse);

      positions.add(start + const Duration(milliseconds: 1));
      expect(await advanced, isTrue);
      expect(positions.hasListener, isFalse);
    });

    test('stops listening when it gives up', () async {
      final positions = StreamController<Duration>.broadcast();
      expect(
        await previewAdvancedPast(
          positions.stream,
          start,
          timeout: const Duration(milliseconds: 10),
        ),
        isFalse,
      );
      expect(positions.hasListener, isFalse);
    });

    test('gives up when the player goes away', () async {
      expect(
        await previewAdvancedPast(
          const Stream<Duration>.empty(),
          start,
          timeout: const Duration(seconds: 5),
        ),
        isFalse,
      );
    });
  });
}
