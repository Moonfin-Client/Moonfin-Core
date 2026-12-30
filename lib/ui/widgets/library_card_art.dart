import 'package:flutter/material.dart';

import '../../data/models/aggregated_item.dart';
import '../../util/game_library.dart';
import 'bounded_network_image.dart';
import 'media_card.dart';

/// A library's wide art on a card of any shape. A card narrower than the art
/// shows it across the middle over a blurred copy of itself, and a library
/// with no art gets a wide tile drawn from its type.
class LibraryCardArt extends StatelessWidget {
  const LibraryCardArt({super.key, required this.item, this.imageUrl});

  final AggregatedItem item;
  final String? imageUrl;

  static const _dim = Color(0x80000000);
  static const _bandShadow = [
    BoxShadow(color: Color(0x8C000000), offset: Offset(0, 10), blurRadius: 28),
    BoxShadow(color: Color(0x59000000), offset: Offset(0, -10), blurRadius: 28),
  ];

  @override
  Widget build(BuildContext context) {
    final url = imageUrl;
    final collectionType = item.rawData['CollectionType'] as String? ?? '';
    final isGame = isGameLibrary(item.id, collectionType, item.name);
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: _tileColors(collectionType, isGame),
    );
    final tile = _TypeTile(
      name: item.name,
      icon: isGame ? gameLibraryIcon : libraryTypeIcon(collectionType),
      gradient: gradient,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final bandHeight = size.width * 9 / 16;
        final banded = bandHeight < size.height - 1;
        Widget inBand(Widget child) => banded
            ? Center(
                child: SizedBox(
                  width: size.width,
                  height: bandHeight,
                  child: child,
                ),
              )
            : child;
        // Fitted to the width over the whole card, the image keeps one decode
        // while a Modern card grows from a poster to 16:9.
        final art = url == null
            ? inBand(tile)
            : BoundedNetworkImage(
                imageUrl: url,
                fit: banded ? BoxFit.fitWidth : BoxFit.cover,
                sourceAspectRatio: 16 / 9,
                maxWidth: MediaCard.decodeMaxWidthFor(16 / 9),
                errorBuilder: (_, _, _) => LibraryCardArt(item: item),
              );
        return Stack(
          fit: StackFit.expand,
          children: [
            if (banded) ...[
              url == null
                  ? DecoratedBox(decoration: BoxDecoration(gradient: gradient))
                  : BoundedNetworkImage(
                      imageUrl: url,
                      scale: 0.3,
                      maxWidth: 320,
                      blurSigma: size.width * 0.1,
                    ),
              const ColoredBox(color: _dim),
              inBand(
                const DecoratedBox(
                  decoration: BoxDecoration(boxShadow: _bandShadow),
                ),
              ),
            ],
            KeyedSubtree(key: const ValueKey('art'), child: art),
          ],
        );
      },
    );
  }

  static List<Color> _tileColors(String collectionType, bool isGame) {
    if (isGame) return const [Color(0xFF593091), Color(0xFF1F1443)];
    return switch (collectionType.toLowerCase()) {
      'movies' => const [Color(0xFF2D5E8F), Color(0xFF123242)],
      'tvshows' => const [Color(0xFF2D8F8F), Color(0xFF12423A)],
      'music' => const [Color(0xFF8F2D5E), Color(0xFF421232)],
      'books' || 'audiobooks' => const [Color(0xFF8F562D), Color(0xFF421E12)],
      'livetv' => const [Color(0xFF8E2932), Color(0xFF41101D)],
      'homevideos' || 'photos' => const [Color(0xFF2D8F4E), Color(0xFF12421A)],
      'boxsets' => const [Color(0xFF8F772D), Color(0xFF422E12)],
      'playlists' => const [Color(0xFF8F2D8F), Color(0xFF3A1242)],
      _ => const [Color(0xFF454E5E), Color(0xFF1D242A)],
    };
  }
}

class _TypeTile extends StatelessWidget {
  const _TypeTile({
    required this.name,
    required this.icon,
    required this.gradient,
  });

  final String name;
  final IconData icon;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.06),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: width * 0.136, color: Colors.white),
                SizedBox(height: width * 0.026),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    name,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: width * 0.092,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
