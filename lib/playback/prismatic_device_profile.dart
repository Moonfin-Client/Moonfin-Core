import 'package:playback_core/playback_core.dart' show deinterlaceCodecProfiles;

import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'device_profile_builder.dart';
import 'device_profile_settings.dart';
import 'known_defects.dart';
import 'server_transcode_capabilities.dart';
import 'web_playback_capabilities.dart';

const _containers =
    '${DeviceProfileBuilder.defaultDirectPlayVideoContainers},'
    '3gp,avi,flv,m2ts,mpeg,mpg,mxf,ogg,rm,wtv';

const _olderVideoCodecs = [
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
];

const _olderAudioCodecs = [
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
];

/// What the server is told the Prismatic Engine plays on a desktop. FFmpeg
/// decodes what the graphics card can't, so no level or size is held back, and
/// HDR doesn't depend on the display, since the engine tone maps it. Dolby
/// Vision with nothing else under it takes a build that [mapsDolbyVision].
Map<String, dynamic> prismaticDesktopDeviceProfile(
  UserPreferences prefs, {
  bool mapsDolbyVision = false,
}) =>
    DeviceProfileBuilder.build(
      settings: DeviceProfileSettings.of(prefs),
      universalAudioDecode: true,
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
      supportsAv1DolbyVision: mapsDolbyVision,
      supportsAv1Hdr10: true,
      supportsAv1Hdr10Plus: true,
      rendersAv1DoviViaHdr10BaseLayer: true,
      supportsVc1: true,
      supportsMpeg4: true,
      supportsDvProfile5: mapsDolbyVision,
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
      directPlayVideoContainers: _containers,
      extraVideoCodecs: _olderVideoCodecs,
      extraAudioCodecs: _olderAudioCodecs,
    );

/// What the server is told the Prismatic Engine plays in a browser. It reads
/// the files and decodes the sound as it does elsewhere, but the picture is up
/// to the [browser], so the server converts what that one doesn't show.
Map<String, dynamic> prismaticBrowserDeviceProfile(
  UserPreferences prefs, {
  WebPlaybackCapabilities? browser,
  bool hevcDirectPlayOnly = false,
}) {
  final shows = browser ?? detectWebPlaybackCapabilities();
  final profile = DeviceProfileBuilder.build(
    settings: DeviceProfileSettings.of(prefs),
    forBrowserPlayer: false,
    universalAudioDecode: true,
    supportsTtmlSubtitles: false,
    supportsAvc: shows.supportsAvc,
    supportsAvcHigh10: shows.supportsAvcHigh10,
    avcMainLevel: shows.avcMainLevel,
    avcHigh10Level: shows.avcHigh10Level,
    capsAvcRefFrames: false,
    supportsHevc: shows.supportsHevc,
    supportsHevcMain10: shows.supportsHevcMain10,
    hevcMainProfilesOnly: true,
    hevcMainLevel: shows.hevcMainLevel,
    transcodeHevcAllowed: serverAllowsHevcTranscode(),
    hlsCopyPlaysAsPlainHevc: true,
    // Firefox before 164 on a Mac can't start most HEVC films in the middle, so
    // what the server sends instead has to be something else.
    hevcDirectPlayOnly:
        hevcDirectPlayOnly ||
        (shows.isFirefox && shows.isMacOS && shows.browserMajorVersion < 164),
    // Apart from profile 5, Dolby Vision is shown as the video under it.
    supportsHevcDolbyVision: shows.supportsHevcHdr10,
    supportsHevcHdr10: shows.supportsHevcHdr10,
    supportsHevcHdr10Plus: shows.supportsHevcHdr10Plus,
    supportsDvProfile5: shows.supportsDvProfile5,
    supportsAv1: shows.supportsAv1,
    supportsAv1Main10: shows.supportsAv1Main10,
    supportsAv1DolbyVision: shows.supportsAv1DolbyVision,
    supportsAv1Hdr10: shows.supportsAv1Hdr10,
    supportsAv1Hdr10Plus: shows.supportsAv1Hdr10Plus,
    rendersAv1DoviViaHdr10BaseLayer: true,
    directPlayVideoContainers: _containers,
    directPlayVideoCodecs: [
      'h264',
      if (shows.supportsHevc) 'hevc',
      if (shows.supportsAv1) 'av1',
      if (shows.supportsVp9) 'vp9',
      // Safari's seeks in VP8 can hang once a page hands it the video.
      if (shows.supportsVp8 && !shows.isSafari) 'vp8',
    ],
    extraAudioCodecs: _olderAudioCodecs,
  );
  // Browsers show interlaced video as it is, with its lines apart.
  (profile['CodecProfiles'] as List<Map<String, dynamic>>).addAll(
    deinterlaceCodecProfiles(),
  );
  return profile;
}

