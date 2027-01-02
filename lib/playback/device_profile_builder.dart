import 'package:playback_core/playback_core.dart' show deinterlaceCodecProfiles;

import 'audio_capability_profile.dart';
import 'device_profile_settings.dart';
import '../platform/web_runtime_config.dart';
import '../preference/preference_constants.dart';
import '../util/platform_detection.dart';
import 'known_defects.dart';
import 'web_playback_capabilities.dart';

class _WebCodecSets {
  const _WebCodecSets({
    required this.mp4VideoCodecs,
    required this.webmVideoCodecs,
    required this.webmAudioCodecs,
    required this.videoAudioCodecs,
    required this.hlsInTsVideoCodecs,
    required this.hlsInTsAudioCodecs,
    required this.hlsInFmp4VideoCodecs,
    required this.hlsInFmp4AudioCodecs,
    required this.enableFmp4Hls,
  });

  final List<String> mp4VideoCodecs;
  final List<String> webmVideoCodecs;
  final List<String> webmAudioCodecs;
  final List<String> videoAudioCodecs;
  final List<String> hlsInTsVideoCodecs;
  final List<String> hlsInTsAudioCodecs;
  final List<String> hlsInFmp4VideoCodecs;
  final List<String> hlsInFmp4AudioCodecs;
  final bool enableFmp4Hls;
}

class DeviceProfileBuilder {
  const DeviceProfileBuilder._();

  static const List<String> _downmixSupportedAudioCodecs = <String>[
    'aac',
    'mp2',
    'mp3',
  ];

  static const List<String> _supportedAudioCodecs = <String>[
    'aac',
    'aac_latm',
    'ac3',
    'alac',
    'dca',
    'dts',
    'eac3',
    'flac',
    'mlp',
    'mp2',
    'mp3',
    'opus',
    'pcm_alaw',
    'pcm_mulaw',
    'pcm_s16le',
    'pcm_s20le',
    'pcm_s24le',
    'truehd',
    'vorbis',
  ];

  /// The codecs a user can send to the server for conversion, keyed by the
  /// name [build] takes. Each one covers every label the profile gives it.
  static const Map<String, String> transcodableAudioCodecs = <String, String>{
    'aac': 'AAC',
    'ac3': 'AC3',
    'eac3': 'EAC3',
    'dts': 'DTS',
    'truehd': 'TrueHD',
    'flac': 'FLAC',
    'alac': 'ALAC',
    'mp3': 'MP3',
    'mp2': 'MP2',
    'opus': 'Opus',
    'vorbis': 'Vorbis',
    'pcm': 'PCM',
  };

  static String _transcodableAudioCodecOf(String codec) => switch (codec) {
    'aac_latm' => 'aac',
    'dca' => 'dts',
    'mlp' => 'truehd',
    _ when codec.startsWith('pcm_') => 'pcm',
    _ => codec,
  };

  static List<String> _withoutTranscodedAudio(
    List<String> codecs,
    Set<String> transcodeAudioCodecs,
  ) => codecs
      .where(
        (codec) =>
            !transcodeAudioCodecs.contains(_transcodableAudioCodecOf(codec)),
      )
      .toList(growable: false);

  // What each HLS container can carry. A video transcode advertises every one
  // of these it also direct plays, so the server copies the audio stream and
  // only re-encodes a source codec that isn't listed. TrueHD and MLP are the
  // only codecs left off, which is what confines a re-encode to them.
  static const List<String> _hlsMpegTsAudioCodecs = <String>[
    'aac',
    'ac3',
    'dts',
    'eac3',
    'mp2',
    'mp3',
  ];

  static const List<String> _hlsFmp4AudioCodecs = <String>[
    'aac',
    'ac3',
    'eac3',
    'mp3',
    'alac',
    'flac',
    'opus',
    'dts',
  ];

  /// Codecs the HLS container can't carry as a stream copy, so a player that
  /// leans on it has to decode and re-encode them on the way through.
  static final String _bridgedAudioCodecs = _supportedAudioCodecs
      .where((codec) => !_hlsFmp4AudioCodecs.contains(codec))
      .join(',');

  /// The highest rate the EAC3 encoder that bridge uses will open at.
  static const int _bridgedAudioMaxSampleRate = 48000;

  static const List<String> _audioDirectPlayContainers = <String>[
    'aac',
    'ac3',
    'alac',
    'ape',
    'dts',
    'eac3',
    'flac',
    'm4a',
    'm4b',
    'mka',
    'mp3',
    'oga',
    'ogg',
    'opus',
    'wav',
    'wma',
  ];

  // Emby names a live channel's container mpegts and matches names exactly,
  // so ts alone never lets it direct play one.
  static const String defaultDirectPlayVideoContainers =
      'asf,dash,hls,m4v,mkv,mov,mp4,mpegts,ogm,ogv,ts,vob,webm,wmv,xvid';

  static const _directPlayVideoCodecs = [
    'av1',
    'h264',
    'hevc',
    'mpeg',
    'mpeg2video',
    'mpeg4',
    'vc1',
    'vp8',
    'vp9',
  ];

