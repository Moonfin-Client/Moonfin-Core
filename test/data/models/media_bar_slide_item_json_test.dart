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
      logoUrl: 'http://server/logo',
      officialRating: 'PG',
      year: 2004,
      genres: const ['Comedy'],
      runtime: const Duration(minutes: 93),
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
    expect(back.newRelease?.kind, MediaBarNewRelease.newEpisodes);
    expect(back.newRelease?.firstEpisode, 3);
    expect(back.newRelease?.episodeCount, 3);
    expect(back.newRelease?.unstarted, isTrue);
    expect(back.dateAdded, DateTime.utc(2026, 12, 1));
  });

  test('a slide missing its id reads as nothing', () {
    expect(MediaBarSlideItem.fromJson({'title': 'No id'}), isNull);
  });
}