/// What the server is told the Prismatic Engine plays on Apple and Android
/// devices, whose own decoders set the limits for newer codecs. HDR doesn't
/// depend on the display on Apple's, since the engine tone maps it. Android's
/// decoder draws it on the screen itself, so there it has to support HDR. Dolby
/// Vision with nothing else under it takes a screen that shows it or a build
/// that [mapsDolbyVision].
Map<String, dynamic> prismaticHardwareDeviceProfile(
  UserPreferences prefs, {
  bool mapsDolbyVision = false,
}) {
  final onAndroid = PlatformDetection.isAndroid;
  final softwareAv1Uhd =
      PlatformDetection.offersAv1SoftwareUhd &&
      prefs.get(UserPreferences.av1SoftwareUhdDirectPlay);
  final softwareHevc =
      PlatformDetection.offersHevcSoftwareDecode &&
      prefs.get(UserPreferences.hevcSoftwareDirectPlay);

  return DeviceProfileBuilder.build(
    settings: DeviceProfileSettings.of(prefs),
    universalAudioDecode: true,
    supportsExternalPgsSubtitles: onAndroid,
    supportsTtmlSubtitles: onAndroid,
    supportsAvc: PlatformDetection.supportsAvc,
    supportsAvcHigh10: PlatformDetection.supportsAvcHigh10,
    avcMainLevel: PlatformDetection.avcMainLevel,
    avcHigh10Level: PlatformDetection.avcHigh10Level,
    capsAvcRefFrames: false,
    supportsHevc: PlatformDetection.supportsHevc || softwareHevc,
    supportsHevcMain10: PlatformDetection.supportsHevcMain10 || softwareHevc,
    transcodeHevcAllowed: serverAllowsHevcTranscode(),
    // A copy in MPEG-TS loses the record that marks it as Dolby Vision.
    hevcRequiresFmp4Hls: !onAndroid,
    hevcMainProfilesOnly: onAndroid && !softwareHevc,
    hlsCopyPlaysAsPlainHevc: onAndroid,
    hevcDirectPlayOnly: softwareHevc,
    hevcMainLevel: PlatformDetection.hevcMainLevel,
    supportsHevcDolbyVision:
        !onAndroid || PlatformDetection.supportsHevcDolbyVision,
    supportsHevcHdr10: !onAndroid || PlatformDetection.supportsHevcHdr10,
    supportsHevcHdr10Plus:
        !onAndroid || PlatformDetection.supportsHevcHdr10Plus,
    supportsAv1: PlatformDetection.supportsAv1,
    supportsAv1Main10: PlatformDetection.supportsAv1Main10,
    supportsAv1DolbyVision:
        (onAndroid || mapsDolbyVision) &&
        PlatformDetection.supportsAv1DolbyVision,
    supportsAv1Hdr10: !onAndroid || PlatformDetection.supportsAv1Hdr10,
    supportsAv1Hdr10Plus: !onAndroid || PlatformDetection.supportsAv1Hdr10Plus,
    rendersAv1DoviViaHdr10BaseLayer: true,
    supportsVc1: onAndroid || PlatformDetection.supportsVc1,
    supportsMpeg4: true,
    directPlayVideoContainers: _containers,
    extraVideoCodecs: _olderVideoCodecs,
    extraAudioCodecs: _olderAudioCodecs,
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
    // FFmpeg decodes this one on a single core. A Fire TV Stick 4K gets 78
    // pictures a second from a DVD's size and 11 from 1080p.
    maxResolutionVc1Width: onAndroid
        ? 1024
        : PlatformDetection.maxResolutionVc1Width,
    maxResolutionVc1Height: onAndroid
        ? 576
        : PlatformDetection.maxResolutionVc1Height,
    // From Android 13 on, the engine can map what a plain decoder makes of it.
    // What a Mac says it supports is for the system's own player.
    supportsDvProfile5:
        (mapsDolbyVision &&
            (!onAndroid || PlatformDetection.androidSdk >= 33)) ||
        (!PlatformDetection.isMacOS && PlatformDetection.supportsDoViProfile5),
    supportsDvProfile8: !onAndroid || PlatformDetection.supportsDoViProfile8,
    // The engine takes HDR10+ out of what a Dolby Vision decoder gets, so the
    // models that show a black picture with both play these films too.
    applyKnownDeviceDefects: false,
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
