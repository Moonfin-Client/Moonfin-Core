import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Bytes that only a Windows-1250 (Central European) file uses for letters:
/// the C1 range, which Latin-1 files leave unused, and the Polish letters
/// that sit elsewhere in ISO 8859-1.
const Set<int> _cp1250Markers = {
  0x8C, 0x8F, 0x9C, 0x9F, 0xA3, 0xA5, 0xB3, 0xB9, //
};

/// Windows-1250 for the bytes 0x80..0xFF. The five bytes it leaves undefined
/// come out as their Latin-1 code point.
const String _cp1250High =
    '€\u0081‚\u0083„…†‡\u0088‰Š‹ŚŤŽŹ'
    '\u0090‘’“”•–—\u0098™š›śťžź'
    ' ˇ˘Ł¤Ą¦§¨©Ş«¬­®Ż'
    '°±˛ł´µ¶·¸ąş»Ľ˝ľż'
    'ŔÁÂĂÄĹĆÇČÉĘËĚÍÎĎ'
    'ĐŃŇÓÔŐÖ×ŘŮÚŰÜÝŢß'
    'ŕáâăäĺćçčéęëěíîď'
    'đńňóôőö÷řůúűüýţ˙';

/// Decodes the bytes of a subtitle file: UTF-8 (a byte order mark is dropped)
/// or, when the bytes are not valid UTF-8, Windows-1250 if they look like it
/// and Latin-1 otherwise, the two encodings older Polish and Western
/// European subtitle files come in.
String decodeSubtitleBytes(Uint8List bytes) {
  var data = bytes;
  if (data.length >= 3 &&
      data[0] == 0xEF &&
      data[1] == 0xBB &&
      data[2] == 0xBF) {
    data = Uint8List.sublistView(data, 3);
  }
  try {
    return utf8.decode(data);
  } on FormatException {
    final useCp1250 = data.any(_cp1250Markers.contains);
    if (!useCp1250) return latin1.decode(data);
    final buffer = StringBuffer();
    for (final byte in data) {
      buffer.write(
        byte < 0x80 ? String.fromCharCode(byte) : _cp1250High[byte - 0x80],
      );
    }
    return buffer.toString();
  }
}

/// The text of a subtitle file with everything that differs between two
/// copies of the same subtitles dropped: the encoding, a byte order mark,
/// line ending style (CRLF and CR become LF) and trailing whitespace.
String normalizeSubtitleText(Uint8List bytes) {
  final text = decodeSubtitleBytes(bytes)
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n');
  return text
      .split('\n')
      .map((line) => line.trimRight())
      .join('\n')
      .trimRight();
}

/// SHA-256 of [normalizeSubtitleText], as hex. Two subtitle files with the
/// same text have the same fingerprint however they were saved.
String subtitleFingerprint(Uint8List bytes) =>
    sha256.convert(utf8.encode(normalizeSubtitleText(bytes))).toString();
