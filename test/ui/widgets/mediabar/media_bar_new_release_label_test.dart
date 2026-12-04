import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_new_release_label.dart';

Widget _wrap(MediaBarNewReleaseInfo release) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: MediaBarNewReleaseLine(release: release)),
);

void main() {
  testWidgets('ordinary single episode uses singular headline and S#:E# detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const MediaBarNewReleaseInfo(
          kind: MediaBarNewRelease.newEpisodes,
          season: 4,
          episode: 3,
          episodeCount: 1,
        ),
      ),
    );
    expect(find.text('NEW EPISODE'), findsOneWidget);
    expect(find.text('S4:E3'), findsOneWidget);
  });

  testWidgets('unstarted multi-season show with one recent episode keeps plural headline', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const MediaBarNewReleaseInfo(
          kind: MediaBarNewRelease.newEpisodes,
          season: 2,
          episodeCount: 1,
          seasonCount: 2,
        ),
      ),
    );
    expect(find.text('NEW EPISODES'), findsOneWidget);
    expect(find.text('2 Seasons'), findsOneWidget);
  });

  testWidgets('contiguous multi-episode release uses plural headline and range detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const MediaBarNewReleaseInfo(
          kind: MediaBarNewRelease.newEpisodes,
          season: 4,
          firstEpisode: 2,
          episode: 4,
          episodeCount: 3,
        ),
      ),
    );
    expect(find.text('NEW EPISODES'), findsOneWidget);
    expect(find.text('S4:E2–E4'), findsOneWidget);
  });
}
