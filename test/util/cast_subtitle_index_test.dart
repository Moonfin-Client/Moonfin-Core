import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/playback_selection.dart';

PlaybackSelection _pick({int? audio, int? subtitle}) => PlaybackSelection(
  item: const AggregatedItem(id: 'movie', serverId: 'server', rawData: {}),
  startPositionTicks: null,
  mediaSourceId: null,
  pinMediaSource: false,
  audioStreamIndex: audio,
  subtitleStreamIndex: subtitle,
);

void main() {
  group('PlaybackSelection track picks', () {
    test('subtitles off is not a track pick', () {
      expect(_pick(subtitle: -1).hasSubtitlePick, isFalse);
      expect(_pick(subtitle: -2).hasSubtitlePick, isFalse);
      expect(_pick().hasSubtitlePick, isFalse);
      // Every receiver: subtitles off alone keeps direct play (AirPlay
      // transcoded for it before).
      expect(_pick(subtitle: -1).hasTrackPick, isFalse);
    });

    test('a chosen track is', () {
      expect(_pick(subtitle: 0).hasSubtitlePick, isTrue);
      expect(_pick(subtitle: 5).hasTrackPick, isTrue);
      expect(_pick(audio: 1).hasTrackPick, isTrue);
    });

    test('server defaults pick nothing', () {
      const item = AggregatedItem(id: 'track', serverId: 'server', rawData: {});
      const selection = PlaybackSelection.serverDefaults(
        item: item,
        startPositionTicks: 10000000,
      );
      expect(selection.hasTrackPick, isFalse);
      expect(selection.pinMediaSource, isFalse);
      expect(selection.startPosition, const Duration(seconds: 1));
    });
  });
}
