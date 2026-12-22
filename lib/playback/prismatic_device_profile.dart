import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'device_profile_builder.dart';
import 'known_defects.dart';
import 'server_transcode_capabilities.dart';

/// What the server is told the Prismatic Engine plays on a desktop. FFmpeg
/// decodes what the graphics card can't, so no level or size is held back, and
/// HDR doesn't depend on the display, since the engine tone maps it.
Map<String, dynamic> prismaticDesktopDeviceProfile(UserPreferences prefs) =>
    DeviceProfileBuilder.build(
      maxBitrateMbps: int.tryParse(prefs.get(UserPreferences.maxBitrate)),
      audioCapabilityProfile: prefs.detectedAudioCapabilities,
      audioFallbackCodec: prefs.resolveAudioFallbackCodec(),
      transcodeAudioCodecs: prefs.resolveTranscodeAudioCodecs(),
      ac3PassthroughEnabled: prefs.resolveAc3PassthroughEnabled(),
      eac3PassthroughEnabled: prefs.resolveEac3PassthroughEnabled(),
      dtsCorePassthroughEnabled: prefs.resolveDtsCorePassthroughEnabled(),
      trueHdPassthroughEnabled: prefs.resolveTrueHdPassthroughEnabled(),
      downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
      maxAudioChannels: prefs.resolveMaxAudioChannels(),
      universalAudioDecode: true,
      maxResolution: prefs.get(UserPreferences.maxVideoResolution),
      pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
      supportsTtmlSubtitles: false,
      supportsAvc: true,
      supportsAvcHigh10: true,
      capsAvcRefFrames: false,
      supportsHevc: true,
      supportsHevcMain10: true,
      transcodeHevcAllowed: serverAllowsHevcTranscode(),
      supportsHevcDolbyVision: true,
      supportsHevcHdr10: true,
      supportsHevcHdr10Plus: true,
      supportsAv1: true,
      supportsAv1Main10: true,
      supportsAv1DolbyVision: true,
      supportsAv1Hdr10: true,
      supportsAv1Hdr10Plus: true,
      supportsVc1: true,
      supportsMpeg4: true,
      supportsDvProfile5: true,
      supportsDvProfile8: true,
      // Profile 7 is left to the viewer's setting, which counts for nothing
      // once it's listed as supported.
      allowDolbyVisionProfile7ElDirectPlay:
          KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
            behavior: prefs.get(
              UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
            ),
            hasDoviCompat: true,
          ),
      directPlayVideoContainers:
          '${DeviceProfileBuilder.defaultDirectPlayVideoContainers},'
          '3gp,avi,flv,m2ts,mpeg,mpg,mxf,ogg,rm,wtv',
      extraVideoCodecs: const [
        'dnxhd',
        'dvvideo',
        'ffv1',
        'flv1',
        'h263',
        'mjpeg',
        'mpeg1video',
        'msmpeg4v2',
        'msmpeg4v3',
        'prores',
        'theora',
        'wmv1',
        'wmv2',
        'wmv3',
      ],
      extraAudioCodecs: const [
        'adpcm_ima_wav',
        'adpcm_ms',
        'amr_nb',
        'amr_wb',
        'pcm_bluray',
        'pcm_dvd',
        'pcm_f32le',
        'pcm_s16be',
        'pcm_s24be',
        'pcm_s32le',
        'pcm_u8',
        'tta',
        'wavpack',
        'wmapro',
        'wmav1',
        'wmav2',
      ],
    );

/// What the server is told the Prismatic Engine plays on Apple devices. HDR
/// doesn't depend on the display, since the engine tone maps it.
Map<String, dynamic> prismaticAppleDeviceProfile(UserPreferences prefs) {
  final softwareAv1Uhd =
      PlatformDetection.offersAv1SoftwareUhd &&
      prefs.get(UserPreferences.av1SoftwareUhdDirectPlay);
  final softwareHevc =
      PlatformDetection.offersHevcSoftwareDecode &&
      prefs.get(UserPreferences.hevcSoftwareDirectPlay);

  return DeviceProfileBuilder.build(
    maxBitrateMbps: int.tryParse(prefs.get(UserPreferences.maxBitrate)),
    audioCapabilityProfile: prefs.detectedAudioCapabilities,
    audioFallbackCodec: prefs.resolveAudioFallbackCodec(),
    transcodeAudioCodecs: prefs.resolveTranscodeAudioCodecs(),
    ac3PassthroughEnabled: prefs.resolveAc3PassthroughEnabled(),
    eac3PassthroughEnabled: prefs.resolveEac3PassthroughEnabled(),
    dtsCorePassthroughEnabled: prefs.resolveDtsCorePassthroughEnabled(),
    trueHdPassthroughEnabled: prefs.resolveTrueHdPassthroughEnabled(),
    downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
    maxAudioChannels: prefs.resolveMaxAudioChannels(),
    universalAudioDecode: true,
    maxResolution: prefs.get(UserPreferences.maxVideoResolution),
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
    // A copy in MPEG-TS loses the record that marks it as Dolby Vision.
    hevcRequiresFmp4Hls: true,
    hevcDirectPlayOnly: softwareHevc,
    hevcMainLevel: PlatformDetection.hevcMainLevel,
    supportsHevcDolbyVision: true,
    supportsHevcHdr10: true,
    supportsHevcHdr10Plus: true,
    supportsAv1: PlatformDetection.supportsAv1,
    supportsAv1Main10: PlatformDetection.supportsAv1Main10,
    supportsAv1DolbyVision: PlatformDetection.supportsAv1DolbyVision,
    supportsAv1Hdr10: true,
    supportsAv1Hdr10Plus: true,
    rendersAv1DoviViaHdr10BaseLayer: true,
    supportsVc1: PlatformDetection.supportsVc1,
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
    supportsDvProfile5: true,
    supportsDvProfile8: true,
    // Profile 7 is left to the viewer's setting, which counts for nothing once
    // it's listed as supported.
    allowDolbyVisionProfile7ElDirectPlay:
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: prefs.get(
            UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
          ),
          hasDoviCompat: true,
        ),
  );
}
