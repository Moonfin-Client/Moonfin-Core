part of '../settings_side_panel.dart';

class _EditableStringPreferenceTile extends StatefulWidget {
  final Preference<String> preference;
  final String title;
  final IconData icon;
  final String hintText;
  final Future<String?> Function()? pickPath;
  final void Function(String)? onChanged;

  const _EditableStringPreferenceTile({
    required this.preference,
    required this.title,
    required this.icon,
    required this.hintText,
    this.pickPath,
    this.onChanged,
  });

  @override
  State<_EditableStringPreferenceTile> createState() =>
      _EditableStringPreferenceTileState();
}

class _EditableStringPreferenceTileState
    extends State<_EditableStringPreferenceTile> {
  late final PreferenceBinding<String> _binding;
  // Kept for the tile's life, since a closing dialog still draws its field
  // after showDialog returns.
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      widget.preference,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _binding.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _binding,
      builder: (_, value, _) => _TvSettingsListTile(
        leading: Icon(widget.icon),
        title: Text(widget.title),
        subtitle: Text(_displaySubtitle(context, value)),
        onTap: () => _showEditor(context, value),
      ),
    );
  }

  String _displaySubtitle(BuildContext context, String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return AppLocalizations.of(context).notSet;
    return trimmed;
  }

  Future<void> _showEditor(BuildContext context, String current) async {
    final l10n = AppLocalizations.of(context);
    final controller = _controller..text = current;
    final next = await showFocusRestoringDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(widget.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // A one-line field spends Down on its caret, so controllers and
            // remotes could never reach the buttons below it without this.
            Shortcuts(
              shortcuts: const {
                SingleActivator(LogicalKeyboardKey.arrowDown):
                    DirectionalFocusIntent(
                      TraversalDirection.down,
                      ignoreTextFields: false,
                    ),
              },
              child: TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(hintText: widget.hintText),
              ),
            ),
            if (widget.pickPath != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () async {
                    final picked = await widget.pickPath!();
                    if (picked != null) controller.text = picked;
                  },
                  icon: const Icon(Icons.folder_open),
                  label: Text(l10n.browse),
                ),
              ),
          ],
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (next == null) return;
    _binding.value = next;
    widget.onChanged?.call(next);
  }
}

class _DoubleSliderTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final PreferenceBinding<double> binding;
  final double min;
  final double max;

  const _DoubleSliderTile({
    required this.title,
    required this.icon,
    required this.binding,
    required this.min,
    required this.max,
  });

  @override
  State<_DoubleSliderTile> createState() => _DoubleSliderTileState();
}

class _DoubleSliderTileState extends State<_DoubleSliderTile> {
  late final FocusNode _outerFocusNode;
  late final FocusNode _sliderInternalNode;
  bool _outerFocused = false;

  double get _step {
    final s = (widget.max - widget.min) / 40;
    return s <= 0 ? 1 : s;
  }

  @override
  void initState() {
    super.initState();
    _outerFocusNode = FocusNode(
      debugLabel: 'DoubleSliderOuter_${widget.title}',
    );
    _sliderInternalNode = FocusNode(
      debugLabel: 'DoubleSliderInner_${widget.title}',
      canRequestFocus: false,
      skipTraversal: true,
    );
  }

