import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

/// Smart X-Ray runs inside Jellyfin. The client's existing Dio instance adds
/// the signed-in user's `Authorization` header and the standard request
/// logging; no additional credential is read, stored, or put in a URL.
class JellyfinSmartXRayApi implements SmartXRayApi {
  JellyfinSmartXRayApi(this._dio);

  final Dio _dio;

  static const _requestTimeout = Duration(seconds: 20);
  static const _characterImageTimeout = Duration(seconds: 20);
  static const _maxImageBytes = 8 * 1024 * 1024;
  static final _roleKey = RegExp(r'^[a-zA-Z0-9_-]{1,80}$');

  @override
  Future<SmartXRayResult> getScene({
    required String itemId,
    required int positionMs,
    String? language,
  }) async {
    final trimmedLanguage = language?.trim() ?? '';
    // The route rejects a language longer than 35 characters. A malformed
    // stream tag is omitted so the server can fall back to the session.
    final usableLanguage = trimmedLanguage.length <= 35 ? trimmedLanguage : '';
    try {
      final response = await _dio.get<dynamic>(
        '/SmartXRay/Items/${Uri.encodeComponent(itemId)}',
        queryParameters: {
          'positionMs': positionMs,
          if (usableLanguage.isNotEmpty) 'language': usableLanguage,
        },
        options: Options(receiveTimeout: _requestTimeout),
      );
      final data = response.data;
      if (data is! Map) {
        throw const SmartXRayException(SmartXRayErrorKind.invalidResponse);
      }
      return SmartXRayResult.fromJson(data.cast<String, dynamic>());
    } on SmartXRayException {
      rethrow;
    } on DioException catch (error) {
      throw _mapDioError(error);
    } on FormatException {
      throw const SmartXRayException(SmartXRayErrorKind.invalidResponse);
    }
  }

  @override
  Future<Uint8List> getCharacterImage({
    required String itemId,
    required String key,
  }) {
    // The key is a path segment. The route only ever accepts this shape; an
    // unexpected value is rejected instead of being encoded into a new path.
    if (!_roleKey.hasMatch(key)) {
      throw const SmartXRayException(SmartXRayErrorKind.invalidResponse);
    }
    return _getImage(
      '/SmartXRay/Items/${Uri.encodeComponent(itemId)}'
      '/Characters/${Uri.encodeComponent(key)}/Image',
    );
  }

  @override
  Future<Uint8List> getPersonImage({required String personId, int? maxHeight}) {
    return _getImage(
      '/Items/${Uri.encodeComponent(personId)}/Images/Primary',
      queryParameters: {
        if (maxHeight != null) 'maxHeight': maxHeight.toString(),
        'quality': '90',
      },
    );
  }

  Future<Uint8List> _getImage(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: _characterImageTimeout,
        ),
      );
      final data = response.data;
      final bytes = switch (data) {
        Uint8List() => data,
        List<int>() => Uint8List.fromList(data),
        List() when data.every((byte) => byte is int) => Uint8List.fromList(
          data.cast<int>(),
        ),
        _ => null,
      };
      if (bytes == null || bytes.isEmpty || bytes.length > _maxImageBytes) {
        throw const SmartXRayException(SmartXRayErrorKind.invalidResponse);
      }
      return bytes;
    } on SmartXRayException {
      rethrow;
    } on DioException catch (error) {
      throw _mapDioError(error);
    }
  }

  SmartXRayException _mapDioError(DioException error) {
    final status = error.response?.statusCode;
    if (status != null) {
      final kind = switch (status) {
        400 => SmartXRayErrorKind.badRequest,
        401 => SmartXRayErrorKind.unauthorized,
        403 => SmartXRayErrorKind.forbidden,
        404 => SmartXRayErrorKind.notFound,
        409 => SmartXRayErrorKind.conflict,
        >= 500 => SmartXRayErrorKind.server,
        _ => SmartXRayErrorKind.server,
      };
      return SmartXRayException(kind, statusCode: status);
    }
    final kind = switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => SmartXRayErrorKind.timeout,
      DioExceptionType.cancel => SmartXRayErrorKind.cancelled,
      _ => SmartXRayErrorKind.network,
    };
    return SmartXRayException(kind);
  }
}