  static Map<String, dynamic> build({
    DeviceProfileSettings settings = const DeviceProfileSettings(),
    // The player decodes every advertised audio codec in software (FFmpeg),
    // so nothing about the output route can force a server transcode: every
    // codec direct plays and the player decodes, bitstreams or downmixes it
    // locally. Detection never subtracts from the advertised list.
    bool universalAudioDecode = false,
    // False for a universal-decode player that can't downmix on its own, so
    // downmixToStereo gets it the stereo offer and the server sends stereo.
    bool appliesDownmixToStereo = true,
    // The player re-encodes the codecs its container can't carry to EAC3 on
    // the device, and that encoder won't open above 48 kHz.
    bool bridgesAudioToEac3 = false,
    bool playerDecodesTrueHd = true,
    // Whether the player can decode a stereo TrueHD track. One that can't asks
    // the server for surround TrueHD only, so the rest transcodes instead of
    // reaching a decoder that stalls on it.
    bool playerDecodesStereoTrueHd = true,
    bool supportsEmbeddedSubtitles = true,
    bool supportsExternalTextSubtitles = true,
    bool supportsExternalPgsSubtitles = false,
    bool supportsTtmlSubtitles = true,
    bool supportsAvc = false,
    bool supportsAvcHigh10 = false,
    int avcMainLevel = 0,
    int avcHigh10Level = 0,
    // Caps H.264 reference frames by width, for decoders that can't handle
    // more. Apple players turn it off, since there it only forced 1080p
    // encodes with more than four into a full video transcode.
    bool capsAvcRefFrames = true,
    bool supportsHevc = false,
    bool supportsHevcMain10 = false,
    // Offers hevc ahead of h264 as the HLS transcode target. Only set from
    // the probed Jellyfin encoding options so servers that never enabled
    // HEVC encoding keep encoding H264.
    bool transcodeHevcAllowed = false,
    // Keeps HEVC out of the MPEG-TS transcode offer and lists the fMP4
    // profile first so the server prefers it. The HLS spec only carries HEVC
    // in fMP4, and AVFoundation leaves an HEVC in TS transcode as a black
    // picture with working audio. Servers without fMP4 HLS fall through to
    // the TS profile and encode H264, which renders. It also limits HLS copies
    // to what AVFoundation can decode.
    bool hevcRequiresFmp4Hls = false,
    // Leaves HEVC beyond Main and Main 10 (4:2:2, 4:4:4 or 12 bit) to the
    // server, for a device with no decoder for it and too slow a processor to
    // do without one.
    bool hevcMainProfilesOnly = false,
    // Keeps profile 5 Dolby Vision out of HLS copies, for a player that reads
    // the copied video as plain HEVC and would show it green and purple.
    bool hlsCopyPlaysAsPlainHevc = false,
    // Keeps E-AC-3 above 5.1 out of MPEG-TS, for a player that reads the
    // second substream carrying the extra channels as a new format and
    // restarts its decoder on every frame.
    bool mpegTsSplitsEac3Substreams = false,
    // Keeps hevc out of both HLS offers, for a device that only decodes HEVC
    // from the original file.
    bool hevcDirectPlayOnly = false,
    // Keeps DTS and MP2 out of both HLS transcode offers, since AVFoundation
    // decodes neither. The server copies a source track straight through
    // whenever its codec is on the offer, so leaving them there hands back a
    // stream the device cannot open at all. MP2 is what DVB live TV carries,
    // which took every such channel down on Apple. Backends that decode the
    // HLS output themselves must leave this false.
    bool hlsAudioForAvFoundation = false,
    int hevcMainLevel = 0,
    bool supportsHevcDolbyVision = false,
    bool supportsHevcDolbyVisionEl = false,
    bool supportsHevcHdr10 = false,
    bool supportsHevcHdr10Plus = false,
    bool supportsAv1 = false,
    bool supportsAv1Main10 = false,
    bool supportsAv1DolbyVision = false,
    bool supportsAv1Hdr10 = false,
    bool supportsAv1Hdr10Plus = false,
    bool rendersAv1DoviViaHdr10BaseLayer = false,
    bool supportsVc1 = false,
    bool supportsMpeg4 = false,
    bool supportsMpeg4Asp = true,
    int maxResolutionAvcWidth = 0,
    int maxResolutionAvcHeight = 0,
    int maxResolutionHevcWidth = 0,
    int maxResolutionHevcHeight = 0,
    int maxResolutionAv1Width = 0,
    int maxResolutionAv1Height = 0,
    int maxResolutionVc1Width = 0,
    int maxResolutionVc1Height = 0,
    bool supportsDvProfile5 = false,
    bool supportsDvProfile7 = false,
    bool supportsDvProfile8 = false,
    bool knownHevcDoviHdr10PlusBug = false,
    bool allowDolbyVisionProfile7ElDirectPlay = false,
    // Which containers the Video direct-play profile advertises. The default
    // matches what the mpv backends demux. Players with a narrower demuxer
    // pass their own list so unreadable containers route to a server remux.
    String directPlayVideoContainers = defaultDirectPlayVideoContainers,
    // The shared video codecs a player direct plays. One that the codec
    // profiles below have no condition for can only be left out here.
    List<String> directPlayVideoCodecs = _directPlayVideoCodecs,
    // Codecs a player direct plays beyond the shared lists.
    List<String> extraVideoCodecs = const [],
    List<String> extraAudioCodecs = const [],
    // Known-defect exclusions protect this app's own decoders. A profile
    // built for an external player must skip them, since the external app
    // decodes with its own pipeline and a needless exclusion downgrades an
    // otherwise direct-playable stream to a transcode the external handoff
    // then rejects.
    bool applyKnownDeviceDefects = true,
    // On the web the profile describes the browser's own player, whatever the
    // caller says. False is for a player there that reads the files itself.
    bool forBrowserPlayer = true,
  }) {
    final DeviceProfileSettings(
      :maxBitrateMbps,
      :maxResolution,
      :audioCapabilityProfile,
      :audioFallbackCodec,
      :transcodeAudioCodecs,
      :ac3PassthroughEnabled,
      :eac3PassthroughEnabled,
      :dtsCorePassthroughEnabled,
      :trueHdPassthroughEnabled,
      :maxAudioChannels,
      :downmixToStereo,
      :pgsDirectPlay,
      :assDirectPlay,
    ) = settings;
    final webCapabilities = PlatformDetection.isWeb && forBrowserPlayer
        ? detectWebPlaybackCapabilities()
        : null;

    final effectiveSupportsAvc = webCapabilities?.supportsAvc ?? supportsAvc;
    final effectiveSupportsAvcHigh10 =
        webCapabilities?.supportsAvcHigh10 ?? supportsAvcHigh10;
    final effectiveAvcMainLevel = webCapabilities?.avcMainLevel ?? avcMainLevel;
    final effectiveAvcHigh10Level =
        webCapabilities?.avcHigh10Level ?? avcHigh10Level;
    final effectiveSupportsHevc = webCapabilities?.supportsHevc ?? supportsHevc;
    final effectiveSupportsHevcMain10 =
        webCapabilities?.supportsHevcMain10 ?? supportsHevcMain10;
    final effectiveHevcMainLevel =
        webCapabilities?.hevcMainLevel ?? hevcMainLevel;
    final effectiveSupportsHevcDolbyVision =
        webCapabilities?.supportsHevcDolbyVision ?? supportsHevcDolbyVision;
    final effectiveSupportsHevcDolbyVisionEl =
        webCapabilities?.supportsHevcDolbyVisionEl ?? supportsHevcDolbyVisionEl;
    final effectiveSupportsHevcHdr10 =
        webCapabilities?.supportsHevcHdr10 ?? supportsHevcHdr10;
    final effectiveSupportsHevcHdr10Plus =
        webCapabilities?.supportsHevcHdr10Plus ?? supportsHevcHdr10Plus;
    final effectiveSupportsAv1 = webCapabilities?.supportsAv1 ?? supportsAv1;
    final effectiveSupportsAv1Main10 =
        webCapabilities?.supportsAv1Main10 ?? supportsAv1Main10;
    final effectiveSupportsAv1DolbyVision =
        webCapabilities?.supportsAv1DolbyVision ?? supportsAv1DolbyVision;
    final effectiveSupportsAv1Hdr10 =
        webCapabilities?.supportsAv1Hdr10 ?? supportsAv1Hdr10;
    final effectiveSupportsAv1Hdr10Plus =
        webCapabilities?.supportsAv1Hdr10Plus ?? supportsAv1Hdr10Plus;
    final effectiveSupportsVc1 = webCapabilities?.supportsVc1 ?? supportsVc1;
    final effectiveMaxResolutionAvcWidth =
        webCapabilities?.maxResolutionAvcWidth ?? maxResolutionAvcWidth;
    final effectiveMaxResolutionAvcHeight =
        webCapabilities?.maxResolutionAvcHeight ?? maxResolutionAvcHeight;
    final effectiveMaxResolutionHevcWidth =
        webCapabilities?.maxResolutionHevcWidth ?? maxResolutionHevcWidth;
    final effectiveMaxResolutionHevcHeight =
        webCapabilities?.maxResolutionHevcHeight ?? maxResolutionHevcHeight;
    final effectiveMaxResolutionAv1Width =
        webCapabilities?.maxResolutionAv1Width ?? maxResolutionAv1Width;
    final effectiveMaxResolutionAv1Height =
        webCapabilities?.maxResolutionAv1Height ?? maxResolutionAv1Height;
    final effectiveMaxResolutionVc1Width =
        webCapabilities?.maxResolutionVc1Width ?? maxResolutionVc1Width;
    final effectiveMaxResolutionVc1Height =
        webCapabilities?.maxResolutionVc1Height ?? maxResolutionVc1Height;
    final effectiveSupportsDvProfile5 =
        webCapabilities?.supportsDvProfile5 ?? supportsDvProfile5;
    final effectiveSupportsDvProfile7 =
        webCapabilities?.supportsDvProfile7 ?? supportsDvProfile7;
    final effectiveSupportsDvProfile8 =
        webCapabilities?.supportsDvProfile8 ?? supportsDvProfile8;

    final bitrateBps = maxBitrateMbps == null ? null : maxBitrateMbps * 1000000;
    final capabilityProfile = _resolveEffectiveAudioCapabilityProfile(
      requestedProfile: audioCapabilityProfile,
      webCapabilities: webCapabilities,
    );
    final effectiveMaxChannels = maxAudioChannels <= 0
        ? (capabilityProfile.maxPcmChannels > 0
              ? capabilityProfile.maxPcmChannels
              : 8)
        : maxAudioChannels;
    final forceStereo = effectiveMaxChannels <= 2 || downmixToStereo;
    // Server-facing channel cap: an explicit user cap always wins; otherwise a
    // universal-decode player advertises 8ch regardless of the detected sink,
    // since it downmixes locally instead of asking the server to transcode.
    final advertisedMaxChannels = maxAudioChannels > 0
        ? maxAudioChannels
        : (universalAudioDecode ? 8 : effectiveMaxChannels);
    final limitStereoDirectPlay = universalAudioDecode
        ? downmixToStereo && !appliesDownmixToStereo
        : forceStereo;
    // Transcode-target channel cap. A universal-decode player that downmixes
    // on its own delivers stereo itself, so its transcodes stay uncapped
    // (a video-forced transcode would otherwise collapse to 2ch and
    // contradict the 8ch direct-play advertisement). An explicit user cap is a
    // stated intent and stays honored end to end. 0 is no cap.
    final transcodeMaxChannels = limitStereoDirectPlay ? 2 : maxAudioChannels;
    final effectiveAudioFallbackCodec = _resolveAudioFallbackCodec(
      requested: audioFallbackCodec,
      capabilityProfile: capabilityProfile,
      forceStereo: forceStereo,
    );

    final supportedAudioCodecs = [
      ..._supportedAudioCodecs,
      ...extraAudioCodecs,
    ];
    final baseAllowedAudioCodecs = limitStereoDirectPlay
        ? _downmixSupportedAudioCodecs
        : supportedAudioCodecs
              .where(
                (codec) => _isAudioCodecAllowed(
                  codec: codec,
                  capabilityProfile: capabilityProfile,
                  universalAudioDecode: universalAudioDecode,
                  playerDecodesTrueHd: playerDecodesTrueHd,
                  ac3PassthroughEnabled: ac3PassthroughEnabled,
                  eac3PassthroughEnabled: eac3PassthroughEnabled,
                  dtsCorePassthroughEnabled: dtsCorePassthroughEnabled,
                  trueHdPassthroughEnabled: trueHdPassthroughEnabled,
                ),
              )
              .toList(growable: false);

    final effectiveAllowedAudioCodecs = webCapabilities == null
        ? baseAllowedAudioCodecs
        : _buildWebAllowedAudioCodecs(
            capabilities: webCapabilities,
            forceStereo: forceStereo,
          );

    final passthroughAudioCodecs = effectiveAllowedAudioCodecs
        .where(
          (codec) => _isAudioCodecPassthroughEnabled(
            codec: codec,
            ac3PassthroughEnabled: ac3PassthroughEnabled,
            eac3PassthroughEnabled: eac3PassthroughEnabled,
            dtsCorePassthroughEnabled: dtsCorePassthroughEnabled,
            trueHdPassthroughEnabled: trueHdPassthroughEnabled,
          ),
        )
        .toSet();

    // Only the video lists lose the user's picks, so music still direct
    // plays. With a codec off both lists the server re-encodes it and copies
    // the video.
    final videoAudioCodecs = _withoutTranscodedAudio(
      effectiveAllowedAudioCodecs,
      transcodeAudioCodecs,
    );

    final mpegTsAudioCodecs = _hlsAudioCodecsForFallback(
      effectiveAudioFallbackCodec: effectiveAudioFallbackCodec,
      allowedAudioCodecs: effectiveAllowedAudioCodecs,
      containerAudioCodecs: _hlsMpegTsAudioCodecs,
      forAvFoundation: hlsAudioForAvFoundation,
      transcodeAudioCodecs: transcodeAudioCodecs,
    );

    // Offer HEVC as a transcode target only when the server's encoding options
    // were probed and the admin allowed HEVC encoding, since the server picks
    // the first codec it can and a bare HEVC offer would force a software
    // libx265 re-encode on servers that never opted in. H264 always stays in
    // the list: the server demotes disallowed codecs instead of rejecting
    // them, and a single-codec HEVC list would be encoded unconditionally.
    // A trailing hevc still lets the server copy HEVC video when only the
    // audio needs work. The TS offer leaves it out on AVFoundation.
    final hevcOverHls = effectiveSupportsHevc && !hevcDirectPlayOnly;
    final hlsVideoCodecs = <String>[
      if (transcodeHevcAllowed && hevcOverHls) 'hevc',
      'h264',
      if (!transcodeHevcAllowed && hevcOverHls) 'hevc',
    ].join(',');

    final hasKnownHevcDoviHdr10PlusBug =
        applyKnownDeviceDefects &&
        ((webCapabilities?.knownHevcDoviHdr10PlusBug ??
                knownHevcDoviHdr10PlusBug) ||
            KnownDefects.hevcDoviHdr10PlusBug);

    final effectiveBitrateBps =
        bitrateBps ?? webCapabilities?.maxStreamingBitrate;

    final webCodecSets = webCapabilities == null
        ? null
        : _buildWebCodecSets(
            capabilities: webCapabilities,
            audioCodecs: effectiveAllowedAudioCodecs,
            forceStereo: forceStereo,
          );

    final directPlayProfiles = webCapabilities == null
        ? <Map<String, dynamic>>[
            // An empty codec list reads as any codec, so with every one picked
            // the entry goes and every video transcodes.
            if (videoAudioCodecs.isNotEmpty)
              <String, dynamic>{
                'Type': 'Video',
                'Container': directPlayVideoContainers,
                'VideoCodec': [
                  ...directPlayVideoCodecs,
                  ...extraVideoCodecs,
                ].join(','),
                'AudioCodec': videoAudioCodecs.join(','),
              },
            <String, dynamic>{
              'Type': 'Audio',
              'Container': _audioDirectPlayContainers.join(','),
              'AudioCodec': effectiveAllowedAudioCodecs.join(','),
            },
          ]
        : _buildWebDirectPlayProfiles(
            capabilities: webCapabilities,
            codecSets: webCodecSets!,
          );

    final List<Map<String, dynamic>> transcodingProfiles;
    if (webCapabilities == null) {
      final tsVideoProfile = <String, dynamic>{
        'Type': 'Video',
        'Context': 'Streaming',
        'Container': 'ts',
        'Protocol': 'hls',
        'VideoCodec': hevcRequiresFmp4Hls ? 'h264' : hlsVideoCodecs,
        'AudioCodec': mpegTsAudioCodecs.join(','),
        'CopyTimestamps': false,
        'EnableSubtitlesInManifest': true,
        if (transcodeMaxChannels > 0)
          'MaxAudioChannels': '$transcodeMaxChannels',
      };
      final fmp4VideoProfile = <String, dynamic>{
        'Type': 'Video',
        'Context': 'Streaming',
        'Container': 'mp4',
        'Protocol': 'hls',
        'VideoCodec': hlsVideoCodecs,
        'AudioCodec': _hlsAudioCodecsForFallback(
          effectiveAudioFallbackCodec: effectiveAudioFallbackCodec,
          allowedAudioCodecs: effectiveAllowedAudioCodecs,
          containerAudioCodecs: _hlsFmp4AudioCodecs,
          forAvFoundation: hlsAudioForAvFoundation,
          transcodeAudioCodecs: transcodeAudioCodecs,
        ).join(','),
        'CopyTimestamps': false,
        'EnableSubtitlesInManifest': true,
        if (transcodeMaxChannels > 0)
          'MaxAudioChannels': '$transcodeMaxChannels',
      };
      transcodingProfiles = <Map<String, dynamic>>[
        // The server takes the first profile it can satisfy, so the order
        // decides the container.
        if (hevcRequiresFmp4Hls) fmp4VideoProfile,
        tsVideoProfile,
        if (!hevcRequiresFmp4Hls) fmp4VideoProfile,
        <String, dynamic>{
          'Type': 'Audio',
          'Context': 'Streaming',
          'Container': 'ts',
          'Protocol': 'hls',
          'AudioCodec': 'aac',
          if (transcodeMaxChannels > 0)
            'MaxAudioChannels': '$transcodeMaxChannels',
        },
      ];
    } else {
      transcodingProfiles = _buildWebTranscodingProfiles(
        capabilities: webCapabilities,
        audioCodecs: effectiveAllowedAudioCodecs,
        codecSets: webCodecSets!,
      );
    }

    final codecProfiles = _codecProfiles(
      maxAudioChannels: advertisedMaxChannels,
      passthroughAudioCodecs: passthroughAudioCodecs,
      bridgesAudioToEac3: bridgesAudioToEac3,
      playerDecodesStereoTrueHd: playerDecodesStereoTrueHd,
      forceStereo: limitStereoDirectPlay,
      directPlayAudioCodecs: effectiveAllowedAudioCodecs,
      maxResolution: maxResolution,
      extraVideoCodecs: extraVideoCodecs,
      supportedAudioCodecs: supportedAudioCodecs,
      supportsAvc: effectiveSupportsAvc,
      supportsAvcHigh10: effectiveSupportsAvcHigh10,
      avcMainLevel: effectiveAvcMainLevel,
      avcHigh10Level: effectiveAvcHigh10Level,
      capsAvcRefFrames: capsAvcRefFrames,
      supportsHevc: effectiveSupportsHevc,
      supportsHevcMain10: effectiveSupportsHevcMain10,
      hevcMainLevel: effectiveHevcMainLevel,
      supportsHevcDolbyVision: effectiveSupportsHevcDolbyVision,
      supportsHevcDolbyVisionEl: effectiveSupportsHevcDolbyVisionEl,
      supportsHevcHdr10: effectiveSupportsHevcHdr10,
      supportsHevcHdr10Plus: effectiveSupportsHevcHdr10Plus,
      supportsAv1: effectiveSupportsAv1,
      supportsAv1Main10: effectiveSupportsAv1Main10,
      supportsAv1DolbyVision: effectiveSupportsAv1DolbyVision,
      supportsAv1Hdr10: effectiveSupportsAv1Hdr10,
      supportsAv1Hdr10Plus: effectiveSupportsAv1Hdr10Plus,
      rendersAv1DoviViaHdr10BaseLayer: rendersAv1DoviViaHdr10BaseLayer,
      supportsVc1: effectiveSupportsVc1,
      // Passed straight through, since the browser capability probe has nothing to say
      // about MPEG-4 Part 2 for the web build to override this with.
      supportsMpeg4: supportsMpeg4,
      supportsMpeg4Asp: supportsMpeg4Asp,
      maxResolutionAvcWidth: effectiveMaxResolutionAvcWidth,
      maxResolutionAvcHeight: effectiveMaxResolutionAvcHeight,
      maxResolutionHevcWidth: effectiveMaxResolutionHevcWidth,
      maxResolutionHevcHeight: effectiveMaxResolutionHevcHeight,
      maxResolutionAv1Width: effectiveMaxResolutionAv1Width,
      maxResolutionAv1Height: effectiveMaxResolutionAv1Height,
      maxResolutionVc1Width: effectiveMaxResolutionVc1Width,
      maxResolutionVc1Height: effectiveMaxResolutionVc1Height,
      supportsDvProfile5: effectiveSupportsDvProfile5,
      supportsDvProfile7: effectiveSupportsDvProfile7,
      supportsDvProfile8: effectiveSupportsDvProfile8,
      knownHevcDoviHdr10PlusBug: hasKnownHevcDoviHdr10PlusBug,
      allowDolbyVisionProfile7ElDirectPlay:
          allowDolbyVisionProfile7ElDirectPlay,
      hevcRequiresFmp4Hls: hevcRequiresFmp4Hls,
      hevcMainProfilesOnly: hevcMainProfilesOnly,
      hlsCopyPlaysAsPlainHevc: hlsCopyPlaysAsPlainHevc,
      mpegTsSplitsEac3Substreams: mpegTsSplitsEac3Substreams,
      webCapabilities: webCapabilities,
    );

    return <String, dynamic>{
      'Name': _profileName(),
      'MaxStaticBitrate': effectiveBitrateBps,
      'MaxStreamingBitrate': effectiveBitrateBps,
      'MusicStreamingTranscodingBitrate': 384000,
      'DirectPlayProfiles': directPlayProfiles,
      'TranscodingProfiles': transcodingProfiles,
      'ContainerProfiles': <Map<String, dynamic>>[],
      'CodecProfiles': codecProfiles,
      'SubtitleProfiles': _subtitleProfiles(
        pgsDirectPlay: pgsDirectPlay,
        assDirectPlay: assDirectPlay,
        supportsEmbeddedSubtitles: supportsEmbeddedSubtitles,
        supportsExternalTextSubtitles: supportsExternalTextSubtitles,
        supportsExternalPgsSubtitles: supportsExternalPgsSubtitles,
        supportsTtmlSubtitles: supportsTtmlSubtitles,
      ),
    };
  }

