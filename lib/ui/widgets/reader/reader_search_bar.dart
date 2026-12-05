import 'package:flutter/material.dart';

import '../../../data/models/reader_settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/platform_detection.dart';
import '../adaptive/sf_symbol.dart';
import 'reader_chrome_bar.dart';

/// The search field under the reader's top bar, with the match count and
/// arrows to step through the matches.
class ReaderSearchBar extends StatefulWidget {
  final TextEditingController controller;
  final ReaderThemeColors colors;
  final Color accent;

  /// The current match and the total, like "3/27". Null before a search.
  final String? countLabel;

  /// A search is still running.
  final bool busy;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback onClose;

  const ReaderSearchBar({
    super.key,
    required this.controller,
    required this.colors,
    required this.accent,
    required this.onSubmitted,
    required this.onClose,
    this.countLabel,
    this.busy = false,
    this.onChanged,
    this.onPrevious,
    this.onNext,
  });

  @override
  State<ReaderSearchBar> createState() => _ReaderSearchBarState();
}

class _ReaderSearchBarState extends State<ReaderSearchBar> {
  final FocusNode _field = FocusNode();
  final FocusNode _next = FocusNode();
  bool _awaitingResults = false;

  @override
  void initState() {
    super.initState();
    // Autofocus does nothing while the search button still has focus, which
    // it does on TV after the remote pressed it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _field.requestFocus();
    });
  }

  @override
  void didUpdateWidget(covariant ReaderSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_awaitingResults && !widget.busy) {
      _awaitingResults = false;
      // With nothing found the remote goes back to the field to try again.
      final target = widget.onNext != null ? _next : _field;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) target.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _field.dispose();
    _next.dispose();
    super.dispose();
  }

  /// On TV the remote presses a button with OK, which a plain icon button
  /// leaves to the reader underneath.
  Widget _button(
    IconData icon,
    VoidCallback? onPressed, {
    FocusNode? focusNode,
  }) {
    final glyph = AdaptiveIcon(
      icon,
      color: onPressed == null
          ? widget.colors.foreground.withValues(alpha: 0.35)
          : widget.colors.foreground,
    );
    if (!PlatformDetection.isTV) {
      return IconButton(
        icon: glyph,
        focusNode: focusNode,
        onPressed: onPressed,
      );
    }
    return ExcludeFocus(
      excluding: onPressed == null,
      child: readerPressable(
        onTap: onPressed ?? () {},
        focusNode: focusNode,
        radius: 20,
        child: Padding(padding: const EdgeInsets.all(8), child: glyph),
      ),
    );
  }

  /// Sending the search takes focus out of the field, which leaves a remote
  /// nowhere to go, so on TV it moves to the next match button once there
  /// are matches.
  void _submit(String query) {
    widget.onSubmitted(query);
    if (!PlatformDetection.isTV) return;
    _awaitingResults = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_awaitingResults || widget.busy) return;
      if (widget.onNext != null) {
        _awaitingResults = false;
        _next.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors;
    final accent = widget.accent;
    final countLabel = widget.countLabel;
    return Material(
      color: colors.background,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _field,
                style: TextStyle(color: colors.foreground),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: AppLocalizations.of(context).readerSearchInDocument,
                  hintStyle: TextStyle(
                    color: colors.foreground.withValues(alpha: 0.5),
                  ),
                  prefixIcon: AdaptiveIcon(
                    Icons.search,
                    color: accent,
                    size: 20,
                  ),
                  border: const OutlineInputBorder(),
                ),
                onChanged: widget.onChanged,
                onSubmitted: _submit,
              ),
            ),
            if (widget.busy)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: accent,
                  ),
                ),
              )
            else if (countLabel != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  countLabel,
                  style: TextStyle(
                    color: colors.foreground.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
              ),
              _button(Icons.keyboard_arrow_up, widget.onPrevious),
              _button(
                Icons.keyboard_arrow_down,
                widget.onNext,
                focusNode: _next,
              ),
            ],
            _button(Icons.close, widget.onClose),
          ],
        ),
      ),
    );
  }
}
