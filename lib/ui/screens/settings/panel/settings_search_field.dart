part of '../settings_side_panel.dart';

/// The search box at the top of the settings panel. Focusable as a clean
/// single controller stop: navigating onto it with D-pad/controller highlights
/// it without popping the soft keyboard; pressing Select/A or tapping opens
/// text entry, while D-pad Down enters the results/list and Left returns to
/// the category tabs.
class _SettingsSearchField extends StatefulWidget {
  const _SettingsSearchField({
    required this.controller,
    required this.focusNode,
    required this.tvFieldKey,
    required this.hint,
    required this.onClear,
    this.onMoveDown,
    this.onMoveBack,
  });

  static const double _radius = 28;

  final TextEditingController controller;
  final FocusNode focusNode;
  final GlobalKey<CustomTVTextFieldState> tvFieldKey;
  final String hint;
  final VoidCallback onClear;
  final VoidCallback? onMoveDown;
  final VoidCallback? onMoveBack;

  @override
  State<_SettingsSearchField> createState() => _SettingsSearchFieldState();
}

class _SettingsSearchFieldState extends State<_SettingsSearchField> {
  final FocusNode _textFocusNode = FocusNode(debugLabel: 'SettingsSearchText');
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _textFocusNode.addListener(_onTextFocusChanged);
    widget.focusNode.addListener(_onOuterFocusChanged);
  }

  @override
  void dispose() {
    _textFocusNode.removeListener(_onTextFocusChanged);
    widget.focusNode.removeListener(_onOuterFocusChanged);
    _textFocusNode.dispose();
    super.dispose();
  }

  void _onTextFocusChanged() {
    if (!_textFocusNode.hasFocus && _editing && mounted) {
      setState(() => _editing = false);
    }
  }

  void _onOuterFocusChanged() {
    if (!widget.focusNode.hasFocus && _editing && mounted) {
      setState(() => _editing = false);
    }
  }

  void _startEditing() {
    if (!_editing) {
      setState(() => _editing = true);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _textFocusNode.requestFocus();
    });
  }

  void _stopEditing() {
    if (_editing) {
      setState(() => _editing = false);
    }
    widget.focusNode.requestFocus();
  }

  KeyEventResult _onTvKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey.isBackKey) {
      if (widget.tvFieldKey.currentState?.isKeyboardVisible ?? false) {
        widget.tvFieldKey.currentState?.closeKeyboard();
        node.requestFocus();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isSelectKey) {
      if (!node.hasFocus) node.requestFocus();
      widget.tvFieldKey.currentState?.openKeyboard();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _onStandardOuterKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (_editing) {
      if (key.isDownKey) {
        _stopEditing();
        widget.onMoveDown?.call();
        return KeyEventResult.handled;
      }
      if (key.isBackKey) {
        _stopEditing();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isSelectKey) {
      _startEditing();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      widget.onMoveDown?.call();
      return KeyEventResult.handled;
    }
    final rtl = Directionality.of(context) == TextDirection.rtl;
    if (rtl ? key.isRightKey : key.isLeftKey) {
      widget.onMoveBack?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([widget.focusNode, _textFocusNode]),
      builder: (context, _) {
        final focused = widget.focusNode.hasFocus || _textFocusNode.hasFocus;
        final background = focused
            ? AppColorScheme.buttonFocused
            : AppColorScheme.surfaceVariant;
        final foreground = focused
            ? AppColorScheme.onButtonFocused
            : AppColorScheme.onSurface;
        final hintColor = foreground.withValues(alpha: 0.55);
        final iconColor = focused
            ? foreground
            : foreground.withValues(alpha: 0.7);

        if (!PlatformDetection.isTV) {
          return Focus(
            focusNode: widget.focusNode,
            onKeyEvent: _onStandardOuterKey,
            child: ListenableBuilder(
              listenable: widget.controller,
              builder: (context, _) => TextField(
                controller: widget.controller,
                focusNode: _textFocusNode,
                canRequestFocus: _editing,
                readOnly: !_editing,
                onTap: _startEditing,
                onSubmitted: (_) => _stopEditing(),
                textInputAction: TextInputAction.search,
                style: TextStyle(color: foreground, fontSize: 14),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: widget.hint,
                  hintStyle: TextStyle(color: hintColor, fontSize: 14),
                  filled: true,
                  fillColor: background,
                  border: _border,
                  enabledBorder: _border,
                  focusedBorder: _border,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  prefixIcon: Icon(Icons.search, color: iconColor, size: 20),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  suffixIcon: widget.controller.text.isEmpty
                      ? null
                      : Focus(
                          canRequestFocus: false,
                          skipTraversal: true,
                          child: IconButton(
                            icon: Icon(Icons.close, color: iconColor, size: 18),
                            onPressed: widget.onClear,
                          ),
                        ),
                ),
              ),
            ),
          );
        }

        final prefs = GetIt.instance<UserPreferences>();
        return Focus(
          focusNode: widget.focusNode,
          onKeyEvent: _onTvKey,
          child: CustomTVTextField(
            key: widget.tvFieldKey,
            controller: widget.controller,
            isFocused: focused,
            inputPurpose: InputPurpose.search,
            keyboardType: KeyboardType.alphabetic,
            keyboardStyle: prefs.get(UserPreferences.keyboardStyle),
            hint: widget.hint,
            prefixIcon: Icon(Icons.search, color: iconColor, size: 24),
            textStyle: TextStyle(color: foreground),
            hintStyle: TextStyle(color: hintColor),
            filled: true,
            fillColor: background,
            borderRadius: _SettingsSearchField._radius,
            borderColor: Colors.transparent,
            focusedBorderColor: Colors.transparent,
            borderWidth: 0,
            focusedBorderWidth: 0,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            popParentOnKeyboardClose: false,
            onVisibilityChanged: (visible) {
              if (!visible) widget.focusNode.requestFocus();
            },
          ),
        );
      },
    );
  }

  static const _border = OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(_SettingsSearchField._radius),
    ),
    borderSide: BorderSide.none,
  );
}
