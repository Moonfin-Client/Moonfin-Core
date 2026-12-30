import 'dart:typed_data';

import '../models/smart_xray_models.dart';

/// Client surface of the optional Smart X-Ray Jellyfin plugin.
///
/// Moonfin only fetches and displays what the server already analysed. The
/// endpoint uses the signed-in user's normal Jellyfin account; no API key or
/// administrator token is needed. Implementations must send credentials in
/// the `Authorization` header and never in a URL.
///
/// Only Jellyfin exposes this API. Clients opt in through [SmartXRayClient],
/// so every other server type and every test double of MediaServerClient
/// stays untouched.
abstract class SmartXRayApi {
  /// `GET /SmartXRay/Items/{itemId}?positionMs=...&language=...`
  Future<SmartXRayResult> getScene({
    required String itemId,
    required int positionMs,
    String? language,
  });

  /// The authenticated character portrait route. [key] comes from
  /// [SmartXRayEntry.key] and [itemId] from [SmartXRayResult.itemId].
  Future<Uint8List> getCharacterImage({
    required String itemId,
    required String key,
  });

  /// A performer portrait, addressed by the Jellyfin person ID in
  /// [SmartXRayEntry.imageId].
  Future<Uint8List> getPersonImage({required String personId, int? maxHeight});
}

/// Implemented by a server client (or a wrapper around one) when it can carry
/// the optional Smart X-Ray plugin API.
///
/// This is a separate capability interface rather than a member of
/// MediaServerClient: adding a member there would force every test double and
/// every server backend to implement a feature only Jellyfin has. Callers ask
/// `client is SmartXRayClient ? client.smartXRayApi : null`.
abstract interface class SmartXRayClient {
  SmartXRayApi? get smartXRayApi;
}
