// A collection part Seerr has deleted is gone from the library, so it has to
// be requestable again, the same way a deleted season is.
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_collection_request_sheet.dart';

SeerrDiscoverItem _part(int id, {int? status, int? status4k}) =>
    SeerrDiscoverItem(
      id: id,
      title: 'Part $id',
      mediaInfo: status == null && status4k == null
          ? null
          : SeerrMediaInfo(status: status, status4k: status4k),
    );

SeerrCollection _state(List<SeerrDiscoverItem> parts) =>
    SeerrCollection(id: 1, name: 'Set', parts: parts);

void main() {
  group('requestableCollectionParts', () {
    test('offers a deleted part again and leaves the held ones alone', () {
      final state = _state([
        _part(1, status: SeerrMediaStatus.deleted),
        _part(2, status: SeerrMediaStatus.available),
        _part(3, status: SeerrMediaStatus.partiallyAvailable),
        _part(4, status: SeerrMediaStatus.unknown),
        _part(5),
      ]);

      expect(
        requestableCollectionParts(state, is4k: false).map((p) => p.id),
        [1, 4, 5],
      );
    });

    test("a part already on its way isn't offered twice", () {
      final state = _state([
        _part(1, status: SeerrMediaStatus.pending),
        _part(2, status: SeerrMediaStatus.processing),
      ]);

      expect(requestableCollectionParts(state, is4k: false), isEmpty);
    });

    test('a blocklisted part stays off the table', () {
      final state = _state([_part(1, status: SeerrMediaStatus.blocklisted)]);

      expect(requestableCollectionParts(state, is4k: false), isEmpty);
    });

    test('each quality track reads its own status', () {
      final state = _state([
        _part(
          1,
          status: SeerrMediaStatus.available,
          status4k: SeerrMediaStatus.deleted,
        ),
      ]);

      expect(requestableCollectionParts(state, is4k: false), isEmpty);
      expect(
        requestableCollectionParts(state, is4k: true).map((p) => p.id),
        [1],
      );
    });
  });

  group('canRequestCollection', () {
    final heldInHd = _state([
      _part(1, status: SeerrMediaStatus.available),
      _part(2, status: SeerrMediaStatus.available),
    ]);

    test('needs a viewer allowed to request movies', () {
      final open = _state([_part(1)]);
      expect(canRequestCollection(null, open, has4k: true), isFalse);
      expect(
        canRequestCollection(
          const SeerrUser(id: 1, permissions: 0),
          open,
          has4k: true,
        ),
        isFalse,
      );
      expect(
        canRequestCollection(
          const SeerrUser(id: 1, permissions: SeerrPermission.request),
          open,
          has4k: true,
        ),
        isTrue,
      );
    });

    test('a set held in HD is still open to a viewer allowed 4K', () {
      expect(
        canRequestCollection(
          const SeerrUser(id: 1, permissions: SeerrPermission.request),
          heldInHd,
          has4k: true,
        ),
        isFalse,
      );
      expect(
        canRequestCollection(
          const SeerrUser(
            id: 1,
            permissions: SeerrPermission.request | SeerrPermission.request4k,
          ),
          heldInHd,
          has4k: true,
        ),
        isTrue,
      );
    });

    test("a viewer allowed 4K gets none from a Seerr without a 4K server", () {
      expect(
        canRequestCollection(
          const SeerrUser(id: 1, permissions: SeerrPermission.admin),
          heldInHd,
          has4k: false,
        ),
        isFalse,
      );
    });
  });
}
