import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_silo/server_silo.dart';
import 'package:uuid/uuid.dart';

import '../../data/viewmodels/item_detail_view_model.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import 'focus/focusable_wrapper.dart';
import 'seerr/seerr_text_field.dart';
import 'seerr/seerr_tv_controls.dart';
import 'track_selector_dialog.dart';

/// Longest description Silo takes.
const _maxDescriptionLength = 2000;

/// Opens Silo's report sheet for the item [vm] shows. The report goes to the
/// item itself: a movie, series, season or episode.
void showSiloReportIssueDialog({
  required BuildContext context,
  required ItemDetailViewModel vm,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  showStyledPlayerDialog<bool>(
    context,
    title: AppLocalizations.of(context).reportIssue,
    builder: (_) => SiloReportIssueDialog(vm: vm),
  ).then((sent) {
    if (sent != true || !context.mounted) return;
    messenger?.showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).issueReported)),
    );
  });
}

/// Reports a problem with a library item to Silo, in one of the categories
/// the server offers. A description is required only for Other, as on Silo.
class SiloReportIssueDialog extends StatefulWidget {
  final ItemDetailViewModel vm;

  const SiloReportIssueDialog({super.key, required this.vm});

  @override
  State<SiloReportIssueDialog> createState() => _SiloReportIssueDialogState();
}

class _SiloReportIssueDialogState extends State<SiloReportIssueDialog> {
  late final List<String> _categories = widget.vm.siloIssueCategories;
  late String _category = _categories.first;
  bool _submitting = false;
  String? _error;
  final _messageController = TextEditingController();
  String _lastText = '';

  /// The last report sent and its id. Sending the same report again after a
  /// lost answer reuses the id, so Silo doesn't file it twice.
  String? _sentReport;
  String _submissionId = '';

  @override
  void initState() {
    super.initState();
    _messageController.addListener(_clearError);
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  /// Cursor and selection moves notify too, so only a changed description
  /// clears the error.
  void _clearError() {
    final text = _messageController.text;
    if (text == _lastText) return;
    _lastText = text;
    if (_error != null) setState(() => _error = null);
  }

  bool get _needsMessage => _category == 'other';

  Future<void> _submit() async {
    if (_submitting) return;
    final report = '$_category\n${_messageController.text.trim()}';
    if (report != _sentReport) {
      _sentReport = report;
      _submissionId = const Uuid().v4();
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    final l10n = AppLocalizations.of(context);
    String? error;
    try {
      await widget.vm.submitSiloIssue(
        submissionId: _submissionId,
        category: _category,
        description: _messageController.text,
      );
    } on SiloIssueReportError catch (e) {
      error = switch (e.failure) {
        SiloIssueReportFailure.disabled => l10n.issueReportDisabled,
        SiloIssueReportFailure.unavailable => l10n.issueReportUnavailable,
        SiloIssueReportFailure.quota => l10n.issueReportQuota,
        SiloIssueReportFailure.later => l10n.issueReportLater,
        SiloIssueReportFailure.other => l10n.issueReportFailed,
      };
    } catch (_) {
      error = l10n.issueReportFailed;
    }
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _submitting = false;
        _error = error;
      });
    }
  }

  String _label(AppLocalizations l10n, String category) => switch (category) {
    'video' => l10n.issueTypeVideo,
    'audio' => l10n.issueTypeAudio,
    'subtitles' => l10n.subtitles,
    'metadata' => l10n.issueTypeMetadata,
    'version' => l10n.issueTypeVersion,
    _ => l10n.other,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Closing mid-send would hide whether the report went through.
    return PopScope(
      canPop: !_submitting,
      child: _buildBody(l10n),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.whatsWrong,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 4),
          for (var i = 0; i < _categories.length; i++)
            _buildTypeOption(
              _categories[i],
              _label(l10n, _categories[i]),
              autofocus: i == 0,
            ),
          const SizedBox(height: 16),
          Text(
            _needsMessage ? l10n.details : l10n.issueDetailsOptional,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 8),
          SeerrTextField(
            controller: _messageController,
            hint: l10n.whatsWrong,
            maxLines: PlatformDetection.isTV ? 1 : 3,
          ),
          const SizedBox(height: 12),
          Text(
            widget.vm.siloIssueGoesToTracker(_category)
                ? l10n.issueReportSharedWithTracker
                : l10n.issueReportPrivate,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          ValueListenableBuilder(
            valueListenable: _messageController,
            builder: (context, value, _) {
              final text = value.text.trim();
              // Silo counts characters, not UTF-16 units.
              final length = text.runes.length;
              final hint = length > _maxDescriptionLength
                  ? l10n.issueDetailsTooLong(_maxDescriptionLength)
                  : (_needsMessage && text.isEmpty
                        ? l10n.issueDetailsRequiredHint
                        : null);
              final error = _error ?? hint;
              final canSend =
                  !_submitting &&
                  length <= _maxDescriptionLength &&
                  (!_needsMessage || text.isNotEmpty);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error,
                      style: TextStyle(
                        color: _error != null
                            ? Colors.redAccent
                            : Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: SeerrDialogButton(
                          label: l10n.cancel,
                          onPressed: _submitting
                              ? null
                              : () => Navigator.of(context).pop(false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SeerrDialogButton(
                          label: l10n.submitReport,
                          primary: true,
                          busy: _submitting,
                          onPressed: canSend ? _submit : null,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTypeOption(String value, String label, {bool autofocus = false}) {
    final selected = _category == value;
    return FocusableWrapper(
      autofocus: autofocus,
      onSelect: () => setState(() {
        _category = value;
        _error = null;
      }),
      borderRadius: 8,
      useBackgroundFocus: true,
      disableScale: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? AppColorScheme.accent : Colors.white38,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
