// The Seerr pill now draws through the shared StatusPill. If its colour
// mapping slips, "Not requested" turns a theme colour and competes with the
// Request button, or a request with no media status yet loses its purple.
// Nothing else checks those colours.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_status_dot.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_status_pill.dart';
import 'package:moonfin/ui/widgets/status_pill.dart';
import 'package:moonfin_design/moonfin_design.dart';

SeerrQualityStatus _track({
  required bool is4k,
  required int status,
  List<SeerrRequest> requests = const [],
}) =>
    SeerrQualityStatus.of(
      is4k: is4k,
      mediaInfo: SeerrMediaInfo(
        status: is4k ? 1 : status,
        status4k: is4k ? status : 1,
        requests: requests,
      ),
      canManageRequests: false,
      currentUserId: null,
    );

void main() {
  group('seerrStatusIsNoteworthy', () {
    test('a season alone can give each track a visible badge', () {
      const state = SeerrMediaDetailState(
        tv: SeerrTvDetails(id: 1, mediaInfo: SeerrMediaInfo(seasons: [
          SeerrSeasonAvailability(seasonNumber: 1, status: 2, status4k: 3),
        ])),
      );
      final l10n = AppLocalizationsEn();
      expect(seerrStatusTracks(state, l10n), hasLength(2));
      expect(seerrStatusIsNoteworthy(state.hd), isTrue);
      expect(seerrStatusIsNoteworthy(state.uhd), isTrue);
      expect(seerrStatusLabel(state.hd, l10n), l10n.pendingStatus);
      expect(seerrPillColor(state.hd), AppColorScheme.statusPending);
      expect(seerrStatusLabel(state.uhd, l10n), l10n.seerrRequestedStatus);
      expect(seerrPillColor(state.uhd), AppColorScheme.statusRequested);
    });

    test('stays quiet about an HD copy you already have', () {
      expect(seerrStatusIsNoteworthy(_track(is4k: false, status: 5)), isFalse);
    });

    test('stays quiet when Seerr knows nothing about the title', () {
      expect(seerrStatusIsNoteworthy(_track(is4k: false, status: 1)), isFalse);
    });

    test('speaks up for anything still on its way', () {
      for (final status in [2, 3, 4]) {
        expect(
          seerrStatusIsNoteworthy(_track(is4k: false, status: status)),
          isTrue,
          reason: 'status $status should be noteworthy',
        );
      }
    });

    test('speaks up when a request went wrong', () {
      expect(seerrStatusIsNoteworthy(_track(is4k: false, status: 6)), isTrue);
      expect(seerrStatusIsNoteworthy(_track(is4k: false, status: 7)), isTrue);
    });

    test('speaks up about an available 4K copy, which the library may not be',
        () {
      expect(seerrStatusIsNoteworthy(_track(is4k: true, status: 5)), isTrue);
    });

    test('stays quiet about a 4K track the server does not offer', () {
      expect(seerrStatusIsNoteworthy(_track(is4k: true, status: 1)), isFalse);
    });

    test('speaks up for an open request even with no media status yet', () {
      final track = _track(
        is4k: false,
        status: 1,
        requests: [
          const SeerrRequest(
            id: 1,
            status: SeerrRequest.statusPending,
            type: 'movie',
          ),
        ],
      );
      expect(track.hasExistingRequest, isTrue);
      expect(seerrStatusIsNoteworthy(track), isTrue);
    });
  });

  group('pill colour', () {
    test('each media status keeps its Seerr colour', () {
      for (final (status, colour) in [
        (SeerrMediaStatus.available, AppColorScheme.statusAvailable),
        (SeerrMediaStatus.partiallyAvailable, AppColorScheme.statusAvailable),
        (SeerrMediaStatus.processing, AppColorScheme.statusRequested),
        (SeerrMediaStatus.pending, AppColorScheme.statusPending),
        (SeerrMediaStatus.blocklisted, AppColorScheme.statusError),
        (SeerrMediaStatus.deleted, AppColorScheme.statusError),
      ]) {
        expect(
          seerrPillColor(_track(is4k: false, status: status)),
          colour,
          reason: 'status $status',
        );
        expect(seerrStatusColor(status), colour);
      }
    });

    test('"Not requested" is a quiet grey', () {
      expect(
        seerrPillColor(_track(is4k: false, status: SeerrMediaStatus.unknown)),
        const Color(0xFF808080),
      );
    });

    test('an open request with no media status yet reads as requested', () {
      final track = _track(
        is4k: false,
        status: SeerrMediaStatus.unknown,
        requests: [
          const SeerrRequest(
            id: 1,
            status: SeerrRequest.statusPending,
            type: 'movie',
          ),
        ],
      );
      expect(seerrPillColor(track), AppColorScheme.statusRequested);
    });
  });

  testWidgets('draws through the shared pill, with its quality first', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SeerrStatusPill(
          track: _track(is4k: true, status: SeerrMediaStatus.processing),
          qualityLabel: '4K',
          fontSize: 14,
        ),
      ),
    );
    final pill = tester.widget<StatusPill>(find.byType(StatusPill));
    expect(pill.label, '4K · Requested');
    expect(pill.color, AppColorScheme.statusRequested);
    expect(pill.fontSize, 14);
  });

  test('a bare status, as Browse shows it, names partial availability', () {
    final l10n = AppLocalizationsEn();
    for (final (status, label) in [
      (SeerrMediaStatus.pending, 'Pending'),
      (SeerrMediaStatus.processing, 'Requested'),
      (SeerrMediaStatus.partiallyAvailable, 'Partially Available'),
      (SeerrMediaStatus.available, 'Available'),
    ]) {
      expect(seerrMediaStatusLabel(status, l10n), label, reason: '$status');
    }
  });
}
