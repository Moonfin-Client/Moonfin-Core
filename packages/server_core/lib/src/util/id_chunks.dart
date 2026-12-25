/// How many item ids go into one request that carries them in its URL. More
/// than this can run past the length a server or a proxy in front of it takes.
const maxIdsPerRequest = 100;

/// [ids] in lists of at most [maxIdsPerRequest], in the order they came.
Iterable<List<String>> idChunks(List<String> ids) sync* {
  for (var start = 0; start < ids.length; start += maxIdsPerRequest) {
    final end = start + maxIdsPerRequest;
    yield ids.sublist(start, end < ids.length ? end : ids.length);
  }
}
