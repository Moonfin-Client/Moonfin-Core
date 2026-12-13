import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'keyboard_controller.dart';

const MethodChannel _appleTvSystemChannel = MethodChannel(
  'moonfin/appletv_system',
);

/// Only the tvOS runner answers [_appleTvSystemChannel]. This reads the define
/// the app builds tvOS with, so the native path folds away everywhere else
/// rather than waiting on a call that can only fail.
const bool _hasAppleTvSystemChannel = bool.fromEnvironment('MOONFIN_TVOS');

enum TextFieldType {
  email,
  password,
  phone,
  number,
  name,
  username,
  url,
  other,
}

class CustomTVTextField extends StatefulWidget {
  static final ValueNotifier<bool> isKeyboardVisibleNotifier = ValueNotifier<bool>(false);

  /// Close handles for fields whose on-screen keyboard is open, most recent
  /// last, so a global back handler can dismiss the keyboard instead of
  /// popping the route out from under it.
  static final List<VoidCallback> _openKeyboardCloseHandles = <VoidCallback>[];

  static bool get hasOpenKeyboard => _openKeyboardCloseHandles.isNotEmpty;

  /// Closes the most recently opened on-screen keyboard.
  /// Returns false when none is open, so callers can fall through.
  static bool closeTopKeyboard() {
    if (_openKeyboardCloseHandles.isEmpty) return false;
    _openKeyboardCloseHandles.last();
    return true;
  }
  final TextEditingController controller;
  final bool isFocused;
  final String hint;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final InputDecoration? decoration;
  final double verticalContentPadding;
  final double horizontalContentPadding;
  final Widget? prefix;
  final Widget? prefixIcon;
  final Widget? suffix;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final double borderRadius;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double borderWidth;
  final double focusedBorderWidth;
  final ValueChanged<String>? onFieldSubmitted;
  final double? fontSize;
  final double? iconSize;
  final TextAlign textAlign;
  final TextAlignVertical? textAlignVertical;
  final ValueChanged<bool>? onVisibilityChanged;
  final bool filled;
  final Color? fillColor;
  final EdgeInsets? contentPadding;
  final KeyboardType keyboardType;
  final String? Function(String?)? validator;
  final bool isRequired;
  final TextFieldType textFieldType;
  final InputPurpose inputPurpose;
  final KeyboardSuggestionBuilder? suggestionsBuilder;
  final List<String> recentSuggestions;
  final KeyboardStyle keyboardStyle;
  final int maxLines;
  final bool popParentOnKeyboardClose;

  const CustomTVTextField({
    super.key,
    required this.controller,
    this.onVisibilityChanged,
    this.isFocused = false,
    this.hint = '',
    this.textStyle,
    this.hintStyle,
    this.decoration,
    this.verticalContentPadding = 0,
    this.horizontalContentPadding = 0,
    this.prefix,
    this.prefixIcon,
    this.suffix,
    this.suffixIcon,
    this.backgroundColor,
    this.borderRadius = 12,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth = 1.0,
    this.focusedBorderWidth = 2.5,
    this.onFieldSubmitted,
    this.fontSize,
    this.iconSize,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.filled = false,
    this.fillColor,
    this.contentPadding,
    this.keyboardType = KeyboardType.alphabetic,
    this.validator,
    this.isRequired = false,
    this.textFieldType = TextFieldType.other,
    this.inputPurpose = InputPurpose.text,
    this.suggestionsBuilder,
    this.recentSuggestions = const [],
    this.keyboardStyle = KeyboardStyle.docked,
    this.maxLines = 1,
    this.popParentOnKeyboardClose = true,
  });

  bool get obscureText => textFieldType == TextFieldType.password;

  @override
  State<CustomTVTextField> createState() => CustomTVTextFieldState();
}

