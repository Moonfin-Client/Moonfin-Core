import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/repositories/user_repository.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/offline/connectivity_aware_media_server_client.dart';
import '../../../data/offline/offline_catalog.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../data/utils/merged_copies.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/signed_in_server_features.dart';
import '../../../util/server_url.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/home_refresh_helper.dart';
import '../../../util/item_watch_state.dart';
import '../../../util/platform_detection.dart';
import '../../../data/services/item_membership_service.dart';
import '../../navigation/destinations.dart';
import '../add_to_collection_dialog.dart';
import '../add_to_playlist_dialog.dart';
import '../remove_from_collection_dialog.dart';
import '../remove_from_playlist_dialog.dart';
import '../adaptive/adaptive_dialog.dart';
import '../change_artwork_dialog.dart';
import '../identify_dialog.dart';
import '../merged_copy_picker.dart';
import '../overlay_sheet.dart';

class ItemContextAction {
  final IconData icon;
  final String label;
  final Future<void> Function() onSelect;

  const ItemContextAction({
    required this.icon,
    required this.label,
    required this.onSelect,
  });
}

/// The collection a context menu was opened from, when there is one.
class CollectionRemovalContext {
  final String collectionName;
  final Future<void> Function(AggregatedItem item) remove;

  const CollectionRemovalContext({
    required this.collectionName,
    required this.remove,
  });
}

/// Item types the server exposes a `/Items/RemoteSearch/{type}` endpoint for.
/// Episodes and Seasons qualify because Identify redirects them to their
/// parent series. Anything else would just 404 with a raw error toast.
const _identifiableTypes = <String>{
  'Movie',
  'Series',
  'Season',
  'Episode',
  'BoxSet',
  'Person',
  'MusicAlbum',
  'MusicArtist',
  'Book',
  'Trailer',
  'MusicVideo',
};

bool canIdentifyItemType(String? type) => _identifiableTypes.contains(type);

/// Whether [item] is a downloaded video the server can stream instead.
bool canPlayFromServer(AggregatedItem item) =>
    const {'Movie', 'Episode', 'Video', 'MusicVideo'}.contains(item.type) &&
    GetIt.instance.isRegistered<OfflineCatalog>() &&
    GetIt.instance<OfflineCatalog>().byId(item.id) != null &&
    !shouldUseOfflineCatalog();

/// Plays [item] from its details page, which keeps the next episode lookup for
/// a series and the external player preference working the way the Play
/// button does.
Future<void> playOnDetails(
  BuildContext context,
  AggregatedItem item, {
  bool fromStart = false,
}) async {
  if (!context.mounted) return;
  await openPickedCopy(
    context,
    item,
    (copy) => context.push(
      Destinations.item(
        copy.id,
        serverId: copy.serverId,
        autoPlay: true,
        fromStart: fromStart,
      ),
    ),
  );
}

/// Plays [item] when a TV remote's Play button is pressed on its card, and
/// says whether it took the key. While music is loaded the press is left for
/// the player.
bool handlePlayKey(
  BuildContext context,
  AggregatedItem? item,
  KeyEvent event,
) {
  if (item == null ||
      !event.logicalKey.isPlayKey ||
      !event.isActionable ||
      !PlatformDetection.isTV ||
      !_playsFromCard(item) ||
      GetIt.instance<PlaybackManager>().queueService.currentItem != null) {
    return false;
  }
  if (event is KeyDownEvent) playOnDetails(context, item);
  return true;
}

bool _playsFromCard(AggregatedItem item) =>
    item.serverId != 'seerr' &&
    !item.id.startsWith('tmdb:') &&
    (isContextMediaType(item.type) ||
        item.type == 'Video' ||
        item.type == 'MusicVideo');

