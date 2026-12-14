import 'dart:typed_data';

/// Optional extra for an `ItemsApi` whose server accepts a subtitle file
/// uploaded by the user and attaches it to a video (Jellyfin).
///
/// The app checks for it with `itemsApi is SubtitleUploadApi`; servers without
/// the endpoint need nothing and the action stays hidden.
abstract interface class SubtitleUploadApi {
  /// Attaches [data], the raw bytes of a subtitle file, to [itemId].
  ///
  /// [language] is an ISO 639-2 code (`pol`), [format] the file extension
  /// without the dot (`srt`). The server answers 403 when the user may not
  /// manage subtitles.
  Future<void> uploadSubtitle(
    String itemId, {
    required Uint8List data,
    required String language,
    required String format,
    bool isForced = false,
    bool isHearingImpaired = false,
  });

  /// The bytes of an external subtitle file the video already has, in its own
  /// [format] (the codec name, `srt`), so an upload can be compared with it.
  ///
  /// [streamIndex] is the `Index` of the subtitle stream within the media
  /// source [mediaSourceId] of [itemId].
  Future<Uint8List> fetchSubtitleFile(
    String itemId, {
    required String mediaSourceId,
    required int streamIndex,
    required String format,
  });
}
