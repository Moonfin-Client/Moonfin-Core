import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/media3_player_backend.dart';

import 'media_segment_fakes.dart' show testPrefs;

Future<Media3PlayerBackend> media3Backend(
  List<MethodCall> calls, {
  Future<void> Function(MethodCall)? onCall,
  bool? previewAccepted = true,
}) async {
  final prefs = await testPrefs();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const control = MethodChannel('moonfin/media3_video_control');
  const events = MethodChannel('moonfin/media3_video_events');
  messenger.setMockMethodCallHandler(control, (call) async {
    calls.add(call);
    await onCall?.call(call);
    if (call.method == 'setSource' &&
        (call.arguments as Map)['preview'] == true) {
      return previewAccepted;
    }
    return null;
  });
  messenger.setMockMethodCallHandler(events, (_) async => null);
  final backend = Media3PlayerBackend(prefs);
  addTearDown(() {
    backend.dispose();
    prefs.dispose();
    messenger.setMockMethodCallHandler(control, null);
    messenger.setMockMethodCallHandler(events, null);
  });
  return backend;
}