/// Takes [item] off the server's resume list and keeps its progress where the
/// server can do that (Emby), or clears the progress that keeps it there where
/// it can't. Audio always resets, because an audiobook library's Continue row
/// falls back to an IsResumable query that ignores Emby's flag. A failed
/// server call resets nothing. A watched item (a rewatch stopped part way)
/// keeps its watched state and play count: the only reset Jellyfin offers is
/// marking it unwatched, so the caller's hide on this device is all it gets.
Future<void> _hideFromResumeOrReset(
  ItemMutationRepository mutations,
  AggregatedItem item,
) async {
  if (!item.isAudioLike) {
    try {
      if (await mutations.hideFromResume(item.id)) return;
    } catch (_) {
      return;
    }
  }
  if (item.isPlayed) return;
  try {
    await mutations.setPlayed(item.id, isPlayed: false);
  } catch (_) {}
}

/// The types that get the play, watched, playlist and collection actions.
bool isContextMediaType(String? type) =>
    type == 'Movie' ||
    type == 'Episode' ||
    type == 'Series' ||
    type == 'Season' ||
    type == 'Audio' ||
    type == 'MusicAlbum' ||
    type == 'BoxSet';

/// Marks [item] watched or a favorite on every server that holds it and names
/// the servers that refused. A title only one server holds takes the usual
/// path and fails the way it always has.
Future<void> _changeEveryCopy(
  BuildContext context,
  AggregatedItem item, {
  bool? played,
  bool? favorite,
}) async {
  final copies = copiesOf(item);
  final factory = GetIt.instance<MediaServerClientFactory>();
  if (copies.length == 1) {
    final mutations = ItemMutationRepository(
      factory.clientForServerOrActive(item.serverId),
    );
    return played != null
        ? mutations.setPlayed(item.id, isPlayed: played)
        : mutations.setFavorite(item.id, isFavorite: favorite!);
  }
  // The shared user data is keyed by item id alone, and another server can
  // use a copy's id for a different title. So every server is asked directly
  // and only the card's own entry changes.
  final refused = <String>[];
  for (final copy in copies) {
    final api = factory.clientForServerOrActive(copy.serverId).userLibraryApi;
    try {
      await switch ((played, favorite)) {
        (true, _) => api.markPlayed(copy.id),
        (false, _) => api.unmarkPlayed(copy.id),
        (_, true) => api.markFavorite(copy.id),
        _ => api.unmarkFavorite(copy.id),
      };
    } catch (_) {
      refused.add(mergedServerName(copy.serverId));
    }
  }
  if (refused.length < copies.length) {
    userDataSync.publish(
      item.id,
      played != null
          ? {
              'Played': played,
              'PlayedPercentage': null,
              'PlaybackPositionTicks': 0,
            }
          : {'IsFavorite': favorite},
    );
  }
  if (refused.isEmpty || !context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        AppLocalizations.of(context).mergedCopiesNotChanged(refused.join(', ')),
      ),
    ),
  );
}

