import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import 'audio_capability_profile.dart';

/// The viewer's settings a device profile starts from, the same whichever
/// player it's built for. What the player itself can do is told to
/// `DeviceProfileBuilder.build` beside it.
class DeviceProfileSettings {
  const DeviceProfileSettings({
    this.maxBitrateMbps,
    this.maxResolution = MaxVideoResolution.auto,
    this.audioCapabilityProfile,
    this.audioFallbackCodec = AudioFallbackCodec.auto,
    this.transcodeAudioCodecs = const {},
    this.ac3PassthroughEnabled = false,
    this.eac3PassthroughEnabled = false,
    this.dtsCorePassthroughEnabled = false,
    this.trueHdPassthroughEnabled = false,
    this.maxAudioChannels = 0,
    this.downmixToStereo = false,
    this.pgsDirectPlay = true,
    this.assDirectPlay = true,
  });

  /// What the viewer has set. Night Mode works on decoded sound, so it turns
  /// passthrough off unless the player says with [bitstream] that it passes
  /// sound through all the same. A player that can't draw picture subtitles
  /// sets [bitmapSubtitles] false.
  factory DeviceProfileSettings.of(
    UserPreferences prefs, {
    bool? bitstream,
    bool bitmapSubtitles = true,
  }) {
    final passes = bitstream ?? !prefs.get(UserPreferences.audioNightMode);
    return DeviceProfileSettings(
      maxBitrateMbps: int.tryParse(prefs.get(UserPreferences.maxBitrate)),
      maxResolution: prefs.get(UserPreferences.maxVideoResolution),
      audioCapabilityProfile: prefs.detectedAudioCapabilities,
      audioFallbackCodec: prefs.resolveAudioFallbackCodec(),
      transcodeAudioCodecs: prefs.resolveTranscodeAudioCodecs(),
      ac3PassthroughEnabled: passes && prefs.resolveAc3PassthroughEnabled(),
      eac3PassthroughEnabled: passes && prefs.resolveEac3PassthroughEnabled(),
      dtsCorePassthroughEnabled:
          passes && prefs.resolveDtsCorePassthroughEnabled(),
      trueHdPassthroughEnabled:
          passes && prefs.resolveTrueHdPassthroughEnabled(),
      maxAudioChannels: prefs.resolveMaxAudioChannels(),
      downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
      pgsDirectPlay:
          bitmapSubtitles && prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
    );
  }

  final int? maxBitrateMbps;
  final MaxVideoResolution maxResolution;
  final AudioCapabilityProfile? audioCapabilityProfile;
  final AudioFallbackCodec audioFallbackCodec;

  /// Codecs the user wants the server to convert in a video, for an output
  /// chain that mishandles one the player decodes fine. Keys of
  /// `DeviceProfileBuilder.transcodableAudioCodecs`.
  final Set<String> transcodeAudioCodecs;
  final bool ac3PassthroughEnabled;
  final bool eac3PassthroughEnabled;
  final bool dtsCorePassthroughEnabled;
  final bool trueHdPassthroughEnabled;
  final int maxAudioChannels;

  /// A universal-decode player that downmixes on its own keeps its full
  /// direct-play list, so for it this only changes the transcode fallback
  /// codec.
  final bool downmixToStereo;
  final bool pgsDirectPlay;
  final bool assDirectPlay;
}
