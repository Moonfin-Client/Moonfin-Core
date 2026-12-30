import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/background_service.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/settings/preview_run_out.dart';

/// The URL of the backdrop behind a page of cards.
class BrowseBackdropController extends ValueNotifier<String?> {
  BrowseBackdropController() : super(null);

  final _backgrounds = GetIt.instance<BackgroundService>();
  StreamSubscription<String?>? _sharedSub;
  Timer? _settleTimer;
  String? Function() _own = () => null;

  /// Shares its backdrop with the other screens from here on, starting with
  /// the one already up if it should [inherit] that. A settings preview never
  /// shares, so it can't change theirs.
  void share({bool inherit = true}) {
    if (inherit) value = _backgrounds.currentUrl;
    // A details page clears the shared backdrop as it closes, which is when
    // the page under it needs its own again.
    _sharedSub = _backgrounds.backgroundStream.listen(
      (url) => value = url ?? _own(),
    );
  }

  /// Puts [item]'s artwork up once it settles, so a held D-pad or a sweep of
  /// the mouse doesn't load a backdrop for every card it passes.
  void show(AggregatedItem item) => _show(
    () => _backgrounds.backdropUrlsFor(item).firstOrNull,
    () => _backgrounds.setBackground(item, context: BlurContext.browsing),
  );

  /// [show] for a card that only has a [url].
  void showUrl(String url) =>
      _show(() => url, () => _backgrounds.setBackgroundUrl(url));

  void _show(String? Function() own, VoidCallback share) {
    _own = own;
    if (_sharedSub == null) {
      value = own();
      return;
    }
    _settleTimer?.cancel();
    _settleTimer = Timer(const Duration(milliseconds: 250), share);
  }

  @override
  void dispose() {
    _settleTimer?.cancel();
    _sharedSub?.cancel();
    super.dispose();
  }
}

/// Draws the backdrop at [url] under a shade that keeps the cards readable.
class BrowseBackdrop extends StatelessWidget {
  const BrowseBackdrop({
    super.key,
    required this.url,
    required this.enabled,
    this.shadeAlpha = 115,
    this.imageBuilder,
  });

  final ValueListenable<String?> url;
  final bool enabled;

  /// How strong the shade is over a backdrop. It's always 191 without one.
  final int shadeAlpha;

  /// Draws the image in place of the plain crossfade.
  final Widget Function(String url)? imageBuilder;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: url,
    builder: (context, value, _) {
      final shown = enabled ? value : null;
      return PreviewRunOut(
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (shown != null)
              imageBuilder?.call(shown) ??
                  FullscreenBackdropSwitcher(
                    imageUrl: shown,
                    duration: BackgroundService.transitionDuration,
                  ),
            ColoredBox(
              color: AppColorScheme.background.withAlpha(
                shown == null ? 191 : shadeAlpha,
              ),
            ),
          ],
        ),
      );
    },
  );
}