List<ItemContextAction> contextActionsFor(
  BuildContext context,
  AggregatedItem item, {
  VoidCallback? onChanged,
  VoidCallback? onStructuralChange,
  CollectionRemovalContext? collectionRemoval,
  bool isContinueWatchingOrNextUp = false,
  List<ItemPlaylistMembership>? playlistMemberships,
  List<ItemCollectionMembership>? collectionMemberships,
}) {
  final l10n = AppLocalizations.of(context);
  final mutations = GetIt.instance<ItemMutationRepository>();
  final client = GetIt.instance<MediaServerClient>();
  final currentUser = GetIt.instance<UserRepository>().currentUser;
  final isAdminUser = currentUser?.isAdministrator ?? false;
  final isSameServerItem = currentUser?.serverId == item.serverId;
  final requiresCollectionPermission =
      client.features.collectionsNeedPermission && isSameServerItem;
  final canManageCollections =
      !requiresCollectionPermission ||
      currentUser?.canManageCollections == true ||
      isAdminUser;
  // A server that hides Home cards itself (Silo) does it for this item's
  // server only. Read when a hide is picked, not for every menu.
  // Cards name their server by its address (Home rows, grids, detail pages)
  // or by the app's server id, so either counts. Home cards never match the
  // user's server id.
  HomeDismissalsApi? dismissals() {
    final ofThisServer = isStoredServer(
      item.serverId,
      serverId: currentUser?.serverId ?? '',
      baseUrl: client.baseUrl,
    );
    if (!ofThisServer) return null;
    final api = client.itemsApi;
    return api is HomeDismissalsApi ? api as HomeDismissalsApi : null;
  }
  final actions = <ItemContextAction>[];
  final type = item.type;

  final isMediaType = isContextMediaType(type);
  final isPlaylist = type == 'Playlist';

  if (isMediaType || isPlaylist) {
    final prefs = GetIt.instance<UserPreferences>();
    final defaultAction =
        prefs.get(UserPreferences.continueWatchingDefaultAction);
    final flipTopAction =
        isContinueWatchingOrNextUp &&
        defaultAction == ContinueWatchingDefaultAction.play;

    if (flipTopAction) {
      actions.add(ItemContextAction(
        icon: Icons.info_outline,
        label: l10n.goToDetailsScreen,
        onSelect: () async {
          if (!context.mounted) return;
          await openPickedCopy(
            context,
            item,
            (copy) => context.push(
              Destinations.itemOrPhoto(
                copy.id,
                serverId: copy.serverId,
                type: copy.type,
                channelId: copy.channelId,
              ),
            ),
          );
        },
      ));
    } else {
      // First so a remote lands on it with no extra presses.
      actions.add(ItemContextAction(
        icon: Icons.play_arrow,
        label: watchStateOf(item).hasProgress ? l10n.resume : l10n.play,
        onSelect: () => playOnDetails(context, item),
      ));
    }

    final hasProgress = isPlaylist
        ? watchStateOf(item).hasProgress
        : (item.playbackPositionTicks ?? 0) > 0;
    if (hasProgress) {
      actions.add(ItemContextAction(
        icon: Icons.restart_alt,
        label: l10n.restart,
        onSelect: () => playOnDetails(context, item, fromStart: true),
      ));
    }

    if (canPlayFromServer(item)) {
      actions.add(ItemContextAction(
        icon: Icons.cloud_outlined,
        label: l10n.playFromServer,
        onSelect: () async {
          if (!context.mounted) return;
          GetIt.instance<PlaybackManager>().streamFromServerOnce(item.id);
          context.push(
            Destinations.item(item.id, serverId: item.serverId, autoPlay: true),
          );
        },
      ));
    }

    ItemContextAction markPlayed(bool played) => ItemContextAction(
      icon: played ? Icons.visibility_outlined : Icons.visibility_off_outlined,
      label: played
          ? l10n.contextMenuMarkWatched
          : l10n.contextMenuMarkUnwatched,
      onSelect: () async {
        await _changeEveryCopy(context, item, played: played);
        onChanged?.call();
      },
    );
    // A rewatch stopped part way gets both, so it can be finished without
    // losing its watched state.
    if (!item.isPlayed || hasProgress) actions.add(markPlayed(true));
    if (item.isPlayed) actions.add(markPlayed(false));

    // A watched item with a resume point (a rewatch stopped part way) sits in
    // Continue Watching too, so it gets the hide as well.
    if (isMediaType && hasProgress) {
      actions.add(ItemContextAction(
        icon: Icons.visibility_off_outlined,
        label: l10n.contextMenuHideFromContinueWatching,
        onSelect: () async {
          // The server's own hide holds on every device and keeps the
          // resume point. This device's list is the fallback.
          final server = dismissals();
          if (await _hiddenByServer(
            () => server?.hideFromContinueWatching(item.rawData),
          )) {
            onChanged?.call();
            return;
          }
          final prefs = GetIt.instance<UserPreferences>();
          if (item.seriesId != null && item.seriesId!.isNotEmpty) {
            await prefs.hideFromContinueWatching(item.seriesId!);
          } else {
            await prefs.hideFromContinueWatching(item.id);
          }
          if (server == null) await _hideFromResumeOrReset(mutations, item);
          onChanged?.call();
        },
      ));
    }

    final isEpisode = type == 'Episode';
    final hasSeries = item.seriesId != null && item.seriesId!.isNotEmpty;
    if (isEpisode && hasSeries) {
      actions.add(ItemContextAction(
        icon: Icons.visibility_off_outlined,
        label: l10n.contextMenuHideFromNextUp,
        onSelect: () async {
          final server = dismissals();
          if (await _hiddenByServer(
            () => server?.hideFromNextUp(item.rawData),
          )) {
            onChanged?.call();
            return;
          }
          final prefs = GetIt.instance<UserPreferences>();
          await prefs.hideFromNextUp(item.seriesId!);
          await prefs.hideFromContinueWatching(item.seriesId!);
          if (server == null) await _hideFromResumeOrReset(mutations, item);
          onChanged?.call();
        },
      ));
    }

    if (itemServerSupports(item.serverId, (f) => f.supportsFavoriteFor(type))) {
      actions.add(ItemContextAction(
        icon: item.isFavorite ? Icons.favorite : Icons.favorite_border,
        label: item.isFavorite
            ? l10n.contextMenuRemoveFromFavorites
            : l10n.contextMenuAddToFavorites,
        onSelect: () async {
          await _changeEveryCopy(context, item, favorite: !item.isFavorite);
          onChanged?.call();
        },
      ));
    }

    if (isMediaType && canManageCollections) {
      actions.add(ItemContextAction(
        icon: Icons.collections_bookmark,
        label: l10n.contextMenuAddToCollection,
        onSelect: () async {
          if (!context.mounted) return;
          final added = await AddToCollectionDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          );
          if (added == true) {
            onChanged?.call();
          }
        },
      ));

      // Only for the collection whose page this menu was opened from. An item
      // can belong to several, and pulling it out of one the user isn't
      // looking at would be a surprise.
      if (collectionRemoval != null) {
        actions.add(ItemContextAction(
          icon: Icons.playlist_remove,
          label: l10n.contextMenuRemoveFromCollection,
          onSelect: () => _confirmAndRemoveFromCollection(
            context,
            item,
            collectionRemoval,
            onChanged: onChanged,
          ),
        ));
      } else if (collectionMemberships != null &&
          collectionMemberships.isNotEmpty) {
        actions.add(ItemContextAction(
          icon: Icons.playlist_remove,
          label: l10n.contextMenuRemoveFromCollection,
          onSelect: () async {
            if (!context.mounted) return;
            final removed = await RemoveFromCollectionDialog.show(
              context,
              item: item,
              collections: collectionMemberships,
              serverId: item.serverId,
            );
            if (removed == true) {
              onChanged?.call();
            }
          },
        ));
      }
    }

    // Not for an item from a server without playlists (Silo).
    if (isMediaType &&
        itemServerSupports(item.serverId, (f) => f.supportsPlaylists)) {
      actions.add(ItemContextAction(
        icon: Icons.playlist_add,
        label: l10n.addToPlaylist,
        onSelect: () async {
          if (!context.mounted) return;
          final added = await AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          );
          if (added == true) {
            onChanged?.call();
          }
        },
      ));

      if (playlistMemberships != null && playlistMemberships.isNotEmpty) {
        actions.add(ItemContextAction(
          icon: Icons.playlist_remove,
          label: l10n.removeFromPlaylist,
          onSelect: () async {
            if (!context.mounted) return;
            final removed = await RemoveFromPlaylistDialog.show(
              context,
              item: item,
              playlists: playlistMemberships,
              serverId: item.serverId,
            );
            if (removed == true) {
              onChanged?.call();
            }
          },
        ));
      }
    }

    if (isMediaType && isAdminUser) {
      actions.add(ItemContextAction(
        icon: Icons.refresh,
        label: l10n.adminRefreshMetadata,
        onSelect: () async {
          try {
            await mutations.refreshMetadata(item.id);
            refreshHomeRows(followUp: true);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.adminMetadataRefreshRequested)),
            );
            onChanged?.call();
          } on DioException catch (e) {
            final status = e.response?.statusCode;
            final data = e.response?.data;
            final serverMessage = data is String
                ? data
                : (data is Map<String, dynamic>
                      ? (data['message'] ?? data['Message'])?.toString()
                      : null);
            final fallback = switch (status) {
              401 => 'Unauthorized',
              403 => 'Forbidden',
              404 => 'Not found',
              _ => 'HTTP ${status ?? 'error'}',
            };
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  l10n.adminMetadataRefreshFailed(
                    (serverMessage != null && serverMessage.isNotEmpty)
                        ? serverMessage
                        : fallback,
                  ),
                ),
              ),
            );
          } catch (e) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  l10n.adminMetadataRefreshFailed(describeError(e, l10n)),
                ),
              ),
            );
          }
        },
      ));

      if (canIdentifyItemType(type)) {
        actions.add(ItemContextAction(
          icon: Icons.search_outlined,
          label: l10n.adminMetadataIdentify,
          onSelect: () async {
            if (!context.mounted) return;
            final isTVChild = item.type == 'Episode' || item.type == 'Season';
            final hasSeriesId =
                item.seriesId != null && item.seriesId!.isNotEmpty;
            final targetItemId =
                (isTVChild && hasSeriesId) ? item.seriesId! : item.id;
            final targetItemType =
                (isTVChild && hasSeriesId) ? 'Series' : item.type;
            final targetItemName = (isTVChild && hasSeriesId)
                ? (item.seriesName ?? item.name)
                : item.name;

            final identified = await IdentifyDialog.show(
              context,
              itemId: targetItemId,
              itemType: targetItemType,
              itemName: targetItemName,
              itemYear: isTVChild ? null : item.productionYear,
            );
            if (identified != null) {
              onChanged?.call();
            }
          },
        ));
      }
    }

  }

  if (isPlaylist) {
    actions.add(ItemContextAction(
      icon: Icons.edit_outlined,
      label: l10n.renamePlaylist,
      onSelect: () => _renamePlaylist(
        context,
        item,
        onChanged: onStructuralChange ?? onChanged,
      ),
    ));
  }

  final canChangeArtwork = (isMediaType ||
          isPlaylist ||
          type == 'Folder' ||
          type == 'CollectionFolder' ||
          type == 'UserView' ||
          type == 'Genre' ||
          type == 'MusicGenre' ||
          type == 'Studio' ||
          type == 'Network') &&
      isAdminUser;

  if (canChangeArtwork) {
    actions.add(ItemContextAction(
      icon: Icons.image_outlined,
      label: l10n.changeArtwork,
      onSelect: () async {
        if (!context.mounted) return;
        final changed = await ChangeArtworkDialog.show(
          context,
          item: item,
        );
        if (changed == true) {
          (isPlaylist ? (onStructuralChange ?? onChanged) : onChanged)?.call();
        }
      },
    ));
  }

  if (isPlaylist && (isAdminUser || item.canDelete)) {
    actions.add(ItemContextAction(
      icon: Icons.delete_outline,
      label: l10n.deletePlaylist,
      onSelect: () => _confirmAndDeletePlaylist(
        context,
        item,
        onChanged: onStructuralChange ?? onChanged,
      ),
    ));
  }

  if (type == 'Episode') {
    final onScreen = GoRouter.maybeOf(context)
        ?.routerDelegate
        .currentConfiguration
        .matches
        .lastOrNull
        ?.matchedLocation;
    for (final (id, icon, label) in [
      (item.seasonId, Icons.video_library_outlined, l10n.contextMenuGoToSeason),
      (item.seriesId, Icons.tv_outlined, l10n.contextMenuGoToSeries),
    ]) {
      if (id == null || id.isEmpty) continue;
      // Opened from an episode card on that very page, it would only stack a
      // second copy of it.
      if (onScreen == Destinations.item(id)) continue;
      actions.add(ItemContextAction(
        icon: icon,
        label: label,
        onSelect: () async {
          if (!context.mounted) return;
          context.push(Destinations.item(id, serverId: item.serverId));
        },
      ));
    }
  }

  return actions;
}