  static List<String> _buildWebAllowedAudioCodecs({
    required WebPlaybackCapabilities capabilities,
    required bool forceStereo,
  }) {
    final codecs = <String>[];

    void add(String codec) {
      if (!codecs.contains(codec)) {
        codecs.add(codec);
      }
    }

    add('aac');
    add('mp3');

    if ((capabilities.isChrome ||
            capabilities.isEdgeChromium ||
            capabilities.isFirefox) &&
        !capabilities.isAndroid) {
      add('mp2');
    }

    if (!forceStereo) {
      if (capabilities.canDecodeAc3) {
        add('ac3');
      }
      if (capabilities.canDecodeEac3) {
        add('eac3');
      }
      if (capabilities.canDecodeOpus) {
        add('opus');
      }
      if (capabilities.canDecodeFlac) {
        add('flac');
      }
      if (capabilities.canDecodeAlac) {
        add('alac');
      }
    }

    if (!capabilities.isSafari &&
        (capabilities.supportsVp8 || capabilities.supportsVp9)) {
      add('vorbis');
    }

    return codecs;
  }

  static List<Map<String, dynamic>> _buildWebDirectPlayProfiles({
    required WebPlaybackCapabilities capabilities,
    required _WebCodecSets codecSets,
  }) {
    final profiles = <Map<String, dynamic>>[];

    if (codecSets.webmVideoCodecs.isNotEmpty &&
        codecSets.webmAudioCodecs.isNotEmpty) {
      profiles.add(<String, dynamic>{
        'Container': 'webm',
        'Type': 'Video',
        'VideoCodec': codecSets.webmVideoCodecs.join(','),
        'AudioCodec': codecSets.webmAudioCodecs.join(','),
      });
    }

    if (codecSets.mp4VideoCodecs.isNotEmpty) {
      profiles.add(<String, dynamic>{
        'Container': 'mp4,m4v',
        'Type': 'Video',
        'VideoCodec': codecSets.mp4VideoCodecs.join(','),
        'AudioCodec': codecSets.videoAudioCodecs.join(','),
      });
    }

    if (capabilities.canPlayMkv && codecSets.mp4VideoCodecs.isNotEmpty) {
      profiles.add(<String, dynamic>{
        'Container': 'mkv',
        'Type': 'Video',
        'VideoCodec': codecSets.mp4VideoCodecs.join(','),
        'AudioCodec': codecSets.videoAudioCodecs.join(','),
      });
    }

    if ((capabilities.isSafari ||
            capabilities.isChrome ||
            capabilities.isEdgeChromium) &&
        capabilities.supportsAvc) {
      profiles.add(<String, dynamic>{
        'Container': 'mov',
        'Type': 'Video',
        'VideoCodec': 'h264',
        'AudioCodec': codecSets.videoAudioCodecs.join(','),
      });
    }

    profiles.addAll(
      _buildWebAudioDirectPlayProfiles(
        capabilities: capabilities,
        audioCodecs: codecSets.videoAudioCodecs,
      ),
    );

    if (capabilities.canPlayHls) {
      if (codecSets.enableFmp4Hls &&
          codecSets.hlsInFmp4VideoCodecs.isNotEmpty &&
          codecSets.hlsInFmp4AudioCodecs.isNotEmpty) {
        profiles.add(<String, dynamic>{
          'Container': 'hls',
          'Type': 'Video',
          'VideoCodec': codecSets.hlsInFmp4VideoCodecs.join(','),
          'AudioCodec': codecSets.hlsInFmp4AudioCodecs.join(','),
        });
      }

      if (codecSets.hlsInTsVideoCodecs.isNotEmpty &&
          codecSets.hlsInTsAudioCodecs.isNotEmpty) {
        profiles.add(<String, dynamic>{
          'Container': 'hls',
          'Type': 'Video',
          'VideoCodec': codecSets.hlsInTsVideoCodecs.join(','),
          'AudioCodec': codecSets.hlsInTsAudioCodecs.join(','),
        });
      }
    }

    return profiles;
  }

