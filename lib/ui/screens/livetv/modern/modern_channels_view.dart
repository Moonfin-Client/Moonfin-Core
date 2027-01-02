import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../widgets/bounded_network_image.dart';
import 'modern_common.dart';

/// Channels matching [query] by name or number. A category filter keeps only
/// the channels airing something of that category right now.
List<GuideChannel> modernChannelList(LiveTvGuideViewModel vm, String query) {
  final needle = query.trim().toLowerCase();
  final byAiring =
      vm.filter != GuideFilter.all && vm.filter != GuideFilter.favorites;
  return [
    for (final channel in vm.filteredChannels)
      if ((needle.isEmpty ||
              channel.name.toLowerCase().contains(needle) ||
              (channel.number?.startsWith(needle) ?? false)) &&
          (!byAiring || vm.nowNextForChannel(channel.id).now != null))
        channel,
  ];
}

class ModernChannelsView extends StatefulWidget {
  final LiveTvGuideViewModel vm;

  const ModernChannelsView({super.key, required this.vm});

  @override
  State<ModernChannelsView> createState() => _ModernChannelsViewState();
}

class _ModernChannelsViewState extends State<ModernChannelsView> {
  final _scroll = ScrollController();
  String _query = '';
  String? _focusedId;
  (GuideFilter, DateTime, int)? _askedAt;

  LiveTvGuideViewModel get _vm => widget.vm;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Search results, favorites and a short category never scroll far enough
  /// to trigger the lazy batches, so what they show is asked for here.
  void _fill(List<GuideChannel> channels) {
    if (!mounted || _vm.state != GuideState.ready) return;
    if (_category) {
      // A search has to reach the whole lineup.
      if (_query.isNotEmpty || channels.length < 10) _loadMore();
    } else if (_query.isNotEmpty || _vm.filter == GuideFilter.favorites) {
      unawaited(
        _vm.ensureProgramsForChannels([for (final c in channels) c.id]),
      );
    }
  }

  bool get _category =>
      _vm.filter != GuideFilter.all && _vm.filter != GuideFilter.favorites;

  /// Once per batch, so a failing request cannot loop.
  void _loadMore() {
    if (!_vm.hasMorePrograms) return;
    final batch = (_vm.filter, _vm.windowStart, _vm.programsHighWater);
    if (_askedAt == batch) return;
    _askedAt = batch;
    unawaited(_vm.loadMorePrograms());
  }

  Future<void> _search() async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: _query);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColorScheme.surface,
        title: Text(l10n.search, style: const TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          style: const TextStyle(color: Colors.white),
          onSubmitted: (value) => Navigator.of(context).pop(value),
        ),
      ),
    );
    if (result != null && mounted) setState(() => _query = result);
  }

  // The whole lineup goes to the player, not only what a search left.
  void _watch(String channelId) =>
      unawaited(watchModernChannel(context, _vm, channelId));

  void _details(GuideChannel channel) {
    final now = _vm.nowNextForChannel(channel.id).now;
    if (now == null) {
      unawaited(_vm.toggleChannelFavorite(channel.id));
      return;
    }
    unawaited(showModernProgram(context, vm: _vm, program: now, watch: _watch));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ready = _vm.state == GuideState.ready;
    final channels = ready
        ? modernChannelList(_vm, _query)
        : const <GuideChannel>[];
    WidgetsBinding.instance.addPostFrameCallback((_) => _fill(channels));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: ModernChipRow(
                  children: [
                    for (final filter in _vm.filters)
                      ModernChip(
                        label: modernFilterLabel(l10n, filter),
                        selected: _vm.filter == filter,
                        onPressed: () => _vm.setFilter(filter),
                      ),
                  ],
                ),
              ),
              ModernChip(
                icon: Icons.search,
                label: _query.isEmpty ? null : _query,
                selected: _query.isNotEmpty,
                semanticLabel: l10n.search,
                onPressed: _search,
              ),
              if (_query.isNotEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 6),
                  child: ModernChip(
                    icon: Icons.close,
                    onPressed: () => setState(() => _query = ''),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: !ready || channels.isEmpty
              ? ModernGuideStatus(vm: _vm, empty: true)
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 900;
                    final list = _buildList(channels);
                    if (!wide) return list;
                    final focused = channels.firstWhere(
                      (c) => c.id == _focusedId,
                      orElse: () => channels.first,
                    );
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: list),
                        SizedBox(
                          width: 340,
                          child: _ChannelPanel(vm: _vm, channel: focused),
                        ),
                      ],
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildList(List<GuideChannel> channels) {
    final extent = 84 * MediaQuery.textScalerOf(context).scale(1);
    return ListView.builder(
      controller: _scroll,
      itemExtent: extent,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: channels.length,
      itemBuilder: (context, index) {
        final channel = channels[index];
        // The same lazy batching the classic guide uses.
        // A category counts rows it does not show, so it goes by the list.
        final loaded = _category ? channels.length : _vm.programsHighWater;
        if (_vm.hasMorePrograms && index + 12 >= loaded) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _loadMore();
          });
        }
        final nowNext = _vm.nowNextForChannel(channel.id);
        return ModernChannelRow(
          key: ValueKey(channel.id),
          autofocus: index == 0,
          channel: channel,
          logoUrl: modernLogoUrl(_vm, channel),
          now: nowNext.now,
          next: nowNext.next,
          onFocused: () {
            if (_focusedId != channel.id) {
              setState(() => _focusedId = channel.id);
            }
          },
          onWatch: () => _watch(channel.id),
          onDetails: () => _details(channel),
        );
      },
    );
  }
}

