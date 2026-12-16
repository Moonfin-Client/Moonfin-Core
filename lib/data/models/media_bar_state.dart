import 'media_bar_slide_item.dart';

sealed class MediaBarState {
  const MediaBarState();
}

class MediaBarLoading extends MediaBarState {
  const MediaBarLoading();
}

class MediaBarReady extends MediaBarState {
  final List<MediaBarSlideItem> items;

  /// The same slides as before with their new release labels added.
  final bool labelsOnly;
  const MediaBarReady(this.items, {this.labelsOnly = false});
}

class MediaBarError extends MediaBarState {
  final Object error;
  const MediaBarError(this.error);
}

class MediaBarDisabled extends MediaBarState {
  const MediaBarDisabled();
}