  static List<Map<String, dynamic>> _buildWebTranscodingProfiles({
    required WebPlaybackCapabilities capabilities,
    required List<String> audioCodecs,
    required _WebCodecSets codecSets,
  }) {
    final profiles = <Map<String, dynamic>>[];

    if (capabilities.canPlayHls) {
      if (codecSets.enableFmp4Hls &&
          codecSets.hlsInFmp4VideoCodecs.isNotEmpty &&
          codecSets.hlsInFmp4AudioCodecs.isNotEmpty) {
        profiles.add(<String, dynamic>{
          'Type': 'Video',
          'Context': 'Streaming',
          'Container': 'mp4',
          'Protocol': 'hls',
          'VideoCodec': codecSets.hlsInFmp4VideoCodecs.join(','),
          'AudioCodec': codecSets.hlsInFmp4AudioCodecs.join(','),
          'CopyTimestamps': false,
          'EnableSubtitlesInManifest': true,
        });
      }

      if (codecSets.hlsInTsVideoCodecs.isNotEmpty &&
          codecSets.hlsInTsAudioCodecs.isNotEmpty) {
        profiles.add(<String, dynamic>{
          'Type': 'Video',
          'Context': 'Streaming',
          'Container': 'ts',
          'Protocol': 'hls',
          'VideoCodec': codecSets.hlsInTsVideoCodecs.join(','),
          'AudioCodec': codecSets.hlsInTsAudioCodecs.join(','),
          'CopyTimestamps': false,
          'EnableSubtitlesInManifest': true,
        });
      }

      profiles.add(<String, dynamic>{
        'Type': 'Audio',
        'Context': 'Streaming',
        'Container': 'ts',
        'Protocol': 'hls',
        'AudioCodec': 'aac',
      });
    }

    for (final audioFormat in const <String>['aac', 'mp3', 'opus', 'wav']) {
      if (audioFormat != 'wav' && !audioCodecs.contains(audioFormat)) {
        continue;
      }

      profiles.add(<String, dynamic>{
        'Container': audioFormat,
        'Type': 'Audio',
        'AudioCodec': audioFormat,
        'Context': 'Streaming',
        'Protocol': 'http',
      });
    }

    return profiles;
  }

  static _WebCodecSets _buildWebCodecSets({
    required WebPlaybackCapabilities capabilities,
    required List<String> audioCodecs,
    required bool forceStereo,
  }) {
    final videoAudioCodecs = List<String>.from(audioCodecs);
    final webmAudioCodecs = <String>[];

    final shouldAllowWebmOnSafari =
        !capabilities.isSafari ||
        (capabilities.browserMajorVersion >= 15 &&
            capabilities.browserMajorVersion < 17);

    final canUseVp9InMp4 =
        capabilities.supportsVp9 &&
        !capabilities.isIOS &&
        !(capabilities.isFirefox && capabilities.isMacOS);

    final mp4VideoCodecs = <String>[
      if (capabilities.supportsAvc) 'h264',
      if (capabilities.supportsHevc) 'hevc',
      if (capabilities.supportsAv1) 'av1',
      if (canUseVp9InMp4) 'vp9',
      if (capabilities.supportsVc1) 'vc1',
    ];

    final webmVideoCodecs = <String>[
      if (capabilities.supportsVp8) 'vp8',
      if (capabilities.supportsVp9 && shouldAllowWebmOnSafari) 'vp9',
      if (capabilities.supportsAv1 && shouldAllowWebmOnSafari) 'av1',
    ];

    if (videoAudioCodecs.contains('vorbis')) {
      webmAudioCodecs.add('vorbis');
    }
    if (videoAudioCodecs.contains('opus')) {
      webmAudioCodecs.add('opus');
    }

    final hlsInTsVideoCodecs = <String>[if (capabilities.supportsAvc) 'h264'];

    final hlsInFmp4VideoCodecs = <String>[
      if (capabilities.supportsAvc) 'h264',
      if (capabilities.supportsHevc) 'hevc',
      if (capabilities.supportsAv1) 'av1',
      if (capabilities.supportsVp9) 'vp9',
    ];

    final hlsInTsAudioCodecs = <String>['aac'];
    final hlsInFmp4AudioCodecs = <String>['aac'];

    if (!forceStereo) {
      if (videoAudioCodecs.contains('mp3') || capabilities.isSafari) {
        if (!hlsInTsAudioCodecs.contains('mp3')) {
          hlsInTsAudioCodecs.add('mp3');
        }
      }
      if (videoAudioCodecs.contains('mp3') && capabilities.canDecodeMp3InHls) {
        hlsInFmp4AudioCodecs.add('mp3');
      }
      final canAdvertiseAc3InHls = capabilities.canDecodeAc3InHls;
      if (videoAudioCodecs.contains('ac3') && canAdvertiseAc3InHls) {
        hlsInTsAudioCodecs.add('ac3');
        hlsInFmp4AudioCodecs.add('ac3');
      }
      if (videoAudioCodecs.contains('eac3') && canAdvertiseAc3InHls) {
        hlsInTsAudioCodecs.add('eac3');
        hlsInFmp4AudioCodecs.add('eac3');
      }
      if (videoAudioCodecs.contains('opus')) {
        hlsInFmp4AudioCodecs.add('opus');
      }
      if (videoAudioCodecs.contains('flac')) {
        hlsInFmp4AudioCodecs.add('flac');
      }
      if (videoAudioCodecs.contains('alac')) {
        hlsInFmp4AudioCodecs.add('alac');
      }
    }

    final enableFmp4Hls =
        !capabilities.canPlayNativeHls || capabilities.canPlayNativeHlsInFmp4;

    return _WebCodecSets(
      mp4VideoCodecs: mp4VideoCodecs,
      webmVideoCodecs: webmVideoCodecs,
      webmAudioCodecs: webmAudioCodecs,
      videoAudioCodecs: videoAudioCodecs,
      hlsInTsVideoCodecs: hlsInTsVideoCodecs,
      hlsInTsAudioCodecs: hlsInTsAudioCodecs,
      hlsInFmp4VideoCodecs: hlsInFmp4VideoCodecs,
      hlsInFmp4AudioCodecs: hlsInFmp4AudioCodecs,
      enableFmp4Hls: enableFmp4Hls,
    );
  }

