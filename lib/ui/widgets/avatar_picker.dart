import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/avatar_pack_service.dart';
import '../../data/services/profile_picture_service.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import '../theme/focus_foreground.dart';
import 'adaptive/adaptive_dialog.dart';
import 'adaptive/adaptive_segmented.dart';
import 'focus/focusable_wrapper.dart';
import 'overlay_sheet.dart';
import 'profile_carousel.dart';
import 'sliding_pill_tabs.dart';
import 'user_avatar_image.dart';

enum _Layout { dialog, tv, phone }

const _groups = ['people', 'animals'];

/// Opens Moonbase's avatar pack for the signed-in user: full screen on a TV,
/// a bottom sheet on a phone and a dialog elsewhere. [current] draws their
/// picture now. Answers true when they asked to upload a photo instead.
Future<bool> showAvatarPicker(
  BuildContext context, {
  required AvatarPackService avatars,
  required ProfilePictureService pictures,
  required UserImageUpload rules,
  required ProfileEntry current,
}) async {
  Widget picker(_Layout layout) => _AvatarPicker(
    layout: layout,
    avatars: avatars,
    pictures: pictures,
    rules: rules,
    current: current,
  );
  final bool? uploadPhoto;
  if (PlatformDetection.isTV) {
    uploadPhoto = await showFocusRestoringDialog<bool>(
      context: context,
      useSafeArea: false,
      builder: (_) => picker(_Layout.tv),
    );
  } else if (PlatformDetection.useMobileUi &&
      MediaQuery.sizeOf(context).shortestSide < 600) {
    uploadPhoto = await showFocusRestoringModalBottomSheet<bool>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => picker(_Layout.phone),
    );
  } else {
    uploadPhoto = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (_) => picker(_Layout.dialog),
    );
  }
  return uploadPhoto ?? false;
}

class _AvatarPicker extends StatefulWidget {
  const _AvatarPicker({
    required this.layout,
    required this.avatars,
    required this.pictures,
    required this.rules,
    required this.current,
  });

  final _Layout layout;
  final AvatarPackService avatars;
  final ProfilePictureService pictures;
  final UserImageUpload rules;
  final ProfileEntry current;

