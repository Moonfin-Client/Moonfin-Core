import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/services/leaving_soon.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import 'seerr/seerr_text_field.dart';
import 'seerr/seerr_tv_controls.dart';
import 'track_selector_dialog.dart';

/// Asks whether to request [title]'s removal. The server wants a reason, so
/// the request button waits for one. [send] gets the reason typed, and the
/// dialog stays open with it until the request went through or can't be made
/// any more. Answers with how it went, or null when the viewer backed out.
Future<LeavingSoonRequestResult?> showRequestDeletionDialog(
  BuildContext context, {
  required String title,
  required Future<LeavingSoonRequestResult?> Function(String reason) send,
}) => showStyledPlayerDialog<LeavingSoonRequestResult>(
  context,
  title: AppLocalizations.of(context).requestDeletion,
  builder: (_) => _RequestDeletionDialog(title: title, send: send),
);

class _RequestDeletionDialog extends StatefulWidget {
  final String title;
  final Future<LeavingSoonRequestResult?> Function(String reason) send;

  const _RequestDeletionDialog({required this.title, required this.send});

  @override
  State<_RequestDeletionDialog> createState() => _RequestDeletionDialogState();
}

class _RequestDeletionDialogState extends State<_RequestDeletionDialog> {
  final _reason = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    final result = await widget.send(clampLeavingSoonReason(_reason.text));
    if (!mounted) return;
    // Trying again only helps when the title can still be asked about.
    if (result == null || result.success || result.staleStatus) {
      Navigator.of(context).pop(result);
      return;
    }
    setState(() {
      _sending = false;
      _error =
          result.error ?? AppLocalizations.of(context).requestDeletionFailed;
    });
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_sending,
    child: _buildContent(AppLocalizations.of(context)),
  );

  Widget _buildContent(AppLocalizations l10n) {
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
          // Off while sending. The TV keyboard is a route of its own, and the
          // reply would close that instead of this dialog.
          IgnorePointer(
            ignoring: _sending,
            child: ExcludeFocus(
              excluding: _sending,
              child: SeerrTextField(
                controller: _reason,
                hint: l10n.requestDeletionReason,
                maxLines: PlatformDetection.isTV ? 1 : 3,
                maxLength: leavingSoonReasonLimit,
              ),
            ),
          ),
          if (_error case final error?) ...[
            const SizedBox(height: 12),
            Text(error, style: TextStyle(color: AppColorScheme.statusError)),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SeerrDialogButton(
                  label: l10n.cancel,
                  onPressed: _sending
                      ? null
                      : () => Navigator.of(context).pop(),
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
                    busy: _sending,
                    onPressed: _sending || _reason.text.trim().isEmpty
                        ? null
                        : _send,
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
