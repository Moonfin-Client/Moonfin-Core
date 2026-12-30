part of '../settings_side_panel.dart';

class _QualityDecodingScreen extends StatelessWidget {
  const _QualityDecodingScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isAndroidTv = PlatformDetection.isAndroid && PlatformDetection.isTV;
    final prismatic = PrismaticBackend.pickedIn(
      GetIt.instance<UserPreferences>(),
    );
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.qualityAndDecoding)),
      body: ListView(
        children: [
          _SectionHeader(l10n.streaming),
          adaptiveListSection(
            children: [
              StringPickerPreferenceTile(
                preference: UserPreferences.maxBitrate,
                title: l10n.maxStreamingBitrate,
                description: l10n.settingsMaxBitrateDescription,
                icon: Icons.network_check,
                options: {
                  'auto': l10n.auto,
                  '200': '200 Mbps',
                  '120': '120 Mbps',
                  '80': '80 Mbps',
                  '40': '40 Mbps',
                  '20': '20 Mbps',
                  '10': '10 Mbps',
                  '5': '5 Mbps',
                  '2': '2 Mbps',
                  '1': '1 Mbps',
                },
              ),
              EnumPreferenceTile<MaxVideoResolution>(
                preference: UserPreferences.maxVideoResolution,
                title: l10n.maxResolution,
                description: l10n.settingsMaxResolutionDescription,
                icon: Icons.high_quality,
                labelOf: (v) => switch (v) {
                  MaxVideoResolution.auto => l10n.auto,
                  MaxVideoResolution.res480p => '480p',
                  MaxVideoResolution.res720p => '720p',
                  MaxVideoResolution.res1080p => '1080p',
                  MaxVideoResolution.res2160p => '2160p (4K)',
                },
              ),
              if (!PlatformDetection.isWeb)
                StringPickerPreferenceTile(
                  preference: UserPreferences.bufferAhead,
                  title: l10n.bufferAhead,
                  description: l10n.bufferAheadDescription,
                  icon: Icons.downloading,
                  options: {
                    'default': l10n.defaultLabel,
                    '15': l10n.fifteenSeconds,
                    '30': l10n.thirtySeconds,
                    '60': l10n.durationMinutes(1),
                    '120': l10n.durationMinutes(2),
                    '300': l10n.durationMinutes(5),
                    '600': l10n.durationMinutes(10),
                    'whole': l10n.bufferAheadWholeVideo,
                  },
                ),
              if (liveTvOnAnySignedInServer())
                SwitchPreferenceTile(
                  preference: UserPreferences.liveTvDirectPlayEnabled,
                  title: l10n.settingsLiveTvDirect,
                  subtitle: l10n.settingsLiveTvDirectSubtitle,
                  icon: Icons.live_tv,
                ),
            ],
          ),

          _SectionHeader(l10n.settingsDecodingAndRenderingSection),
          adaptiveListSection(
            children: [
              // Hidden on Apple TV: AetherEngine always uses VideoToolbox for
              // hardware-capable codecs and software decode otherwise, so there
              // is no user-facing toggle to honor.
              if (!PlatformDetection.isWeb && !PlatformDetection.isAppleTV)
                SwitchPreferenceTile(
                  preference: prismatic
                      ? UserPreferences.prismaticHardwareDecoding
                      : UserPreferences.hardwareDecoding,
                  title: l10n.hardwareDecoding,
                  subtitle: l10n.hardwareDecodingSubtitle,
                  icon: Icons.memory,
                ),
              if (isAndroidTv && !prismatic)
                SwitchPreferenceTile(
                  preference: UserPreferences.preferExoPlayerFfmpeg,
                  title: l10n.preferSoftwareDecoders,
                  subtitle: l10n.preferSoftwareDecodersSubtitle,
                  icon: Icons.memory,
                ),
              if (PlatformDetection.offersHevcSoftwareDecode)
                SwitchPreferenceTile(
                  preference: UserPreferences.hevcSoftwareDirectPlay,
                  title: l10n.hevcSoftwareDirectPlay,
                  subtitle: l10n.hevcSoftwareDirectPlaySubtitle,
                  icon: Icons.memory,
                ),
              if (PlatformDetection.offersAv1SoftwareUhd)
                SwitchPreferenceTile(
                  preference: UserPreferences.av1SoftwareUhdDirectPlay,
                  title: l10n.av1SoftwareUhdDirectPlay,
                  subtitle: l10n.av1SoftwareUhdDirectPlaySubtitle,
                  icon: Icons.memory,
                ),
              if (!prismatic &&
                  (PlatformDetection.isApple ||
                      PlatformDetection.isAppleTV)) ...[
                SwitchPreferenceTile(
                  preference: UserPreferences.upscaleLowResolutionVideo,
                  title: l10n.upscaleLowResolutionVideo,
                  subtitle: l10n.upscaleLowResolutionVideoSubtitle,
                  icon: Icons.high_quality,
                ),
                SwitchPreferenceTile(
                  preference: UserPreferences.upscaleFullHdVideo,
                  title: l10n.upscaleFullHdVideo,
                  subtitle: l10n.upscaleFullHdVideoSubtitle,
                  icon: Icons.hd,
                ),
                SwitchPreferenceTile(
                  preference: UserPreferences.upscaleAnimationLineArt,
                  title: l10n.upscaleAnimationLineArt,
                  subtitle: l10n.upscaleAnimationLineArtSubtitle,
                  icon: Icons.brush,
                ),
              ],
              if (!prismatic &&
                  (PlatformDetection.isAppleTV || PlatformDetection.isMacOS))
                StringPickerPreferenceTile(
                  preference: UserPreferences.hdrToneMapPeakNits,
                  title: l10n.hdrToneMapping,
                  description: l10n.hdrToneMappingDescription,
                  icon: Icons.hdr_on,
                  options: {
                    'off': l10n.off,
                    '400': '400 nits',
                    '600': '600 nits',
                    '800': '800 nits',
                    '1000': '1000 nits',
                    '1500': '1500 nits',
                  },
                ),
              if (DisplayHdrProbe.isSupported) const _RedetectDisplayTile(),
              if (PlatformDetection.isAppleTV && !prismatic)
                SwitchPreferenceTile(
                  preference: UserPreferences.cadenceSlowdown,
                  title: l10n.cadenceSlowdown,
                  subtitle: l10n.cadenceSlowdownSubtitle,
                  icon: Icons.speed,
                ),
              if (isAndroidTv)
                EnumPreferenceTile<RefreshRateSwitchingBehavior>(
                  preference: UserPreferences.refreshRateSwitchingBehavior,
                  title: l10n.refreshRateSwitching,
                  icon: Icons.speed,
                  labelOf: (v) => switch (v) {
                    RefreshRateSwitchingBehavior.disabled => l10n.disabled,
                    RefreshRateSwitchingBehavior.scaleOnTv => l10n.scaleOnTv,
                    RefreshRateSwitchingBehavior.scaleOnDevice =>
                      l10n.scaleOnDevice,
                  },
                ),
              if (isAndroidTv || !prismatic)
                SliderPreferenceTile(
                  preference: UserPreferences.videoStartDelay,
                  title: l10n.settingsVideoStartDelay,
                  icon: Icons.schedule,
                  min: 0,
                  max: 5000,
                  divisions: 20,
                  labelOf: (v) => l10n.settingsMillisecondsValue(v.round()),
                ),
              if (PlatformDetection.isWindows)
                EnumPreferenceTile<AutoHdrSwitchingBehavior>(
                  preference: UserPreferences.autoHdrSwitchingBehavior,
                  title: l10n.autoHdrSwitching,
                  description: l10n.autoHdrSwitchingDescription,
                  icon: Icons.hdr_strong,
                  labelOf: (v) => switch (v) {
                    AutoHdrSwitchingBehavior.disabled => l10n.disabled,
                    AutoHdrSwitchingBehavior.whenFullscreen =>
                      l10n.whenFullscreen,
                    AutoHdrSwitchingBehavior.always => l10n.always,
                  },
                ),
              if (PlatformDetection.supportsNativeHdrWindow)
                EnumPreferenceTile<VideoRenderer>(
                  preference: UserPreferences.videoRenderer,
                  title: l10n.videoRenderer,
                  description: l10n.videoRendererDescription,
                  icon: Icons.layers_outlined,
                  labelOf: (v) => switch (v) {
                    VideoRenderer.nativeWindow =>
                      l10n.videoRendererNativeWindow,
                    VideoRenderer.nativeHdrOnly =>
                      l10n.videoRendererNativeHdrOnly,
                    VideoRenderer.inApp => l10n.videoRendererInApp,
                  },
                ),
            ],
          ),

          if (isAndroidTv) ...[
            _SectionHeader(l10n.dolbyVision),
            adaptiveListSection(
              children: [
                EnumPreferenceTile<DolbyVisionFallbackBehavior>(
                  preference: UserPreferences.dolbyVisionFallbackBehavior,
                  title: l10n.settingsDolbyVisionFallback,
                  description: l10n.settingsDolbyVisionFallbackDescription,
                  icon: Icons.hdr_strong,
                  labelOf: (v) => switch (v) {
                    DolbyVisionFallbackBehavior.ask => l10n.settingsAskEachTime,
                    DolbyVisionFallbackBehavior.hdr10Fallback =>
                      l10n.settingsPreferHdr10Fallback,
                    DolbyVisionFallbackBehavior.transcode =>
                      l10n.settingsPreferServerTranscode,
                  },
                ),
                EnumPreferenceTile<DolbyVisionProfile7DirectPlayBehavior>(
                  preference:
                      UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
                  title: l10n.settingsDolbyVisionProfile7DirectPlay,
                  description:
                      l10n.settingsDolbyVisionProfile7DirectPlayDescription,
                  icon: Icons.movie_filter,
                  labelOf: (v) => switch (v) {
                    DolbyVisionProfile7DirectPlayBehavior.auto =>
                      l10n.settingsAutoAftkrtEnabled,
                    DolbyVisionProfile7DirectPlayBehavior.enabled =>
                      l10n.settingsEnabledOnThisDevice,
                    DolbyVisionProfile7DirectPlayBehavior.disabled =>
                      l10n.settingsDisabledPreferTranscode,
                  },
                ),
                if (!prismatic)
                  SwitchPreferenceTile(
                    preference:
                        UserPreferences.media3MapDolbyVisionProfile7ToHevc,
                    title: l10n.mapDolbyVisionP7Title,
                    subtitle: l10n.mapDolbyVisionP7Subtitle,
                    icon: Icons.hdr_strong,
                  ),
                if (!prismatic && KnownDefects.hevcDoviHdr10PlusBug)
                  SwitchPreferenceTile(
                    preference:
                        UserPreferences.media3StripDolbyVisionWithHdr10Plus,
                    title: l10n.stripDolbyVisionHdr10PlusTitle,
                    subtitle: l10n.stripDolbyVisionHdr10PlusSubtitle,
                    icon: Icons.hdr_strong,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