  @override
  void dispose() {
    _outerFocusNode.dispose();
    _sliderInternalNode.dispose();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      return node.focusInDirection(TraversalDirection.up)
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      return node.focusInDirection(TraversalDirection.down)
          ? KeyEventResult.handled
          : KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final delta = key == LogicalKeyboardKey.arrowLeft ? -_step : _step;
      final current = widget.binding.value;
      final next = (current + delta).clamp(widget.min, widget.max);
      if (next != current) {
        widget.binding.value = next;
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) => SettingsPreviewReporter(
    describe: () => SettingsPreviewEntry(title: widget.title),
    child: _buildTile(context),
  );

  Widget _buildTile(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Focus(
        focusNode: _outerFocusNode,
        onKeyEvent: _onKeyEvent,
        onFocusChange: (focused) {
          if (focused) {
            ensureSettingsTileVisible(context);
          }
          if (_outerFocused != focused && mounted) {
            setState(() => _outerFocused = focused);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: _outerFocused
                ? AppColorScheme.onSurface
                : colorScheme.surfaceContainerLow,
            borderRadius: AppRadius.circular(12),
            border: Border.fromBorderSide(
              (_outerFocused
                      ? ThemeRegistry.active.borders.focusBorder
                      : ThemeRegistry.active.borders.cardBorder)
                  .copyWith(width: 1),
            ),
            boxShadow: _outerFocused
                ? ThemeRegistry.active.borders.focusGlow
                : null,
          ),
          child: ListTileTheme.merge(
            textColor: _outerFocused
                ? AppColors.black.withValues(alpha: 0.87)
                : AppColorScheme.onSurface,
            iconColor: _outerFocused
                ? AppColors.black.withValues(alpha: 0.54)
                : AppColorScheme.onSurface.withValues(alpha: 0.7),
            titleTextStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            subtitleTextStyle: const TextStyle(fontSize: 12),
            child: ValueListenableBuilder<double>(
              valueListenable: widget.binding,
              builder: (context, value, _) {
                final iconColor = _outerFocused
                    ? AppColors.black.withValues(alpha: 0.54)
                    : AppColorScheme.onSurface.withValues(alpha: 0.78);
                return ListTile(
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  leading: buildSettingsLeadingIconShell(
                    context,
                    icon: Icon(widget.icon),
                    focused: _outerFocused,
                    iconColor: iconColor,
                  ),
                  title: Text(widget.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(
                          context,
                        ).settingsMillisecondsValue(value.round()),
                        style: TextStyle(
                          color: _outerFocused
                              ? AppColors.black.withValues(alpha: 0.54)
                              : AppColorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                      AppUiIdiomResolver.isApple
                          ? CupertinoSlider(
                              value: value.clamp(widget.min, widget.max),
                              min: widget.min,
                              max: widget.max,
                              divisions: 40,
                              onChanged: (v) => widget.binding.value = v,
                            )
                          : Slider(
                              focusNode: _sliderInternalNode,
                              value: value.clamp(widget.min, widget.max),
                              min: widget.min,
                              max: widget.max,
                              divisions: 40,
                              onChanged: (v) => widget.binding.value = v,
                            ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _NavbarColorPickerTile extends StatefulWidget {
  final VoidCallback? onChanged;

  const _NavbarColorPickerTile({this.onChanged});

  @override
  State<_NavbarColorPickerTile> createState() => _NavbarColorPickerTileState();
}

class _NavbarColorPickerTileState extends State<_NavbarColorPickerTile> {
  static const _keys = OverlayColorPalette.keys;

  late final PreferenceBinding<String> _binding;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      UserPreferences.navbarColor,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  Color _swatchColor(String key) =>
      Color(OverlayColorPalette.pickerSwatches[key] ?? 0xFF6B7280);

  Color _swatchBorder(Color color) => color.computeLuminance() > 0.8
      ? AppColors.black.withValues(alpha: 0.38)
      : AppColorScheme.onSurface.withValues(alpha: 0.24);

  String _labelFor(String key, AppLocalizations l10n) =>
      OverlayColorPalette.labelFor(key, l10n);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<String>(
      valueListenable: _binding,
      builder: (context, value, _) {
        final normalized = OverlayColorPalette.normalizeKey(value);
        if (normalized != value) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || _binding.value == normalized) return;
            _binding.value = normalized;
            widget.onChanged?.call();
          });
        }

        return _TvSettingsListTile(
          previewKey: UserPreferences.navbarColor.key,
          leading: const Icon(Icons.palette),
          title: Text(l10n.navbarColor),
          subtitle: Text(_labelFor(normalized, l10n)),
          trailing: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: _swatchColor(normalized),
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                ThemeRegistry.active.borders.chipBorder.copyWith(
                  color: _swatchBorder(_swatchColor(normalized)),
                ),
              ),
            ),
          ),
          onTap: () => _showPicker(context, normalized),
        );
      },
    );
  }

  Future<void> _showPicker(BuildContext context, String current) async {
    final l10n = AppLocalizations.of(context);
    final preview = SettingsPreviewScope.maybeOf(context);
    final prefKey = UserPreferences.navbarColor.key;
    final result = await showSettingsPicker<String>(
      context,
      title: l10n.navbarColor,
      values: _keys,
      current: current,
      labelOf: (key) => _labelFor(key, l10n),
      leadingOf: (key) {
        final swatch = _swatchColor(key);
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: swatch,
            shape: BoxShape.circle,
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.chipBorder.copyWith(
                color: _swatchBorder(swatch),
              ),
            ),
          ),
        );
      },
      onTry: preview == null
          ? null
          : (key, _) => preview.tryValue(prefKey, key),
    );
    preview?.clearTry(prefKey);

    if (!mounted || result == null || result == _binding.value) return;
    _binding.value = result;
    widget.onChanged?.call();
  }
}

class _ShuffleContentTypePickerTile extends StatefulWidget {
  final VoidCallback? onChanged;

  const _ShuffleContentTypePickerTile({this.onChanged});

