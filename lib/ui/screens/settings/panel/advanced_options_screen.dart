part of '../settings_side_panel.dart';

/// Only mpv reads its configuration file.
bool _offersMpvConfiguration(UserPreferences prefs) =>
    !PlatformDetection.isTV &&
    !PlatformDetection.isIOS &&
    !PlatformDetection.isWeb &&
    !PrismaticBackend.pickedIn(prefs);

class _AdvancedOptionsScreen extends StatefulWidget {
  const _AdvancedOptionsScreen();

  @override
  State<_AdvancedOptionsScreen> createState() => _AdvancedOptionsScreenState();
}

class _AdvancedOptionsScreenState extends State<_AdvancedOptionsScreen> {
  final _advancedScope = FocusScopeNode(
    debugLabel: 'AdvancedOptionsSettingsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );

  @override
  void dispose() {
    _advancedScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.advancedPlayback)),
      body: FocusScope(
        node: _advancedScope,
        autofocus: true,
        child: ListView(
          children: [
            if (PlatformDetection.isAndroid) ...[
              _SectionHeader(l10n.playerRouting),
              adaptiveListSection(
                children: [
                  if (PlatformDetection.isTV &&
                      !PrismaticBackend.pickedIn(prefs)) ...[
                    SwitchPreferenceTile(
                      preference: UserPreferences.media3SkipSilence,
                      title: l10n.skipSilenceTitle,
                      subtitle: l10n.skipSilenceSubtitle,
                      icon: Icons.graphic_eq,
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.media3AllowExternalAudioEffects,
                      title: l10n.allowExternalAudioEffectsTitle,
                      subtitle: l10n.allowExternalAudioEffectsSubtitle,
                      icon: Icons.equalizer,
                    ),
                    SwitchPreferenceTile(
                      preference: UserPreferences.media3TunnelingDisabled,
                      inverted: true,
                      title: l10n.enableTunnelingTitle,
                      subtitle: l10n.enableTunnelingSubtitle,
                      icon: Icons.tv,
                    ),
                  ],
                  SwitchPreferenceTile(
                    preference: UserPreferences.useExternalPlayer,
                    title: l10n.useExternalPlayer,
                    subtitle: l10n.useExternalPlayerSubtitle,
                    icon: Icons.open_in_new,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.externalPlayerLiveTvOnly,
                    title: l10n.externalPlayerLiveTvOnly,
                    subtitle: l10n.externalPlayerLiveTvOnlySubtitle,
                    icon: Icons.live_tv,
                  ),
                  const _ExternalPlayerAppPickerTile(),
                ],
              ),
            ],
            if (_offersMpvConfiguration(prefs)) ...[
              _SectionHeader(l10n.mpvConfiguration),
              adaptiveListSection(
                children: [
                  SwitchPreferenceTile(
                    preference: UserPreferences.customMpvConfEnabled,
                    title: l10n.enableCustomMpvConf,
                    subtitle: l10n.applyMpvConfBeforePlayback,
                    icon: Icons.tune,
                  ),
                  _EditableStringPreferenceTile(
                    preference: UserPreferences.customMpvConfPath,
                    title: l10n.customMpvConfPath,
                    icon: Icons.description,
                    hintText: l10n.pathToMpvConf,
                    pickPath: () async {
                      String? initialDir;
                      try {
                        initialDir =
                            (await getApplicationSupportDirectory()).path;
                      } catch (_) {}
                      final result = await FilePicker.pickFiles(
                        dialogTitle: l10n.selectMpvConf,
                        initialDirectory: initialDir,
                      );
                      return result?.files.single.path;
                    },
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.customMpvConfUnsafeAdvanced,
                    title: l10n.unsafeAdvancedMpvOptions,
                    subtitle: l10n.unsafeMpvOptionsDescription,
                    icon: Icons.warning_amber,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
