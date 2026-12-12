import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/kids_ask.dart';
import '../../../l10n/app_localizations.dart';
import '../../navigation/destinations.dart';

/// Where a grown-up answers a child's ask to leave Kids Mode, opened from the
/// notification.
class KidsAskScreen extends StatefulWidget {
  const KidsAskScreen({super.key, required this.id});

  final String id;

  @override
  State<KidsAskScreen> createState() => _KidsAskScreenState();
}

class _KidsAskScreenState extends State<KidsAskScreen> {
  final _api = KidsAskApi(GetIt.instance<MediaServerClient>());
  late final Future<KidsAskState> _load = _api.get(widget.id);
  KidsAskState? _answered;
  bool? _approve;
  bool _busy = false;

  Future<void> _answer(bool approve) async {
    setState(() {
      _busy = true;
      _approve = approve;
    });
    try {
      final state = await _api.answer(widget.id, approve: approve);
      if (mounted) setState(() => _answered = state);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).kidsModeAskFailed),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // When a notification opens this page there's nothing under it, and
    // Android only hands Back to the app while a route claims it.
    return PopScope(
      canPop: Navigator.of(context).canPop(),
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: context.popOrHome),
          title: Text(l10n.kidsMode),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FutureBuilder<KidsAskState>(
                future: _load,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final state =
                      _answered ?? snapshot.data ?? KidsAskState.ended;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _content(context, l10n, state),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _content(
    BuildContext context,
    AppLocalizations l10n,
    KidsAskState state,
  ) {
    final theme = Theme.of(context);
    final heading = Text(
      l10n.kidsAskTitle(state.kidName),
      style: theme.textTheme.headlineSmall,
      textAlign: TextAlign.center,
    );
    Widget line(String text) => Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        text,
        style: theme.textTheme.bodyLarge,
        textAlign: TextAlign.center,
      ),
    );

    if (state.hasEnded) {
      return [line(l10n.kidsAskGone)];
    }
    if (!state.pending) {
      return [
        heading,
        // Someone else answered when the outcome isn't the one tapped here.
        if (state.answeredBy != null && state.approved != _approve)
          line(l10n.kidsAskAlreadyAnswered(state.answeredBy!)),
        line(
          state.approved
              ? l10n.kidsAskApproved(state.kidName)
              : l10n.kidsAskDenied(state.kidName),
        ),
      ];
    }
    if (deviceInKidsMode()) {
      return [heading, line(l10n.kidsAskInKidsMode)];
    }
    return [
      heading,
      line(l10n.kidsAskBody(state.kidName)),
      const SizedBox(height: 32),
      FilledButton(
        autofocus: true,
        onPressed: _busy ? null : () => _answer(true),
        child: Text(l10n.approve),
      ),
      const SizedBox(height: 12),
      OutlinedButton(
        onPressed: _busy ? null : () => _answer(false),
        child: Text(l10n.notNow),
      ),
    ];
  }
}
