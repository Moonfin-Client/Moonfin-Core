import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/local_search_field.dart';
import '../../../widgets/overlay_sheet.dart';

/// Opens the TiviMate-style searchable channel group and source picker.
///
/// Renders as a left side panel on TV and desktop landscape screens, and as a
/// full-height modal sheet on narrow/mobile screens.
Future<void> showGuideGroupPicker({
  required BuildContext context,
  required LiveTvGuideViewModel viewModel,
  VoidCallback? onManageSources,
}) {
  final isWide =
      PlatformDetection.isTV ||
      PlatformDetection.useDesktopUi ||
      MediaQuery.sizeOf(context).width >= MediaQuery.sizeOf(context).height;

  return showFocusRestoringDialog<void>(
    context: context,
    barrierColor: const Color(0x88000000),
    builder: (dialogContext) {
      final sheet = _GuideGroupPickerPanel(
        viewModel: viewModel,
        onClose: () => Navigator.of(dialogContext).pop(),
        onManageSources: onManageSources == null
            ? null
            : () {
                Navigator.of(dialogContext).pop();
                onManageSources();
              },
      );
      if (isWide) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Material(
            color: Colors.transparent,
            child: SizedBox(width: 380, height: double.infinity, child: sheet),
          ),
        );
      }
      return SafeArea(
        child: Material(color: Colors.transparent, child: sheet),
      );
    },
  );
}

class _GuideGroupPickerPanel extends StatefulWidget {
  const _GuideGroupPickerPanel({
    required this.viewModel,
    required this.onClose,
    this.onManageSources,
  });

  final LiveTvGuideViewModel viewModel;
  final VoidCallback onClose;
  final VoidCallback? onManageSources;

  @override
  State<_GuideGroupPickerPanel> createState() => _GuideGroupPickerPanelState();
}

class _GuideGroupPickerPanelState extends State<_GuideGroupPickerPanel> {
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode(debugLabel: 'GuideGroupPickerSearch');
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = widget.viewModel;
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        final sources = vm.channelSources;
        final needle = _query.trim().toLowerCase();
        final groups = [
          for (final g in vm.channelGroups)
            if (needle.isEmpty || g.name.toLowerCase().contains(needle)) g,
        ];
        final isAllSelected =
            vm.selectedGroup == null && vm.filter == GuideFilter.all;
        final isFavSelected =
            vm.selectedGroup == null && vm.filter == GuideFilter.favorites;

        return DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
            ),
          ),
          child: Material(
            color: AppColorScheme.surface.withValues(alpha: 0.97),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
                child: Row(
                  children: [
                    const Icon(Icons.folder_outlined, color: Colors.white),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.guideGroupsSection,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: AppTypography.fontSizeLg,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.close,
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: widget.onClose,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                child: LocalSearchField(
                  controller: _searchController,
                  focusNode: _searchFocus,
                  hint: l10n.guideSearchGroupsHint,
                  onChanged: (text) => setState(() => _query = text),
                ),
              ),
              if (sources.length > 1) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
                  child: Text(
                    l10n.guideSourcesSection,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                  child: Row(
                    children: [
                      _SourceChip(
                        label: '${l10n.guideAllSources} (${vm.totalChannelCount})',
                        selected: vm.selectedSourceId == null,
                        onTap: () => vm.setSelectedSource(null),
                      ),
                      for (final src in sources)
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: _SourceChip(
                            label: '${src.name} (${src.count})',
                            selected: vm.selectedSourceId == src.id,
                            onTap: () => vm.setSelectedSource(src.id),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const Divider(height: 1, color: Colors.white12),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  children: [
                    _GroupRow(
                      icon: Icons.tv,
                      label: l10n.guideAllChannels,
                      count: vm.totalChannelCount,
                      selected: isAllSelected,
                      autofocus: !PlatformDetection.isTV,
                      onTap: () {
                        vm.setSelectedGroup(null);
                        vm.setFilter(GuideFilter.all);
                        widget.onClose();
                      },
                    ),
                    _GroupRow(
                      icon: Icons.favorite,
                      label: l10n.favorites,
                      count: vm.favoriteChannelCount,
                      selected: isFavSelected,
                      onTap: () {
                        vm.setSelectedGroup(null);
                        vm.setFilter(GuideFilter.favorites);
                        widget.onClose();
                      },
                    ),
                    if (groups.isNotEmpty) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 6),
                        child: Divider(height: 1, color: Colors.white12),
                      ),
                      for (final g in groups)
                        _GroupRow(
                          icon: Icons.label_outline,
                          label: g.name,
                          count: g.count,
                          selected:
                              vm.selectedGroup?.toLowerCase() ==
                              g.name.toLowerCase(),
                          onTap: () {
                            vm.setFilter(GuideFilter.all);
                            vm.setSelectedGroup(g.name);
                            widget.onClose();
                          },
                        ),
                    ] else if (needle.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          l10n.guideNoGroups,
                          style: const TextStyle(color: Colors.white60),
                          textAlign: TextAlign.center,
                        ),
                      ),
                  ],
                ),
              ),
              if (widget.onManageSources != null) ...[
                const Divider(height: 1, color: Colors.white12),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextButton.icon(
                    onPressed: widget.onManageSources,
                    icon: const Icon(Icons.tune),
                    label: Text(l10n.guideManageSources),
                  ),
                ),
              ],
            ],
          ),
          ),
        );
      },
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      visualDensity: VisualDensity.compact,
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.icon,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    this.autofocus = false,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final accent = AppColorScheme.accent;
    return ListTile(
      autofocus: autofocus,
      dense: true,
      selected: selected,
      selectedTileColor: accent.withValues(alpha: 0.16),
      leading: Icon(
        selected ? Icons.check_circle : icon,
        size: 20,
        color: selected ? accent : Colors.white70,
      ),
      title: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: selected ? Colors.white : Colors.white.withValues(alpha: 0.9),
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: selected ? 0.2 : 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$count',
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ),
      onTap: onTap,
    );
  }
}