  static List<Map<String, dynamic>> _buildWebAudioDirectPlayProfiles({
    required WebPlaybackCapabilities capabilities,
    required List<String> audioCodecs,
  }) {
    final profiles = <Map<String, dynamic>>[];
    final added = <String>{};

    void add(String container, String codec) {
      final key = '$container|$codec';
      if (added.contains(key)) {
        return;
      }
      added.add(key);
      profiles.add(<String, dynamic>{
        'Container': container,
        'Type': 'Audio',
        'AudioCodec': codec,
      });
    }

    if (audioCodecs.contains('aac')) {
      add('aac', 'aac');
      add('m4a', 'aac');
      add('m4b', 'aac');
    }
    if (audioCodecs.contains('mp3')) {
      add('mp3', 'mp3');
      if (!capabilities.canDecodeMp3InHls) {
        add('ts', 'mp3');
      }
    }
    if (audioCodecs.contains('ac3')) {
      add('ac3', 'ac3');
    }
    if (audioCodecs.contains('eac3')) {
      add('eac3', 'eac3');
    }
    if (audioCodecs.contains('flac')) {
      add('flac', 'flac');
    }
    if (audioCodecs.contains('alac')) {
      add('alac', 'alac');
      add('m4a', 'alac');
      add('m4b', 'alac');
    }
    if (audioCodecs.contains('opus')) {
      add('opus', 'opus');
      add('webm', 'opus');
      if (capabilities.isSafari) {
        add('mp4', 'opus');
      }
    }
    if (audioCodecs.contains('vorbis')) {
      add('ogg', 'vorbis');
      add('oga', 'vorbis');
      add('webm', 'vorbis');
    }

    add('wav', 'wav');

    return profiles;
  }

  static AudioCapabilityProfile _resolveEffectiveAudioCapabilityProfile({
    required AudioCapabilityProfile? requestedProfile,
    required WebPlaybackCapabilities? webCapabilities,
  }) {
    if (webCapabilities == null) {
      return requestedProfile ?? const AudioCapabilityProfile.optimistic();
    }

    return AudioCapabilityProfile(
      canDecodeAc3: webCapabilities.canDecodeAc3,
      canDecodeEac3: webCapabilities.canDecodeEac3,
      canDecodeDts: webCapabilities.canDecodeDts,
      canDecodeDtsHd: webCapabilities.canDecodeDtsHd,
      canDecodeTrueHd: webCapabilities.canDecodeTrueHd,
      canDecodeFlac: webCapabilities.canDecodeFlac,
      canPassthroughAc3: false,
      canPassthroughEac3: false,
      canPassthroughDts: false,
      canPassthroughDtsHd: false,
      canPassthroughTrueHd: false,
      maxPcmChannels: webCapabilities.maxPcmChannels,
      activeRouteType: AudioRouteType.other,
      routeSupportsHdAudio: false,
    );
  }

  static AudioFallbackCodec _resolveAudioFallbackCodec({
    required AudioFallbackCodec requested,
    required AudioCapabilityProfile capabilityProfile,
    required bool forceStereo,
  }) {
    if (forceStereo) {
      return AudioFallbackCodec.aac;
    }
    if (requested != AudioFallbackCodec.auto) {
      return requested;
    }
    if (!capabilityProfile.hasMultichannelCapability) {
      return AudioFallbackCodec.aac;
    }
    return AudioFallbackCodec.auto;
  }

  // Where the fallback preference steers an audio re-encode. The order only
  // decides the target the server encodes to when it has to encode at all,
  // which under a video transcode means a TrueHD or MLP source.
  static List<String> _fallbackTargetOrder(AudioFallbackCodec codec) =>
      switch (codec) {
        AudioFallbackCodec.auto => const <String>[],
        AudioFallbackCodec.aac => const <String>['aac', 'opus', 'mp3'],
        AudioFallbackCodec.ac3 => const <String>['ac3', 'opus', 'aac', 'mp3'],
        AudioFallbackCodec.eac3 => const <String>[
          'eac3',
          'ac3',
          'opus',
          'aac',
          'mp3',
        ],
        AudioFallbackCodec.mp3 => const <String>['mp3', 'opus', 'aac'],
        AudioFallbackCodec.opus => const <String>['opus', 'aac', 'mp3'],
        AudioFallbackCodec.flac => const <String>['flac', 'opus', 'aac', 'mp3'],
      };

  /// Codecs to keep out of an HLS offer AVFoundation will play.
  ///
  /// mp3 comes out of an MPEG-TS segment fine but not out of fMP4, where the
  /// session dies with "Cannot Open" before the first frame. It has to leave
  /// both offers rather than the fMP4 one alone, because the server unions the
  /// audio codecs across every transcoding profile it matched, so mp3 left on
  /// the TS entry lands back in the fMP4 session and gets copied anyway.
  static const Set<String> _avFoundationUndecodableAudio = {
    'dts',
    'mp2',
    'mp3',
  };

  static List<String> _hlsAudioCodecsForFallback({
    required AudioFallbackCodec effectiveAudioFallbackCodec,
    required List<String> allowedAudioCodecs,
    required List<String> containerAudioCodecs,
    required bool forAvFoundation,
    Set<String> transcodeAudioCodecs = const {},
  }) {
    final carried = forAvFoundation
        ? containerAudioCodecs.where(
            (codec) => !_avFoundationUndecodableAudio.contains(codec),
          )
        : containerAudioCodecs;
    final ordered = <String>[
      ..._fallbackTargetOrder(effectiveAudioFallbackCodec),
      ...carried,
    ];
    List<String> offer(List<String> allowed) {
      final seen = <String>{};
      return ordered
          .where(carried.contains)
          .where(allowed.contains)
          .where(seen.add)
          .toList(growable: false);
    }

    // A transcode has to land on something, so an offer the picks would
    // empty keeps its codecs and the server copies that audio instead.
    // shortcut: the server prefers an offer that can copy the source audio,
    // so a kept offer still copies a pick. Only picking every codec one
    // container carries gets here, drop the kept offer for non-live items if
    // that becomes a real setup.
    final picked = offer(
      _withoutTranscodedAudio(allowedAudioCodecs, transcodeAudioCodecs),
    );
    return picked.isEmpty ? offer(allowedAudioCodecs) : picked;
  }

  /// Every audio codec the HLS transcoding profiles offer the server, with the
  /// fallback preference first. Built from the same lists the device profile
  /// sends, so the settings screen can't drift from what the server sees.
  static List<String> transcodeTargetAudioCodecs({
    required AudioFallbackCodec fallbackCodec,
    required bool forAvFoundation,
    Set<String> transcodeAudioCodecs = const {},
  }) => _hlsAudioCodecsForFallback(
    effectiveAudioFallbackCodec: fallbackCodec,
    allowedAudioCodecs: _supportedAudioCodecs,
    containerAudioCodecs: const [
      ..._hlsMpegTsAudioCodecs,
      ..._hlsFmp4AudioCodecs,
    ],
    forAvFoundation: forAvFoundation,
    transcodeAudioCodecs: transcodeAudioCodecs,
  );

  static bool _isAudioCodecAllowed({
    required String codec,
    required AudioCapabilityProfile capabilityProfile,
    bool universalAudioDecode = false,
    bool playerDecodesTrueHd = true,
    required bool ac3PassthroughEnabled,
    required bool eac3PassthroughEnabled,
    required bool dtsCorePassthroughEnabled,
    required bool trueHdPassthroughEnabled,
  }) {
    // A failed capability probe means the player picks a different local
    // route, never that the server has to re-encode.
    if (universalAudioDecode) {
      // The one gap a universal decoder can still have. Advertising it anyway
      // wins direct play and then dies at decoder init with no audio.
      if (codec == 'truehd' || codec == 'mlp') return playerDecodesTrueHd;
      return true;
    }

    return _isAudioCodecDecodeSupported(codec, capabilityProfile) ||
        _isAudioCodecPassthroughEnabled(
          codec: codec,
          ac3PassthroughEnabled: ac3PassthroughEnabled,
          eac3PassthroughEnabled: eac3PassthroughEnabled,
          dtsCorePassthroughEnabled: dtsCorePassthroughEnabled,
          trueHdPassthroughEnabled: trueHdPassthroughEnabled,
        );
  }

  static bool _isAudioCodecDecodeSupported(
    String codec,
    AudioCapabilityProfile capabilityProfile,
  ) {
    switch (codec) {
      case 'ac3':
        return capabilityProfile.canDecodeAc3;
      case 'eac3':
        return capabilityProfile.canDecodeEac3;
      case 'flac':
        return capabilityProfile.canDecodeFlac;
      case 'dts':
      case 'dca':
        return capabilityProfile.canDecodeDts ||
            capabilityProfile.canDecodeDtsHd;
      case 'truehd':
      case 'mlp':
        return capabilityProfile.canDecodeTrueHd;
      default:
        return true;
    }
  }

