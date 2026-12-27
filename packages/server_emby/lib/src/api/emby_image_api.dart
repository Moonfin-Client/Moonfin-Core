import 'package:server_core/server_core.dart';

/// Emby serves these pictures without sign in, so the URLs carry no token
/// for a cache or a log to keep.
class EmbyImageApi implements ImageApi {
  final String Function() _getBaseUrl;

  EmbyImageApi(this._getBaseUrl);

  /// Left out, the server encodes artwork at quality 100, three times the
  /// bytes of 90 for no difference at the sizes the app paints.
  static const _artworkQuality = '90';

  String _buildQuery(Map<String, String> params) {
    if (params.isEmpty) return '';
    return '?${params.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&')}';
  }

  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) {
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      if (maxHeight != null) 'maxHeight': maxHeight.toString(),
      'quality': _artworkQuality,
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Primary$query';
  }

  @override
  String getBackdropImageUrl(
    String itemId, {
    int? maxWidth,
    int? index,
    String? tag,
  }) {
    final idx = index ?? 0;
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      'quality': _artworkQuality,
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Backdrop/$idx$query';
  }

  @override
  String getLogoImageUrl(
    String itemId, {
    int? maxWidth,
    String? tag,
  }) {
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Logo$query';
  }

  @override
  String getBannerImageUrl(
    String itemId, {
    int? maxWidth,
    String? tag,
  }) {
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Banner$query';
  }

  @override
  String getThumbImageUrl(
    String itemId, {
    int? maxWidth,
    String? tag,
  }) {
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      'quality': _artworkQuality,
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Thumb$query';
  }

  @override
  String getChapterImageUrl(
    String itemId, {
    required int index,
    int? maxWidth,
    String? tag,
  }) {
    final query = _buildQuery({
      if (maxWidth != null) 'maxWidth': maxWidth.toString(),
      'tag': ?tag,
    });
    return '${_getBaseUrl()}/Items/$itemId/Images/Chapter/$index$query';
  }

  @override
  String getUserImageUrl(String userId) =>
      '${_getBaseUrl()}/Users/$userId/Images/Primary';

  @override
  String getTrickplayTileImageUrl(
    String itemId, {
    required int width,
    required int index,
    String? mediaSourceId,
  }) {
    final query = _buildQuery({
      'mediaSourceId': ?mediaSourceId,
    });
    return '${_getBaseUrl()}/Videos/$itemId/Trickplay/$width/$index.jpg$query';
  }
}
