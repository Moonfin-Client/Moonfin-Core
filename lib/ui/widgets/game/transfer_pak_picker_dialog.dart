import 'dart:async';

import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart';

import '../../../util/game_library.dart';
import '../../../util/game_transfer_pak.dart';
import '../../../util/platform_detection.dart';
import '../focus/focusable_button.dart';

/// Result returned by [TransferPakPickerDialog].
///
/// Distinct from `null` (dialog dismissed without changing the pairing),
/// [TransferPakPickerResult.unplugged] represents explicitly detaching the
/// Transfer Pak.
class TransferPakPickerResult {
  const TransferPakPickerResult(this.pairing);

  const TransferPakPickerResult.unplugged() : pairing = null;

  final TransferPakPairing? pairing;
}

/// Dialog for picking a Game Boy / Game Boy Color cartridge from the user's
/// library to insert into Player 1's N64 Transfer Pak.
class TransferPakPickerDialog extends StatefulWidget {
  const TransferPakPickerDialog({
    super.key,
    required this.gamesApi,
    required this.libraryId,
    required this.n64GameTitle,
    this.n64FileName = '',
    this.currentPairing,
    this.userId,
  });

  final GamesApi gamesApi;
  final String libraryId;
  final String n64GameTitle;
  final String n64FileName;
  final TransferPakPairing? currentPairing;
  final String? userId;

  @override
  State<TransferPakPickerDialog> createState() =>
      _TransferPakPickerDialogState();
}

class _TransferPakPickerDialogState extends State<TransferPakPickerDialog> {
  static const int _maxSaveProbes = 12;

  final TextEditingController _searchController = TextEditingController();
  bool _loading = true;
  String? _error;
  List<TransferPakCartridgeCandidate> _allCartridges = const [];
  List<TransferPakCartridgeCandidate> _compatibleCartridges = const [];
  bool _showAllCartridges = false;
  String _query = '';

  /// Per-game battery save presence for the current user (`null` = not probed yet).
  final Map<String, bool> _saveAvailability = <String, bool>{};
  final Set<String> _probingIds = <String>{};
  int _probeGeneration = 0;

  @override
  void initState() {
    super.initState();
    _loadCartridges();
  }

