import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/audio_capability_profile.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

AudioCapabilityProfile _profile({
  bool canPassthroughAc3 = false,
  bool canPassthroughEac3 = false,
  bool canPassthroughDts = false,
  bool canPassthroughDtsHd = false,
  bool canPassthroughTrueHd = false,
  bool canIecLow = false,
  bool canIecMid = false,
  bool canIecHbr = false,
  int maxPcmChannels = 8,
  AudioRouteType activeRouteType = AudioRouteType.earc,
  bool routeSupportsHdAudio = true,
}) {
  return AudioCapabilityProfile(
    canDecodeAc3: true,
    canDecodeEac3: true,
    canDecodeDts: true,
    canDecodeDtsHd: true,
    canDecodeTrueHd: true,
    canDecodeFlac: true,
    canPassthroughAc3: canPassthroughAc3,
    canPassthroughEac3: canPassthroughEac3,
    canPassthroughDts: canPassthroughDts,
    canPassthroughDtsHd: canPassthroughDtsHd,
    canPassthroughTrueHd: canPassthroughTrueHd,
    canIecLow: canIecLow,
    canIecMid: canIecMid,
    canIecHbr: canIecHbr,
    maxPcmChannels: maxPcmChannels,
    activeRouteType: activeRouteType,
    routeSupportsHdAudio: routeSupportsHdAudio,
  );
}

