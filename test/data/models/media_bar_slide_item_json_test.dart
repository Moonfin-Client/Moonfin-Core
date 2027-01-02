import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';

void main() {
  test('a slide survives a round trip through json', () {
    final slide = MediaBarSlideItem(
      itemId: 'id',
      serverId: 'server',
      title: 'Title',
      overview: 'Overview',
      backdropUrl: 'http://server/backdrop',
      thumbUrl: 'http://server/thumb',
      logoUrl: 'http://server/logo',
      officialRating: 'PG',
      year: 2004,
      genres: const ['Comedy'],
      runtime: const Duration(minutes: 93),
      playbackPosition: const Duration(minutes: 31),
      communityRating: 7.3,
      criticRating: 89,
      tmdbId: '809',
      itemType: 'Series',
      remoteTrailers: const [
        {'Url': 'https://example.com/trailer'},
      ],
      newRelease: const MediaBarNewReleaseInfo(
        kind: MediaBarNewRelease.newEpisodes,
        season: 2,
        episode: 5,
        firstEpisode: 3,
        episodeCount: 3,
        unstarted: true,
      ),
      childCount: 4,
      isFavorite: true,
      dateAdded: DateTime.utc(2026, 12, 1),
    );

    final back = MediaBarSlideItem.fromJson(slide.toJson())!;

    expect(back.toJson(), slide.toJson());
    expect(back.runtime, const Duration(minutes: 93));
    expect(back.playbackPosition, const Duration(minutes: 31));
    expect(back.canResume, isTrue);
    expect(back.playbackProgress, closeTo(1 / 3, .0001));
    expect(back.withoutOverview().playbackPosition, back.playbackPosition);
    expect(back.withNewRelease(null).playbackPosition, back.playbackPosition);
    expect(back.standingIn(itemType: 'Movie').playbackPosition, back.playbackPosition);
    expect(back.newRelease?.kind, MediaBarNewRelease.newEpisodes);
    expect(back.newRelease?.firstEpisode, 3);
    expect(back.newRelease?.episodeCount, 3);
    expect(back.newRelease?.unstarted, isTrue);
    expect(back.dateAdded, DateTime.utc(2026, 12, 1));
  });

  test('old caches and invalid or external positions never show false progress', () {
    for (final position in [null, -1, 0, 600, 700]) {
      final slide = MediaBarSlideItem.fromJson({
        'itemId': 'a', 'serverId': 's', 'title': 'A',
        'runtimeUs': 600,
        if (position != null) 'playbackPositionUs': position,
      })!;
      expect(slide.canResume, isFalse);
      expect(slide.playbackProgress, isNull);
    }
    const outside = MediaBarSlideItem(itemId: 'a', serverId: 'seerr', title: 'A',
        runtime: Duration(minutes: 10), playbackPosition: Duration(minutes: 1));
    expect(outside.canResume, isFalse);
    expect(outside.playbackProgress, isNull);
    const unknownRuntime = MediaBarSlideItem(itemId: 'a', serverId: 's', title: 'A',
        playbackPosition: Duration(minutes: 1));
    expect(unknownRuntime.canResume, isTrue);
    expect(unknownRuntime.playbackProgress, isNull);
  });

  test('a slide shows the art asked for, or another when it lacks it', () {
    const both = MediaBarSlideItem(
      itemId: 'id',
      serverId: 'server',
      title: 'Title',
      backdropUrl: 'backdrop',
      thumbUrl: 'thumb',
    );
    const backdropOnly = MediaBarSlideItem(
      itemId: 'id',
      serverId: 'server',
      title: 'Title',
      backdropUrl: 'backdrop',
    );
    const thumbOnly = MediaBarSlideItem(
      itemId: 'id',
      serverId: 'server',
      title: 'Title',
      thumbUrl: 'thumb',
    );
    const withBanner = MediaBarSlideItem(
      itemId: 'id',
      serverId: 'server',
      title: 'Title',
      backdropUrl: 'backdrop',
      bannerUrl: 'banner',
    );
    const outside = MediaBarSlideItem(
      itemId: 'id',
      serverId: MediaBarSlideItem.externalServerId,
      title: 'Title',
      backdropUrl: 'backdrop',
      bannerUrl: 'banner',
    );

    expect(both.artUrl(), 'backdrop');
    expect(both.artUrl(image: 'thumb'), 'thumb');
    expect(backdropOnly.artUrl(image: 'thumb'), 'backdrop');
    expect(thumbOnly.artUrl(), 'thumb');
    expect(withBanner.artUrl(image: 'banner'), 'banner');
    expect(both.artUrl(image: 'banner'), 'backdrop');
    expect(thumbOnly.artUrl(image: 'banner'), 'thumb');
    expect(outside.artUrl(image: 'banner'), 'backdrop');
  });

  test('a slide missing its id reads as nothing', () {
    expect(MediaBarSlideItem.fromJson({'title': 'No id'}), isNull);
  });
}