/// Asks first, then pulls [item] out of the collection the menu was opened
/// from. The item stays in the library, so the confirm stays plain rather
/// than destructive.
Future<void> _confirmAndRemoveFromCollection(
  BuildContext context,
  AggregatedItem item,
  CollectionRemovalContext removal, {
  required VoidCallback? onChanged,
}) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(
        l10n.contextMenuRemoveFromCollection,
        style: const TextStyle(color: Colors.white),
      ),
      content: Text(
        l10n.removeFromCollectionConfirm(item.name, removal.collectionName),
        style: const TextStyle(color: Colors.white70),
      ),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, false),
          focusRingColor: AppColorScheme.accent,
          child: Text(l10n.cancel),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, true),
          focusRingColor: AppColorScheme.accent,
          child: Text(
            l10n.remove,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  try {
    await removal.remove(item);
    onChanged?.call();
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${l10n.removeFromCollectionFailed}: ${describeError(e, l10n)}',
        ),
      ),
    );
  }
}

ItemsApi _itemsApiFor(String serverId) {
  if (GetIt.instance.isRegistered<MediaServerClientFactory>()) {
    return GetIt.instance<MediaServerClientFactory>()
        .clientForServerOrActive(serverId)
        .itemsApi;
  }
  return GetIt.instance<MediaServerClient>().itemsApi;
}