  @override
  State<_AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<_AvatarPicker> {
  AvatarPack? _pack;
  bool _loadFailed = false;
  int _tab = 0;

  // The chosen avatar, or on a TV the focused one. A notifier, so moving
  // focus redraws the previews and not the whole grid.
  final _picked = ValueNotifier<String?>(null);

  // Drawn as the picture now once it's saved.
  String? _applied;
  bool _saving = false;
  String? _status;
  bool _statusIsError = false;

  // A TV starts on the first avatar once the pack is in.
  final _firstTile = FocusNode(debugLabel: 'avatar_picker_first');

  bool get _tv => widget.layout == _Layout.tv;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _firstTile.dispose();
    _picked.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final pack = await widget.avatars.load();
      if (!mounted) return;
      setState(() => _pack = pack);
      if (_tv) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _firstTile.requestFocus();
        });
      }
    } catch (e) {
      ServerLog.network(
        "Couldn't load the avatar pack",
        level: ServerLogLevel.warning,
        error: e,
      );
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  Future<void> _apply(String id) async {
    final pack = _pack;
    if (pack == null || _saving) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _status = null;
    });
    try {
      await widget.avatars.apply(pack, id, widget.pictures, widget.rules);
      if (!mounted) return;
      setState(() {
        _applied = id;
        _status = l10n.avatarPickerUpdated;
        _statusIsError = false;
      });
    } catch (e) {
      ServerLog.network(
        'Avatar upload failed',
        level: ServerLogLevel.error,
        error: e,
      );
      if (!mounted) return;
      setState(() {
        _status = l10n.profilePictureFailed;
        _statusIsError = true;
      });
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String? _thumb(String? id) => id == null ? null : _pack?.thumbUrl(id);

  @override
  Widget build(BuildContext context) {
    // A pop in the middle of an upload would reload the account before the
    // new picture is in.
    return PopScope(
      canPop: !_saving,
      child: switch (widget.layout) {
        _Layout.dialog => _buildDialog(context),
        _Layout.tv => _buildTv(context),
        _Layout.phone => _buildPhone(context),
      },
    );
  }

  Widget _buildDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final caption = TextStyle(
      fontSize: 12,
      color: onSurface.withValues(alpha: 0.68),
    );
    return Dialog(
      backgroundColor: AppColorScheme.surface,
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 920),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _heading(context, titleSize: 26)),
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: l10n.close,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _pillTabs(context),
              const SizedBox(height: 20),
              Flexible(
                child: SizedBox(
                  height: 340,
                  child: _grid(context, columns: 8, spacing: 14),
                ),
              ),
              const SizedBox(height: 20),
              Divider(height: 1, color: onSurface.withValues(alpha: 0.08)),
              const SizedBox(height: 20),
              // A narrow window puts the buttons under the pictures.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 24,
                runSpacing: 16,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _now(56),
                          const SizedBox(height: 6),
                          Text(l10n.avatarPickerNow, style: caption),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _pickedCircle(56),
                          const SizedBox(height: 6),
                          Text(l10n.avatarPickerNew, style: caption),
                        ],
                      ),
                      const SizedBox(width: 20),
                      OutlinedButton.icon(
                        onPressed: _saving
                            ? null
                            : () => Navigator.of(context).pop(true),
                        icon: const Icon(Icons.upload),
                        label: Text(l10n.avatarPickerUploadPhoto),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(child: _statusLine(context)),
                      const SizedBox(width: 12),
                      adaptiveDialogAction(
                        onPressed: _saving
                            ? null
                            : () => Navigator.of(context).maybePop(),
                        child: Text(l10n.cancel),
                      ),
                      const SizedBox(width: 12),
                      _useButton(context, height: 44, radius: 8),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTv(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    return Material(
      // Some themes use a see-through background, and the account dialog
      // would show through it.
      color: AppColorScheme.background.withValues(alpha: 1),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(48, 40, 48, 32),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 260,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.avatarPickerTitle,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: onSurface,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _pickedCircle(160),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        _now(44),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.avatarPickerYourPicture,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: onSurface,
                                ),
                              ),
                              _statusLine(context),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    _keyHint(l10n.ok, l10n.avatarPickerUse),
                    const SizedBox(height: 8),
                    _keyHint(l10n.back, l10n.avatarPickerKeepCurrent),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _pillTabs(context),
                    const SizedBox(height: 20),
                    Expanded(child: _grid(context, columns: 6, spacing: 14)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhone(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      top: false,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.85,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _heading(context, titleSize: 20)),
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: l10n.close,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              adaptiveSegmented<int>(
                context: context,
                options: {
                  0: l10n.avatarPickerPeople,
                  1: l10n.avatarPickerAnimals,
                },
                selected: _tab,
                onChanged: (tab) => setState(() => _tab = tab),
              ),
              const SizedBox(height: 16),
              Expanded(child: _grid(context, columns: 4, spacing: 12)),
              Divider(
                height: 1,
                color: AppColorScheme.onSurface.withValues(alpha: 0.08),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _pickedCircle(44),
                  const SizedBox(width: 12),
                  Expanded(child: _statusLine(context)),
                  TextButton.icon(
                    onPressed: _saving
                        ? null
                        : () => Navigator.of(context).pop(true),
                    icon: const Icon(Icons.upload),
                    label: Text(l10n.avatarPickerUploadPhoto),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _useButton(context, height: 50, radius: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _useButton(
    BuildContext context, {
    required double height,
    required double radius,
  }) {
    // White text on the accent itself fails contrast, so the fill is the
    // accent darkened, about #007AA5 for Moonfin's own.
    final fill = Color.lerp(
      Theme.of(context).colorScheme.primary,
      Colors.black,
      0.26,
    )!;
    return ValueListenableBuilder(
      valueListenable: _picked,
      builder: (context, picked, label) => FilledButton(
        onPressed: picked == null || _saving ? null : () => _apply(picked),
        style: FilledButton.styleFrom(
          backgroundColor: fill,
          foregroundColor: readableOnFocusFill(fill),
          minimumSize: Size(0, height),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        child: label,
      ),
      child: Text(AppLocalizations.of(context).avatarPickerUse),
    );
  }

  Widget _heading(BuildContext context, {required double titleSize}) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.avatarPickerTitle,
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w700,
            color: onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.avatarPickerSubtitle,
          style: TextStyle(
            fontSize: titleSize > 20 ? 15 : 14,
            color: onSurface.withValues(alpha: 0.68),
          ),
        ),
      ],
    );
  }

  Widget _pillTabs(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SlidingPillTabs(
      labels: [l10n.avatarPickerPeople, l10n.avatarPickerAnimals],
      selectedIndex: _tab,
      onChanged: (tab) => setState(() => _tab = tab),
    );
  }

  Widget _grid(
    BuildContext context, {
    required int columns,
    required double spacing,
  }) {
    final pack = _pack;
    if (pack == null) {
      return Center(
        child: _loadFailed
            ? Text(
                AppLocalizations.of(context).failedToLoad,
                style: TextStyle(color: AppColorScheme.onSurface),
              )
            : const CircularProgressIndicator(),
      );
    }
    final shown = pack.inGroup(_groups[_tab]);
    return GridView.builder(
      key: ValueKey(_tab),
      // Room for the focus ring of the outer tiles.
      padding: const EdgeInsets.all(6),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
      ),
      itemCount: shown.length,
      itemBuilder: (context, i) {
        final id = shown[i].id;
        Widget tile(bool selected) => _AvatarTile(
          label: shown[i].label,
          url: pack.thumbUrl(id),
          selected: selected,
          focusNode: i == 0 ? _firstTile : null,
          onPressed: _tv ? () => _apply(id) : () => _picked.value = id,
          onFocused: _tv ? () => _picked.value = id : null,
        );
        // A TV applies the focused avatar on OK, so its tiles never show a
        // selection.
        if (_tv) return tile(false);
        return ValueListenableBuilder(
          valueListenable: _picked,
          builder: (_, picked, _) => tile(picked == id),
        );
      },
    );
  }

  Widget _pickedCircle(double size) => ValueListenableBuilder(
    valueListenable: _picked,
    builder: (context, picked, _) =>
        _circle(context, _thumb(picked), size, ring: true),
  );

  /// The picture now: the avatar just saved, or else the one the profile had.
  Widget _now(double size) {
    final applied = _applied;
    if (applied != null) return _circle(context, _thumb(applied), size);
    return SizedBox.square(
      dimension: size,
      child: ProfileAvatar(entry: widget.current, decodeSize: size),
    );
  }

  Widget _circle(
    BuildContext context,
    String? url,
    double size, {
    bool ring = false,
  }) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      width: size,
      height: size,
      // With nothing picked yet the ring's spread would fill the empty
      // circle with solid accent.
      decoration: ring && url != null
          ? BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: accent, spreadRadius: size >= 100 ? 3 : 2),
              ],
            )
          : null,
      child: _AvatarImage(url: url, decodeSize: size),
    );
  }

  Widget _statusLine(BuildContext context) {
    if (_saving) {
      return const Align(
        alignment: Alignment.centerLeft,
        widthFactor: 1,
        child: SizedBox.square(
          dimension: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    final status = _status;
    if (status == null) return const SizedBox.shrink();
    final color = _statusIsError
        ? Theme.of(context).colorScheme.error
        : AppColorScheme.onSurface.withValues(alpha: 0.85);
    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1,
      child: Semantics(
        liveRegion: true,
        child: DefaultTextStyle.merge(
          style: TextStyle(fontSize: _tv ? 12 : 14),
          child: ProfileStatusLine(
            status,
            icon: _statusIsError ? Icons.error_outline : Icons.check,
            color: color,
            // The phone row shares its width with Upload a photo.
            maxLines: 2,
          ),
        ),
      ),
    );
  }

  Widget _keyHint(String key, String label) {
    final onSurface = AppColorScheme.onSurface;
    return Row(
      children: [
        Container(
          constraints: const BoxConstraints(minWidth: 36),
          height: 22,
          padding: const EdgeInsets.symmetric(horizontal: 7),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: onSurface.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            key,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: onSurface,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: onSurface.withValues(alpha: 0.8),
            ),
          ),
        ),
      ],
    );
  }
}

