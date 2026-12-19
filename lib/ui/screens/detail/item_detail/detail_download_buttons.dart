part of '../item_detail_screen.dart';

class _DownloadButton extends StatefulWidget {
  final AggregatedItem item;

  /// Reads the track the Audio button shows when Download is pressed, since a
  /// transcode keeps only that one.
  final int? Function()? resolveAudioStreamIndex;
  final ItemDetailViewModel viewModel;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DownloadButton({
    required this.item,
    this.resolveAudioStreamIndex,
    required this.viewModel,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  static void showDownloadOptions(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    int? audioStreamIndex,
  }) => _DownloadButtonState._showDownloadOptionsFor(
    context,
    item,
    service,
    audioStreamIndex: audioStreamIndex,
  );

  @override
  State<_DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<_DownloadButton> {
  bool _isOffline = false;
  DownloadService? _downloadService;

  static String _originalQualitySubtitle(
    BuildContext context,
    AggregatedItem item, {
    required bool isMulti,
    List<AggregatedItem> batchItems = const [],
  }) {
    final l10n = AppLocalizations.of(context);
    if (isMulti) {
      final sizeLabel = _batchSizeLabel(
        context,
        batchItems,
        sourceSizeBytes,
        l10n.downloadSizeTotal,
      );
      return sizeLabel == null
          ? l10n.originalFilesNoReencoding
          : '$sizeLabel • ${l10n.originalFilesNoReencoding}';
    }

    final mediaSource = item.mediaSources.isNotEmpty
        ? item.mediaSources.first
        : null;
    final sizeBytes = sourceSizeBytes(item);
    final container = (mediaSource?['Container'] as String?)?.toUpperCase();
    final videoCodec = item.videoCodec?.toUpperCase();
    final audioCodec = item.audioCodec?.toUpperCase();

    final details = <String>[];
    if (sizeBytes > 0) {
      details.add(formatBytes(sizeBytes));
    }
    if (container != null && container.isNotEmpty) {
      details.add(container);
    }
    if (videoCodec != null && audioCodec != null) {
      details.add('$videoCodec/$audioCodec');
    } else if (videoCodec != null) {
      details.add(videoCodec);
    } else if (audioCodec != null) {
      details.add(audioCodec);
    }

    if (details.isEmpty) {
      return l10n.originalFileNoReencoding;
    }

    return details.join(' • ');
  }

  static String _qualitySubtitle(
    BuildContext context,
    AggregatedItem item,
    DownloadQuality quality, {
    required bool supportsTranscoding,
    required bool isMulti,
    List<AggregatedItem> batchItems = const [],
  }) {
    if (!quality.isTranscoded || !supportsTranscoding) {
      return _originalQualitySubtitle(
        context,
        item,
        isMulti: isMulti,
        batchItems: batchItems,
      );
    }

    final estimate = isMulti
        ? _batchSizeLabel(
            context,
            batchItems,
            (batchItem) => estimateTranscodedSizeBytes(batchItem, quality),
            AppLocalizations.of(context).downloadEstimateTotal,
          )
        : switch (estimateTranscodedSizeBytes(item, quality)) {
            final bytes? => '~${formatBytes(bytes)}',
            null => null,
          };
    // The server picks the codec, so the size is all a preset promises.
    return estimate ?? quality.estimatedSizePerHour;
  }

  /// Sums [bytesOf] over [items], skipping items whose size is unknown, and
  /// formats the total with [label]. Notes how many items were skipped.
  /// Null when no item had a size.
  static String? _batchSizeLabel(
    BuildContext context,
    List<AggregatedItem> items,
    int? Function(AggregatedItem item) bytesOf,
    String Function(String size) label,
  ) {
    var totalBytes = 0;
    var knownCount = 0;
    for (final item in items) {
      final bytes = bytesOf(item);
      if (bytes != null && bytes > 0) {
        totalBytes += bytes;
        knownCount++;
      }
    }
    if (knownCount == 0) return null;

    final sizeLabel = label(formatBytes(totalBytes));
    if (knownCount == items.length) return sizeLabel;
    final unknown = AppLocalizations.of(
      context,
    ).downloadEstimateUnknownCount(items.length - knownCount);
    return '$sizeLabel ($unknown)';
  }

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onChanged);
    }
    _checkOffline();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => _checkOffline();