/// Prompts for a new playlist name using a Material [AlertDialog] (safe on
/// iOS/macOS, unlike [AlertDialog.adaptive] with Material inputs) and
/// [CustomTVTextField] on TV for D-pad navigation.
Future<String?> showRenamePlaylistDialog(
  BuildContext context,
  String currentName,
) {
  return showFocusRestoringDialog<String>(
    context: context,
    builder: (_) => _RenamePlaylistDialog(currentName: currentName),
  );
}

class _RenamePlaylistDialog extends StatefulWidget {
  final String currentName;

  const _RenamePlaylistDialog({required this.currentName});

  @override
  State<_RenamePlaylistDialog> createState() => _RenamePlaylistDialogState();
}

class _RenamePlaylistDialogState extends State<_RenamePlaylistDialog> {
  late final TextEditingController _controller;
  final FocusNode _fieldFocusNode = FocusNode();
  final FocusNode _saveFocusNode = FocusNode();
  final GlobalKey<CustomTVTextFieldState> _tvFieldKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _controller.dispose();
    _fieldFocusNode.dispose();
    _saveFocusNode.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, _controller.text.trim());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hintStyle = TextStyle(color: Colors.white.withValues(alpha: 0.45));
    ButtonStyle actionStyle(Color foreground) =>
        TextButton.styleFrom(foregroundColor: foreground).copyWith(
          side: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.focused)
                ? BorderSide(color: AppColorScheme.accent, width: 2)
                : BorderSide.none,
          ),
        );
    return AlertDialog(
      backgroundColor: const Color(0xFF171717),
      title: Text(
        l10n.renamePlaylist,
        style: const TextStyle(color: Colors.white),
      ),
      content: PlatformDetection.isTV
          ? Focus(
              focusNode: _fieldFocusNode,
              autofocus: true,
              onKeyEvent: (_, event) {
                if (!event.isActionable) return KeyEventResult.ignored;
                final key = event.logicalKey;
                if (key.isSelectKey) {
                  _tvFieldKey.currentState?.openKeyboard();
                  return KeyEventResult.handled;
                }
                if (key.isDownKey) {
                  _saveFocusNode.requestFocus();
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
              child: ListenableBuilder(
                listenable: _fieldFocusNode,
                builder: (_, _) => CustomTVTextField(
                  key: _tvFieldKey,
                  controller: _controller,
                  isFocused: _fieldFocusNode.hasFocus,
                  inputPurpose: InputPurpose.text,
                  keyboardType: KeyboardType.alphabetic,
                  keyboardStyle: GetIt.instance<UserPreferences>().get(
                    UserPreferences.keyboardStyle,
                  ),
                  hint: l10n.playlistName,
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.08),
                  hintStyle: hintStyle,
                  textStyle: const TextStyle(color: Colors.white),
                  popParentOnKeyboardClose: false,
                ),
              ),
            )
          : TextField(
              controller: _controller,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: l10n.playlistName,
                hintStyle: hintStyle,
              ),
              onSubmitted: (_) => _submit(),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: actionStyle(Colors.white.withValues(alpha: 0.8)),
          child: Text(l10n.cancel),
        ),
        TextButton(
          focusNode: _saveFocusNode,
          onPressed: _submit,
          style: actionStyle(AppColorScheme.accent),
          child: Text(
            l10n.save,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

const _destructiveRed = Color(0xFFD32F2F);
const _destructiveRedDim = Color(0xFFB71C1C);

String deleteFailureMessage(
  AppLocalizations l10n, {
  int? statusCode,
  String? detail,
  required bool isPlaylist,
}) {
  if (statusCode == 401 || statusCode == 403) {
    return l10n.requestErrorPermission;
  }
  if (detail == null || detail.isEmpty) {
    return isPlaylist ? l10n.failedToDeletePlaylist : l10n.failedToDeleteItem;
  }
  return l10n.failedToDeleteItemWithError(detail);
}

Future<bool> showDeleteConfirmationDialog(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(message, style: const TextStyle(color: Colors.white70)),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, false),
          focusRingColor: AppColorScheme.accent,
          child: Text(AppLocalizations.of(ctx).cancel),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, true),
          isDestructive: true,
          backgroundColor: _destructiveRedDim,
          focusedBackgroundColor: _destructiveRed,
          child: Text(
            AppLocalizations.of(ctx).delete,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
  return confirmed == true;
}

Future<void> _renamePlaylist(
  BuildContext context,
  AggregatedItem item, {
  required VoidCallback? onChanged,
}) async {
  final l10n = AppLocalizations.of(context);
  final newName = await showRenamePlaylistDialog(context, item.name);
  final trimmed = newName?.trim() ?? '';
  if (trimmed.isEmpty || trimmed == item.name || !context.mounted) return;

  try {
    await _itemsApiFor(item.serverId).renamePlaylist(item.id, trimmed);
    refreshHomeRows();
    if (!context.mounted) return;
    onChanged?.call();
  } on DioException catch (e) {
    if (!context.mounted) return;
    final status = e.response?.statusCode;
    final message = (status == 401 || status == 403)
        ? l10n.requestErrorPermission
        : describeError(e, l10n);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(describeError(e, l10n))),
    );
  }
}

