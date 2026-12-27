part of '../settings_side_panel.dart';

/// Switches for the parts of the details screen, limited to what the chosen
/// style draws. The hidden list is shared, so a section switched off under one
/// style stays off after switching to another.
class _DetailSectionsScreen extends StatelessWidget {
  const _DetailSectionsScreen();

  String _groupTitle(DetailSectionGroup group, AppLocalizations l10n) =>
      switch (group) {
        DetailSectionGroup.header => l10n.detailSectionGroupHeader,
        DetailSectionGroup.sections => l10n.detailSectionGroupSections,
        DetailSectionGroup.seerr =>
          GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr),
        DetailSectionGroup.person => l10n.detailSectionGroupPerson,
        DetailSectionGroup.collection => l10n.detailSectionGroupCollection,
        DetailSectionGroup.other => l10n.detailSectionGroupOther,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hint = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final prefs = GetIt.instance<UserPreferences>();

    return RequestInitialFocus(
      child: withCleanSettingsTypography(
        context,
        Scaffold(
          appBar: buildSettingsAppBar(context, Text(l10n.detailSections)),
          body: SettingsPreviewReporter(
            describe: () => SettingsPreviewEntry(
              prefKey: detailSectionLayout.hiddenPreference.key,
              title: l10n.detailSections,
              description: l10n.detailSectionsDescription,
            ),
            child: ListenableBuilder(
              listenable: prefs,
              builder: (context, _) {
                final style = detailSettingsStyle(prefs);
                final musicOnAnyServer = musicOnAnySignedInServer();
                final offered = DetailSection.values
                    .where(
                      (s) => s.isOffered && detailSectionOffered(s, prefs),
                    )
                    // Lyrics belong to songs, so they need a server with music.
                    .where((s) => s != DetailSection.lyrics || musicOnAnyServer)
                    .toList();
                return ListView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: Text(
                        l10n.detailSectionsScreenDescription,
                        style: hint,
                      ),
                    ),
                    for (final group in DetailSectionGroup.values)
                      if (offered.any((s) => s.group == group)) ...[
                        _SectionHeader(_groupTitle(group, l10n)),
                        ButtonLayoutList(
                          key: ValueKey('detailSections:${group.name}'),
                          layout: detailSectionLayout,
                          entries: [
                            for (final section in offered.where(
                              (s) => s.group == group,
                            ))
                              ButtonLayoutEntry(
                                id: section.id,
                                title: section.label(l10n),
                                subtitle:
                                    style == DetailScreenStyle.minimalist &&
                                        !section.styles.contains(style)
                                    ? l10n.detailSectionMinimalistFallbackSubtitle
                                    : section.subtitle(l10n),
                                icon: section.icon,
                              ),
                          ],
                        ),
                      ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
