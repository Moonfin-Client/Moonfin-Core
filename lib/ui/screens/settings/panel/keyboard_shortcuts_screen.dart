part of '../settings_side_panel.dart';

/// Every keyboard shortcut the app answers to on this platform, reachable
/// from About so a desktop or controller user can read and scroll it easily.
class _KeyboardShortcutsScreen extends StatefulWidget {
  const _KeyboardShortcutsScreen();

  @override
  State<_KeyboardShortcutsScreen> createState() =>
      _KeyboardShortcutsScreenState();
}

class _KeyboardShortcutsScreenState extends State<_KeyboardShortcutsScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (!_scrollController.hasClients) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isDownKey || key.isUpKey) {
      final delta = key.isDownKey ? 120.0 : -120.0;
      final max = _scrollController.position.maxScrollExtent;
      final current = _scrollController.offset;
      if (key.isUpKey && current <= 1.0) return KeyEventResult.ignored;
      final target = (current + delta).clamp(0.0, max);
      _scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
      );
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.keyboardShortcutsTitle)),
      body: Focus(
        autofocus: true,
        onKeyEvent: _onKeyEvent,
        child: ListView(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            KeyboardShortcutList(sections: keyboardShortcutSections(l10n)),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spaceLg,
                AppSpacing.spaceLg,
                AppSpacing.spaceLg,
                AppSpacing.spaceXl,
              ),
              child: Text(
                l10n.keyboardShortcutsPlayerHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
