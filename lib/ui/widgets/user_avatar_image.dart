import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:server_core/server_core.dart';

import 'image_source.dart';
import 'paced_network_image.dart';

/// A user's avatar from [url], painted [size] points square, or [fallback]
/// when there's none or it fails to load.
///
/// Two things plain image widgets can't do:
///
/// - **Placeholder URLs.** A server can hand out a URL to be resolved first
///   (`CachedNetworkImageProvider.urlResolver`, which a Silo client does for
///   a profile it hasn't read yet). It's resolved here before loading.
/// - **SVG avatars.** Silo's preset avatars are SVG (its bundled set, or
///   DiceBear). Those are drawn with `flutter_svg`, and anything else loads
///   as a bitmap, decoded at the painted size.
///
/// An avatar behind a placeholder URL that can't be resolved or fails to
/// load is tried again twice (after [retryDelays]) before the fallback
/// stays: a Silo avatar lookup can fail while a switch of account or profile
/// is still settling. Other URLs aren't tried again.
class UserAvatarImage extends StatefulWidget {
  const UserAvatarImage({
    super.key,
    required this.url,
    required this.size,
    required this.fallback,
  });

  final String? url;
  final double size;
  final Widget fallback;

  /// The waits before each new try of an avatar that didn't load.
  static const retryDelays = [Duration(seconds: 2), Duration(seconds: 6)];

  @override
  State<UserAvatarImage> createState() => _UserAvatarImageState();
}

class _UserAvatarImageState extends State<UserAvatarImage> {
  String? _resolved;
  int _generation = 0;
  int _attempt = 0;
  Timer? _retry;
  bool _placeholder = false;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant UserAvatarImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _retry?.cancel();
      _retry = null;
      _attempt = 0;
      _resolve();
    }
  }

  @override
  void dispose() {
    _retry?.cancel();
    super.dispose();
  }

  /// Tries a placeholder avatar again after the next of
  /// [UserAvatarImage.retryDelays], unless a try is already waiting or none
  /// are left.
  void _retryLater() {
    final delays = UserAvatarImage.retryDelays;
    if (!_placeholder || _retry != null || _attempt >= delays.length) return;
    _retry = Timer(delays[_attempt], () {
      _retry = null;
      if (!mounted) return;
      // Counted only now: the count keys the image, so a rebuild before the
      // wait is over doesn't start the new try early.
      setState(() {
        _attempt++;
        _resolve();
      });
    });
  }

  void _resolve() {
    final generation = ++_generation;
    final url = widget.url;
    if (url == null || url.isEmpty) {
      _resolved = null;
      return;
    }
    final pending = CachedNetworkImageProvider.urlResolver?.call(url);
    _placeholder = pending != null;
    if (pending == null) {
      _resolved = url;
      return;
    }
    _resolved = null;
    void settle(String? value) {
      if (!mounted || generation != _generation) return;
      setState(() => _resolved = value);
      if (value == null || value.isEmpty) _retryLater();
    }

    pending.then(settle, onError: (_) => settle(null));
  }

  @override
  Widget build(BuildContext context) {
    final url = _resolved;
    if (url == null || url.isEmpty) return widget.fallback;
    if (isSvgImageUrl(url)) {
      return SvgPicture.network(
        url,
        // A new try is a new load: the same URL alone reuses the failed one.
        key: ValueKey(_attempt),
        headers: serverImageHeaders,
        width: widget.size,
        height: widget.size,
        fit: BoxFit.cover,
        placeholderBuilder: (_) => widget.fallback,
        errorBuilder: _failed,
      );
    }
    return Image(
      // A new try is a new load: a failed one isn't kept in the image cache.
      key: ValueKey(_attempt),
      image: ResizeImage.resizeIfNeeded(
        ArtworkDecode.widthFor(
          widget.size,
          MediaQuery.devicePixelRatioOf(context),
        ),
        null,
        PacedNetworkImage(url, headers: serverImageHeaders),
      ),
      fit: BoxFit.cover,
      width: widget.size,
      height: widget.size,
      errorBuilder: _failed,
    );
  }

  Widget _failed(BuildContext context, Object error, StackTrace? stack) {
    _retryLater();
    return widget.fallback;
  }
}

/// Whether [url] names an SVG image: an `.svg` path, or a path ending in
/// `/svg` (DiceBear's `…/9.x/<style>/svg?seed=…`).
bool isSvgImageUrl(String url) {
  final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
  return path.endsWith('.svg') || path.endsWith('/svg');
}