String? modernLogoUrl(LiveTvGuideViewModel vm, GuideChannel channel) =>
    channel.imageTag == null
    ? null
    : vm.imageApi.getPrimaryImageUrl(
        channel.id,
        maxHeight: 96,
        tag: channel.imageTag,
      );

class ModernChannelRow extends StatefulWidget {
  final GuideChannel channel;
  final String? logoUrl;
  final GuideProgram? now;
  final GuideProgram? next;
  final bool autofocus;
  final VoidCallback onFocused;
  final VoidCallback onWatch;
  final VoidCallback onDetails;

  const ModernChannelRow({
    super.key,
    required this.channel,
    required this.logoUrl,
    required this.now,
    required this.next,
    required this.autofocus,
    required this.onFocused,
    required this.onWatch,
    required this.onDetails,
  });

  @override
  State<ModernChannelRow> createState() => _ModernChannelRowState();
}

class _ModernChannelRowState extends State<ModernChannelRow> {
  final _press = SelectPress();
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = widget.now;
    final next = widget.next;
    final remaining = now?.endDate.difference(DateTime.now()).inMinutes;
    const dim = TextStyle(color: Colors.white60, fontSize: 12);
    return Semantics(
      button: true,
      child: Focus(
        autofocus: widget.autofocus,
        onFocusChange: (focused) {
          setState(() => _focused = focused);
          if (!focused) return;
          widget.onFocused();
          Scrollable.ensureVisible(
            context,
            alignment: 0.5,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
          );
        },
        onKeyEvent: (_, event) => _press.handle(
          event,
          onPress: widget.onWatch,
          onHold: widget.onDetails,
        ),
        child: GestureDetector(
          onTap: widget.onWatch,
          onLongPress: widget.onDetails,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            margin: const EdgeInsets.symmetric(vertical: 3),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: _focused ? 0.14 : 0.05),
              borderRadius: AppRadius.circular(14),
              border: Border.all(
                color: _focused ? AppColorScheme.accent : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 34,
                  child: Text(
                    widget.channel.number ?? '',
                    style: dim,
                    maxLines: 1,
                  ),
                ),
                SizedBox(
                  width: 56,
                  height: 40,
                  child: widget.logoUrl == null
                      ? const Icon(Icons.tv, color: Colors.white38)
                      : BoundedNetworkImage(
                          imageUrl: widget.logoUrl!,
                          fit: BoxFit.contain,
                          fadeInDuration: Duration.zero,
                          maxWidth: 160,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.tv, color: Colors.white38),
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.channel.name,
                              style: dim,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (widget.channel.isFavorite) ...[
                            const SizedBox(width: 6),
                            Icon(
                              Icons.favorite,
                              size: 12,
                              color: AppColors.red500,
                            ),
                          ],
                        ],
                      ),
                      Text(
                        now?.titleWithEpisode ?? l10n.noProgramData,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (now != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(2),
                                child: LinearProgressIndicator(
                                  value: now
                                      .progressAt(DateTime.now())
                                      .clamp(0.0, 1.0),
                                  minHeight: 3,
                                  color: AppColorScheme.accent,
                                  backgroundColor: Colors.white12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            if (remaining != null && remaining > 0)
                              Text(
                                l10n.guideMinutesLeft(remaining),
                                style: dim,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                if (next != null && MediaQuery.sizeOf(context).width >= 600)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 16),
                    child: SizedBox(
                      width: 180,
                      child: Text(
                        l10n.guideNextProgram(
                          modernTime(context, next.startDate),
                          next.titleWithEpisode,
                        ),
                        style: dim,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChannelPanel extends StatelessWidget {
  final LiveTvGuideViewModel vm;
  final GuideChannel channel;

  const _ChannelPanel({required this.vm, required this.channel});

  @override
  Widget build(BuildContext context) {
    final now = vm.nowNextForChannel(channel.id).now;
    final time = DateTime.now();
    final later = vm
        .programsForChannel(channel.id)
        .where((p) => p.startDate.isAfter(time))
        .take(4);
    const dim = TextStyle(color: Colors.white60, fontSize: 13);
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 16, bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: AppRadius.circular(18),
      ),
      child: ListView(
        primary: false,
        children: [
          Text(channel.name, style: dim),
          const SizedBox(height: 6),
          if (now != null) ...[
            Text(
              now.titleWithEpisode,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${modernTime(context, now.startDate)} – '
              '${modernTime(context, now.endDate)}',
              style: dim,
            ),
            const SizedBox(height: 10),
            Text(
              now.overview ?? '',
              style: dim,
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 14),
          for (final program in later)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                '${modernTime(context, program.startDate)}  '
                '${program.titleWithEpisode}',
                style: dim,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}
