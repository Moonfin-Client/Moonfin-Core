/// AVC Level 4.1 (1080p), the decode floor every Android device running this
/// app clears.
const int avcFloorLevel = 41;

/// Version of the Android codec probe result layout. Must match
/// `CODEC_PROBE_VERSION` in MediaCodecCapabilities.kt. Bump this whenever a
/// probe change invalidates results cached by earlier builds, so installs
/// upgrading from an older app version probe again instead of keeping the old
/// answer until the next firmware update.
const int codecProbeVersion = 2;

/// Whether [caps] came from the current version of the native codec probe.
/// Results cached before the version was recorded carry no version key and
/// are treated as stale.
bool codecCapsMatchCurrentProbe(Map<String, dynamic> caps) =>
    caps['codecProbeVersion'] == codecProbeVersion;

/// Whether an Android MediaCodec probe result reports no usable H264 support.
/// A cold-start probe can race codec enumeration and come back this way, and
/// every Android device that reaches this code plays H264, so such a result
/// is a transient failure, not a real capability.
bool codecCapsLookDegenerate(Map<String, dynamic> caps) {
  final supportsAvc = caps['supportsAvc'] == true;
  final avcMainLevel = caps['avcMainLevel'];
  return !supportsAvc || avcMainLevel is! int || avcMainLevel <= 0;
}

/// Whether a probe result that cleared the AVC check still reports no HEVC.
/// The same enumeration race can drop only part of the codec list, and a
/// result like this ships as it is because devices without an HEVC decoder
/// really exist. It is grounds to probe again in the background, never to
/// invent a decoder, so a wrong guess costs a few probes rather than a
/// stream the device cant play.
bool codecCapsLookIncomplete(Map<String, dynamic> caps) {
  return caps['supportsHevc'] != true;
}

/// Repairs a degenerate probe result so the device profile still advertises
/// H264. Without this the profile carries no h264 codec profiles at all, the
/// server receives `h264-profile=none`, no encoder it owns can match the
/// client profile list, and every transcode segment returns HTTP 500. A
/// needless transcode is recoverable, an unplayable stream is not.
///
/// Only the AVC fields are filled in, so the repair can't claim decoding the
/// device lacks, and everything else the probe reported is left untouched.
Map<String, dynamic> withAvcFloor(Map<String, dynamic> caps) {
  return <String, dynamic>{
    ...caps,
    'supportsAvc': true,
    'avcMainLevel': avcFloorLevel,
  };
}

/// The answer to run with when the probe couldnt answer at all. A result
/// seeded from the last launch is this device's own and beats the floor,
/// which claims H264 alone, so the floor only lands with nothing in hand.
Map<String, dynamic> codecCapsWithoutAProbe(Map<String, dynamic> inHand) =>
    codecCapsLookDegenerate(inHand) ? withAvcFloor(const {}) : inHand;
