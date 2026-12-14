import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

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
/// or, when the bytes are not valid UTF-8, Windows-1250, the encoding older
/// Polish and Central European subtitle files come in. Only one legacy
/// encoding is tried, so a given file always decodes the same way; a file in
/// another one (Windows-1252) decodes to the wrong letters and so is not
/// recognised as a copy of a UTF-8 subtitle.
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
