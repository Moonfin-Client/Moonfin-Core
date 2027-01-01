import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/repositories/user_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/quick_connect_approval.dart';
import '../../navigation/destinations.dart';
import '../linked_server_gate.dart';
import 'login_screen.dart';

/// Where the QR code of another device's Quick Connect screen lands: asks
/// whether to sign that device in. Opening the link never approves anything by
/// itself, since anyone can send one with the code of their own device.
class QuickConnectLinkScreen extends StatelessWidget {
  const QuickConnectLinkScreen({
    super.key,
    this.code,
    this.serverId,
    this.address,
    this.switched = false,
  });

  final String? code;
  final String? serverId;
  final String? address;

  /// The link already went through a user switch, so it isn't tried again.
  final bool switched;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LinkedServerGate(
      route: Destinations.quickConnect,
      code: code,
      serverId: serverId,
      address: address,
      switched: switched,
      title: l10n.quickConnect,
      addServerQuestion: l10n.quickConnectAddServerQuestion,
      builder: (_) => QuickConnectApproval(code: code ?? ''),
    );
  }
}

@visibleForTesting
class QuickConnectApproval extends StatefulWidget {
  const QuickConnectApproval({super.key, required this.code});

  final String code;

  @override
  State<QuickConnectApproval> createState() => _QuickConnectApprovalState();
}

class _QuickConnectApprovalState extends State<QuickConnectApproval> {
  bool _busy = false;
  ({bool approved, String message})? _result;

  Future<void> _approve() async {
    setState(() => _busy = true);
    final result = await approveQuickConnect(
      GetIt.instance<MediaServerClient>(),
      widget.code,
      AppLocalizations.of(context),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _result = result;
    });
  }

  void _close() =>
      context.canPop() ? context.pop() : context.go(Destinations.home);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final result = _result;
    final user = GetIt.instance<UserRepository>().currentUser?.name ?? '';
    return Scaffold(
      appBar: AppBar(title: Text(l10n.quickConnect)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: result != null
                  ? [
                      Icon(
                        result.approved
                            ? Icons.check_circle_outline
                            : Icons.error_outline,
                        size: 56,
                        color: result.approved
                            ? theme.colorScheme.primary
                            : theme.colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(result.message, textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      FilledButton(
                        autofocus: true,
                        onPressed: _close,
                        child: Text(l10n.done),
                      ),
                    ]
                  : [
                      Text(
                        l10n.quickConnectLinkQuestion(user),
                        style: theme.textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        formatQuickConnectCode(widget.code),
                        // As on the login screen: an RTL paragraph would swap
                        // the two halves of the code.
                        textDirection: TextDirection.ltr,
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        l10n.quickConnectLinkWarning,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          OutlinedButton(
                            autofocus: true,
                            onPressed: _busy ? null : _close,
                            child: Text(l10n.cancel),
                          ),
                          FilledButton(
                            onPressed: _busy ? null : _approve,
                            child: Text(l10n.quickConnectAuthorize),
                          ),
                        ],
                      ),
                    ],
            ),
          ),
        ),
      ),
    );
  }
}
