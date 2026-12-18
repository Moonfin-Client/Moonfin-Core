import 'dart:convert';
import 'dart:io';

import 'package:stream_channel/stream_channel.dart';

Future<void> hybridMain(StreamChannel<dynamic> channel) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((request) async {
    final response = request.response;
    response.headers
      ..set('Access-Control-Allow-Origin', '*')
      ..set('Access-Control-Allow-Methods', 'GET, OPTIONS')
      ..set('Access-Control-Allow-Headers', 'Authorization')
      ..contentType = ContentType.json;
    if (request.method == 'OPTIONS') {
      response.statusCode = HttpStatus.noContent;
    } else if (!(request.headers
            .value(HttpHeaders.authorizationHeader)
            ?.contains('Token="test-token"') ??
        false)) {
      response.statusCode = HttpStatus.unauthorized;
    } else {
      switch (request.uri.path) {
        case '/jellyfin/Moonfin/LiveTv/ChannelGroups':
        case '/redirect-target':
          final stationId = request.uri.path == '/redirect-target'
              ? 'redirected-station'
              : 'station';
          response.write(
            jsonEncode({
              'supported': true,
              'channels': [
                {
                  'Id': stationId,
                  'Name': 'Station',
                  'Type': 'TvChannel',
                  'groups': ['Local'],
                },
              ],
            }),
          );
        case '/redirecting/Moonfin/LiveTv/ChannelGroups':
          response.statusCode = HttpStatus.temporaryRedirect;
          response.headers.set(HttpHeaders.locationHeader, '/redirect-target');
        default:
          response.statusCode = HttpStatus.notFound;
      }
    }
    await response.close();
  });
  channel.sink.add('http://${server.address.address}:${server.port}');
}