class CustomTVTextFieldState extends State<CustomTVTextField>
    with TickerProviderStateMixin {
  late final AnimationController _blinkController;
  late final Animation<double> _blinkAnimation;
  late final KeyboardController _keyboardController;
  late final ScrollController _scrollController;
  final ValueNotifier<bool> _isOverlayOpen = ValueNotifier<bool>(false);
  final ValueNotifier<String?> _errorText = ValueNotifier<String?>(null);
  final FocusNode _keyboardFocusNode = FocusNode();
  final FocusNode _systemInputFocusNode = FocusNode();
  final GlobalKey _caretKey = GlobalKey(debugLabel: 'tvFieldCaret');
  FocusNode? _focusToRestoreAfterOverlay;
  BuildContext? _keyboardOverlayContext;

  bool _useSystemImeSession = false;
  bool _nativeSystemImePending = false;

  bool get _isSystemImeActive => _useSystemImeSession;

  bool get isKeyboardVisible =>
      _keyboardController.isVisible || _isSystemImeActive;

  bool _validateEmail(String value) {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(value);
  }

  String? _validateInternal(String? value) {
    final text = value?.trim() ?? '';

    if (widget.isRequired && text.isEmpty) {
      return 'This field is required';
    }

    if (text.isNotEmpty) {
      switch (widget.textFieldType) {
        case TextFieldType.email:
          if (!_validateEmail(text)) return 'Email is invalid';
          break;
        case TextFieldType.password:
          if (text.length < 6) return 'Minimum password length should be 6';
          break;
        case TextFieldType.phone:
        case TextFieldType.number:
          if (double.tryParse(text) == null) return 'Invalid number';
          break;
        case TextFieldType.url:
          if (!(Uri.tryParse(text)?.hasAbsolutePath ?? false)) {
            return 'Invalid URL';
          }
          break;
        case TextFieldType.username:
          if (text.contains(' ')) return 'Username should not contain space';
          break;
        default:
          break;
      }
    }

    if (widget.validator != null) {
      return widget.validator!(value);
    }
    return null;
  }

  String? validate() {
    final error = _validateInternal(widget.controller.text);
    _errorText.value = error;
    return error;
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _initController();
    _initAnimation();
    widget.controller.addListener(_onTextChanged);
    _systemInputFocusNode.addListener(_onSystemInputFocusChanged);
    _systemInputFocusNode.canRequestFocus = false;
    _systemInputFocusNode.onKeyEvent = _handleArmedFieldKey;
  }

  KeyEventResult _handleArmedFieldKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    final leavesField =
        _useSystemImeSession &&
        widget.maxLines == 1 &&
        (event is KeyDownEvent || event is KeyRepeatEvent) &&
        (key == LogicalKeyboardKey.arrowUp ||
            key == LogicalKeyboardKey.arrowDown);
    if (leavesField) _deactivateSystemIme();
    return KeyEventResult.ignored;
  }

  void _onTextChanged() {
    _scrollToCursor();
  }

  /// Keeps the caret in view, following it wherever it sits in the text
  /// rather than always chasing the end of the line.
  void _scrollToCursor() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;

      final caretRender = widget.maxLines == 1
          ? _caretKey.currentContext?.findRenderObject()
          : null;
      if (caretRender != null && caretRender.attached) {
        _scrollController.position.ensureVisible(
          caretRender,
          alignment: 0.5,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
        );
        return;
      }

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
      );
    });
  }

  void _initController() {
    _keyboardController = KeyboardController()..style = widget.keyboardStyle;
    _keyboardController.setText(widget.controller.text);
    _keyboardController.onTextChanged = (text) => widget.controller.text = text;
    _keyboardController.onKeyboardClosed = (shouldPop) {
      if (shouldPop) {
        widget.onFieldSubmitted?.call(widget.controller.text);
      }
      if (widget.popParentOnKeyboardClose &&
          shouldPop &&
          Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      _notifyVisibilityChanged();
    };
    _keyboardController.onRequestSystemKeyboard = switchToSystemKeyboard;
    _keyboardController.addListener(_onKeyboardStateChanged);
  }

  void _initAnimation() {
    _blinkController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _blinkAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_blinkController);
    if (widget.isFocused) _blinkController.repeat(reverse: true);
  }

  void _onKeyboardStateChanged() {
    // A caret move on its own changes no text, but the view still needs
    // to follow it.
    _scrollToCursor();
    if (!_keyboardController.isVisible && _isOverlayOpen.value) {
      _isOverlayOpen.value = false;
      if (widget.popParentOnKeyboardClose &&
          mounted &&
          Navigator.canPop(context)) {
        Navigator.pop(context);
      } else {
        _dismissKeyboardOverlay();
      }
    }
    if (mounted) {
      setState(() {});
    }
    _notifyVisibilityChanged();
  }

  void _dismissKeyboardOverlay() {
    final overlayContext = _keyboardOverlayContext;
    _keyboardOverlayContext = null;
    if (overlayContext != null &&
        overlayContext.mounted &&
        Navigator.canPop(overlayContext)) {
      Navigator.pop(overlayContext);
    }
  }

  void _onSystemInputFocusChanged() {
    if (!_systemInputFocusNode.hasFocus && _useSystemImeSession) {
      _deactivateSystemIme();
    }
    _notifyVisibilityChanged();
  }

  void _notifyVisibilityChanged() {
    final visible = isKeyboardVisible;
    CustomTVTextField.isKeyboardVisibleNotifier.value = visible;
    _syncCloseHandle(visible);
    widget.onVisibilityChanged?.call(visible);
  }

  void _closeHandle() {
    if (_keyboardController.dismissPopup?.call() ?? false) return;
    closeKeyboard(submit: false);
  }

  /// Removes first so repeated visibility notifications can't stack duplicate
  /// handles for the same field.
  void _syncCloseHandle(bool visible) {
    CustomTVTextField._openKeyboardCloseHandles.remove(_closeHandle);
    if (visible) {
      CustomTVTextField._openKeyboardCloseHandles.add(_closeHandle);
    }
  }

  @override
  void didUpdateWidget(CustomTVTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFocused != oldWidget.isFocused) {
      if (widget.isFocused) {
        _blinkController.repeat(reverse: true);
        _scrollToCursor();
      } else {
        _blinkController.stop();
      }
    }

    if (widget.keyboardStyle != oldWidget.keyboardStyle) {
      _keyboardController.style = widget.keyboardStyle;
      if (oldWidget.keyboardStyle == KeyboardStyle.native) {
        _deactivateSystemIme();
      }
    }
  }

  void toggleKeyboard() =>
      _keyboardController.isVisible ? closeKeyboard() : openKeyboard();

  void openKeyboard() {
    if (_keyboardController.style == KeyboardStyle.native) {
      _activateSystemIme();
      return;
    }

    if (!_isOverlayOpen.value) {
      if (widget.popParentOnKeyboardClose) {
        // Normal case: restore the previously-focused node after the keyboard closes.
        final previousFocus = FocusManager.instance.primaryFocus;
        _focusToRestoreAfterOverlay =
            identical(previousFocus, _keyboardFocusNode) ? null : previousFocus;
      } else {
        // Keyboard is inside a parent dialog that manages its own focus.
        // Do NOT capture primaryFocus here — it may not have updated yet
        // (Flutter schedules focus changes for the next frame, but openKeyboard()
        // runs on the event queue before that frame fires). Setting null prevents
        // whenComplete() from overriding the parent's own requestFocus() call.
        _focusToRestoreAfterOverlay = null;
      }
    }

    _keyboardController.setText(widget.controller.text);
    _keyboardController.show();
    _keyboardFocusNode.requestFocus();
    Scrollable.ensureVisible(
      context,
      alignment: 0.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
    if (!_isOverlayOpen.value) _showKeyboardOverlay();
  }

  void closeKeyboard({bool submit = true}) {
    if (_keyboardController.isVisible) {
      _keyboardController.hide(submit);
      return;
    }
    _deactivateSystemIme();
  }

  void switchToSystemKeyboard() {
    _activateSystemIme();
  }

  void _activateSystemIme() {
    if (_keyboardController.isVisible) {
      _keyboardController.hide(false);
    }

    _systemInputFocusNode.canRequestFocus = true;

    if (!_useSystemImeSession) {
      setState(() {
        _useSystemImeSession = true;
      });
    }

    unawaited(_requestSystemInputFocus());
    _notifyVisibilityChanged();
  }

  void _deactivateSystemIme() {
    if (!_useSystemImeSession) return;

    final inputHeldFocus = _systemInputFocusNode.hasFocus;
    final nativeSystemImePending = _nativeSystemImePending;
    _nativeSystemImePending = false;

    setState(() {
      _useSystemImeSession = false;
    });
    _notifyVisibilityChanged();

    if (nativeSystemImePending) unawaited(_hideNativeSystemIme());

    _systemInputFocusNode.unfocus();
    _systemInputFocusNode.canRequestFocus = false;

    if (!inputHeldFocus) return;
    try {
      final parentFocus = Focus.of(context);
      if (parentFocus.canRequestFocus) {
        parentFocus.requestFocus();
      }
    } catch (_) {}
  }

  /// Takes the runner's keyboard down. A runner with no field to take down
  /// leaves this in the state it asks for, and a teardown path is the wrong
  /// place to raise that.
  Future<void> _hideNativeSystemIme() async {
    try {
      await _appleTvSystemChannel.invokeMethod<void>('hideTextInput');
    } catch (_) {}
  }

  Future<void> _requestSystemInputFocus() async {
    if (!_hasAppleTvSystemChannel) {
      _requestFlutterSystemInputFocus();
      return;
    }
    if (_nativeSystemImePending) return;
    _nativeSystemImePending = true;
    try {
      final value = await _appleTvSystemChannel
          .invokeMethod<String>('showTextInput', <String, Object>{
            'text': widget.controller.text,
            'hint': widget.hint,
            'purpose': widget.inputPurpose.name,
            'obscureText': widget.obscureText,
          });
      if (!mounted || !_useSystemImeSession || !_nativeSystemImePending) return;

      _nativeSystemImePending = false;
      if (value == null) return;
      widget.controller.text = value;
      _submitSystemIme(value);
      return;
    } on MissingPluginException {
      // The runner has no native field, so fall back to the Flutter path.
    } on PlatformException {
      // The native field could not be presented, so fall back as well.
    }

    if (!mounted || !_useSystemImeSession || !_nativeSystemImePending) return;
    _nativeSystemImePending = false;
    _requestFlutterSystemInputFocus();
  }

  void _requestFlutterSystemInputFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_useSystemImeSession) return;
      _systemInputFocusNode.requestFocus();
      SystemChannels.textInput.invokeMethod<void>('TextInput.show');
      Scrollable.ensureVisible(
        context,
        alignment: 0.0,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_useSystemImeSession) return;
        if (!_systemInputFocusNode.hasFocus) {
          _systemInputFocusNode.requestFocus();
        }
        SystemChannels.textInput.invokeMethod<void>('TextInput.show');
        Future.delayed(const Duration(milliseconds: 48), () {
          if (!mounted || !_useSystemImeSession) return;
          if (!_systemInputFocusNode.hasFocus) {
            _systemInputFocusNode.requestFocus();
          }
          SystemChannels.textInput.invokeMethod<void>('TextInput.show');
        });
      });
    });
  }

  void _submitSystemIme(String value) {
    if (!_useSystemImeSession) return;
    _deactivateSystemIme();
    widget.onFieldSubmitted?.call(value);
  }

  TextInputType _systemKeyboardType() {
    return switch (widget.inputPurpose) {
      InputPurpose.url => TextInputType.url,
      InputPurpose.email => TextInputType.emailAddress,
      InputPurpose.numeric => TextInputType.number,
      _ => TextInputType.text,
    };
  }

  void _showKeyboardOverlay() {
    if (_isOverlayOpen.value) return;
    _isOverlayOpen.value = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.01),
      builder: (dialogContext) {
        _keyboardOverlayContext = dialogContext;
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: CustomKeyboard(
            keyboardController: _keyboardController,
            focusNode: _keyboardFocusNode,
            keyboardType: widget.keyboardType,
            inputPurpose: widget.inputPurpose,
            suggestionsBuilder: widget.suggestionsBuilder,
            recentSuggestions: widget.recentSuggestions,
            obscureText: widget.obscureText,
          ),
        );
      },
    ).whenComplete(() {
      _keyboardOverlayContext = null;
      if (!mounted) return;
      _isOverlayOpen.value = false;
      if (_keyboardController.isVisible) {
        _keyboardController.hide(false);
      }

      final focusToRestore = _focusToRestoreAfterOverlay;
      _focusToRestoreAfterOverlay = null;
      if (focusToRestore != null &&
          focusToRestore.canRequestFocus &&
          focusToRestore.context != null) {
        focusToRestore.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    if (_nativeSystemImePending) {
      _nativeSystemImePending = false;
      unawaited(_hideNativeSystemIme());
    }
    if (isKeyboardVisible) {
      CustomTVTextField.isKeyboardVisibleNotifier.value = false;
    }
    // Unconditional, because a stale handle would close a disposed field and
    // swallow every later back press.
    CustomTVTextField._openKeyboardCloseHandles.remove(_closeHandle);
    widget.controller.removeListener(_onTextChanged);
    _systemInputFocusNode.removeListener(_onSystemInputFocusChanged);
    _keyboardController.removeListener(_onKeyboardStateChanged);
    _keyboardController.dispose();
    _scrollController.dispose();
    _isOverlayOpen.dispose();
    _errorText.dispose();
    _blinkController.dispose();
    _keyboardFocusNode.dispose();
    _systemInputFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (_) => validate(),
      builder: (FormFieldState<String> state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: _isSystemImeActive
                  ? _requestSystemInputFocus
                  : openKeyboard,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ExcludeFocus(
                      excluding: !_isSystemImeActive,
                      child: IgnorePointer(
                        ignoring: !_isSystemImeActive,
                        child: Opacity(
                          opacity: _isSystemImeActive ? 0.01 : 0.0,
                          child: TextField(
                            controller: widget.controller,
                            focusNode: _systemInputFocusNode,
                            readOnly: !_isSystemImeActive,
                            showCursor: _isSystemImeActive,
                            keyboardType: _systemKeyboardType(),
                            textInputAction: TextInputAction.done,
                            obscureText: widget.obscureText,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onSubmitted: _submitSystemIme,
                          ),
                        ),
                      ),
                    ),
                  ),
                  ValueListenableBuilder<String?>(
                    valueListenable: _errorText,
                    builder: (context, error, _) => _FieldDisplay(
                      widget: widget,
                      hasFocus:
                          widget.isFocused ||
                          _keyboardController.isVisible ||
                          _isSystemImeActive,
                      showCursor: _keyboardController.isVisible || _isSystemImeActive,
                      cursorIndex: _keyboardController.isVisible
                          ? _keyboardController.cursor
                          : null,
                      caretKey: _caretKey,
                      blinkAnimation: _blinkAnimation,
                      hasError: error != null,
                      scrollController: _scrollController,
                    ),
                  ),
                ],
              ),
            ),
            ValueListenableBuilder<String?>(
              valueListenable: _errorText,
              builder: (context, error, _) {
                if (error == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6, left: 4),
                  child: Text(
                    error,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _FieldDisplay extends StatelessWidget {
  final CustomTVTextField widget;
  final bool hasFocus;
  final bool showCursor;

  /// Caret position in code units, or null to sit at the end of the text.
  final int? cursorIndex;
  final GlobalKey caretKey;
  final Animation<double> blinkAnimation;
  final bool hasError;
  final ScrollController scrollController;

  const _FieldDisplay({
    required this.widget,
    required this.hasFocus,
    required this.showCursor,
    required this.cursorIndex,
    required this.caretKey,
    required this.blinkAnimation,
    required this.scrollController,
    this.hasError = false,
  });

  BoxDecoration _buildDecoration(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = hasError
        ? Colors.redAccent
        : (widget.borderColor ?? theme.canvasColor);
    final focusedColor = hasFocus
        ? (widget.focusedBorderColor ?? (hasError ? Colors.redAccent : Colors.white))
        : borderColor;

    return BoxDecoration(
      color: widget.fillColor ?? widget.backgroundColor,
      borderRadius: BorderRadius.circular(widget.borderRadius),
      border: Border.all(
        color: focusedColor,
        width: hasFocus ? widget.focusedBorderWidth : widget.borderWidth,
      ),
    );
  }

  EdgeInsets _getPadding() =>
      widget.contentPadding ??
      EdgeInsets.symmetric(
        vertical: widget.verticalContentPadding > 0
            ? widget.verticalContentPadding
            : 16,
        horizontal: widget.horizontalContentPadding > 0
            ? widget.horizontalContentPadding
            : 16,
      );

  String _maskText(String raw) => '\u2022' * raw.length;

  @override
  Widget build(BuildContext context) {
    final fontSize = widget.fontSize ?? 16;
    final iconSize = widget.iconSize ?? 18;
    final textStyle =
        widget.textStyle ?? TextStyle(fontSize: fontSize, color: Colors.white);
    final hintStyle = widget.hintStyle ?? const TextStyle(color: Colors.grey);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: _buildDecoration(context),
      padding: _getPadding(),
      child: Row(
        crossAxisAlignment: widget.maxLines > 1
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          if (widget.prefixIcon != null) ...[
            IconTheme(
              data: IconThemeData(size: iconSize),
              child: widget.prefixIcon!,
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: widget.controller,
              builder: (context, value, _) {
                final isEmpty = value.text.isEmpty;

                final cursorSpan = WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Visibility(
                    visible: showCursor,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: _Cursor(
                      key: caretKey,
                      animation: blinkAnimation,
                      height: fontSize * 1.1,
                    ),
                  ),
                );

                // The caret splits the text at the editing position, so
                // characters land and delete where the user put it.
                final splitAt = (cursorIndex ?? value.text.length).clamp(
                  0,
                  value.text.length,
                );
                final beforeRaw = value.text.substring(0, splitAt);
                final afterRaw = value.text.substring(splitAt);
                final before = widget.obscureText
                    ? _maskText(beforeRaw)
                    : beforeRaw;
                final after = widget.obscureText
                    ? _maskText(afterRaw)
                    : afterRaw;

                final textSpan = TextSpan(
                  children: [
                    // The hint looks typed with the cursor after it, so it
                    // gives way while the keyboard is open. The zero-width
                    // space holds the line height so the field doesn't shrink.
                    if (isEmpty && !showCursor)
                      TextSpan(text: widget.hint, style: hintStyle)
                    else if (isEmpty)
                      TextSpan(text: '\u200B', style: textStyle)
                    else if (before.isNotEmpty)
                      TextSpan(text: before, style: textStyle),
                    cursorSpan,
                    if (after.isNotEmpty)
                      TextSpan(text: after, style: textStyle),
                  ],
                );

                if (widget.maxLines > 1) {
                  return Text.rich(
                    textSpan,
                    textAlign: widget.textAlign,
                    maxLines: widget.maxLines,
                    overflow: TextOverflow.visible,
                  );
                }

                return SingleChildScrollView(
                  controller: scrollController,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24),
                    child: Text.rich(textSpan, maxLines: 1, softWrap: false),
                  ),
                );
              },
            ),
          ),
          if (widget.suffixIcon != null) ...[
            const SizedBox(width: 8),
            IconTheme(
              data: IconThemeData(size: iconSize),
              child: widget.suffixIcon!,
            ),
          ],
        ],
      ),
    );
  }
}

class _Cursor extends StatelessWidget {
  final Animation<double> animation;
  final double height;

  const _Cursor({super.key, required this.animation, required this.height});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) => Opacity(
        opacity: animation.value,
        child: Container(
          width: 2,
          height: height,
          margin: const EdgeInsets.only(left: 2),
          color: Colors.white,
        ),
      ),
    );
  }
}
