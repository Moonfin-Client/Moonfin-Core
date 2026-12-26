/// Which ways the loaded libmpv can inspect the coded picture.
class MpvCropCapabilities {
  const MpvCropCapabilities({
    this.screenshots = false,
    this.cropdetect = false,
    this.download = false,
  });

  final bool screenshots;
  final bool cropdetect;
  final bool download;

  bool get available => screenshots || cropdetect;

  /// Ask mpv to parse individual filters. A lavfi graph can be accepted
  /// before its filters are resolved, and plain "format" is mpv's own filter.
  factory MpvCropCapabilities.probe(bool Function(String, String) accepts) {
    if (!accepts('video-crop', '')) return const MpvCropCapabilities();
    final detect = accepts('vf', 'cropdetect');
    return MpvCropCapabilities(
      screenshots: accepts('screenshot-sw', 'yes'),
      cropdetect: detect,
      download:
          detect &&
          accepts('vf', 'lavfi-hwdownload') &&
          accepts('vf', 'lavfi-format'),
    );
  }
}
