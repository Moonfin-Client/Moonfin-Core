import 'dart:convert';
import 'dart:typed_data';

/// Make a seekable PGS sidecar from one complete Blu-ray SUP stream.
/// Only edit the Y fields in composition and window segments. Leave the
/// server's bytes, palette, object data and display times untouched.
/// Return null when no change is needed or the stream is unsupported.
Uint8List? croppedPgsTrack(
  Uint8List sup, {
  required int sourceHeight,
  required int top,
  required int height,
}) {
  if (top <= 0 || height <= 0 || top + height >= sourceHeight) return null;
  return _indexedPgs(sup, (cue) => cue.move(sourceHeight, top, height));
}

/// Raw SUP seeks may start halfway through a display set. The unmodified
/// sidecar needs the same index as the cropped one when switching back.
Uint8List? indexedPgsTrack(Uint8List sup) => _indexedPgs(sup, null);

Uint8List? _indexedPgs(Uint8List sup, bool? Function(_DisplaySet)? move) {
  final input = ByteData.sublistView(sup);
  final cues = <_DisplaySet>[];
  _DisplaySet? cue;
  var moved = move == null;
  for (var p = 0; p < sup.length;) {
    if (p + 13 > sup.length || input.getUint16(p) != 0x5047) return null;
    final pts = (input.getUint32(p + 2) / 90).round();
    final type = sup[p + 10];
    final size = input.getUint16(p + 11);
    p += 13;
    if (p + size > sup.length) return null;
    // Matroska carries the three-byte segment header without SUP's PG/PTS/DTS.
    final segment = Uint8List.sublistView(sup, p - 3, p + size);
    final data = ByteData.sublistView(sup, p, p + size);
    if (type == 0x16) {
      if (cue != null ||
          size < 11 ||
          cues.length >= 30000 ||
          (cues.isNotEmpty && pts <= cues.last.ms)) {
        return null;
      }
      cue = _DisplaySet(pts);
    }
    if (cue == null || cue.segments.length >= 256) return null;
    cue.segments.add(segment);
    switch (type) {
      case 0x16: // Presentation composition
        final count = data.getUint8(10);
        // Handle independent events, including two-object signs/dialogue.
        // Palette updates and cropped objects can depend on earlier packets.
        if (count > 2 ||
            size != 11 + count * 8 ||
            (count > 0 && data.getUint8(7) != 0x80)) {
          return null;
        }
        cue.count = count;
      case 0x17: // Windows
        if (size < 1 ||
            size != 1 + data.getUint8(0) * 9 ||
            cue.windows != null) {
          return null;
        }
        cue.windows = cue.segments.length - 1;
      case 0x14: // Palette
        if (size < 7 || (size - 2) % 5 != 0) return null;
        cue.hasPalette = true;
      case 0x15: // Object data, possibly split across multiple segments
        if (size < 4) return null;
        final id = data.getUint16(0);
        final flags = data.getUint8(3);
        if (flags & 0x80 != 0) {
          if (size < 11 || cue.remaining != 0 || cue.objects.containsKey(id)) {
            return null;
          }
          cue.objects[id] = (data.getUint16(7), data.getUint16(9));
          cue.remaining = data.getUint8(4) * 65536 + data.getUint16(5);
          cue.objectId = id;
          cue.remaining -= size - 7;
        } else {
          if (cue.remaining == 0 || cue.objectId != id) return null;
          cue.remaining -= size - 4;
        }
        if (cue.remaining < 0 || (flags & 0x40 != 0) != (cue.remaining == 0)) {
          return null;
        }
      case 0x80: // End of display set
        if (size != 0 || cue.remaining != 0) return null;
        if (cue.count != 0 && move != null) {
          final changed = move(cue);
          if (changed == null) return null;
          moved |= changed;
        }
        cues.add(cue);
        cue = null;
      default:
        return null;
    }
    p += size;
  }
  if (!moved || cue != null || cues.isEmpty || cues.last.count != 0) {
    return null;
  }
  // Give backward seeks before the first subtitle a clear frame at zero.
  if (cues.first.ms > 0) {
    final clear = _DisplaySet(0);
    clear.segments.add(
      Uint8List.fromList([
        0x16,
        0,
        11,
        ...cues.first.segments.first.sublist(3, 8),
        0,
        0,
        0x80,
        0,
        0,
        0,
        0x80,
        0,
        0,
      ]),
    );
    cues.insert(0, clear);
  }
  return _matroska(cues);
}

class _DisplaySet {
  _DisplaySet(this.ms);

  final int ms;
  final segments = <Uint8List>[];
  final objects = <int, (int, int)>{};
  int count = 0;
  int? windows;
  int? objectId;
  int remaining = 0;
  bool hasPalette = false;