  static bool _isAudioCodecPassthroughEnabled({
    required String codec,
    required bool ac3PassthroughEnabled,
    required bool eac3PassthroughEnabled,
    required bool dtsCorePassthroughEnabled,
    required bool trueHdPassthroughEnabled,
  }) {
    switch (codec) {
      case 'ac3':
        return ac3PassthroughEnabled;
      case 'eac3':
        return eac3PassthroughEnabled;
      // DTS-HD is a DTS core stream plus a profile, not its own codec, so the
      // core toggle decides whether the server may send either.
      case 'dts':
      case 'dca':
        return dtsCorePassthroughEnabled;
      case 'truehd':
      case 'mlp':
        return trueHdPassthroughEnabled;
      default:
        return false;
    }
  }

  static String _profileName() {
    if (PlatformDetection.isWeb) {
      return webRuntimeConfig.pluginMode
          ? 'Moonfin for Web'
          : 'Moonfin on Github';
    }
    if (PlatformDetection.isAndroid) return 'Moonfin for Android';
    if (PlatformDetection.isIOS) return 'Moonfin iOS';
    if (PlatformDetection.isMacOS) return 'Moonfin macOS';
    if (PlatformDetection.isWindows) return 'Moonfin Windows';
    if (PlatformDetection.isLinux) return 'Moonfin Linux';
    return 'Moonfin';
  }

