import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/mpv_client_certificate.dart';
import 'package:moonfin/playback/multiview/multiview_player.dart';

void main() {
  test('only a position that moved counts as a picture', () async {
    const first = Duration(milliseconds: 40);
    const second = Duration(milliseconds: 80);
    expect(
      await MpvMultiviewPlayer.picturePositions(
        Stream.fromIterable([
          Duration.zero,
          Duration.zero,
          first,
          first,
          second,
          Duration.zero,
        ]),
      ).toList(),
      [first, second],
    );
  });

  test(
    'a certificate file another tile may be reading is left alone',
    () async {
      final dir = await Directory.systemTemp.createTemp('pem');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/host.crt');
      await Future.wait([
        for (var i = 0; i < 4; i++) writePemFile(file, 'one'),
      ]);
      expect(await file.readAsString(), 'one');

      final written = DateTime(2020);
      await file.setLastModified(written);
      await writePemFile(file, 'one');
      expect(await file.lastModified(), written);

      await writePemFile(file, 'two');
      expect(await file.readAsString(), 'two');
    },
  );
}
