/// Throws for a member of a Moonfin API that Silo has no counterpart for
/// (playlists, deleting media, Jellyfin's playback reporting, remote
/// sessions), so an unexpected call is a readable error naming the member.
/// A class answers its whole interface this way from `noSuchMethod`.
Never siloUnsupported(String api, Invocation invocation) {
  final name = invocation.memberName
      .toString()
      .replaceFirst('Symbol("', '')
      .replaceFirst('")', '')
      .replaceFirst('=', '');
  throw UnsupportedError('$api.$name is not supported on Silo');
}

