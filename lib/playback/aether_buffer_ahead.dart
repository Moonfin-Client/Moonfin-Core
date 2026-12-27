/// The buffer ahead setting as the window AetherEngine reads ahead, in its
/// segments of about four seconds. Null leaves the engine's own window of
/// about 40 seconds.
int? aetherForwardBufferSegments(String bufferAhead) {
  // 2700 segments, about three hours, is the most the engine takes.
  if (bufferAhead == 'whole') return 2700;
  final seconds = int.tryParse(bufferAhead);
  return seconds == null ? null : (seconds / 4).ceil();
}
