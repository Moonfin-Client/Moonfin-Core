import 'dart:convert';
import 'dart:io';

import 'package:stream_channel/stream_channel.dart';

Future<void> hybridMain(StreamChannel<dynamic> channel) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  final other = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  var redirectToMissing = true;

  Future<void> serve(HttpRequest request) async {
    final auth = request.headers.value(HttpHeaders.authorizationHeader);
    final response = request.response;
    response.headers
      ..set('Access-Control-Allow-Origin', '*')
      ..set('Access-Control-Allow-Methods', 'GET, OPTIONS')
      ..set('Access-Control-Allow-Headers', 'Authorization')
      ..contentType = ContentType.json;
    if (request.method == 'OPTIONS') {
      response.statusCode = HttpStatus.noContent;
    } else if (request.connectionInfo!.localPort == server.port &&
        auth?.contains('Token="test-token"') != true) {
      response.statusCode = HttpStatus.unauthorized;
    } else {
      switch (request.uri.path) {
        case '/recovering/Moonfin/LiveTv/ChannelGroups' when redirectToMissing:
          redirectToMissing = false;
          response.statusCode = HttpStatus.temporaryRedirect;
          response.headers.set(HttpHeaders.locationHeader, '/missing');
        case '/recovering/Moonfin/LiveTv/ChannelGroups':
        case '/jellyfin/Moonfin/LiveTv/ChannelGroups':
        case '/redirect-target':
          response.write(
            jsonEncode({
              'supported': true,
              'channels': [
                {
                  'Id': 'station',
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
        case '/other-server/Moonfin/LiveTv/ChannelGroups':
          response.statusCode = HttpStatus.temporaryRedirect;
          response.headers.set(
            HttpHeaders.locationHeader,
            'http://${other.address.address}:${other.port}/redirect-target',
          );
        default:
          response.statusCode = HttpStatus.notFound;
      }
    }
    await response.close();
  }

  server.listen(serve);
  other.listen(serve);
  channel.sink.add('http://${server.address.address}:${server.port}');
}
