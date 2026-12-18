@TestOn('vm')
library;

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/src/api/jellyfin_live_tv_api.dart';
import 'package:test/test.dart';

Dio fixture(int status, {Object? body}) => Dio()
  ..interceptors.add(InterceptorsWrapper(onRequest: (request, handler) {
    expect(request.path, '/Moonfin/LiveTv/ChannelGroups');
    expect(request.followRedirects, isFalse);
    expect(request.receiveTimeout, const Duration(seconds: 6));
    expect(request.extra[sameOriginRedirectsOnly], isTrue);
    final response = Response(requestOptions: request, data: body, statusCode: status);
    if (status == 200) {
      handler.resolve(response);
    } else {
      handler.reject(DioException.badResponse(
          statusCode: status, requestOptions: request, response: response));
    }
  }));

void main() {
  test('a partial import keeps visible channels and exact group names for the guide', () async {
    final rows = [
      {'Id': 'one', 'Name': 'One', 'Type': 'TvChannel', 'ChannelNumber': 7, 'groups': ['US| SPORTS', 'US|SPORTS', 'Kids', 'Kids', ' ']},
      {'Id': 'two', 'Name': 'Two', 'Type': 'TvChannel', 'ChannelNumber': '7.1', 'groups': <String>[]},
    ];
    final grouped = await JellyfinLiveTvApi(fixture(200, body: {
      'supported': true, 'partial': true, 'unresolvedChannelIds': ['offline'], 'channels': rows,
      'programmeCategories': ['sports', 'sports'],
    })).getChannelGroups();
    expect(grouped.channels!.map((c) => c['Id']), ['one', 'two']);
    expect(grouped.channels!.first.containsKey('ChannelNumber'), isFalse);
    expect(grouped.channels!.last, rows.last);
    expect(grouped.groupsByChannelId, {'one': {'US| SPORTS', 'US|SPORTS', 'Kids'}});
    expect(grouped.partial, isTrue);
    expect(grouped.unresolvedChannelIds, {'offline'});
    expect(grouped.programmeCategories, {'sports'});

    final ungrouped = await JellyfinLiveTvApi(fixture(200, body: {'supported': false, 'channels': [rows.last]})).getChannelGroups();
    expect(ungrouped.endpointAvailable, isTrue);
    expect(ungrouped.channels, [rows.last]);
    expect(ungrouped.groupsByChannelId, isEmpty);
    expect(ungrouped.programmeCategories, isNull);
  });

  test('a complete group response preserves viewer favorites and logos', () async {
    final row = {
      'Id': 'one',
      'Name': 'One',
      'groups': ['Local'],
      'Type': 'TvChannel',
      'ChannelNumber': '7.1',
      'UserData': {'IsFavorite': true},
      'ImageTags': {'Primary': 'station-logo'},
    };
    final lineup = await JellyfinLiveTvApi(fixture(200, body: {
      'supported': true,
      'partial': false,
      'channels': [row],
    })).getChannelGroups();
    expect(lineup.channelsComplete, isTrue);
    expect(lineup.channels?.single['Type'], 'TvChannel');
    expect(lineup.channels?.single['ChannelNumber'], '7.1');
    expect(lineup.channels?.single['UserData'], {'IsFavorite': true});
    expect(lineup.channels?.single['ImageTags'], {'Primary': 'station-logo'});
  });

  test('missing plugin falls back but errors propagate', () async {
    for (final code in [307, 404]) {
      final missing = await JellyfinLiveTvApi(fixture(code)).getChannelGroups();
      expect(missing.endpointAvailable, isFalse);
    }
    for (final code in [401, 403, 503]) {
      await expectLater(
        JellyfinLiveTvApi(fixture(code)).getChannelGroups(),
        throwsA(isA<DioException>().having((error) => error.response?.statusCode, 'status code', code)),
      );
    }
  });
}
