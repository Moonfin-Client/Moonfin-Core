import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/services/watch_next_service.dart';
import 'package:server_core/server_core.dart';

class _FakeImageApi implements ImageApi {
  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'http://fake/$itemId/Primary';

  @override
  String getThumbImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      'http://fake/$itemId/Thumb';

  @override
  String getBackdropImageUrl(
    String itemId, {
    int? maxWidth,
    int? index,
    String? tag,
  }) => 'http://fake/$itemId/Backdrop';

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeClient implements MediaServerClient {
  final _imageApi = _FakeImageApi();

  @override
  ImageApi get imageApi => _imageApi;

  @override
  String? get accessToken => null;

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AggregatedItem _episode(
  String id,
  String seriesId,
  int episode, {
  bool played = false,
}) => AggregatedItem(
  id: id,
  serverId: 's1',
  rawData: <String, dynamic>{
    'Id': id,
    'Name': 'Episode $episode',
    'Type': 'Episode',
    'SeriesId': seriesId,
    'SeriesName': 'Show $seriesId',
    'ParentIndexNumber': 2,
    'IndexNumber': episode,
    'UserData': {'Played': played},
  },
);

HomeRow _row(HomeRowType type, List<AggregatedItem> items) =>
    HomeRow(id: type.name, title: type.name, rowType: type, items: items);

void main() {
  final client = _FakeClient();
  List<String?> ids(List<HomeRow> rows) => WatchNextService.buildItems(
    rows,
    client,
  ).map((i) => i['id'] as String?).toList();

  test('one card per show: the episode part way through wins', () {
    final rows = [
      // Next up before Continue watching on the home: order must not matter
      _row(HomeRowType.nextUp, [
        _episode('e4', 'derry', 4),
        _episode('x1', 'other', 1),
      ]),
      _row(HomeRowType.resume, [_episode('e3', 'derry', 3)]),
    ];
    expect(ids(rows), ['e3', 'x1']);
  });

  test('a watched episode left with progress gives way to the next', () {
    final rows = [
      _row(HomeRowType.resume, [_episode('e3', 'derry', 3, played: true)]),
      _row(HomeRowType.nextUp, [_episode('e4', 'derry', 4)]),
    ];
    expect(ids(rows), ['e4']);
  });

  test('different shows all stay', () {
    final rows = [
      _row(HomeRowType.resume, [
        _episode('a', 'one', 1),
        _episode('b', 'two', 1),
      ]),
    ];
    expect(ids(rows), ['a', 'b']);
  });
}
