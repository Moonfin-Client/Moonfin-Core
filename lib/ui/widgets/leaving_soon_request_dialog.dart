import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/services/leaving_soon.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import 'seerr/seerr_text_field.dart';
import 'seerr/seerr_tv_controls.dart';
import 'track_selector_dialog.dart';

/// Asks whether to request [title]'s removal. The server wants a reason, so
/// the request button waits for one. Answers with the reason typed, or null
/// when the viewer backed out.
Future<String?> showRequestDeletionDialog(
  BuildContext context, {
  required String title,
}) => showStyledPlayerDialog<String>(
  context,
  title: AppLocalizations.of(context).requestDeletion,
  builder: (_) => _RequestDeletionDialog(title: title),
);

class _RequestDeletionDialog extends StatefulWidget {
  final String title;

  const _RequestDeletionDialog({required this.title});

  @override
  State<_RequestDeletionDialog> createState() => _RequestDeletionDialogState();
}

class _RequestDeletionDialogState extends State<_RequestDeletionDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.requestDeletionMessage(widget.title),
            style: TextStyle(color: AppColorScheme.onSurface),
          ),
          const SizedBox(height: 16),
          SeerrTextField(
            controller: _reason,
            hint: l10n.requestDeletionReason,
            maxLines: PlatformDetection.isTV ? 1 : 3,
            maxLength: leavingSoonReasonLimit,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SeerrDialogButton(
                  label: l10n.cancel,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ListenableBuilder(
                  listenable: _reason,
                  builder: (context, _) => SeerrDialogButton(
                    label: l10n.requestDeletion,
                    primary: true,
                    primaryColor: AppColorScheme.statusError,
                    onPressed: _reason.text.trim().isEmpty
                        ? null
                        : () => Navigator.of(
                            context,
                          ).pop(clampLeavingSoonReason(_reason.text)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
