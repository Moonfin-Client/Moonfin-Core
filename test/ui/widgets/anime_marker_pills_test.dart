import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/repositories/anime_marker_repository.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/widgets/anime_marker_badge.dart';

void main() {
  final l10n = AppLocalizationsEn();

  List<String> labels(AnimeEpisodeMarker? marker, {bool pending = false}) => [
    for (final pill in animeMarkerPills(l10n, marker, pending: pending))
      pill.label,
  ];

  test('lists the kind before the recap', () {
    expect(
      labels(
        const AnimeEpisodeMarker(kind: AnimeEpisodeKind.filler, recap: true),
      ),
      [l10n.animeMarkerFiller, l10n.animeMarkerRecap],
    );
  });

  test('says the markers are coming only while they are', () {
    expect(labels(null, pending: true), [l10n.animeMarkerPending]);
    expect(labels(null), isEmpty);
    expect(
      labels(
        const AnimeEpisodeMarker(kind: AnimeEpisodeKind.mixed, recap: false),
        pending: true,
      ),
      [l10n.animeMarkerMixed],
    );
  });
}
