import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/services/seerr/seerr_download_progress.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';

SeerrRequest _request({
  required int id,
  required int status,
  bool is4k = false,
  List<int> seasons = const [],
  int? requestedById,
}) =>
    SeerrRequest(
      id: id,
      status: status,
      type: 'movie',
      is4k: is4k,
      requestedBy: requestedById == null ? null : SeerrUser(id: requestedById),
      seasons: seasons.isEmpty
          ? null
          : [
              for (final n in seasons)
                SeerrSeasonRequest(id: n, seasonNumber: n, status: 1),
            ],
    );

SeerrQualityStatus _track(SeerrMediaInfo info, {bool is4k = false}) =>
    SeerrQualityStatus.of(
      is4k: is4k,
      mediaInfo: info,
      canManageRequests: false,
      currentUserId: null,
    );

void main() {
  group('SeerrQualityStatus', () {
    test('routes status and status4k to their own tracks', () {
      const info = SeerrMediaInfo(status: 5, status4k: 1);
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.isFullyAvailable, isTrue);
      expect(hd.hasAnyState, isTrue);
      expect(uhd.isFullyAvailable, isFalse);
      expect(uhd.hasAnyState, isFalse);
    });

    test('partitions requests by is4k so each track has its own slot', () {
      final info = SeerrMediaInfo(
        status: 2,
        status4k: 2,
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved),
          _request(id: 2, status: SeerrRequest.statusPending, is4k: true),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: true,
        currentUserId: null,
      );
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: info,
        canManageRequests: true,
        currentUserId: null,
      );

      expect(hd.activeRequests.map((r) => r.id), [1]);
      expect(uhd.activeRequests.map((r) => r.id), [2]);
      expect(hd.hasExistingRequest, isTrue);
      expect(uhd.hasExistingRequest, isTrue);
      expect(hd.cancelableRequests.map((r) => r.id), [1]);
      expect(uhd.cancelableRequests.map((r) => r.id), [2]);
    });

    test('requestedSeasons only counts the track\'s own flavor', () {
      final info = SeerrMediaInfo(
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved, seasons: [1, 2]),
          _request(
            id: 2,
            status: SeerrRequest.statusPending,
            is4k: true,
            seasons: [1],
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.requestedSeasons, {1, 2});
      expect(uhd.requestedSeasons, {1});
    });

    test('a title reset on cancellation frees stale processing seasons', () {
      final info = SeerrMediaInfo(
        status: SeerrMediaStatus.unknown,
        status4k: SeerrMediaStatus.unknown,
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 1, status: 3, status4k: 2),
        ],
        requests: [
          _request(id: 1, status: SeerrRequest.statusDeclined, seasons: [1]),
        ],
      );
      for (final track in [_track(info), _track(info, is4k: true)]) {
        expect(track.isInFlight, isFalse);
        expect(track.requestableSeasons([1]), [1]);
        expect(track.seasonStatus, isEmpty);
      }
    });

    test('seasons in progress are taken only on their own quality track', () {
      const info = SeerrMediaInfo(
        seasons: [
          SeerrSeasonAvailability(
            seasonNumber: 1,
            status: SeerrMediaStatus.pending,
          ),
          SeerrSeasonAvailability(
            seasonNumber: 2,
            status4k: SeerrMediaStatus.processing,
          ),
        ],
      );
      expect(_track(info).unavailableOrRequestedSeasons, {1});
      expect(_track(info, is4k: true).unavailableOrRequestedSeasons, {2});
    });

    test('unavailableOrRequestedSeasons includes seasons available in library',
        () {
      final info = SeerrMediaInfo(
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 3, status: 5),
        ],
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved, seasons: [2]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.requestedSeasons, {2});
      expect(hd.availableSeasons, {3});
      expect(hd.unavailableOrRequestedSeasons, {2, 3});
    });

    // Request a season, watch it, delete it from the library, and Seerr marks
    // the season deleted while the finished request stays on the record.
    // Neither of those may stand in the way of asking for it a second time.
    // https://github.com/Moonfin-Client/Moonfin-Core/issues/1573
    test('a season Seerr marks deleted can be requested again', () {
      final info = SeerrMediaInfo(
        status: SeerrMediaStatus.deleted,
        seasons: const [
          SeerrSeasonAvailability(
            seasonNumber: 1,
            status: SeerrMediaStatus.deleted,
          ),
          SeerrSeasonAvailability(
            seasonNumber: 2,
            status: SeerrMediaStatus.available,
          ),
        ],
        requests: [
          _request(id: 1, status: SeerrRequest.statusCompleted, seasons: [1]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      // The deleted season is neither held by the library nor spoken for, so
      // the chip carries no check and stays selectable.
      expect(hd.availableSeasons, {2});
      expect(hd.requestedSeasons, isEmpty);
      expect(hd.unavailableOrRequestedSeasons, {2});
    });

    test('a blocklisted season is not mistaken for one the library holds', () {
      final info = SeerrMediaInfo(
        seasons: const [
          SeerrSeasonAvailability(
            seasonNumber: 1,
            status: SeerrMediaStatus.blocklisted,
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      // Blocklisted sorts above available, so it must never be read as held.
      expect(hd.availableSeasons, isEmpty);
    });

    test('an open request still holds its seasons once one is deleted', () {
      final info = SeerrMediaInfo(
        seasons: const [
          SeerrSeasonAvailability(
            seasonNumber: 1,
            status: SeerrMediaStatus.deleted,
          ),
        ],
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved, seasons: [1]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      // Approved is still on its way, so asking again would duplicate it.
      expect(hd.unavailableOrRequestedSeasons, {1});
    });

    test('declined, failed and completed requests free their seasons', () {
      final info = SeerrMediaInfo(
        requests: [
          _request(id: 1, status: SeerrRequest.statusDeclined, seasons: [1]),
          _request(id: 2, status: SeerrRequest.statusFailed, seasons: [2]),
          _request(id: 3, status: SeerrRequest.statusCompleted, seasons: [3]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: true,
        currentUserId: null,
      );

      expect(hd.activeRequests, isEmpty);
      expect(hd.hasExistingRequest, isFalse);
      // A finished request is history, not a standing claim on the season.
      // Whether the season is still there is what per season availability
      // answers, the same way Seerr decides it.
      expect(hd.requestedSeasons, isEmpty);
    });

    test('a user may cancel their own request only while it is pending', () {
      final info = SeerrMediaInfo(
        requests: [
          _request(
            id: 1,
            status: SeerrRequest.statusPending,
            requestedById: 7,
          ),
          _request(
            id: 2,
            status: SeerrRequest.statusApproved,
            requestedById: 7,
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: 7,
      );

      expect(hd.activeRequests, hasLength(2));
      expect(hd.cancelableRequests.map((r) => r.id), [1]);
    });

    test('a user may not cancel someone else\'s pending request', () {
      final info = SeerrMediaInfo(
        requests: [
          _request(
            id: 1,
            status: SeerrRequest.statusPending,
            requestedById: 3,
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: 7,
      );

      expect(hd.activeRequests, hasLength(1));
      expect(hd.cancelableRequests, isEmpty);
    });

    test('a request manager may cancel pending and approved requests', () {
      final info = SeerrMediaInfo(
        requests: [
          _request(
            id: 1,
            status: SeerrRequest.statusPending,
            requestedById: 3,
          ),
          _request(
            id: 2,
            status: SeerrRequest.statusApproved,
            requestedById: 4,
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: true,
        currentUserId: 7,
      );

      expect(hd.cancelableRequests.map((r) => r.id), [1, 2]);
    });

    test('an unknown current user gets no cancel outside managing', () {
      final info = SeerrMediaInfo(
        requests: [_request(id: 1, status: SeerrRequest.statusPending)],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.cancelableRequests, isEmpty);
    });

    test('null mediaInfo yields an inert track', () {
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: null,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(uhd.status, 0);
      expect(uhd.hasAnyState, isFalse);
      expect(uhd.hasExistingRequest, isFalse);
      expect(uhd.requestedSeasons, isEmpty);
      expect(uhd.download, isNull);
    });

    test('download routes the flavor\'s own status and queue items', () {
      const item = SeerrDownloadingItem(
        size: 100,
        sizeLeft: 50,
        downloadId: 'dl',
      );
      const info = SeerrMediaInfo(
        status: 5,
        status4k: 3,
        downloadStatus4k: [item],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.download, isNull);
      expect(uhd.download, isA<SeerrDownloadSummary>());
    });

    test('seasonStatus prefers what the server reports per season', () {
      const info = SeerrMediaInfo(
        status: 4,
        seasons: [
          SeerrSeasonAvailability(seasonNumber: 1, status: 5),
          SeerrSeasonAvailability(seasonNumber: 2, status: 3),
          // Unknown seasons carry no meaning, so they never reach the UI.
          SeerrSeasonAvailability(seasonNumber: 3, status: 1),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.seasonStatus, {1: 5, 2: 3});
    });

    test('seasonStatus falls back to requests when the server reports none', () {
      final info = SeerrMediaInfo(
        status: 2,
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved, seasons: [1]),
          _request(id: 2, status: SeerrRequest.statusPending, seasons: [2]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      // Approved means it is being fetched, pending means nobody has said yes.
      expect(hd.seasonStatus, {1: 3, 2: 2});
    });

    test('seasonStatus lets the server override a request-derived season', () {
      final info = SeerrMediaInfo(
        status: 4,
        seasons: const [SeerrSeasonAvailability(seasonNumber: 1, status: 5)],
        requests: [
          _request(id: 1, status: SeerrRequest.statusApproved, seasons: [1, 2]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.seasonStatus, {1: 5, 2: 3});
    });

    test('seasonStatus keeps the two quality tracks apart', () {
      final info = SeerrMediaInfo(
        status: 5,
        status4k: 3,
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 1, status: 5, status4k: 3),
        ],
        requests: [
          _request(
            id: 1,
            status: SeerrRequest.statusPending,
            is4k: true,
            seasons: [2],
          ),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );
      final uhd = SeerrQualityStatus.of(
        is4k: true,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.seasonStatus, {1: 5});
      expect(uhd.seasonStatus, {1: 3, 2: 2});
    });

    test('seasonStatus ignores declined and failed requests', () {
      final info = SeerrMediaInfo(
        status: 1,
        requests: [
          _request(id: 1, status: SeerrRequest.statusDeclined, seasons: [1]),
          _request(id: 2, status: SeerrRequest.statusFailed, seasons: [2]),
          _request(id: 3, status: SeerrRequest.statusCompleted, seasons: [3]),
        ],
      );
      final hd = SeerrQualityStatus.of(
        is4k: false,
        mediaInfo: info,
        canManageRequests: false,
        currentUserId: null,
      );

      expect(hd.seasonStatus, {3: 5});
    });

    test('a title stays in flight from the request until it lands', () {
      expect(_track(const SeerrMediaInfo(status: 2)).isInFlight, isTrue);
      expect(_track(const SeerrMediaInfo(status: 3)).isInFlight, isTrue);
      expect(_track(const SeerrMediaInfo(status: 5)).isInFlight, isFalse);
      expect(_track(const SeerrMediaInfo(status: 1)).isInFlight, isFalse);
    });

    test('a newly requested season keeps a partial series in flight', () {
      const info = SeerrMediaInfo(
        status: 4,
        seasons: [
          SeerrSeasonAvailability(seasonNumber: 1, status: 5),
          SeerrSeasonAvailability(seasonNumber: 2, status: 3, status4k: 1),
        ],
      );

      expect(_track(info).isInFlight, isTrue);
      expect(_track(info, is4k: true).isInFlight, isFalse);
    });
  });

  group('SeerrMediaDetailState', () {
    test('a title with no 4K backend keeps the 4K track inert', () {
      final info = SeerrMediaInfo(
        status: 4,
        status4k: 1,
        requests: [_request(id: 1, status: SeerrRequest.statusApproved)],
      );
      final state = SeerrMediaDetailState(
        movie: SeerrMovieDetails(id: 1, title: 't', mediaInfo: info),
      );

      expect(state.hd.isPartiallyAvailable, isTrue);
      expect(state.hd.hasExistingRequest, isTrue);
      expect(state.uhd.hasExistingRequest, isFalse);
      expect(state.uhd.hasAnyState, isFalse);
      expect(state.allActiveRequests, hasLength(1));
      expect(state.isAvailableAnyQuality, isTrue);
    });

    test('isAvailableAnyQuality covers a title available only in 4K', () {
      const state = SeerrMediaDetailState();
      expect(state.isAvailableAnyQuality, isFalse);

      const info = SeerrMediaInfo(status: 1, status4k: 5);
      final state4k = SeerrMediaDetailState(
        movie: SeerrMovieDetails(id: 1, title: 't', mediaInfo: info),
      );
      expect(state4k.hd.isAvailable, isFalse);
      expect(state4k.isAvailableAnyQuality, isTrue);
    });
  });
}