/// One avatar of the grid: a button named by its screen reader label, with
/// no visible text.
class _AvatarTile extends StatelessWidget {
  const _AvatarTile({
    required this.label,
    required this.url,
    required this.selected,
    required this.onPressed,
    this.onFocused,
    this.focusNode,
  });

  final String label;
  final String url;
  final bool selected;
  final VoidCallback onPressed;
  final VoidCallback? onFocused;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: FocusableWrapper(
        focusNode: focusNode,
        onSelect: onPressed,
        onFocusChange: (focused) {
          if (focused) onFocused?.call();
        },
        borderRadius: 999,
        autoScroll: true,
        highlightOnHover: true,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? accent : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: _AvatarImage(url: url, decodeSize: 96),
              ),
            ),
            if (selected)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent,
                    border: Border.all(color: AppColorScheme.surface, width: 3),
                  ),
                  child: Icon(
                    Icons.check,
                    size: 13,
                    color:
                        ThemeData.estimateBrightnessForColor(accent) ==
                            Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AvatarImage extends StatelessWidget {
  const _AvatarImage({required this.url, required this.decodeSize});

  final String? url;
  final double decodeSize;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: UserAvatarImage(
        url: url,
        size: decodeSize,
        fallback: ColoredBox(
          color: AppColorScheme.onSurface.withValues(alpha: 0.08),
        ),
      ),
    );
  }
}