  static List<Map<String, dynamic>> _codecProfiles({
    required int maxAudioChannels,
    required Set<String> passthroughAudioCodecs,
    required bool bridgesAudioToEac3,
    required bool playerDecodesStereoTrueHd,
    required bool forceStereo,
    required List<String> directPlayAudioCodecs,
    required MaxVideoResolution maxResolution,
    required List<String> extraVideoCodecs,
    required List<String> supportedAudioCodecs,
    required bool supportsAvc,
    required bool supportsAvcHigh10,
    required int avcMainLevel,
    required int avcHigh10Level,
    required bool capsAvcRefFrames,
    required bool supportsHevc,
    required bool supportsHevcMain10,
    required int hevcMainLevel,
    required bool supportsHevcDolbyVision,
    required bool supportsHevcDolbyVisionEl,
    required bool supportsHevcHdr10,
    required bool supportsHevcHdr10Plus,
    required bool supportsAv1,
    required bool supportsAv1Main10,
    required bool supportsAv1DolbyVision,
    required bool supportsAv1Hdr10,
    required bool supportsAv1Hdr10Plus,
    required bool rendersAv1DoviViaHdr10BaseLayer,
    required bool supportsVc1,
    required bool supportsMpeg4,
    required bool supportsMpeg4Asp,
    required int maxResolutionAvcWidth,
    required int maxResolutionAvcHeight,
    required int maxResolutionHevcWidth,
    required int maxResolutionHevcHeight,
    required int maxResolutionAv1Width,
    required int maxResolutionAv1Height,
    required int maxResolutionVc1Width,
    required int maxResolutionVc1Height,
    required bool supportsDvProfile5,
    required bool supportsDvProfile7,
    required bool supportsDvProfile8,
    required bool knownHevcDoviHdr10PlusBug,
    required bool allowDolbyVisionProfile7ElDirectPlay,
    required bool hevcRequiresFmp4Hls,
    required bool hevcMainProfilesOnly,
    required bool hlsCopyPlaysAsPlainHevc,
    required bool mpegTsSplitsEac3Substreams,
    required WebPlaybackCapabilities? webCapabilities,
  }) {
    final profiles = <Map<String, dynamic>>[];
    final isWebProfile = webCapabilities != null;
    final isSafariWeb = webCapabilities?.isSafari ?? false;
    final isIOSWeb = webCapabilities?.isIOS ?? false;
    final iOSMajorVersion = webCapabilities?.iOSMajorVersion ?? 0;

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: 'h264',
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: supportsAvc ? 'NotEquals' : 'Equals',
            property: 'VideoProfile',
            value: supportsAvc ? 'none' : 'none',
          ),
        ],
      ),
    );

    if (!supportsAvcHigh10) {
      // Must be stated as a positive allow-list, not `NotEquals 'high 10'`.
      // The server only serialises positive VideoProfile conditions into the
      // transcode URL (as `h264-profile=`). A negated condition still blocks
      // direct play, but nothing carries the veto through to the encoder, so
      // the server falls back to `-c:v copy` and hands the device the very
      // High 10 bitstream it just said it cannot decode.
      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'h264',
          conditions: <Map<String, dynamic>>[
            // Every 8 bit profile a High decoder handles, so only the 10 bit
            // and high chroma ones are left out. High stays first because the
            // server encodes against the first entry, and the two word names
            // are not profiles ffmpeg accepts.
            _condition(
              condition: 'EqualsAny',
              property: 'VideoProfile',
              value:
                  'high|main|baseline|constrained baseline|'
                  'progressive high|constrained high',
            ),
          ],
        ),
      );
    }

    if (supportsAvc && avcMainLevel > 0) {
      for (final profile in const <String>[
        'high',
        'main',
        'baseline',
        'constrained baseline',
      ]) {
        profiles.add(
          _codecProfile(
            type: 'Video',
            codec: 'h264',
            conditions: <Map<String, dynamic>>[
              _condition(
                condition: 'LessThanEqual',
                property: 'VideoLevel',
                value: '$avcMainLevel',
              ),
            ],
            applyConditions: <Map<String, dynamic>>[
              _condition(
                condition: 'Equals',
                property: 'VideoProfile',
                value: profile,
              ),
            ],
          ),
        );
      }
    }

    if (supportsAvcHigh10 && avcHigh10Level > 0) {
      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'h264',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'VideoLevel',
              value: '$avcHigh10Level',
            ),
          ],
          applyConditions: <Map<String, dynamic>>[
            _condition(
              condition: 'Equals',
              property: 'VideoProfile',
              value: 'high 10',
            ),
          ],
        ),
      );
    }

    if (capsAvcRefFrames) {
      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'h264',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'RefFrames',
              value: '12',
              // Jellyfin 12 gives no count for a .strm.
              isRequired: false,
            ),
          ],
          applyConditions: <Map<String, dynamic>>[
            _condition(
              condition: 'GreaterThanEqual',
              property: 'Width',
              value: '1200',
            ),
          ],
        ),
      );

      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'h264',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'RefFrames',
              value: '4',
              isRequired: false,
            ),
          ],
          applyConditions: <Map<String, dynamic>>[
            _condition(
              condition: 'GreaterThanEqual',
              property: 'Width',
              value: '1900',
            ),
          ],
        ),
      );
    }

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: 'hevc',
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: supportsHevc ? 'NotEquals' : 'Equals',
            property: 'VideoProfile',
            value: supportsHevc ? 'none' : 'none',
          ),
        ],
      ),
    );

    if (!supportsHevcMain10) {
      // Positive allow-list for the same reason as the AVC High 10 veto above:
      // `NotEquals 'main 10'` never reaches the encoder, so the server remuxes
      // the 10-bit stream through untouched.
      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'hevc',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'EqualsAny',
              property: 'VideoProfile',
              value: 'main',
            ),
          ],
        ),
      );
    } else if (hevcRequiresFmp4Hls || hevcMainProfilesOnly) {
      // Most hardware decoders only handle Main and Main 10, so Rext sources
      // (4:2:2, 4:4:4 or 12 bit) get encoded instead of copied.
      profiles.add(
        _codecProfile(
          type: 'Video',
          container: hevcMainProfilesOnly ? null : 'hls',
          codec: 'hevc',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'EqualsAny',
              property: 'VideoProfile',
              value: 'main|main 10',
            ),
          ],
        ),
      );
    }

    if (isSafariWeb && supportsHevc) {
      profiles.add(
        _codecProfile(
          type: 'Video',
          codec: 'hevc',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'EqualsAny',
              property: 'VideoCodecTag',
              value: 'hvc1|dvh1',
            ),
            _condition(
              condition: 'LessThanEqual',
              property: 'VideoFramerate',
              value: '60',
            ),
          ],
        ),
      );
    }

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: 'av1',
        conditions: <Map<String, dynamic>>[
          if (!supportsAv1)
            _condition(
              condition: 'Equals',
              property: 'VideoProfile',
              value: 'none',
            )
          else if (!supportsAv1Main10)
            _condition(
              condition: 'NotEquals',
              property: 'VideoProfile',
              value: 'main 10',
            )
          else
            _condition(
              condition: 'NotEquals',
              property: 'VideoProfile',
              value: 'none',
            ),
        ],
      ),
    );

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: 'vc1',
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: supportsVc1 ? 'NotEquals' : 'Equals',
            property: 'VideoProfile',
            value: 'none',
          ),
        ],
      ),
    );

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: 'mpeg4',
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: supportsMpeg4 ? 'NotEquals' : 'Equals',
            property: 'VideoProfile',
            value: 'none',
            // Many DivX files name no profile, which a required condition
            // turns away.
            isRequired: !supportsMpeg4,
          ),
          // An allow list, since Plex and Silo can't rule a profile out. Plex
          // calls Simple Profile `simple`.
          if (supportsMpeg4 && !supportsMpeg4Asp)
            _condition(
              condition: 'EqualsAny',
              property: 'VideoProfile',
              value: 'Simple Profile|simple',
            ),
        ],
      ),
    );

    _addResolutionProfile(
      profiles: profiles,
      codec: 'h264',
      maxResolution: maxResolution,
      detectedWidth: maxResolutionAvcWidth,
      detectedHeight: maxResolutionAvcHeight,
    );
    _addResolutionProfile(
      profiles: profiles,
      codec: 'hevc',
      maxResolution: maxResolution,
      detectedWidth: maxResolutionHevcWidth,
      detectedHeight: maxResolutionHevcHeight,
    );
    _addResolutionProfile(
      profiles: profiles,
      codec: 'av1',
      maxResolution: maxResolution,
      detectedWidth: maxResolutionAv1Width,
      detectedHeight: maxResolutionAv1Height,
    );
    _addResolutionProfile(
      profiles: profiles,
      // The same decoder takes both.
      codec: 'vc1,wmv3',
      maxResolution: maxResolution,
      detectedWidth: maxResolutionVc1Width,
      detectedHeight: maxResolutionVc1Height,
    );
    // Nothing probes a decoder size for the rest of the direct play codecs,
    // so the viewer's Max Resolution is the only cap they get.
    _addResolutionProfile(
      profiles: profiles,
      codec: ['mpeg,mpeg2video,mpeg4,vp8,vp9', ...extraVideoCodecs].join(','),
      maxResolution: maxResolution,
      detectedWidth: 0,
      detectedHeight: 0,
    );

    final unsupportedRangeTypesAv1 = <String>{};
    if (!supportsAv1DolbyVision) {
      unsupportedRangeTypesAv1.add('DOVI');
      unsupportedRangeTypesAv1.add('DOVI_WITH_SDR');
      unsupportedRangeTypesAv1.add('DOVI_WITH_HLG');
      if (!supportsAv1Hdr10) {
        unsupportedRangeTypesAv1.add('DOVI_WITH_HDR10');
        // A Dolby Vision Profile 10 stream whose DV metadata the server can't
        // classify arrives tagged DOVIInvalid, but its base layer is a
        // standard AV1 HDR10 bitstream that decodes directly. It only needs a
        // transcode when the client can't render AV1 HDR10, so gate it the
        // same way as DOVIWithHDR10 rather than always rejecting it.
        unsupportedRangeTypesAv1.add('DOVI_INVALID');
      }
      // The HDR10+ dynamic metadata degrades to HDR10 on its own, so a player
      // that renders the profile 10 base layer needs AV1 HDR10 and nothing
      // more. That is only true where the backend says so: a decoder that
      // engages Dolby Vision on this stream instead has to keep the stricter
      // gate, which is what every non-AetherEngine backend still gets.
      final av1DoviHdr10PlusDirectPlayable =
          supportsAv1Hdr10Plus ||
          (rendersAv1DoviViaHdr10BaseLayer && supportsAv1Hdr10);
      if (!av1DoviHdr10PlusDirectPlayable) {
        unsupportedRangeTypesAv1.add('DOVI_WITH_HDR10_PLUS');
      }
    }
    if (!supportsAv1Hdr10) {
      unsupportedRangeTypesAv1.add('HDR10');
      unsupportedRangeTypesAv1.add('HLG');
      if (!supportsAv1Hdr10Plus) {
        unsupportedRangeTypesAv1.add('HDR10_PLUS');
      }
    }

    final unsupportedRangeTypesHevc = <String>{};
    if (!supportsHevcDolbyVisionEl) {
      if (!allowDolbyVisionProfile7ElDirectPlay) {
        unsupportedRangeTypesHevc.add('DOVI_WITH_EL');
        unsupportedRangeTypesHevc.add('DOVI_WITH_ELHDR10_PLUS');
      }

      if (!supportsHevcDolbyVision) {
        unsupportedRangeTypesHevc.add('DOVI_WITH_SDR');
        unsupportedRangeTypesHevc.add('DOVI_WITH_HLG');
        if (!supportsHevcHdr10) {
          // Without Dolby Vision the base layer is what renders, and these
          // profile 8 base layers are HDR10 (the HDR10+ metadata degrades to
          // HDR10 on its own), so both need HDR10 rendering to direct play.
          unsupportedRangeTypesHevc.add('DOVI_WITH_HDR10');
          unsupportedRangeTypesHevc.add('DOVI_WITH_HDR10_PLUS');
        }
      }
    }

    if (!supportsHevcHdr10) {
      unsupportedRangeTypesHevc.add('HDR10');
      unsupportedRangeTypesHevc.add('HLG');
      // A DOVIInvalid HEVC stream's base layer is a standard HEVC HDR10
      // bitstream, so it only needs a transcode when the client can't render
      // HEVC HDR10.
      unsupportedRangeTypesHevc.add('DOVI_INVALID');
      if (!supportsHevcHdr10Plus) {
        unsupportedRangeTypesHevc.add('HDR10_PLUS');
      }
    }

    // The MediaTek Fire TV boxes behind this flag glitch on these hybrid
    // range types, but a profile 8 decoder takes the Dolby Vision route
    // through the stream and sidesteps the broken HDR10+ handling, so the
    // exclusion only stands where that route does not exist.
    if (knownHevcDoviHdr10PlusBug && !supportsDvProfile8) {
      unsupportedRangeTypesHevc.add('DOVI_WITH_HDR10_PLUS');
      unsupportedRangeTypesHevc.add('DOVI_WITH_ELHDR10_PLUS');
    }

    if (!supportsDvProfile5) {
      unsupportedRangeTypesHevc.add('DOVI');
    }
    if (!supportsDvProfile7) {
      if (!allowDolbyVisionProfile7ElDirectPlay) {
        unsupportedRangeTypesHevc.add('DOVI_WITH_EL');
        unsupportedRangeTypesHevc.add('DOVI_WITH_ELHDR10_PLUS');
      }
    }
    if (!supportsDvProfile8 && !supportsHevcHdr10) {
      // The profile 8.1 base layer is plain HDR10, so missing a profile 8
      // decoder only forces a transcode when HDR10 rendering is missing too.
      unsupportedRangeTypesHevc.add('DOVI_WITH_HDR10');
    }

    _addUnsupportedRangeProfiles(
      profiles: profiles,
      codec: 'av1',
      rangeTypes: unsupportedRangeTypesAv1,
    );
    // AVFoundation plays the HLS output itself. Listing what renders makes the
    // server keep the Dolby Vision config on a copy, and leaving out the
    // enhancement layer gets profile 7 stripped to its HDR10 base layer. This
    // has to come before the general entry since the server takes the first
    // match. A player that reads the copy as plain HEVC gets the same entry
    // without profile 5.
    if (hevcRequiresFmp4Hls || hlsCopyPlaysAsPlainHevc) {
      final hlsRangeTypes = _expandVideoRangeTypeAliases(
        _videoRangeTypes.difference(<String>{
          ...unsupportedRangeTypesHevc,
          if (hevcRequiresFmp4Hls) ...const <String>[
            'DOVI_WITH_EL',
            'DOVI_WITH_ELHDR10_PLUS',
          ],
          if (hlsCopyPlaysAsPlainHevc) 'DOVI',
        }),
      ).toList()..sort();
      profiles.add(
        _codecProfile(
          type: 'Video',
          container: 'hls',
          codec: 'hevc',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'EqualsAny',
              property: 'VideoRangeType',
              value: hlsRangeTypes.join('|'),
              isRequired: false,
            ),
          ],
          // Servers before 10.11.6 tag a profile 8.4 copy dvh1, which Apple
          // players refuse, and 8.2 gets dvh1 until 12.2, so both stay plain
          // hvc1 copies.
          applyConditions: <Map<String, dynamic>>[
            if (hevcRequiresFmp4Hls)
              for (final rangeType in const <String>[
                'DOVIWithHLG',
                'DOVIWithSDR',
              ])
                _condition(
                  condition: 'NotEquals',
                  property: 'VideoRangeType',
                  value: rangeType,
                  isRequired: false,
                ),
          ],
        ),
      );
    }
    _addUnsupportedRangeProfiles(
      profiles: profiles,
      codec: 'hevc',
      rangeTypes: unsupportedRangeTypesHevc,
    );

    if (isWebProfile) {
      profiles.addAll(deinterlaceCodecProfiles());

      // The web player always plays a file's first audio track, so picking
      // any other one has the server remux the stream with it.
      profiles.add(
        _codecProfile(
          type: 'VideoAudio',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'Equals',
              property: 'IsSecondaryAudio',
              value: 'false',
              isRequired: false,
            ),
          ],
        ),
      );
    }

    if (isIOSWeb && iOSMajorVersion > 0 && iOSMajorVersion < 13) {
      for (final container in const <String>['ts', 'mp4']) {
        profiles.add(
          _codecProfile(
            type: 'Video',
            container: container,
            codec: 'h264',
            conditions: <Map<String, dynamic>>[
              _condition(
                condition: 'LessThanEqual',
                property: 'VideoLevel',
                value: '42',
                isRequired: false,
              ),
            ],
          ),
        );
      }
    }

    // The channel cap describes how many PCM channels this device can render,
    // so it only speaks for audio the device decodes. A passthrough bitstream
    // leaves the device untouched for the receiver to decode, and object based
    // formats carry their own layout that plays on receivers with fewer
    // speakers than the track declares.
    final channelCappedAudioCodecs = passthroughAudioCodecs.isEmpty
        ? null
        : supportedAudioCodecs
              .where((codec) => !passthroughAudioCodecs.contains(codec))
              .join(',');

    profiles.add(
      _codecProfile(
        type: 'VideoAudio',
        codec: channelCappedAudioCodecs,
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: 'LessThanEqual',
            property: 'AudioChannels',
            value: '$maxAudioChannels',
          ),
        ],
      ),
    );

    // Past the bridge encoder's ceiling it refuses to open and the player has
    // nothing left to fall back to, so the track direct plays as silence.
    // Saying so here is what gets the server to re-encode it instead.
    if (bridgesAudioToEac3) {
      profiles.add(
        _codecProfile(
          type: 'VideoAudio',
          codec: _bridgedAudioCodecs,
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'AudioSampleRate',
              value: '$_bridgedAudioMaxSampleRate',
            ),
          ],
        ),
      );
    }

    // The server then copies an E-AC-3 track above 5.1 into its fMP4 offer.
    if (mpegTsSplitsEac3Substreams) {
      profiles.add(
        _codecProfile(
          type: 'VideoAudio',
          container: 'ts',
          codec: 'eac3',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'AudioChannels',
              value: '6',
            ),
          ],
        ),
      );
    }

    // A route that bitstreams TrueHD never decodes it, so it keeps stereo.
    if (!playerDecodesStereoTrueHd &&
        !passthroughAudioCodecs.contains('truehd')) {
      profiles.add(
        _codecProfile(
          type: 'VideoAudio',
          codec: 'truehd',
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'GreaterThanEqual',
              property: 'AudioChannels',
              value: '3',
            ),
          ],
        ),
      );
    }

    // Every codec a stereo-only player direct plays, so none of them reaches
    // it with more than two channels.
    if (forceStereo) {
      profiles.add(
        _codecProfile(
          type: 'VideoAudio',
          codec: directPlayAudioCodecs.isEmpty
              ? null
              : directPlayAudioCodecs.join(','),
          conditions: <Map<String, dynamic>>[
            _condition(
              condition: 'LessThanEqual',
              property: 'AudioChannels',
              value: '2',
            ),
          ],
        ),
      );
    }

    return profiles;
  }

  static void _addUnsupportedRangeProfiles({
    required List<Map<String, dynamic>> profiles,
    required String codec,
    required Set<String> rangeTypes,
  }) {
    if (rangeTypes.isEmpty) {
      return;
    }

    final expandedRangeTypes = _expandVideoRangeTypeAliases(rangeTypes);
    final sortedRangeTypes = expandedRangeTypes.toList(growable: false)..sort();
    final joinedRangeTypes = sortedRangeTypes.join('|');
    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: codec,
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: 'NotEquals',
            property: 'VideoRangeType',
            value: joinedRangeTypes,
            isRequired: false,
          ),
        ],
        applyConditions: <Map<String, dynamic>>[
          _condition(
            condition: 'EqualsAny',
            property: 'VideoRangeType',
            value: joinedRangeTypes,
            isRequired: false,
          ),
        ],
      ),
    );
  }

  static Set<String> _expandVideoRangeTypeAliases(Set<String> rangeTypes) {
    final expanded = <String>{};
    for (final token in rangeTypes) {
      final aliases = _videoRangeTypeAliases[token];
      if (aliases == null || aliases.isEmpty) {
        expanded.add(token);
      } else {
        expanded.addAll(aliases);
      }
    }
    return expanded;
  }

  static final Set<String> _videoRangeTypes = <String>{
    'SDR',
    'HDR10',
    'HLG',
    'DOVI',
    ..._videoRangeTypeAliases.keys,
  };

  static const Map<String, List<String>> _videoRangeTypeAliases =
      <String, List<String>>{
        'DOVI_INVALID': <String>['DOVI_INVALID', 'DOVIInvalid'],
        'DOVI_WITH_EL': <String>['DOVI_WITH_EL', 'DOVIWithEL'],
        'DOVI_WITH_HLG': <String>['DOVI_WITH_HLG', 'DOVIWithHLG'],
        'DOVI_WITH_ELHDR10_PLUS': <String>[
          'DOVI_WITH_ELHDR10_PLUS',
          'DOVIWithELHDR10Plus',
        ],
        'DOVI_WITH_SDR': <String>['DOVI_WITH_SDR', 'DOVIWithSDR'],
        'DOVI_WITH_HDR10': <String>['DOVI_WITH_HDR10', 'DOVIWithHDR10'],
        'DOVI_WITH_HDR10_PLUS': <String>[
          'DOVI_WITH_HDR10_PLUS',
          'DOVIWithHDR10Plus',
        ],
        'HDR10_PLUS': <String>['HDR10_PLUS', 'HDR10Plus'],
      };

  static void _addResolutionProfile({
    required List<Map<String, dynamic>> profiles,
    required String codec,
    required MaxVideoResolution maxResolution,
    required int detectedWidth,
    required int detectedHeight,
  }) {
    final userWidth = maxResolution == MaxVideoResolution.auto
        ? 0
        : maxResolution.width;
    final userHeight = maxResolution == MaxVideoResolution.auto
        ? 0
        : maxResolution.height;

    var width = detectedWidth > 0 ? detectedWidth : userWidth;
    var height = detectedHeight > 0 ? detectedHeight : userHeight;

    if (userWidth > 0) {
      width = width <= 0 ? userWidth : width.clamp(0, userWidth).toInt();
    }
    if (userHeight > 0) {
      height = height <= 0 ? userHeight : height.clamp(0, userHeight).toInt();
    }

    if (width <= 0 || height <= 0) {
      return;
    }

    profiles.add(
      _codecProfile(
        type: 'Video',
        codec: codec,
        conditions: <Map<String, dynamic>>[
          _condition(
            condition: 'LessThanEqual',
            property: 'Width',
            value: '$width',
          ),
          _condition(
            condition: 'LessThanEqual',
            property: 'Height',
            value: '$height',
          ),
        ],
      ),
    );
  }

  static Map<String, dynamic> _codecProfile({
    required String type,
    String? container,
    String? codec,
    List<Map<String, dynamic>> conditions = const <Map<String, dynamic>>[],
    List<Map<String, dynamic>> applyConditions = const <Map<String, dynamic>>[],
  }) {
    final profile = <String, dynamic>{
      'Type': type,
      ...?container == null ? null : <String, dynamic>{'Container': container},
      ...?codec == null ? null : <String, dynamic>{'Codec': codec},
      'Conditions': conditions,
      if (applyConditions.isNotEmpty) 'ApplyConditions': applyConditions,
    };

    return profile;
  }

  static Map<String, dynamic> _condition({
    required String condition,
    required String property,
    required String value,
    bool isRequired = true,
  }) {
    return <String, dynamic>{
      'Condition': condition,
      'Property': property,
      'Value': value,
      'IsRequired': isRequired,
    };
  }

  /// [supportsEmbeddedSubtitles] covers embedded streams of every kind, image
  /// formats included, so a player that can't read them leaves the server to
  /// burn them in. [supportsExternalTextSubtitles] is narrower and only covers
  /// the plain text formats, which is why ass and ssa still offer External.
  /// [supportsExternalPgsSubtitles] also offers PGS as External, for a player
  /// that reads a whole .sup file. The playback manager takes that offer back
  /// whenever the picked track is an embedded PGS one. A player without a TTML
  /// parser turns off [supportsTtmlSubtitles] so the server handles those
  /// tracks instead of sending them as they are.
  static List<Map<String, dynamic>> _subtitleProfiles({
    required bool pgsDirectPlay,
    required bool assDirectPlay,
    bool supportsEmbeddedSubtitles = true,
    bool supportsExternalTextSubtitles = true,
    bool supportsExternalPgsSubtitles = false,
    bool supportsTtmlSubtitles = true,
  }) {
    final profiles = <Map<String, dynamic>>[];

    void add(String format, String method) {
      profiles.add(<String, dynamic>{'Format': format, 'Method': method});
    }

    for (final format in const <String>['vtt', 'webvtt']) {
      if (supportsEmbeddedSubtitles) {
        add(format, 'Embed');
      }
      // Asked for as webvtt, Jellyfin rewrites the file with a header that mpv
      // stops reading at. Asked for as vtt, it sends the file as it is.
      if (format == 'vtt') {
        add(format, 'External');
      }
      add(format, 'Hls');
    }

    for (final format in ['srt', 'subrip', if (supportsTtmlSubtitles) 'ttml']) {
      if (supportsEmbeddedSubtitles) {
        add(format, 'Embed');
      }
      if (supportsExternalTextSubtitles) {
        add(format, 'External');
      }
    }

    for (final format in const <String>['dvbsub', 'dvdsub', 'idx']) {
      if (supportsEmbeddedSubtitles) {
        add(format, 'Embed');
      }
      add(format, 'Encode');
    }

    for (final format in const <String>['pgs', 'pgssub']) {
      if (pgsDirectPlay && supportsEmbeddedSubtitles) {
        add(format, 'Embed');
      }
      if (pgsDirectPlay && supportsExternalPgsSubtitles) {
        add(format, 'External');
      }
      add(format, 'Encode');
    }

    for (final format in const <String>['ass', 'ssa']) {
      if (assDirectPlay && supportsEmbeddedSubtitles) {
        add(format, 'Embed');
        add(format, 'External');
      } else if (assDirectPlay) {
        add(format, 'External');
      }
      add(format, 'Encode');
    }

    return profiles;
  }
}
