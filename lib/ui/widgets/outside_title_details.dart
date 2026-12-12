import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/repositories/tmdb_repository.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../util/tmdb_thumb.dart';
import 'seerr/seerr_image_urls.dart';

/// [item] with what its TMDB [details] add: genres, runtime, and the overview
/// when the card came without one. What the card already has wins.
AggregatedItem withOutsideDetails(
  AggregatedItem item,
  Map<String, dynamic> details,
) {
  final genres = (details['genres'] as List?)?.whereType<String>().toList();
  final ticks = (details['runTimeTicks'] as num?)?.toInt();
  final overview = details['overview'] as String?;
  return AggregatedItem(
    id: item.id,
    serverId: item.serverId,
    rawData: {
      ...item.rawData,
      if (item.genres.isEmpty && genres != null && genres.isNotEmpty)
        'Genres': genres,
      if (item.runTimeTicks == null && ticks != null && ticks > 0)
        'RunTimeTicks': ticks,
      if ((item.overview ?? '').isEmpty && (overview ?? '').isNotEmpty)
        'Overview': overview,
    },
  );
}

/// The title's TMDB logo, if it has one.
String? outsideLogoUrl(Map<String, dynamic>? details) {
  final path = details?['logoPath'] as String?;
  return path == null || path.isEmpty
      ? null
      : seerrImageUrl('https://image.tmdb.org/t/p/w500', path);
}

/// Builds with an outside title filled in from TMDB through Moonbase once its
/// details arrive, and passes its logo. Library items pass through untouched.
/// Key it by item, since it fetches once.
class OutsideTitleDetails extends StatefulWidget {
  final AggregatedItem item;
  final Widget Function(
    BuildContext context,
    AggregatedItem item,
    String? logoUrl,
  ) builder;

  const OutsideTitleDetails({
    super.key,
    required this.item,
    required this.builder,
  });

  @override
  State<OutsideTitleDetails> createState() => _OutsideTitleDetailsState();
}

class _OutsideTitleDetailsState extends State<OutsideTitleDetails> {
  Map<String, dynamic>? _details;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final title = outsideTitleOf(widget.item, calendar: true);
    if (title == null ||
        !GetIt.instance<PluginSyncService>().tmdbDetailsAvailable) {
      return;
    }
    final details = await GetIt.instance<TmdbRepository>().titleDetails(
      type: title.type,
      tmdbId: title.tmdbId,
      imdbId: title.imdbId,
    );
    if (mounted && details != null) setState(() => _details = details);
  }

  @override
  Widget build(BuildContext context) {
    final details = _details;
    return widget.builder(
      context,
      details == null ? widget.item : withOutsideDetails(widget.item, details),
      outsideLogoUrl(details),
    );
  }
}
