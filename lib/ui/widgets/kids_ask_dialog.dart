import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/services/kids_ask.dart';
import '../../l10n/app_localizations.dart';

/// "Mom", "Mom or Dad", "Mom, Dad or Tio".
String kidsGrownUpNames(List<String> titles, AppLocalizations l10n) =>
    titles.length < 2
    ? titles.join()
    : l10n.kidsModeAskOr(
        titles.sublist(0, titles.length - 1).join(', '),
        titles.last,
      );

/// Asks this account's grown-ups to leave Kids Mode and waits on the answer.
/// Pops with the title of the grown-up who said yes, or null otherwise.
class KidsAskDialog extends StatefulWidget {
  const KidsAskDialog({
    super.key,
    required this.api,
    required this.profile,
    required this.titles,
  });

  final KidsAskApi api;
  final String profile;
  final List<String> titles;

  static Future<String?> show(
    BuildContext context, {
    required KidsAskApi api,
    required String profile,
    required List<String> titles,
  }) => showDialog<String>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    builder: (_) => KidsAskDialog(api: api, profile: profile, titles: titles),
  );

  @override
  State<KidsAskDialog> createState() => _KidsAskDialogState();
}

class _KidsAskDialogState extends State<KidsAskDialog> {
  static const _pollEvery = Duration(seconds: 3);

  KidsAskState? _state;
  bool _failed = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    unawaited(_open());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _open() async {
    try {
      final state = await widget.api.open(widget.profile);
      if (!mounted) return;
      setState(() => _state = state);
      if (state.pending) {
        _poll = Timer.periodic(_pollEvery, (_) => unawaited(_check()));
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _check() async {
    final id = _state?.id ?? '';
    if (id.isEmpty) return;
    try {
      final state = await widget.api.get(id);
      if (!mounted || !(_state?.pending ?? false)) return;
      if (!state.pending) _poll?.cancel();
      if (state.approved) {
        Navigator.of(context).pop(state.answeredBy ?? '');
        return;
      }
      setState(() => _state = state);
    } catch (_) {
      // A missed check just waits for the next one.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final names = kidsGrownUpNames(widget.titles, l10n);
    final state = _state;
    final waiting = !_failed && (state == null || state.pending);
    final message = _failed
        ? l10n.kidsModeAskFailed
        : waiting
        ? l10n.kidsModeAskWaiting(names)
        : state!.denied
        ? l10n.kidsModeAskNo(state.answeredBy ?? names)
        : l10n.kidsModeAskEnded;

    return AlertDialog(
      title: Text(l10n.kidsModeAsk(names)),
      content: Row(
        children: [
          if (waiting) ...[
            const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(child: Text(message, style: const TextStyle(fontSize: 18))),
        ],
      ),
      actions: [
        TextButton(
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(waiting ? l10n.cancel : l10n.ok),
        ),
      ],
    );
  }
}
