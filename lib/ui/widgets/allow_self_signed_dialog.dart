import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../navigation/app_router.dart';
import 'adaptive/adaptive_dialog.dart';
import 'overlay_sheet.dart';

/// Offers "Allow self-signed certificates" from a sign-in screen, where the
/// settings screen can't be reached yet. Returns true once it's turned on.
/// If it already is, the server's certificate has changed, so it asks about
/// that instead.
Future<bool> confirmAllowSelfSignedCertificates(BuildContext context) async {
  if (gAllowSelfSignedCertificates) {
    final refused = gRefusedCertificates.entries.lastOrNull;
    return refused == null || await _confirmChanged(context, refused) == true;
  }
  final l10n = AppLocalizations.of(context);
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      title: Text(l10n.settingsAllowSelfSignedCerts),
      content: Text(l10n.settingsAllowSelfSignedCertsSubtitle),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l10n.cancel),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.of(ctx).pop(true),
          isDestructive: true,
          child: Text(l10n.enable),
        ),
      ],
    ),
  );
  if (confirmed != true) return false;
  gAllowSelfSignedCertificates = true;
  await GetIt.instance<UserPreferences>().set(
    UserPreferences.allowSelfSignedCerts,
    true,
  );
  return true;
}

final _asked = <String>{};

/// Asks whether to trust the server that was just refused because of its
/// changed certificate. The app keeps trying to reach a server, so each
/// certificate is only asked about once until the next start. A change of
/// screen takes the dialog away unanswered, and then it's asked again.
Future<void> askAboutRefusedCertificate() async {
  final context = appRouter.routerDelegate.navigatorKey.currentContext;
  final refused = gRefusedCertificates.entries.lastOrNull;
  if (context == null || !context.mounted || refused == null) return;
  if (!_asked.add('$refused')) return;
  if (await _confirmChanged(context, refused) == null) {
    _asked.remove('$refused');
  }
}

/// Null when the dialog went away without an answer.
Future<bool?> _confirmChanged(
  BuildContext context,
  MapEntry<String, String> refused,
) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.of(ctx).pop(false);
      },
      child: AlertDialog.adaptive(
        constraints: const BoxConstraints(maxWidth: 420),
        title: Text(l10n.changedServerCertificateTitle),
        content: Text(l10n.changedServerCertificate(refused.key)),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(true),
            isDestructive: true,
            child: Text(l10n.trustCertificate),
          ),
        ],
      ),
    ),
  );
  if (confirmed == true) acceptCertificate(refused.key, refused.value);
  return confirmed;
}
