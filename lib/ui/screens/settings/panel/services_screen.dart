part of '../settings_side_panel.dart';

class _ServicesScreen extends StatefulWidget {
  const _ServicesScreen();

  @override
  State<_ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<_ServicesScreen> {
  final _servicesScope = FocusScopeNode(
    debugLabel: 'ServicesSettingsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );

  @override
  void initState() {
    super.initState();
    // A session switch clears the flag before it knows whether it will get far
    // enough to probe again, so ask here rather than trust what login left.
    final achievements = GetIt.instance<AchievementsService>();
    if (!achievements.available &&
        GetIt.instance.isRegistered<MediaServerClient>()) {
      unawaited(
        achievements.refreshAvailability(GetIt.instance<MediaServerClient>()),
      );
    }
  }

  @override
  void dispose() {
    _servicesScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final achievementsService = GetIt.instance<AchievementsService>();
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.integrations)),
        body: FocusScope(
          node: _servicesScope,
          autofocus: true,
          // The plugin probe lands after sign in, so the list waits on it
          // rather than reading the flag once and never hearing the answer.
          child: ListenableBuilder(
            listenable: Listenable.merge([
              achievementsService,
              GetIt.instance<PluginSyncService>(),
            ]),
            builder: (context, _) => _buildList(l10n, achievementsService),
          ),
        ),
      ),
    );
  }

  Widget _buildList(AppLocalizations l10n, AchievementsService achievements) {
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final seerrShown = seerrOnAnySignedInServer();
    final calendarShown = GetIt.instance<PluginSyncService>().calendarAvailable;
    final notificationsShown = GetIt.instance<PluginSyncService>()
        .notificationsOffered;
    return ListView(
      children: [
        adaptiveListSection(
          children: [
            if (GetIt.instance.isRegistered<IptvSourceService>())
              _TvSettingsListTile(
                autofocus: true,
                leading: const Icon(Icons.live_tv),
                title: Text(l10n.iptvSourcesTitle),
                subtitle: Text(l10n.iptvSourcesSubtitle),
                onTap: () =>
                    context.pushSettingsScreen(const IptvSourcesScreen()),
              ),
            // Seerr goes through the Moonfin plugin. Not offered when no
            // signed-in server could have it (all Silo, say).
            if (seerrShown)
              _TvSettingsListTile(
                autofocus: !GetIt.instance.isRegistered<IptvSourceService>(),
                leading: Image.asset(
                  'assets/icons/seerr.png',
                  width: 24,
                  height: 24,
                ),
                title: Text(seerrLabel),
                subtitle: Text(l10n.mediaRequestIntegration),
                onTap: () =>
                    context.pushSettingsScreen(const SeerrConfigScreen()),
              ),
            if (calendarShown)
              _TvSettingsListTile(
                autofocus: !seerrShown,
                leading: const Icon(Icons.calendar_month),
                title: Text(l10n.calendar),
                subtitle: Text(l10n.calendarSettingsSubtitle),
                onTap: () => context.pushSettingsScreen(
                  const _CalendarSettingsScreen(),
                ),
              ),
            if (achievements.available)
              _TvSettingsListTile(
                autofocus: !seerrShown && !calendarShown,
                leading: const Icon(
                  Icons.military_tech,
                  color: Color(0xFFFFC107),
                ),
                title: Text(l10n.achievementBadges),
                subtitle: Text(l10n.achievementBadgesSubtitle),
                onTap: () => context.pushSettingsScreen(
                  const AchievementsScreen(),
                ),
              ),
            if (notificationsShown)
              _TvSettingsListTile(
                autofocus:
                    !seerrShown && !calendarShown && !achievements.available,
                leading: const Icon(Icons.notifications),
                title: Text(l10n.notificationsTitle),
                subtitle: Text(l10n.notificationsSettingsSubtitle),
                onTap: () => context.pushSettingsScreen(
                  const NotificationSettingsScreen(),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
