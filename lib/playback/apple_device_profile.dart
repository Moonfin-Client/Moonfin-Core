import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'device_profile_builder.dart';
import 'known_defects.dart';
import 'prismatic_backend.dart';
import 'server_transcode_capabilities.dart';

/// What the server is told both Apple players play, since AetherEngine runs
/// under each of them. [softwareHevc] is for a device that decodes HEVC in
/// software, and only from the original file.
Map<String, dynamic> appleDeviceProfile(
  UserPreferences prefs, {
  required bool softwareHevc,
}) {
  final maxBitrate = int.tryParse(prefs.get(UserPreferences.maxBitrate));
  final maxResolution = prefs.get(UserPreferences.maxVideoResolution);
  final softwareAv1Uhd =
      PlatformDetection.offersAv1SoftwareUhd &&
      prefs.get(UserPreferences.av1SoftwareUhdDirectPlay);
  final audioCapabilityProfile = prefs.detectedAudioCapabilities;
  // The Prismatic Engine shows HDR on a display without it, so with the
  // engine picked the server is asked for those files as they are.
  final engineHdr = PrismaticBackend.pickedIn(prefs);

  return DeviceProfileBuilder.build(
    maxBitrateMbps: maxBitrate,
    audioCapabilityProfile: audioCapabilityProfile,
    audioFallbackCodec: prefs.resolveAudioFallbackCodec(),
    transcodeAudioCodecs: prefs.resolveTranscodeAudioCodecs(),
    ac3PassthroughEnabled: prefs.resolveAc3PassthroughEnabled(),
    eac3PassthroughEnabled: prefs.resolveEac3PassthroughEnabled(),
    dtsCorePassthroughEnabled: prefs.resolveDtsCorePassthroughEnabled(),
    trueHdPassthroughEnabled: prefs.resolveTrueHdPassthroughEnabled(),
    downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
    maxAudioChannels: prefs.resolveMaxAudioChannels(),
    // AetherEngine plays every advertised audio codec: AAC/AC3/EAC3(+JOC
    // Atmos)/FLAC/ALAC are stream-copied intact, and TrueHD/DTS/MP3/Opus/
    // Vorbis/PCM are bridged to EAC3 or FLAC on-device.
    universalAudioDecode: true,
    appliesDownmixToStereo: false,
    bridgesAudioToEac3: true,
    maxResolution: maxResolution,
    pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay),
    assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
    supportsTtmlSubtitles: false,
    supportsAvc: PlatformDetection.supportsAvc,
    supportsAvcHigh10: PlatformDetection.supportsAvcHigh10,
    avcMainLevel: PlatformDetection.avcMainLevel,
    avcHigh10Level: PlatformDetection.avcHigh10Level,
    capsAvcRefFrames: false,
    supportsHevc: PlatformDetection.supportsHevc || softwareHevc,
    supportsHevcMain10: PlatformDetection.supportsHevcMain10 || softwareHevc,
    transcodeHevcAllowed: serverAllowsHevcTranscode(),
    hevcRequiresFmp4Hls: true,
    hevcDirectPlayOnly: softwareHevc,
    hlsAudioForAvFoundation: true,
    hevcMainLevel: PlatformDetection.hevcMainLevel,
    supportsHevcDolbyVision:
        PlatformDetection.supportsHevcDolbyVision || engineHdr,
    supportsHevcDolbyVisionEl: PlatformDetection.supportsHevcDolbyVisionEl,
    supportsHevcHdr10: PlatformDetection.supportsHevcHdr10 || engineHdr,
    supportsHevcHdr10Plus:
        PlatformDetection.supportsHevcHdr10Plus || engineHdr,
    supportsAv1: PlatformDetection.supportsAv1,
    supportsAv1Main10: PlatformDetection.supportsAv1Main10,
    supportsAv1DolbyVision: PlatformDetection.supportsAv1DolbyVision,
    supportsAv1Hdr10:
        PlatformDetection.supportsAv1Hdr10 ||
        engineHdr ||
        (softwareAv1Uhd && PlatformDetection.supportsHevcHdr10),
    supportsAv1Hdr10Plus: PlatformDetection.supportsAv1Hdr10Plus,
    rendersAv1DoviViaHdr10BaseLayer: true,
    supportsVc1: PlatformDetection.supportsVc1,
    // AetherEngine demuxes AVI and decodes MPEG-4 Part 2 in software.
    supportsMpeg4: true,
    directPlayVideoContainers:
        '${DeviceProfileBuilder.defaultDirectPlayVideoContainers},avi',
    maxResolutionAvcWidth: PlatformDetection.maxResolutionAvcWidth,
    maxResolutionAvcHeight: PlatformDetection.maxResolutionAvcHeight,
    maxResolutionHevcWidth: PlatformDetection.maxResolutionHevcWidth,
    maxResolutionHevcHeight: PlatformDetection.maxResolutionHevcHeight,
    maxResolutionAv1Width: softwareAv1Uhd
        ? 3840
        : PlatformDetection.maxResolutionAv1Width,
    maxResolutionAv1Height: softwareAv1Uhd
        ? 2160
        : PlatformDetection.maxResolutionAv1Height,
    maxResolutionVc1Width: PlatformDetection.maxResolutionVc1Width,
    maxResolutionVc1Height: PlatformDetection.maxResolutionVc1Height,
    supportsDvProfile5: PlatformDetection.supportsDoViProfile5 || engineHdr,
    // AetherEngine converts P7 (dual-layer) to P8.1 per-packet via libdovi.
    supportsDvProfile7: PlatformDetection.supportsDoViProfile7,
    supportsDvProfile8: PlatformDetection.supportsDoViProfile8,
    knownHevcDoviHdr10PlusBug: PlatformDetection.knownHevcDoviHdr10PlusBug,
    allowDolbyVisionProfile7ElDirectPlay:
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: prefs.get(
            UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
          ),
          // Auto otherwise falls through to a model list that no Apple
          // device is on, so every P7 title transcodes on hardware that
          // can play it.
          hasHardwareDolbyVisionDecoder:
              PlatformDetection.supportsDoViProfile7,
        ),
  );
}
