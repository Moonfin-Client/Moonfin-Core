import '../../util/detail_trailer.dart';

/// Opens a YouTube link in the YouTube app where there is one, and in the
/// browser otherwise. It lives apart from both players so the trailer page
/// finds it on the web too. Swapped out in tests.
Future<bool> Function(Uri link) openYouTubeLink = (link) =>
    launchTrailerExternally(link.toString());
