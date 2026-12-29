import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/item_membership_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/platform_detection.dart';
import 'overlay_sheet.dart';
import 'pick_list_dialog.dart';

class AddToPlaylistDialog extends StatefulWidget {
  final List<String> itemIds;
  final String? serverId;

  const AddToPlaylistDialog({super.key, required this.itemIds, this.serverId});

  static Future<bool?> show(
    BuildContext context, {
    required List<String> itemIds,
    String? serverId,
  }) {
    return showFocusRestoringDialog<bool>(
      context: context,
      builder: (_) => AddToPlaylistDialog(itemIds: itemIds, serverId: serverId),
    );
  }

  @override
  State<AddToPlaylistDialog> createState() => _AddToPlaylistDialogState();
}

class _AddToPlaylistDialogState extends State<AddToPlaylistDialog> {
  late final MediaServerClient _client;
  List<PickListEntry>? _playlists;
  final _nameController = TextEditingController();

  // A remote has no way out of a plain text field, so on TV the name field
  // owns its focus and passes it to the buttons on a press down.
  final _nameFocusNode = FocusNode();
  final _createFocusNode = FocusNode();
  final _tvNameKey = GlobalKey<CustomTVTextFieldState>();

  @override
  void initState() {
    super.initState();
    final factory = GetIt.instance<MediaServerClientFactory>();
    _client = widget.serverId != null
        ? (factory.getClientIfExists(widget.serverId!) ??
              GetIt.instance<MediaServerClient>())
        : GetIt.instance<MediaServerClient>();
    _loadPlaylists();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    _createFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadPlaylists() async {
    try {
      final data = await _client.itemsApi.getPlaylists();
      final items = (data['Items'] as List?) ?? [];
      if (mounted) {
        setState(() {
          _playlists = items.cast<Map<String, dynamic>>().map((raw) {
            return (
              id: raw['Id']?.toString() ?? '',
              name: raw['Name'] as String? ?? '',
            );
          }).toList();
        });
      }
    } catch (_) {
      if (mounted) setState(() => _playlists ??= []);
    }
  }

  Future<void> _addToPlaylist(String playlistId) async {
    try {
      await _client.itemsApi.addToPlaylist(playlistId, widget.itemIds);
      ItemMembershipService.instance.notifyItemAddedToPlaylist(
        widget.serverId ?? '',
        playlistId,
        widget.itemIds,
      );
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      _tellMayHaveChanged(playlistId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).playlistAddFailed),
          ),
        );
      }
    }
  }

  /// A long list goes out in several requests, and the ones before the one
  /// that failed did add theirs.
  void _tellMayHaveChanged(String playlistId) => ItemMembershipService.instance
      .notifyItemAddedToPlaylist(widget.serverId ?? '', playlistId, const []);

  Future<void> _createAndAdd() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    try {
      final result = await _client.itemsApi.createPlaylist(
        name: name,
        itemIds: widget.itemIds,
      );
      final plId = result['Id']?.toString();
      if (plId != null && plId.isNotEmpty) {
        ItemMembershipService.instance.notifyItemAddedToPlaylist(
          widget.serverId ?? '',
          plId,
          widget.itemIds,
        );
      }
      if (mounted) Navigator.pop(context, result.isNotEmpty);
    } catch (_) {
      _tellMayHaveChanged('');
      if (mounted) {
        // The playlist itself can be there, so it's offered to add to.
        unawaited(_loadPlaylists());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).playlistCreateFailed),
          ),
        );
      }
    }
  }

  void _showCreateNew() {
    _nameController.clear();
    showFocusRestoringDialog(
      context: context,
      useRootNavigator: false,
      builder: (ctx) {
        final insets = MediaQuery.of(ctx).viewInsets;
        final hint = AppLocalizations.of(ctx).playlistName;
        final fillColor = AppColorScheme.onSurface.withValues(alpha: 0.08);
        final hintStyle = TextStyle(
          color: AppColorScheme.onSurface.withValues(alpha: 0.4),
        );
        final keyboardStyle = GetIt.instance<UserPreferences>().get(
          UserPreferences.keyboardStyle,
        );
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ),
          child: AnimatedPadding(
            duration: const Duration(milliseconds: 150),
            padding: EdgeInsets.only(bottom: insets.bottom),
            child: SingleChildScrollView(
              child: Container(
                constraints: const BoxConstraints(minWidth: 320, maxWidth: 440),
                decoration: BoxDecoration(
                  color: AppColorScheme.surface.withValues(alpha: 0.9),
                  borderRadius: AppRadius.circular(20),
                  border: Border.fromBorderSide(
                    ThemeRegistry.active.borders.chipBorder,
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(ctx).playlistNew,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (PlatformDetection.isTV)
                      Focus(
                        focusNode: _nameFocusNode,
                        autofocus: true,
                        onKeyEvent: (_, event) {
                          if (!event.isActionable) {
                            return KeyEventResult.ignored;
                          }
                          final key = event.logicalKey;
                          if (key.isSelectKey) {
                            _tvNameKey.currentState?.openKeyboard();
                            return KeyEventResult.handled;
                          }
                          if (key.isDownKey) {
                            _createFocusNode.requestFocus();
                            return KeyEventResult.handled;
                          }
                          return KeyEventResult.ignored;
                        },
                        child: ListenableBuilder(
                          listenable: _nameFocusNode,
                          builder: (_, _) => CustomTVTextField(
                            key: _tvNameKey,
                            controller: _nameController,
                            isFocused: _nameFocusNode.hasFocus,
                            inputPurpose: InputPurpose.text,
                            keyboardType: KeyboardType.alphabetic,
                            keyboardStyle: keyboardStyle,
                            hint: hint,
                            filled: true,
                            fillColor: fillColor,
                            hintStyle: hintStyle,
                            textStyle: TextStyle(
                              color: AppColorScheme.onSurface,
                            ),
                            popParentOnKeyboardClose: false,
                          ),
                        ),
                      )
                    else
                      TextField(
                        controller: _nameController,
                        autofocus: true,
                        style: TextStyle(color: AppColorScheme.onSurface),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: hintStyle,
                          filled: true,
                          fillColor: fillColor,
                          border: OutlineInputBorder(
                            borderRadius: AppRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onSubmitted: (_) {
                          Navigator.pop(ctx);
                          _createAndAdd();
                        },
                      ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(
                            AppLocalizations.of(ctx).cancel,
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          focusNode: _createFocusNode,
                          onPressed: () {
                            Navigator.pop(ctx);
                            _createAndAdd();
                          },
                          child: Text(AppLocalizations.of(ctx).playlistCreate),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PickListDialog(
      title: l10n.addToPlaylist,
      createLabel: l10n.playlistCreateNew,
      onCreate: _showCreateNew,
      entries: _playlists,
      entryIcon: Icons.queue_music,
      emptyLabel: l10n.playlistNoneFound,
      onPick: _addToPlaylist,
    );
  }
}
