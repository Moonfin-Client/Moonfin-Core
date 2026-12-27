import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

void main() {
  test("a busy server isn't asked for a row again at once (#2739)", () async {
    final items = _MockItemsApi();
    final client = _MockClient();
    when(() => client.itemsApi).thenReturn(items);
    Future<Map<String, dynamic>> resume() => items.getResumeItems(
      parentId: any(named: 'parentId'),
      includeItemTypes: any(named: 'includeItemTypes'),
      mediaTypes: any(named: 'mediaTypes'),
      startIndex: any(named: 'startIndex'),
      limit: any(named: 'limit'),
      fields: any(named: 'fields'),
      enableImageTypes: any(named: 'enableImageTypes'),
      imageTypeLimit: any(named: 'imageTypeLimit'),
    );
    final request = RequestOptions(path: '/UserItems/Resume');
    when(resume).thenThrow(
      DioException(
        requestOptions: request,
        type: DioExceptionType.badResponse,
        response: Response(requestOptions: request, statusCode: 503),
      ),
    );

    await expectLater(
      RowDataSource(client).loadResume('srv'),
      throwsA(isA<DioException>()),
    );
    verify(resume).called(1);
  });
}