Future<UserPreferences> _prefs([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('mode-aware passthrough resolvers', () {
    test('auto follows the detected capability', () async {
      final prefs = await _prefs();
      final capable = _profile(
        canPassthroughAc3: true,
        canPassthroughEac3: true,
        canPassthroughTrueHd: true,
      );

      expect(prefs.resolveAc3PassthroughEnabled(capable), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(capable), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(capable), isTrue);
      // Capability says no, so auto resolves false.
      expect(prefs.resolveDtsCorePassthroughEnabled(capable), isFalse);
    });

    test(
      'disabled resolves everything false regardless of capability',
      () async {
        final prefs = await _prefs();
        await prefs.set(
          UserPreferences.audioPassthroughMode,
          AudioPassthroughMode.disabled,
        );
        final capable = _profile(
          canPassthroughAc3: true,
          canPassthroughEac3: true,
          canPassthroughDts: true,
          canPassthroughDtsHd: true,
          canPassthroughTrueHd: true,
        );

        expect(prefs.resolveAc3PassthroughEnabled(capable), isFalse);
        expect(prefs.resolveEac3PassthroughEnabled(capable), isFalse);
        expect(prefs.resolveDtsCorePassthroughEnabled(capable), isFalse);
        expect(prefs.resolveDtsHdPassthroughEnabled(capable), isFalse);
        expect(prefs.resolveTrueHdPassthroughEnabled(capable), isFalse);
        expect(prefs.resolvedPassthroughCodecs(capable), isEmpty);
      },
    );

    test('manual follows the stored toggles, not the capability', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.audioPassthroughMode,
        AudioPassthroughMode.manual,
      );
      await prefs.set(UserPreferences.trueHdPassthroughEnabled, true);
      await prefs.set(UserPreferences.ac3PassthroughEnabled, false);
      final incapable = _profile();

      expect(prefs.resolveTrueHdPassthroughEnabled(incapable), isTrue);
      expect(prefs.resolveAc3PassthroughEnabled(incapable), isFalse);
    });

    test('Apple ignores a saved mode and follows the detection', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final prefs = await _prefs();
      final capable = _profile(canPassthroughAc3: true);
      await prefs.set(UserPreferences.trueHdPassthroughEnabled, true);

      for (final mode in AudioPassthroughMode.values) {
        await prefs.set(UserPreferences.audioPassthroughMode, mode);
        expect(prefs.resolveAc3PassthroughEnabled(capable), isTrue);
        expect(prefs.resolveTrueHdPassthroughEnabled(capable), isFalse);
      }
    });

    test('other platforms still follow the saved mode', () async {
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final capable = _profile(canPassthroughAc3: true);

      for (final platform in [
        TargetPlatform.android,
        TargetPlatform.windows,
        TargetPlatform.linux,
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        final prefs = await _prefs();
        await prefs.set(UserPreferences.trueHdPassthroughEnabled, true);

        await prefs.set(
          UserPreferences.audioPassthroughMode,
          AudioPassthroughMode.disabled,
        );
        expect(prefs.resolveAc3PassthroughEnabled(capable), isFalse);

        await prefs.set(
          UserPreferences.audioPassthroughMode,
          AudioPassthroughMode.manual,
        );
        expect(prefs.resolveTrueHdPassthroughEnabled(capable), isTrue);
      }
    });

    test('manual DTS-HD requires the DTS core toggle too', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.audioPassthroughMode,
        AudioPassthroughMode.manual,
      );
      await prefs.set(UserPreferences.dtsCorePassthroughEnabled, false);
      await prefs.set(UserPreferences.dtsHdPassthroughEnabled, true);

      expect(prefs.resolveDtsHdPassthroughEnabled(_profile()), isFalse);

      await prefs.set(UserPreferences.dtsCorePassthroughEnabled, true);
      expect(prefs.resolveDtsHdPassthroughEnabled(_profile()), isTrue);
    });

    test('resolvedPassthroughCodecs maps to wire names', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.audioPassthroughMode,
        AudioPassthroughMode.manual,
      );
      await prefs.set(UserPreferences.eac3PassthroughEnabled, true);
      await prefs.set(UserPreferences.dtsCorePassthroughEnabled, true);
      await prefs.set(UserPreferences.dtsHdPassthroughEnabled, true);

      final codecs = prefs
          .resolvedPassthroughCodecs(_profile())
          .map((codec) => codec.wireName)
          .toSet();
      expect(codecs, equals(<String>{'eac3', 'dts', 'dtshd'}));
    });
  });

  group('ARC excludes lossless/HD passthrough', () {
    Map<String, dynamic> rawCaps(String route) => <String, dynamic>{
      'activeRouteType': route,
      'canPassthroughAc3': true,
      'canPassthroughEac3': true,
      'canPassthroughDts': true,
      'canPassthroughDtsHd': true,
      'canPassthroughTrueHd': true,
      'maxPcmChannels': 8,
    };

    test('ARC strips TrueHD and DTS-HD', () {
      final p = AudioCapabilityProfile.fromMap(rawCaps('arc'));
      expect(p.canPassthroughTrueHd, isFalse);
      expect(p.canPassthroughDtsHd, isFalse);
      // ARC-legal compressed formats are preserved.
      expect(p.canPassthroughAc3, isTrue);
      expect(p.canPassthroughEac3, isTrue);
      expect(p.canPassthroughDts, isTrue);
    });

    test('eARC keeps the HD/lossless capabilities', () {
      final p = AudioCapabilityProfile.fromMap(rawCaps('earc'));
      expect(p.canPassthroughTrueHd, isTrue);
      expect(p.canPassthroughDtsHd, isTrue);
    });

    test('plain HDMI keeps the HD/lossless capabilities', () {
      final p = AudioCapabilityProfile.fromMap(rawCaps('hdmi'));
      expect(p.canPassthroughTrueHd, isTrue);
      expect(p.canPassthroughDtsHd, isTrue);
    });

    test('ARC + auto resolver does not advertise TrueHD/DTS-HD', () async {
      final prefs = await _prefs();
      final arc = AudioCapabilityProfile.fromMap(rawCaps('arc'));
      expect(prefs.resolveTrueHdPassthroughEnabled(arc), isFalse);
      expect(prefs.resolveDtsHdPassthroughEnabled(arc), isFalse);
      // But ARC-legal ones still auto-enable.
      expect(prefs.resolveAc3PassthroughEnabled(arc), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(arc), isTrue);
    });
  });

  group('setAudioPassthroughMode', () {
    test('entering manual seeds absent toggles from detection', () async {
      final prefs = await _prefs();

      await prefs.setAudioPassthroughMode(AudioPassthroughMode.manual);

      expect(
        prefs.get(UserPreferences.audioPassthroughMode),
        AudioPassthroughMode.manual,
      );
      for (final pref in UserPreferences.passthroughTogglePreferences) {
        expect(prefs.containsPreference(pref), isTrue, reason: pref.key);
      }
    });

    test('manual starts with the HD formats Prismatic can wrap', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setAudioCapabilities(const {
        'canPassthroughAc3': true,
        'canPassthroughEac3': true,
        'canPassthroughDts': true,
        'canIecLow': true,
        'canIecMid': true,
        'canIecHbr': true,
        'activeRouteType': 'hdmi',
      });
      addTearDown(() {
        PlatformDetection.setAudioCapabilities(null);
        debugDefaultTargetPlatformOverride = null;
      });
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.media3,
      );
      expect(
        prefs.supportedPassthroughCodecs,
        isNot(contains(PassthroughCodec.trueHd)),
      );
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.prismatic,
      );
      await prefs.setAudioPassthroughMode(AudioPassthroughMode.disabled);
      expect(prefs.supportedPassthroughCodecs, PassthroughCodec.values.toSet());

      await prefs.setAudioPassthroughMode(AudioPassthroughMode.manual);
      for (final pref in UserPreferences.passthroughTogglePreferences) {
        expect(prefs.get(pref), isTrue, reason: pref.key);
      }
    });

    test('entering manual never overwrites an existing toggle value', () async {
      final prefs = await _prefs();
      await prefs.set(UserPreferences.ac3PassthroughEnabled, true);

      await prefs.setAudioPassthroughMode(AudioPassthroughMode.manual);

      expect(prefs.get(UserPreferences.ac3PassthroughEnabled), isTrue);
    });

    test('seedAbsentPassthroughToggles is idempotent', () async {
      final prefs = await _prefs();
      await prefs.setAudioPassthroughMode(AudioPassthroughMode.manual);
      await prefs.set(UserPreferences.trueHdPassthroughEnabled, true);

      await prefs.seedAbsentPassthroughToggles();

      expect(prefs.get(UserPreferences.trueHdPassthroughEnabled), isTrue);
    });

    test('clearPassthroughOverrides removes all five toggles', () async {
      final prefs = await _prefs();
      await prefs.setAudioPassthroughMode(AudioPassthroughMode.manual);

      await prefs.clearPassthroughOverrides();

      for (final pref in UserPreferences.passthroughTogglePreferences) {
        expect(prefs.containsPreference(pref), isFalse, reason: pref.key);
      }
    });
  });

  group('AudioTrack (IEC) output mode', () {
    // media3IecPackerSelected requires Android TV + the Media3 engine, so the
    // group simulates that platform and restores it after every test.
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setTvMode(true);
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      PlatformDetection.setTvMode(false);
    });

    Future<UserPreferences> iecPrefs() async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.media3,
      );
      await prefs.set(
        UserPreferences.audioPassthroughOutput,
        AudioPassthroughOutput.iecPacker,
      );
      return prefs;
    }

    test('the choke point requires pref, engine, and Android TV', () async {
      final prefs = await iecPrefs();
      expect(prefs.media3IecPackerSelected, isTrue);

      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.mpv,
      );
      expect(prefs.media3IecPackerSelected, isFalse);

      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.media3,
      );
      PlatformDetection.setTvMode(false);
      expect(prefs.media3IecPackerSelected, isFalse);
    });

    test('auto follows IEC carrier eligibility instead of raw support', () async {
      final prefs = await iecPrefs();
      // Raw passthrough support present, IEC carriers absent: nothing may
      // bitstream through the IEC path.
      final rawOnly = _profile(
        canPassthroughAc3: true,
        canPassthroughEac3: true,
        canPassthroughTrueHd: true,
      );
      expect(prefs.resolveAc3PassthroughEnabled(rawOnly), isFalse);
      expect(prefs.resolveEac3PassthroughEnabled(rawOnly), isFalse);
      expect(prefs.resolveTrueHdPassthroughEnabled(rawOnly), isFalse);

      // IEC carriers present without raw encodings: the IEC path carries them.
      final iecOnly = _profile(
        canIecLow: true,
        canIecMid: true,
        canIecHbr: true,
      );
      expect(prefs.resolveAc3PassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveDtsCorePassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveDtsHdPassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(iecOnly), isTrue);
    });

    test('auto follows what the Prismatic Engine hands over', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.prismatic,
      );
      // As they are for AC-3, E-AC-3 and DTS, and never for the HD formats.
      final rawOnly = _profile(
        canPassthroughAc3: true,
        canPassthroughDts: true,
        canPassthroughDtsHd: true,
        canPassthroughTrueHd: true,
      );
      expect(prefs.resolveAc3PassthroughEnabled(rawOnly), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(rawOnly), isFalse);
      expect(prefs.resolveDtsCorePassthroughEnabled(rawOnly), isTrue);
      expect(prefs.resolveDtsHdPassthroughEnabled(rawOnly), isFalse);
      expect(prefs.resolveTrueHdPassthroughEnabled(rawOnly), isFalse);
      final iecOnly = _profile(canIecLow: true, canIecMid: true, canIecHbr: true);
      expect(prefs.resolveAc3PassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveDtsHdPassthroughEnabled(iecOnly), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(iecOnly), isTrue);

      // Elsewhere the engine wraps everything and the raw flags decide.
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(prefs.resolveTrueHdPassthroughEnabled(rawOnly), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(iecOnly), isFalse);
    });

    test('auto wraps for the Prismatic Engine only what the TV lists', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.prismatic,
      );
      Set<PassthroughCodec> passed({
        bool eac3 = true,
        bool dts = false,
        bool trueHd = false,
      }) => prefs.resolvedPassthroughCodecs(
        _profile(
          canPassthroughAc3: true,
          canPassthroughEac3: eac3,
          canPassthroughDts: dts,
          canPassthroughTrueHd: trueHd,
          canIecLow: true,
          canIecMid: true,
          canIecHbr: true,
          activeRouteType: AudioRouteType.hdmi,
        ),
      );
      const dolby = {PassthroughCodec.ac3, PassthroughCodec.eac3};

      // The same box on a receiver and on a TV that only takes Dolby Digital.
      expect(passed(dts: true), PassthroughCodec.values.toSet());
      expect(passed(), dolby);
      expect(passed(trueHd: true), {...dolby, PassthroughCodec.trueHd});
      expect(passed(eac3: false), {PassthroughCodec.ac3});
    });

    test('TrueHD-only follows IEC for TrueHD and raw for the rest', () async {
      final prefs = await iecPrefs();
      await prefs.set(
        UserPreferences.audioPassthroughOutput,
        AudioPassthroughOutput.iecTrueHd,
      );
      final rawWithHbr = _profile(
        canPassthroughAc3: true,
        canPassthroughEac3: true,
        canPassthroughDts: true,
        canPassthroughDtsHd: true,
        canIecHbr: true,
      );

      expect(prefs.media3IecPackerSelected, isFalse);
      expect(prefs.resolveAc3PassthroughEnabled(rawWithHbr), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(rawWithHbr), isTrue);
      expect(prefs.resolveDtsCorePassthroughEnabled(rawWithHbr), isTrue);
      expect(prefs.resolveDtsHdPassthroughEnabled(rawWithHbr), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(rawWithHbr), isTrue);

      final rawTrueHdOnly = _profile(canPassthroughTrueHd: true);
      expect(prefs.resolveTrueHdPassthroughEnabled(rawTrueHdOnly), isFalse);
    });

    test('the HBR carrier is gated to HDMI and eARC routes', () async {
      final prefs = await iecPrefs();
      final arcRoute = _profile(
        canIecLow: true,
        canIecMid: true,
        canIecHbr: true,
        activeRouteType: AudioRouteType.arc,
      );

      expect(prefs.resolveAc3PassthroughEnabled(arcRoute), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(arcRoute), isFalse);
      expect(prefs.resolveDtsHdPassthroughEnabled(arcRoute), isFalse);
    });

    test('the default platform output keeps raw resolution untouched', () async {
      final prefs = await _prefs();
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.media3,
      );
      final rawCapable = _profile(
        canPassthroughAc3: true,
        canPassthroughEac3: true,
      );

      expect(prefs.media3IecPackerSelected, isFalse);
      expect(prefs.resolveAc3PassthroughEnabled(rawCapable), isTrue);
      expect(prefs.resolveEac3PassthroughEnabled(rawCapable), isTrue);
      expect(prefs.resolveTrueHdPassthroughEnabled(rawCapable), isFalse);
    });
  });
}
