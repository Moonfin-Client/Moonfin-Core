import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/background_service.dart';

/// The card a [HomeRowList] last settled on, shown in its info band and
/// behind its rows. The short waits keep a held D-pad from loading every card
/// it passes.
class HomeRowSelection {
  HomeRowSelection({
    required this.isOnTop,
    this.onSelected,
    this.useCinemaTiming,
  }) {
    backdropUrl.value = _backgrounds.currentUrl;
    _backdropSub = _backgrounds.backgroundStream.listen(
      (url) => backdropUrl.value = url,
    );
  }

  static const _selectionDelay = Duration(milliseconds: 150);
  static const _backdropDelay = Duration(milliseconds: 200);

  /// Whether the rows' page is the one showing. A page opened over it before
  /// the waits run out has set the shared backdrop to its own.
  final bool Function() isOnTop;

  /// Runs with each card once it settles, before its backdrop loads.
  final ValueChanged<AggregatedItem?>? onSelected;
  final bool Function()? useCinemaTiming;

  final item = ValueNotifier<AggregatedItem?>(null);

  /// The backdrop behind the rows. Other screens set it too.
  final backdropUrl = ValueNotifier<String?>(null);

  final _backgrounds = GetIt.instance<BackgroundService>();
  StreamSubscription<String?>? _backdropSub;
  Timer? _selectionTimer;
  Timer? _backdropTimer;

  /// Settles on [card]. [preserveBackground] leaves the backdrop to whatever
  /// owns it, as the Aya media bar does.
  void select(AggregatedItem? card, {bool preserveBackground = false}) {
    _selectionTimer?.cancel();
    if (useCinemaTiming?.call() ?? false) {
      _backdropTimer?.cancel();
      _selectionTimer = Timer(const Duration(milliseconds: 180), () {
        item.value = card;
        onSelected?.call(card);
        if (!preserveBackground && isOnTop()) {
          _backgrounds.setBackground(card, context: BlurContext.browsing);
        }
      });
      return;
    }
    _selectionTimer = Timer(_selectionDelay, () {
      item.value = card;
      onSelected?.call(card);
      _backdropTimer?.cancel();
      if (preserveBackground) return;
      _backdropTimer = Timer(_backdropDelay, () {
        if (!isOnTop()) return;
        _backgrounds.setBackground(card, context: BlurContext.browsing);
      });
    });
  }

  void dispose() {
    _selectionTimer?.cancel();
    _backdropTimer?.cancel();
    _backdropSub?.cancel();
    item.dispose();
    backdropUrl.dispose();
  }
}