  bool? move(int sourceHeight, int top, int height) {
    final index = windows;
    if (index == null || !hasPalette) return null;
    final composition = segments.first.sublist(0);
    final windowsCopy = segments[index].sublist(0);
    final pcs = ByteData.sublistView(composition, 3);
    final wds = ByteData.sublistView(windowsCopy, 3);
    final cw = pcs.getUint16(0), ch = pcs.getUint16(2);
    if (cw == 0 || ch == 0) return null;
    final edits = <int, int>{};
    var fits = true;
    var moved = false;
    for (var i = 0; i < count; i++) {
      final p = 11 + i * 8;
      final object = objects[pcs.getUint16(p)];
      if (object == null || pcs.getUint8(p + 3) & 0x80 != 0) return null;
      final (w, h) = object;
      final x = pcs.getUint16(p + 4), y = pcs.getUint16(p + 6);
      if (w == 0 || h == 0 || x + w > cw || y + h > ch) return null;
      var win = 1;
      while (win < wds.lengthInBytes &&
          wds.getUint8(win) != pcs.getUint8(p + 2)) {
        win += 9;
      }
      if (win >= wds.lengthInBytes) return null;
      // Compare in common units. A 4K picture often has a 1080p PGS canvas.
      if (y * sourceHeight < top * ch ||
          (y + h) * sourceHeight > (top + height) * ch) {
        fits = false;
      }
      // mpv fits the full canvas into the cropped picture. Map the center
      // back into that canvas, retaining the original bitmap dimensions.
      final center = ((y + h / 2) * sourceHeight - top * ch) / height;
      final newY = (center - h / 2).round();
      final wy = wds.getUint16(win + 3), wh = wds.getUint16(win + 7);
      if (wh < h || wy + wh > ch || y < wy || y + h > wy + wh) return null;
      final newWin = (wy + newY - y).clamp(0, ch - wh);
      if (edits.containsKey(win) && edits[win] != newWin) fits = false;
      edits[win] = newWin;
      if (newY < 0 || newY + h > ch) return false;
      moved |= y != newY;
      pcs.setUint16(p + 6, newY);
    }
    // Never split a mixed cue or drop an object authored in either bar.
    if (!fits || !moved) return false;
    edits.forEach((win, y) => wds.setUint16(win + 3, y));
    segments.first = composition;
    segments[index] = windowsCopy;
    return true;
  }
}

// Raw SUP seeks can land in the middle of a bitmap. Give mpv one complete
// display set per Matroska block and a time index pointing to each cluster.
Uint8List _matroska(List<_DisplaySet> cues) {
  Uint8List u32(int n) => (ByteData(4)..setUint32(0, n)).buffer.asUint8List();
  List<int> header(int id, int size) => [
    ...u32(id).skip(4 - (id.bitLength + 7) ~/ 8),
    ...u32(0x10000000 | size),
  ];
  List<int> element(int id, List<int> data) => [
    ...header(id, data.length),
    ...data,
  ];
  List<int> number(int id, int n) => element(id, u32(n));
  final ebml = element(0x1a45dfa3, [
    ...element(0x4282, ascii.encode('matroska')),
    ...number(0x4287, 4),
    ...number(0x4285, 2),
  ]);
  final info = element(0x1549a966, [
    ...number(0x2ad7b1, 1000000), // milliseconds
    ...element(0x4d80, ascii.encode('Moonfin')),
    ...element(0x5741, ascii.encode('Moonfin')),
  ]);
  final tracks = element(
    0x1654ae6b,
    element(0xae, [
      ...number(0xd7, 1),
      ...number(0x73c5, 1),
      ...number(0x83, 17),
      ...element(0x86, ascii.encode('S_HDMV/PGS')),
    ]),
  );
  List<int> point(int time, int offset, int duration) => element(0xbb, [
    ...number(0xb3, time),
    ...element(0xb7, [
      ...number(0xf7, 1),
      ...number(0xf1, offset),
      ...number(0xb2, duration),
    ]),
  ]);
  // Fixed-width offsets let us size the index before writing the clusters.
  final indexSize = point(0, 0, 0).length * cues.length;
  final prefix = [...info, ...tracks, ...header(0x1c53bb6b, indexSize)];
  final index = BytesBuilder(copy: false);
  final clusters = BytesBuilder(copy: false);
  for (var i = 0; i < cues.length; i++) {
    final cue = cues[i];
    final duration = i + 1 < cues.length ? cues[i + 1].ms - cue.ms : 1;
    index.add(
      point(cue.ms, prefix.length + indexSize + clusters.length, duration),
    );
    final size = cue.segments.fold<int>(0, (n, part) => n + part.length);
    final block = [
      ...number(0x9b, duration),
      ...header(0xa1, size + 4),
      0x81,
      0,
      0,
      0,
    ];
    final cluster = [
      ...number(0xe7, cue.ms),
      ...header(0xa0, block.length + size),
      ...block,
    ];
    clusters.add([...header(0x1f43b675, cluster.length + size), ...cluster]);
    cue.segments.forEach(clusters.add);
  }
  return (BytesBuilder(copy: false)
        ..add(ebml)
        ..add(
          header(0x18538067, prefix.length + index.length + clusters.length),
        )
        ..add(prefix)
        ..add(index.takeBytes())
        ..add(clusters.takeBytes()))
      .takeBytes();
}