  @override
  State<_ShuffleContentTypePickerTile> createState() =>
      _ShuffleContentTypePickerTileState();
}

class _ShuffleContentTypePickerTileState
    extends State<_ShuffleContentTypePickerTile> {
  static const _values = ['movies', 'tvshows', 'both'];

  late final PreferenceBinding<String> _binding;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    _binding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      UserPreferences.shuffleContentType,
    );
  }

  @override
  void dispose() {
    _binding.dispose();
    super.dispose();
  }

  String _normalize(String key) => switch (shuffleTypeFromSetting(key)) {
    'movie' => 'movies',
    'show' => 'tvshows',
    _ => 'both',
  };

  String _label(String key, AppLocalizations l10n) => switch (_normalize(key)) {
    'movies' => l10n.movies,
    'tvshows' => l10n.tvShows,
    'both' => l10n.settingsBoth,
    _ => l10n.settingsBoth,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ValueListenableBuilder<String>(
      valueListenable: _binding,
      builder: (context, value, _) {
        final normalized = _normalize(value);
        if (normalized != value) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || _binding.value == normalized) return;
            _binding.value = normalized;
            widget.onChanged?.call();
          });
        }
        return _TvSettingsListTile(
          leading: const Icon(Icons.shuffle),
          title: Text(l10n.settingsShuffleContentTypeFilter),
          subtitle: Text(_label(normalized, l10n)),
          onTap: () => _showPicker(context, normalized),
        );
      },
    );
  }

  Future<void> _showPicker(BuildContext context, String current) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final l10n = AppLocalizations.of(context);
    try {
      final result = await showSettingsPicker<String>(
        context,
        title: l10n.settingsShuffleContentTypeFilter,
        values: _values,
        current: current,
        labelOf: (value) => _label(value, l10n),
      );

      if (!mounted || result == null || result == _binding.value) return;
      _binding.value = result;
      widget.onChanged?.call();
    } finally {
      _pickerOpen = false;
    }
  }
}

class _AppIconPickerTile extends StatefulWidget {
  const _AppIconPickerTile();

  @override
  State<_AppIconPickerTile> createState() => _AppIconPickerTileState();
}

class _AppIconPickerTileState extends State<_AppIconPickerTile> {
  AppIconVariant _current = AppIconVariant.classic;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    unawaited(
      AppIconService.current().then((current) {
        if (mounted) setState(() => _current = current);
      }),
    );
  }

  String _label(AppIconVariant variant, AppLocalizations l10n) =>
      switch (variant) {
        AppIconVariant.classic => l10n.appIconClassic,
        AppIconVariant.deepSea => l10n.appIconDeepSea,
        AppIconVariant.pearl => l10n.appIconPearl,
        AppIconVariant.aurora => l10n.appIconAurora,
        AppIconVariant.dusk => l10n.appIconDusk,
        AppIconVariant.ember => l10n.appIconEmber,
        AppIconVariant.lagoon => l10n.appIconLagoon,
        AppIconVariant.gilded => l10n.appIconGilded,
        AppIconVariant.neon => l10n.appIconNeon,
        AppIconVariant.graphite => l10n.appIconGraphite,
        AppIconVariant.blossom => l10n.appIconBlossom,
        AppIconVariant.starlight => l10n.appIconStarlight,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _TvSettingsListTile(
      leading: const Icon(Icons.apps),
      title: Text(l10n.appIcon),
      subtitle: Text(_label(_current, l10n)),
      onTap: () => unawaited(_showPicker(context)),
    );
  }

  Future<void> _showPicker(BuildContext context) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final l10n = AppLocalizations.of(context);
    try {
      final result = await showSettingsPicker<AppIconVariant>(
        context,
        title: l10n.appIcon,
        values: AppIconVariant.values,
        current: _current,
        labelOf: (variant) => _label(variant, l10n),
        leadingOf: (variant) => ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: Image.asset(variant.previewAsset, width: 40, height: 40),
        ),
      );
      if (result == null || result == _current) return;
      // Android closes the app when the launcher entry it was opened from is
      // disabled, so say so first.
      if (PlatformDetection.isAndroid) {
        if (!mounted) return;
        final confirmed = await showFocusRestoringDialog<bool>(
          context: this.context,
          builder: (dialogContext) => AlertDialog.adaptive(
            title: Text(l10n.appIcon),
            content: Text(l10n.appIconAndroidCloses),
            actions: [
              adaptiveDialogAction(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.cancel),
              ),
              adaptiveDialogAction(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.ok),
              ),
            ],
          ),
        );
        if (confirmed != true) return;
      }
      await AppIconService.set(result);
      if (mounted) setState(() => _current = result);
    } on PlatformException catch (e) {
      debugPrint('App icon change failed: $e');
    } finally {
      _pickerOpen = false;
    }
  }
}