Future<void> _confirmAndDeletePlaylist(
  BuildContext context,
  AggregatedItem item, {
  required VoidCallback? onChanged,
}) async {
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDeleteConfirmationDialog(
    context,
    title: l10n.deletePlaylist,
    message: l10n.deletePlaylistMessage,
  );
  if (!confirmed || !context.mounted) return;

  try {
    await _itemsApiFor(item.serverId).deletePlaylist(item.id);
    refreshHomeRows();
    if (!context.mounted) return;
    onChanged?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemDeleted)),
    );
  } on DioException catch (e) {
    if (!context.mounted) return;
    final message = deleteFailureMessage(
      l10n,
      statusCode: e.response?.statusCode,
      detail: e.response?.statusMessage ?? e.message,
      isPlaylist: true,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: _destructiveRed),
    );
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.failedToDeletePlaylist),
        backgroundColor: _destructiveRed,
      ),
    );
  }
}

/// Runs a server's own hide of a Home card ([HomeDismissalsApi]) and
/// reloads Home, whose rows the server now answers without the card.
/// False when the server has none ([hide] answers null) or it failed, so the
/// caller falls back to this device's list. On that fallback the item isn't
/// marked unwatched as it is on Jellyfin, because on a server with
/// dismissals that would also erase its watch history.
Future<bool> _hiddenByServer(Future<void>? Function() hide) async {
  try {
    final hiding = hide();
    if (hiding == null) return false;
    await hiding;
  } catch (_) {
    return false;
  }
  refreshHomeRows();
  return true;
}
