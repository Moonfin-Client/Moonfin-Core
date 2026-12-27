import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

/// How much media an MP4 file holds, or null when it isn't an MP4 or carries
/// no timing. A transcode the server streams is a fragmented MP4 whose header
/// says nothing about its length, so the fragments are added up instead.
Future<Duration?> readMp4Duration(File file) async {
  final raf = await file.open();
  try {
    final length = await raf.length();
    final tracks = <int, _Track>{};
    double? movieSeconds;
    var fragmented = false;
    var offset = 0;
    while (offset + 8 <= length) {
      await raf.setPosition(offset);
      final header = ByteData.sublistView(await raf.read(16));
      if (header.lengthInBytes < 8) break;
      final type = _type(header, 0);
      var size = header.getUint32(0);
      var headerSize = 8;
      if (size == 1) {
        if (header.lengthInBytes < 16) break;
        size = header.getUint64(8);
        headerSize = 16;
      } else if (size == 0) {
        size = length - offset;
      }
      if (size < headerSize || offset + size > length) break;
      if (type == 'moov' || type == 'moof') {
        await raf.setPosition(offset + headerSize);
        final body = ByteData.sublistView(await raf.read(size - headerSize));
        if (type == 'moov') {
          movieSeconds = _readMoov(body, tracks);
        } else {
          fragmented = true;
          _readMoof(body, tracks);
        }
      }
      offset += size;
    }
    final seconds = fragmented
        ? tracks.values
              .where((t) => t.timescale > 0)
              .fold(0.0, (longest, t) => math.max(longest, t.end / t.timescale))
        : movieSeconds ?? 0;
    if (seconds <= 0) return null;
    return Duration(microseconds: (seconds * 1e6).round());
  } on RangeError {
    return null;
  } finally {
    await raf.close();
  }
}

class _Track {
  int timescale = 0;
  int defaultSampleDuration = 0;
  int end = 0;
}

double? _readMoov(ByteData moov, Map<int, _Track> tracks) {
  double? movieSeconds;
  for (final (type, box) in _boxes(moov)) {
    switch (type) {
      case 'mvhd':
        final (timescale, duration) = _timescaleAndDuration(box);
        if (timescale > 0) movieSeconds = duration / timescale;
      case 'trak':
        int? id;
        var timescale = 0;
        for (final (type, child) in _boxes(box)) {
          if (type == 'tkhd') {
            id = child.getUint32(child.getUint8(0) == 1 ? 20 : 12);
          } else if (type == 'mdia') {
            for (final (type, grandchild) in _boxes(child)) {
              if (type == 'mdhd') {
                timescale = _timescaleAndDuration(grandchild).$1;
              }
            }
          }
        }
        if (id != null) {
          tracks.putIfAbsent(id, _Track.new).timescale = timescale;
        }
      case 'mvex':
        for (final (type, child) in _boxes(box)) {
          if (type != 'trex') continue;
          final track = tracks.putIfAbsent(child.getUint32(4), _Track.new);
          track.defaultSampleDuration = child.getUint32(12);
        }
    }
  }
  return movieSeconds;
}

void _readMoof(ByteData moof, Map<int, _Track> tracks) {
  for (final (type, traf) in _boxes(moof)) {
    if (type != 'traf') continue;
    _Track? track;
    int? defaultDuration;
    int? start;
    var total = 0;
    for (final (type, box) in _boxes(traf)) {
      switch (type) {
        case 'tfhd':
          final flags = box.getUint32(0) & 0xFFFFFF;
          track = tracks.putIfAbsent(box.getUint32(4), _Track.new);
          var at = 8;
          if (flags & 0x1 != 0) at += 8;
          if (flags & 0x2 != 0) at += 4;
          if (flags & 0x8 != 0) defaultDuration = box.getUint32(at);
        case 'tfdt':
          start = box.getUint8(0) == 1 ? box.getUint64(4) : box.getUint32(4);
        case 'trun':
          final flags = box.getUint32(0) & 0xFFFFFF;
          final count = box.getUint32(4);
          var at = 8;
          if (flags & 0x1 != 0) at += 4;
          if (flags & 0x4 != 0) at += 4;
          if (flags & 0x100 == 0) {
            total +=
                count * (defaultDuration ?? track?.defaultSampleDuration ?? 0);
          } else {
            final stride =
                4 * _sampleFields.where((f) => flags & f != 0).length;
            for (var i = 0; i < count; i++) {
              total += box.getUint32(at + i * stride);
            }
          }
      }
    }
    if (track == null) continue;
    track.end = math.max(track.end, (start ?? track.end) + total);
  }
}

// The per-sample trun fields: duration, size, flags and composition offset.
const _sampleFields = [0x100, 0x200, 0x400, 0x800];

/// The timescale and duration of an mvhd or mdhd box, which share a layout.
(int, int) _timescaleAndDuration(ByteData box) => box.getUint8(0) == 1
    ? (box.getUint32(20), box.getUint64(24))
    : (box.getUint32(12), box.getUint32(16));

Iterable<(String, ByteData)> _boxes(ByteData data) sync* {
  var at = 0;
  while (at + 8 <= data.lengthInBytes) {
    var size = data.getUint32(at);
    var headerSize = 8;
    if (size == 1) {
      if (at + 16 > data.lengthInBytes) return;
      size = data.getUint64(at + 8);
      headerSize = 16;
    } else if (size == 0) {
      size = data.lengthInBytes - at;
    }
    if (size < headerSize || at + size > data.lengthInBytes) return;
    yield (
      _type(data, at),
      ByteData.sublistView(data, at + headerSize, at + size),
    );
    at += size;
  }
}

String _type(ByteData data, int at) =>
    String.fromCharCodes(Uint8List.sublistView(data, at + 4, at + 8));
