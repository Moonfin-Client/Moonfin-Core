import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/clock_format.dart';
import '../../../widgets/bounded_network_image.dart';
import '../../../widgets/local_search_field.dart';
import '../../../widgets/overlay_sheet.dart';

/// Opens a fast live search overlay over channels and loaded EPG programs.
Future<void> showGuideSearchSheet({
  required BuildContext context,
  required LiveTvGuideViewModel viewModel,
  required bool use24HourClock,
  required ValueChanged<String> onWatchChannel,
  required ValueChanged<GuideProgram> onSelectProgram,
}) {
  return showFocusRestoringDialog<void>(
    context: context,
    barrierColor: const Color(0x99000000),
    builder: (dialogContext) => Dialog(
      backgroundColor: AppColorScheme.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640, maxHeight: 620),
        child: _GuideSearchBody(
          viewModel: viewModel,
          use24HourClock: use24HourClock,
          onClose: () => Navigator.of(dialogContext).pop(),
          onWatchChannel: (id) {
            Navigator.of(dialogContext).pop();
            onWatchChannel(id);
          },
          onSelectProgram: (program) {
            Navigator.of(dialogContext).pop();
            onSelectProgram(program);
          },
        ),
      ),
    ),
  );
}

class _GuideSearchBody extends StatefulWidget {
  const _GuideSearchBody({
    required this.viewModel,
    required this.use24HourClock,
    required this.onClose,
    required this.onWatchChannel,
    required this.onSelectProgram,
  });

  final LiveTvGuideViewModel viewModel;
  final bool use24HourClock;
  final VoidCallback onClose;
  final ValueChanged<String> onWatchChannel;
  final ValueChanged<GuideProgram> onSelectProgram;

  @override
  State<_GuideSearchBody> createState() => _GuideSearchBodyState();
}

class _GuideSearchBodyState extends State<_GuideSearchBody> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.viewModel.searchQuery,
  );
  final _searchFocus = FocusNode(debugLabel: 'GuideSearchInput');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = widget.viewModel;
    final query = _controller.text;
    final results = vm.searchGuide(query);
    final now = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 10),
          child: Row(
            children: [
              Expanded(
                child: LocalSearchField(
                  controller: _controller,
                  focusNode: _searchFocus,
                  hint: l10n.guideSearchHint,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              IconButton(
                tooltip: l10n.close,
                icon: const Icon(Icons.close, color: Colors.white70),
                onPressed: widget.onClose,
              ),
            ],
          ),
        ),
        if (query.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ActionChip(
                avatar: const Icon(Icons.filter_alt_outlined, size: 16),
                label: Text(l10n.guideApplySearchFilter(query.trim())),
                onPressed: () {
                  vm.setSearchQuery(query.trim());
                  widget.onClose();
                },
              ),
            ),
          ),
        const Divider(height: 1, color: Colors.white12),
        Expanded(
          child: query.trim().isEmpty
              ? Center(
                  child: Text(
                    l10n.guideSearchHint,
                    style: const TextStyle(color: Colors.white54),
                  ),
                )
              : results.isEmpty
              ? Center(
                  child: Text(
                    l10n.guideNoSearchResults,
                    style: const TextStyle(color: Colors.white60),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    if (results.channels.isNotEmpty) ...[
                      _Header(l10n.guideSearchChannelsSection),
                      for (final ch in results.channels)
                        _ChannelResultTile(
                          channel: ch,
                          logoUrl: ch.imageTag == null
                              ? null
                              : vm.imageApi.getPrimaryImageUrl(
                                  ch.id,
                                  maxHeight: 80,
                                  tag: ch.imageTag,
                                ),
                          nowPlaying: vm.nowNextForChannel(ch.id).now?.name,
                          onTap: () => widget.onWatchChannel(ch.id),
                        ),
                    ],
                    if (results.programs.isNotEmpty) ...[
                      if (results.channels.isNotEmpty)
                        const SizedBox(height: 8),
                      _Header(l10n.guideSearchProgramsSection),
                      for (final hit in results.programs)
                        _ProgramResultTile(
                          hit: hit,
                          isLive:
                              !now.isBefore(hit.program.startDate) &&
                              now.isBefore(hit.program.endDate),
                          timeLabel: formatClockTime(
                            hit.program.startDate,
                            use24Hour: widget.use24HourClock,
                          ),
                          liveLabel: l10n.guideLiveBadge,
                          onTap: () => widget.onSelectProgram(hit.program),
                        ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.white54,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _ChannelResultTile extends StatelessWidget {
  const _ChannelResultTile({
    required this.channel,
    required this.logoUrl,
    required this.nowPlaying,
    required this.onTap,
  });

  final GuideChannel channel;
  final String? logoUrl;
  final String? nowPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitleParts = [
      if (channel.groups.isNotEmpty) channel.groups.first,
      if (channel.sourceName?.isNotEmpty ?? false) channel.sourceName!,
      if (nowPlaying?.isNotEmpty ?? false) nowPlaying!,
    ];
    return ListTile(
      leading: SizedBox(
        width: 48,
        height: 32,
        child: logoUrl == null
            ? const Icon(Icons.tv, color: Colors.white54)
            : BoundedNetworkImage(
                imageUrl: logoUrl!,
                fit: BoxFit.contain,
                maxWidth: 128,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.tv, color: Colors.white54),
              ),
      ),
      title: Text(
        channel.number != null && channel.number!.isNotEmpty
            ? '${channel.number}  ${channel.name}'
            : channel.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: subtitleParts.isEmpty
          ? null
          : Text(
              subtitleParts.join(' · '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
      onTap: onTap,
    );
  }
}

class _ProgramResultTile extends StatelessWidget {
  const _ProgramResultTile({
    required this.hit,
    required this.isLive,
    required this.timeLabel,
    required this.liveLabel,
    required this.onTap,
  });

  final GuideProgramSearchHit hit;
  final bool isLive;
  final String timeLabel;
  final String liveLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 56,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: isLive
              ? const Color(0xFFD32F2F)
              : Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          isLive ? liveLabel : timeLabel,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      title: Text(
        hit.program.titleWithEpisode,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white),
      ),
      subtitle: Text(
        hit.channel.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white60, fontSize: 12),
      ),
      onTap: onTap,
    );
  }
}