  @override
  void dispose() {
    _probeGeneration++;
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCartridges() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final all = await TransferPakStore.listCompatibleCartridgeCandidates(
        widget.gamesApi,
        widget.libraryId,
        n64Title: widget.n64GameTitle,
        n64FileName: widget.n64FileName,
        includeIncompatible: true,
      );
      if (!mounted) return;
      final compatible = all
          .where(
            (c) => isCompatibleTransferPakCartridge(
              n64Title: widget.n64GameTitle,
              n64FileName: widget.n64FileName,
              cartridgeTitle: c.game.title,
              cartridgeFileName: c.game.fileName,
            ),
          )
          .toList(growable: false);
      final currentId = widget.currentPairing?.gameId;
      final currentHidden =
          currentId != null &&
          all.any((c) => c.game.id == currentId) &&
          !compatible.any((c) => c.game.id == currentId);
      setState(() {
        _allCartridges = all;
        _compatibleCartridges = compatible;
        _showAllCartridges = currentHidden;
        _loading = false;
      });
      unawaited(_probeVisibleSaves());
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Could not load Game Boy games from your libraries.';
      });
    }
  }

  List<TransferPakCartridgeCandidate> get _activeCartridges =>
      _showAllCartridges ? _allCartridges : _compatibleCartridges;

  bool get _hasFilteredOutCartridges =>
      _allCartridges.length > _compatibleCartridges.length;

  List<TransferPakCartridgeCandidate> get _filteredCartridges {
    final base = _activeCartridges;
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return base;
    return base
        .where(
          (c) =>
              c.game.title.toLowerCase().contains(q) ||
              c.game.fileName.toLowerCase().contains(q) ||
              c.game.system.toLowerCase().contains(q),
        )
        .toList(growable: false);
  }

  void _toggleShowAll() {
    setState(() => _showAllCartridges = !_showAllCartridges);
    unawaited(_probeVisibleSaves());
  }

  Future<void> _probeVisibleSaves() async {
    final generation = ++_probeGeneration;
    final candidates = <String>[];
    final currentId = widget.currentPairing?.gameId;
    if (currentId != null &&
        currentId.isNotEmpty &&
        !_saveAvailability.containsKey(currentId)) {
      candidates.add(currentId);
    }
    for (final candidate in _filteredCartridges) {
      if (candidates.length >= _maxSaveProbes) break;
      final gameId = candidate.game.id;
      if (!_saveAvailability.containsKey(gameId) &&
          !candidates.contains(gameId)) {
        candidates.add(gameId);
      }
    }
    for (final gameId in candidates) {
      if (!mounted || generation != _probeGeneration) return;
      if (!_probingIds.add(gameId)) continue;
      final hasSave = await TransferPakStore.hasUserBatterySave(
        widget.gamesApi,
        gameId,
        userId: widget.userId,
      );
      _probingIds.remove(gameId);
      if (!mounted) return;
      setState(() {
        _saveAvailability[gameId] = hasSave;
      });
    }
  }

  void _onSearchChanged(String value) {
    setState(() => _query = value);
    unawaited(_probeVisibleSaves());
  }

  @override
  Widget build(BuildContext context) {
    final active = _activeCartridges;
    final filtered = _filteredCartridges;
    final currentId = widget.currentPairing?.gameId;
    final showSearch =
        !PlatformDetection.isTV &&
        !_loading &&
        _error == null &&
        (active.length > 6 || _query.isNotEmpty);
    final compatibilityHint = transferPakCompatibilityHint(
      n64Title: widget.n64GameTitle,
      n64FileName: widget.n64FileName,
    );
    final introText = compatibilityHint != null
        ? 'Choose a compatible cartridge ($compatibilityHint). Moonfin mounts your own synced in-game save and syncs any changes back on exit.'
        : 'Choose a Game Boy or Game Boy Color cartridge to link. Moonfin mounts your own synced in-game save and syncs any changes back on exit.';

    return AlertDialog(
      title: const Text('N64 Transfer Pak (Player 1)'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              introText,
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
            ),
            if (showSearch) ...[
              const SizedBox(height: 12),
              TextField(
                key: const ValueKey('transferPakSearch'),
                controller: _searchController,
                onChanged: _onSearchChanged,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Filter cartridges…',
                  hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                  prefixIcon: const Icon(Icons.search, size: 18, color: Colors.white54),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18, color: Colors.white54),
                          onPressed: () {
                            _searchController.clear();
                            _onSearchChanged('');
                          },
                        )
                      : null,
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.08),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_error != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _error!,
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FocusableButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      borderRadius: 8,
                      onPressed: _loadCartridges,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
            else
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 340),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _TransferPakOptionRow(
                          key: const ValueKey('transferPakNone'),
                          label: 'None (Unplugged)',
                          subtitle: 'Use standard Controller Pak setting',
                          selected: currentId == null,
                          onTap: () => Navigator.pop(
                            context,
                            const TransferPakPickerResult.unplugged(),
                          ),
                        ),
                        if (active.isEmpty)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
                            child: Text(
                              _allCartridges.isEmpty
                                  ? 'No Game Boy or Game Boy Color games were found in this library.'
                                  : compatibilityHint != null
                                  ? 'No compatible cartridges ($compatibilityHint) were found in this library.'
                                  : 'No compatible cartridges were found in this library.',
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 13,
                              ),
                            ),
                          )
                        else if (filtered.isEmpty)
                          const Padding(
                            padding: EdgeInsets.fromLTRB(8, 16, 8, 8),
                            child: Text(
                              'No cartridges match your filter.',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 13,
                              ),
                            ),
                          )
                        else
                          for (final candidate in filtered)
                            _TransferPakOptionRow(
                              key: ValueKey(
                                'transferPakCart_${candidate.game.id}',
                              ),
                              label: gameHeadlineTitle(
                                candidate.game.title,
                                candidate.game.fileName,
                              ),
                              subtitle: candidate.game.system,
                              hasSave: _saveAvailability[candidate.game.id],
                              selected: currentId == candidate.game.id,
                              onTap: () => Navigator.pop(
                                context,
                                TransferPakPickerResult(
                                  TransferPakPairing.fromSummary(
                                    candidate.libraryId,
                                    candidate.game,
                                  ),
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        if (!_loading && _error == null && _hasFilteredOutCartridges)
          TextButton(
            key: const ValueKey('transferPakToggleAll'),
            onPressed: _toggleShowAll,
            child: Text(
              _showAllCartridges ? 'Compatible only' : 'Show all GB games',
            ),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}

class _TransferPakOptionRow extends StatelessWidget {
  const _TransferPakOptionRow({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.hasSave,
  });

  final String label;
  final String? subtitle;
  final bool? hasSave;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FocusableButton(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      borderRadius: 8,
      semanticLabel: label,
      autoScroll: true,
      onPressed: onTap,
      child: Row(
        children: [
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected
                ? Theme.of(context).colorScheme.primary
                : Colors.white70,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                if (subtitle != null || hasSave != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Row(
                      children: [
                        if (subtitle != null && subtitle!.isNotEmpty)
                          Flexible(
                            child: Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        if (hasSave != null) ...[
                          if (subtitle != null && subtitle!.isNotEmpty)
                            const Text(
                              ' · ',
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: 12,
                              ),
                            ),
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(right: 5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: hasSave!
                                  ? const Color(0xFF7FE0B0)
                                  : const Color(0xFFFFC47A),
                            ),
                          ),
                          Text(
                            hasSave! ? 'Your save ready' : 'No in-game save yet',
                            style: TextStyle(
                              color: hasSave!
                                  ? const Color(0xFFA9F0CC)
                                  : Colors.white54,
                              fontSize: 11.5,
                              fontWeight: hasSave!
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
