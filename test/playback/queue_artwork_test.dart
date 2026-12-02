import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:server_core/server_core.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/screens/playback/queue_artwork.dart';

class _Images extends Fake implements ImageApi {
  _Images(this.answer);
  final String answer;
  int calls = 0;
  @override
  String getPrimaryImageUrl(
    String id, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) {
    calls++;
    return answer;
  }

  @override
  String getThumbImageUrl(String id, {int? maxWidth, String? tag}) {
    calls++;
    return answer;
  }

  @override
  String getBackdropImageUrl(
    String id, {
    int? maxWidth,
    int? index,
    String? tag,
  }) {
    calls++;
    return answer;
  }
}

class _Redirect extends http.BaseClient {
  final requests = <http.BaseRequest>[];
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    requests.add(request);
    return http.StreamedResponse(
      const Stream<List<int>>.empty(),
      302,
      headers: {'location': 'http://127.0.0.1:1/private'},
    );
  }
}

void main() {
  for (final type in ['Movie', 'Episode']) {
    test(
      '$type ignores raw studio URLs and uses its configured server image API',
      () {
        final images = _Images('http://192.0.2.20:32400/image');
        final item = AggregatedItem(
          id: 'id',
          serverId: 'fixture',
          rawData: {
            'Type': type,
            'ImageTags': {'Primary': 'primary', 'Thumb': 'thumb'},
            'BackdropImageTags': ['backdrop'],
            'MoonfinStudioLogoUrl': 'http://127.0.0.1:1/private',
          },
        );
        expect(
          queueArtworkUrl(
            images,
            item,
            serverBaseUrl: 'http://192.0.2.20:32400',
          ),
          'http://192.0.2.20:32400/image',
        );
        expect(images.calls, 1);
      },
    );
  }
  for (final unsafe in [
    'http://127.0.0.1:1/private',
    'https://other.test/a',
    'file:///fixture/a',
    'http://user:pass@media.test/a',
  ]) {
    test('untrusted API result stays a placeholder: $unsafe', () {
      final item = AggregatedItem(
        id: 'id',
        serverId: 'fixture',
        rawData: {
          'Type': 'Movie',
          'ImageTags': {'Primary': 'tag'},
        },
      );
      expect(
        queueArtworkUrl(
          _Images(unsafe),
          item,
          serverBaseUrl: 'http://media.test',
        ),
        isNull,
      );
    });
  }
  test(
    'queue artwork transport refuses redirect following even to same origin',
    () async {
      final inner = _Redirect();
      final client = QueueArtworkClient(inner);
      final response = await client.send(
        http.Request('GET', Uri.parse('http://media.test/art')),
      );
      expect(response.statusCode, 302);
      expect(inner.requests, hasLength(1));
      expect(inner.requests.single.followRedirects, isFalse);
    },
  );
}