  Future<void> _checkOffline() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.item.id);
    if (mounted && available != _isOffline) {
      setState(() => _isOffline = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    final downloadService =
        _downloadService ?? GetIt.instance<DownloadService>();
    return ListenableBuilder(
      listenable: downloadService,
      builder: (context, _) {
        final item = widget.item;
        final batch = downloadService.batchProgressFor(item.id);
        final progress = downloadService.activeDownloads[item.id];
        final downloadError = progress?.error;

        // Forward the focus node and arrow wiring the action row assigns to this
        // slot so the button is reachable by d-pad in every download state.
        _DetailActionButton wire({
          required String label,
          required IconData icon,
          required VoidCallback onPressed,
          bool isActive = false,
          Color? activeColor,
        }) {
          return _DetailActionButton(
            label: label,
            icon: icon,
            onPressed: onPressed,
            isActive: isActive,
            activeColor: activeColor,
            focusNode: widget.focusNode,
            onFocused: widget.onFocused,
            onArrowUp: widget.onArrowUp,
            onArrowDown: widget.onArrowDown,
            onArrowLeft: widget.onArrowLeft,
            onArrowRight: widget.onArrowRight,
            suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
          );
        }

        if (progress != null &&
            !progress.isComplete &&
            progress.error == null) {
          // Transcoded downloads on the native engine report no byte counts,
          // so show an ellipsis rather than a misleading "0.0 MB".
          final label = progress.isFinalizing
              ? AppLocalizations.of(context).finalizingDownload
              : progress.isQueued
              ? AppLocalizations.of(context).queuedDownload
              : progress.progress >= 0
              ? '${(progress.progress * 100).toInt()}%'
              : progress.bytesReceived > 0
              ? '${(progress.bytesReceived / 1048576).toStringAsFixed(1)} MB'
              : '…';
          return wire(
            label: label,
            icon: Icons.close,
            onPressed: () => downloadService.cancelDownload(item.id),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (batch != null) {
          return wire(
            label: _batchLabel(batch),
            icon: Icons.close,
            onPressed: () => downloadService.cancelBatch(item.id),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (_isOffline || (progress != null && progress.isComplete)) {
          return wire(
            label: AppLocalizations.of(context).downloaded,
            icon: Icons.download_done,
            isActive: true,
            activeColor: const Color(0xFF4CAF50),
            onPressed: () => _showDownloadOptions(context, downloadService),
          );
        }

        if (downloadError != null) {
          return wire(
            label: AppLocalizations.of(context).retry,
            icon: Icons.error_outline,
            isActive: true,
            activeColor: const Color(0xFFD32F2F),
            onPressed: () {
              if (downloadError.isNotEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(downloadError)));
              }
              _showDownloadOptions(context, downloadService);
            },
          );
        }

        return wire(
          label: AppLocalizations.of(context).download,
          icon: Icons.download_for_offline,
          onPressed: () => _showDownloadOptions(context, downloadService),
        );
      },
    );
  }

  static bool _isBatchType(String? type) =>
      type == 'Season' || type == 'Series' || type == 'BoxSet';

  /// "2/5 · 40%": the item in progress and, when known, its percentage.
  static String _batchLabel(BatchProgress batch) {
    final current = batch.current;
    final pct = current != null && current.progress >= 0
        ? ' · ${(current.progress * 100).toInt()}%'
        : '';
    return '${batch.done + 1}/${batch.total}$pct';
  }

  /// One line of context under a sheet title.
  static Widget _sheetNote(BuildContext sheetContext, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 13,
        color: PlatformDetection.isTV
            ? null
            : Colors.white.withValues(alpha: 0.6),
      ),
    ),
  );

  static Widget _sheetTitle(BuildContext sheetContext, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
    child: Text(
      text,
      style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  void _showDownloadOptions(BuildContext context, DownloadService service) {
    _showDownloadOptionsFor(
      context,
      widget.item,
      service,
      audioStreamIndex: widget.resolveAudioStreamIndex?.call(),
    );
  }

  /// Entry point for the download button. Series, seasons and collections
  /// first ask whether to download everything or only unwatched items. Single
  /// items go straight to the quality picker.
  static void _showDownloadOptionsFor(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    int? audioStreamIndex,
  }) {
    if (_isBatchType(item.type)) {
      _showScopePicker(context, item, service);
    } else {
      _showQualityPicker(
        context,
        item,
        service,
        audioStreamIndex: audioStreamIndex,
      );
    }
  }

  /// Asks whether to download all items or only unwatched ones, then opens
  /// the quality picker for the chosen list. The list is resolved once here
  /// so the counts, the size estimates and the queued downloads all agree.
  static Future<void> _showScopePicker(
    BuildContext context,
    AggregatedItem item,
    DownloadService service,
  ) async {
    final isCollection = item.type == 'BoxSet';
    final seriesId = item.seriesId;

    // Always fetched through the service: the detail view model loads only
    // overview fields, and the Original row needs media sources for sizes.
    final Future<List<AggregatedItem>> fetch = switch (item.type) {
      'Season' =>
        seriesId == null
            ? Future.error(StateError('Season ${item.id} has no SeriesId'))
            : service.fetchEpisodes(seriesId, seasonId: item.id),
      'Series' => service.fetchEpisodes(item.id),
      _ => service.fetchBoxSetPlayableItems(item.id),
    };
    // Failure becomes null: the sheet subscribes a frame later, so a fast
    // failure would otherwise surface as an unhandled async error.
    final Future<List<AggregatedItem>?> itemsFuture = fetch
        .then<List<AggregatedItem>?>(
          (items) => items,
          onError: (Object error) {
            debugPrint('Download scope fetch failed for ${item.id}: $error');
            return null;
          },
        );

    final autoDownloads =
        item.type == 'Series' &&
            GetIt.instance.isRegistered<AutoDownloadService>()
        ? GetIt.instance<AutoDownloadService>()
        : null;

    // Set by the auto-download row before it closes the sheet.
    var autoChosen = false;
    // Read before the sheet opens so the row knows from its first frame
    // whether the series is followed. On the stream alone it would offer to
    // follow one already followed, and a tap that early would follow it
    // again and move its start date forward.
    AutoDownloadSubscription? subscription = autoDownloads == null
        ? null
        : await autoDownloads.getSubscription(item.id);
    if (!context.mounted) return;

    final chosen =
        await showFocusRestoringModalBottomSheet<List<AggregatedItem>>(
          context: context,
          isScrollControlled: PlatformDetection.isTV,
          backgroundColor: const Color(0xFF1E1E1E),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (sheetContext) {
            final l10n = AppLocalizations.of(sheetContext);
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sheetTitle(sheetContext, l10n.downloadScopeTitle),
                  FutureBuilder<List<AggregatedItem>?>(
                    future: itemsFuture,
                    builder: (_, snapshot) {
                      final loading =
                          snapshot.connectionState != ConnectionState.done;
                      final allItems =
                          snapshot.data ?? const <AggregatedItem>[];
                      if (!loading && allItems.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                          child: Text(
                            snapshot.data == null
                                ? l10n.downloadScopeLoadFailed
                                : isCollection
                                ? l10n.noItems
                                : l10n.noEpisodesLoaded,
                            style: TextStyle(
                              color: PlatformDetection.isTV
                                  ? null
                                  : Colors.white70,
                            ),
                          ),
                        );
                      }
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _scopeRow(
                            sheetContext,
                            item: item,
                            autofocus: true,
                            icon: Icons.download_for_offline,
                            label: isCollection
                                ? l10n.downloadAllMovies
                                : l10n.downloadAllEpisodes,
                            items: allItems,
                            loading: loading,
                          ),
                          _scopeRow(
                            sheetContext,
                            item: item,
                            autofocus: false,
                            icon: Icons.visibility_off_outlined,
                            label: isCollection
                                ? l10n.downloadUnwatchedMovies
                                : l10n.downloadUnwatchedEpisodes,
                            items: allItems.where((i) => !i.isPlayed).toList(),
                            loading: loading,
                          ),
                        ],
                      );
                    },
                  ),
                  ?_keepDownloadedRow(item),
                  if (autoDownloads != null)
                    _autoDownloadRow(
                      sheetContext,
                      item,
                      autoDownloads,
                      initial: subscription,
                      onSubscription: (current) => subscription = current,
                      onTap: () {
                        autoChosen = true;
                        Navigator.pop(sheetContext);
                      },
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
    // Opened only after the scope sheet is gone, so the quality picker
    // restores focus to the Download button rather than to a disposed row.
    if (!context.mounted) return;
    if (autoChosen) {
      await _toggleAutoDownload(context, item, autoDownloads!, existing: subscription);
      return;
    }
    if (chosen == null) return;
    final resolved = await _resolveBatchVersion(context, item, chosen);
    if (resolved == null || !context.mounted) return;
    _showQualityPicker(context, item, service, items: resolved);
  }

  /// Prompts for a file version when [items] contains multi-version titles,
  /// returning [items] reordered to prefer the chosen version (or null if the
  /// sheet was dismissed). Single-version batches pass straight through.
  static Future<List<AggregatedItem>?> _resolveBatchVersion(
    BuildContext context,
    AggregatedItem parent,
    List<AggregatedItem> items,
  ) async {
    final l10n = AppLocalizations.of(context);
    final options = batchDownloadVersionOptions(
      items,
      fallbackVersionLabel: l10n.versionNumber,
    );
    if (options.length < 2) return items;
    final picked = await _pickBatchVersion(
      context,
      parent,
      items: items,
      options: options,
    );
    return picked?.apply(items);
  }

  static Future<BatchDownloadVersionOption?> _pickBatchVersion(
    BuildContext context,
    AggregatedItem parent, {
    required List<AggregatedItem> items,
    required List<BatchDownloadVersionOption> options,
  }) {
    final l10n = AppLocalizations.of(context);
    final isCollection = parent.type == 'BoxSet';
    final subtitles = <BatchDownloadVersionOption, String>{
      for (final option in options)
        option: (() {
          final applied = option.apply(items);
          final sizeLabel = _batchSizeLabel(
            context,
            applied,
            sourceSizeBytes,
            l10n.downloadSizeTotal,
          );
          final partial = option.matchedItemCount < items.length
              ? (isCollection
                    ? l10n.itemCountLabel(option.matchedItemCount)
                    : l10n.episodeCount(option.matchedItemCount))
              : null;
          final parts = <String>[
            sizeLabel ?? l10n.originalFilesNoReencoding,
            ?partial,
          ];
          return parts.join(' • ');
        })(),
    };

    if (PlatformDetection.isTV) {
      return showFocusRestoringModalBottomSheet<BatchDownloadVersionOption>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF1E1E1E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (sheetContext) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetTitle(sheetContext, l10n.selectVersion),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 8),
                    children: options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      return DpadListTile(
                        autofocus: index == 0,
                        leading: const AdaptiveIcon(Icons.video_file_outlined),
                        title: Text(option.label),
                        subtitle: Text(subtitles[option]!),
                        onTap: () => Navigator.pop(sheetContext, option),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return showFocusRestoringModalBottomSheet<BatchDownloadVersionOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sheetTitle(sheetContext, l10n.selectVersion),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 8),
                  children: options
                      .map(
                        (option) => ListTile(
                          leading: const AdaptiveIcon(
                            Icons.video_file_outlined,
                            color: Colors.white70,
                          ),
                          title: Text(
                            option.label,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            subtitles[option]!,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          onTap: () => Navigator.pop(sheetContext, option),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Follows or unfollows the series. Following asks for a quality first so
  /// the subscription records one.
  static Future<void> _toggleAutoDownload(
    BuildContext context,
    AggregatedItem item,
    AutoDownloadService autoDownloads, {
    required AutoDownloadSubscription? existing,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (existing != null) {
      await autoDownloads.unsubscribe(item.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.autoDownloadStoppedFor(item.name))),
      );
      return;
    }
    final qualities = await GetIt.instance<DownloadService>()
        .offeredQualities();
    if (!context.mounted) return;
    final quality = await _pickQuality(
      context,
      item,
      qualities: qualities,
      title: l10n.autoDownloadQualityTitle,
      note: l10n.autoDownloadTranscodedForegroundNote,
    );
    if (quality == null || !context.mounted) return;
    unawaited(autoDownloads.subscribe(item, quality: quality));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.autoDownloadEnabledFor(item.name))),
    );
  }

  /// Keeps a downloaded movie or episode, or every episode of a series, out
  /// of the remove-watched rules. Null when no rule could remove it: movies
  /// only go by the remove-watched setting, episodes also by smart downloads
  /// and a followed series' delete setting.
  static Widget? _keepDownloadedRow(AggregatedItem item) {
    final prefs = GetIt.instance<UserPreferences>();
    final removeWatchedHours = prefs.get(
      UserPreferences.downloadRemoveWatchedAfterHours,
    );
    final removeWatched =
        removeWatchedHours >= 0 ||
        removeWatchedHours == UserPreferences.removeWatchedAsk;
    final autoDownloads = GetIt.instance.isRegistered<AutoDownloadService>();
    final episodeRules =
        autoDownloads &&
        (prefs.get(UserPreferences.smartDownloadsEnabled) ||
            (prefs.get(UserPreferences.autoDownloadEnabled) &&
                prefs.get(UserPreferences.autoDownloadDeleteAfterHours) >= 0));
    final applies = switch (item.type) {
      'Movie' => removeWatched,
      'Episode' || 'Series' => removeWatched || episodeRules,
      _ => false,
    };
    if (!applies) return null;
    // Keys use the id the rules read them by, which needs the client.
    final factory = GetIt.instance<MediaServerClientFactory>();
    final client = factory.getClientIfExists(item.serverId);
    if (client == null) return null;
    final serverId = factory.serverIdOf(client);
    final isTV = PlatformDetection.isTV;
    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final seriesId = item.type == 'Episode' ? item.seriesId : null;
        // A kept series keeps this episode whatever its own switch says.
        final seriesKept =
            seriesId != null && prefs.isDownloadKept(serverId, seriesId);
        return DpadSwitchListTile(
          secondary: AdaptiveIcon(
            Icons.push_pin_outlined,
            color: isTV ? null : Colors.white70,
          ),
          title: Text(
            l10n.keepDownloaded,
            style: isTV ? null : const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            l10n.keepDownloadedSubtitle,
            style: isTV
                ? null
                : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          ),
          value: seriesKept || prefs.isDownloadKept(serverId, item.id),
          onChanged: seriesKept
              ? null
              : (keep) => prefs.setDownloadKept(serverId, item.id, keep: keep),
        );
      },
    );
  }

  /// Last row of a series' scope sheet: subscribe to new episodes, or stop.
  /// Reports the current subscription through [onSubscription] so the
  /// caller knows which of the two [onTap] meant.
  static Widget _autoDownloadRow(
    BuildContext sheetContext,
    AggregatedItem item,
    AutoDownloadService autoDownloads, {
    required AutoDownloadSubscription? initial,
    required void Function(AutoDownloadSubscription?) onSubscription,
    required VoidCallback onTap,
  }) {
    final l10n = AppLocalizations.of(sheetContext);
    final isTV = PlatformDetection.isTV;
    final keep = GetIt.instance<UserPreferences>().get(
      UserPreferences.autoDownloadKeepUnwatched,
    );
    return StreamBuilder<AutoDownloadSubscription?>(
      initialData: initial,
      stream: autoDownloads.watchSubscription(item.id),
      builder: (_, snapshot) {
        final subscription = snapshot.data;
        onSubscription(subscription);
        final quality = subscription == null
            ? null
            : DownloadQuality.fromName(subscription.qualityPreset);
        return DpadListTile(
          autofocus: false,
          leading: AdaptiveIcon(
            subscription == null ? Icons.autorenew : Icons.stop_circle_outlined,
            color: isTV ? null : Colors.white70,
          ),
          title: Text(
            subscription == null
                ? l10n.autoDownloadNewEpisodes
                : l10n.autoDownloadStop,
            style: isTV ? null : const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            subscription == null
                ? l10n.autoDownloadKeepUnwatchedSubtitle(keep)
                : AutoDownloadService.isForegroundOnly(quality!)
                ? '${l10n.autoDownloadStopSubtitle(quality.label(l10n))} • ${l10n.autoDownloadForegroundOnly}'
                : l10n.autoDownloadStopSubtitle(quality.label(l10n)),
            style: isTV
                ? null
                : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          ),
          onTap: onTap,
        );
      },
    );
  }

  static Widget _scopeRow(
    BuildContext sheetContext, {
    required AggregatedItem item,
    required bool autofocus,
    required IconData icon,
    required String label,
    required List<AggregatedItem> items,
    required bool loading,
  }) {
    final l10n = AppLocalizations.of(sheetContext);
    final isTV = PlatformDetection.isTV;
    final enabled = loading || items.isNotEmpty;
    final subtitle = loading
        ? l10n.downloadScopeLoading
        : item.type == 'BoxSet'
        ? l10n.itemCountLabel(items.length)
        : l10n.episodeCount(items.length);
    return DpadListTile(
      autofocus: autofocus,
      enabled: enabled,
      leading: AdaptiveIcon(icon, color: isTV ? null : Colors.white70),
      title: Text(
        label,
        style: isTV
            ? null
            : TextStyle(color: enabled ? Colors.white : Colors.white38),
      ),
      subtitle: Text(
        subtitle,
        style: isTV
            ? null
            : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
      ),
      // Always tappable so the row can take focus on TV while loading. The
      // guard keeps a press during the fetch from selecting an empty list.
      onTap: () {
        if (loading) return;
        Navigator.pop(sheetContext, items);
      },
    );
  }

  /// Shows the quality picker and queues the download. For series, seasons
  /// and collections [items] is the list resolved by the scope picker and
  /// drives both the size estimate and what gets queued.
  static Future<void> _showQualityPicker(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    List<AggregatedItem>? items,
    int? audioStreamIndex,
  }) async {
    final isMulti = _isBatchType(item.type);
    final qualities = await service.offeredQualities();
    if (!context.mounted) return;
    if (qualities.length < 2 ||
        (!isMulti && !_supportsTranscoding(item.type))) {
      _startDownload(
        context,
        item,
        service,
        DownloadQuality.original,
        items: items,
      );
      return;
    }
    final keepRow = isMulti || !await service.hasDownloadedFiles(item)
        ? null
        : _keepDownloadedRow(item);
    if (!context.mounted) return;
    final quality = await _pickQuality(
      context,
      item,
      qualities: qualities,
      title: isMulti
          ? AppLocalizations.of(context).downloadAllQuality
          : AppLocalizations.of(context).downloadQuality,
      items: items ?? const [],
      header: keepRow,
    );
    if (quality == null || !context.mounted) return;
    _startDownload(
      context,
      item,
      service,
      quality,
      items: items,
      audioStreamIndex: audioStreamIndex,
    );
  }

  static bool _supportsTranscoding(String? type) =>
      type == 'Movie' ||
      type == 'Episode' ||
      type == 'MusicVideo' ||
      type == 'Video';

  /// Lets the user pick a quality for [widget.item] among the server's
  /// [qualities]. Size estimates cover [items] for batches. Null when the
  /// sheet is dismissed.
  /// [note] is shown once under the title, for callers where the choice has
  /// a consequence worth stating.
  static Future<DownloadQuality?> _pickQuality(
    BuildContext context,
    AggregatedItem item, {
    required List<DownloadQuality> qualities,
    required String title,
    List<AggregatedItem> items = const [],
    String? note,
    Widget? header,
  }) {
    final isMulti = _isBatchType(item.type);
    final supportsTranscoding = isMulti || _supportsTranscoding(item.type);
    final batchItems = items;

    final sourceWidth = isMulti
        ? (() {
            int? maxWidth;
            for (final episode in batchItems) {
              final width = episode.sourceVideoWidth;
              if (width == null) continue;
              maxWidth = maxWidth == null || width > maxWidth
                  ? width
                  : maxWidth;
            }
            return maxWidth;
          })()
        : item.sourceVideoWidth;
    final availableQualities = qualities.where((q) {
      if (q.maxWidth == null) return true;
      if (sourceWidth == null) return true;
      return q.maxWidth! <= sourceWidth;
    }).toList();
    // Computed once: summing a whole series' sizes on every sheet rebuild
    // (each focus move on TV) is wasted work.
    final subtitles = {
      for (final quality in availableQualities)
        quality: _qualitySubtitle(
          context,
          item,
          quality,
          supportsTranscoding: supportsTranscoding,
          isMulti: isMulti,
          batchItems: batchItems,
        ),
    };
    if (PlatformDetection.isTV) {
      return showFocusRestoringModalBottomSheet<DownloadQuality>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF1E1E1E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (sheetContext) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetTitle(sheetContext, title),
                if (note != null) _sheetNote(sheetContext, note),
                ?header,
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 8),
                    children: availableQualities.asMap().entries.map((entry) {
                      final index = entry.key;
                      final quality = entry.value;
                      return DpadListTile(
                        autofocus: index == 0,
                        leading: AdaptiveIcon(
                          quality.isTranscoded
                              ? Icons.compress
                              : Icons.file_copy_outlined,
                        ),
                        title: Text(
                          quality.label(AppLocalizations.of(context)),
                        ),
                        subtitle: Text(subtitles[quality]!),
                        onTap: () => Navigator.pop(sheetContext, quality),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return showFocusRestoringModalBottomSheet<DownloadQuality>(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sheetTitle(context, title),
            if (note != null) _sheetNote(context, note),
            ?header,
            ...availableQualities.map(
              (quality) => ListTile(
                leading: AdaptiveIcon(
                  quality.isTranscoded
                      ? Icons.compress
                      : Icons.file_copy_outlined,
                  color: Colors.white70,
                ),
                title: Text(
                  quality.label(AppLocalizations.of(context)),
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  subtitles[quality]!,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                ),
                onTap: () => Navigator.pop(context, quality),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  /// Queues the download. [items] is the list chosen in the scope sheet for
  /// series, seasons and collections. Single items leave it null.
  static void _startDownload(
    BuildContext context,
    AggregatedItem item,
    DownloadService service,
    DownloadQuality quality, {
    List<AggregatedItem>? items,
    int? audioStreamIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    final String message;
    if (items != null) {
      if (items.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.noEpisodesLoaded)));
        return;
      }
      service.downloadItems(items, quality: quality, ownerId: item.id);
      message = l10n.downloadingTitle(item.name, items.length);
    } else {
      if (item.type == 'MusicAlbum') {
        service.downloadAlbum(item.id, quality: quality);
      } else {
        // The button's item leads with the picked version.
        service.downloadItem(
          item,
          quality: quality,
          mediaSourceId: item.mediaSources.firstOrNull?['Id']?.toString(),
          audioStreamIndex: audioStreamIndex,
        );
      }
      message = l10n.downloadingItem(item.name, quality.label(l10n));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}

class _DeleteDownloadButton extends StatefulWidget {
  final AggregatedItem item;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DeleteDownloadButton({
    required this.item,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  static Future<void> confirmDelete(
    BuildContext context,
    AggregatedItem item, {
    VoidCallback? onDeleted,
  }) => _DeleteDownloadButtonState._confirmDelete(
    context,
    item,
    onDeleted: onDeleted,
  );

  @override
  State<_DeleteDownloadButton> createState() => _DeleteDownloadButtonState();
}

class _DeleteDownloadButtonState extends State<_DeleteDownloadButton> {
  bool _hasFiles = false;
  bool _checking = true;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _checkFiles();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _checkFiles();

  Future<void> _checkFiles() async {
    final service = GetIt.instance<DownloadService>();
    final exists = await service.hasDownloadedFiles(widget.item);
    if (mounted) {
      setState(() {
        _hasFiles = exists;
        _checking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking || !_hasFiles) return const SizedBox.shrink();

    return _DetailActionButton(
      label: AppLocalizations.of(context).deleteDownloadedFiles,
      icon: Icons.delete_outline,
      onPressed: () => _confirmDelete(
        context,
        widget.item,
        onDeleted: () {
          if (mounted) {
            setState(() => _hasFiles = false);
          }
        },
      ),
      isActive: true,
      activeColor: const Color(0xFFFF4757),
      focusNode: widget.focusNode,
      onFocused: widget.onFocused,
      onArrowUp: widget.onArrowUp,
      onArrowDown: widget.onArrowDown,
      onArrowLeft: widget.onArrowLeft,
      onArrowRight: widget.onArrowRight,
      suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
    );
  }

  static Future<void> _confirmDelete(
    BuildContext context,
    AggregatedItem item, {
    VoidCallback? onDeleted,
  }) async {
    final l10n = AppLocalizations.of(context);
    final typeLabel = switch (item.type) {
      'Series' => l10n.deleteSeriesFiles(item.seriesName ?? item.name),
      'Season' => l10n.deleteSeasonFiles,
      _ => '"${item.name}"',
    };

    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(
          AppLocalizations.of(ctx).deleteDownloadedFiles,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          AppLocalizations.of(ctx).deleteLocalFilesMessage(typeLabel),
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFFF4757),
            ),
            child: Text(AppLocalizations.of(ctx).delete),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final service = GetIt.instance<DownloadService>();
      final success = await service.deleteDownloadedFiles(item);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success ? l10n.downloadedFilesDeleted : l10n.failedToDeleteFiles,
            ),
            duration: const Duration(seconds: 2),
          ),
        );
        if (success) {
          onDeleted?.call();
        }
      }
    }
  }
}
