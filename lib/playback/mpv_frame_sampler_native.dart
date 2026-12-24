import 'dart:ffi';
import 'dart:isolate';

import 'package:ffi/ffi.dart';
import 'package:media_kit/generated/libmpv/bindings.dart' as mpv;
// Use the same library as media_kit's player and screenshot implementation.
// ignore: implementation_imports
import 'package:media_kit/src/player/native/core/native_library.dart';

import 'mpv_crop_capabilities.dart';
import 'mpv_frame_sample.dart';

/// Probe once on a disposable, uninitialized handle. No player options,
/// media or filter metadata are touched on the playback handle.
MpvCropCapabilities probeMpvCropCapabilities() {
  try {
    final api = mpv.MPV(DynamicLibrary.open(NativeLibrary.path));
    final handle = api.mpv_create();
    if (handle == nullptr) return const MpvCropCapabilities();
    try {
      return using(
        (arena) => MpvCropCapabilities.probe((name, value) {
          final status = api.mpv_set_option_string(
            handle,
            name.toNativeUtf8(allocator: arena).cast(),
            value.toNativeUtf8(allocator: arena).cast(),
          );
          return status >= 0;
        }),
      );
    } finally {
      api.mpv_destroy(handle);
    }
  } catch (_) {
    return const MpvCropCapabilities();
  }
}

class MpvFrameSampler {
  bool _busy = false;

  Future<MpvFrameSample?> capture(int handle, int width, int height) async {
    if (_busy || handle == 0 || width <= 0 || height <= 0) return null;
    _busy = true;
    final path = NativeLibrary.path;
    final api = mpv.MPV(DynamicLibrary.open(path));
    final name = 'moonfin-crop-sample'.toNativeUtf8();
    // Own a client reference while the worker runs, including player teardown.
    final client = api.mpv_create_client(
      Pointer<mpv.mpv_handle>.fromAddress(handle),
      name.cast(),
    );
    calloc.free(name);
    try {
      if (client == nullptr) return null;
      final address = client.address;
      return await Isolate.run(() => _capture(path, address, width, height));
    } finally {
      // The worker has completed before this client reference is released.
      if (client != nullptr) api.mpv_destroy(client);
      _busy = false;
    }
  }
}

MpvFrameSample? _capture(String path, int address, int width, int height) {
  final watch = Stopwatch()..start();
  final api = mpv.MPV(DynamicLibrary.open(path));
  final client = Pointer<mpv.mpv_handle>.fromAddress(address);
  // --screenshot-sw: the software scaler converts on its own thread.
  // The default asks the VO to render the shot, which reinitializes the
  // renderer and can interrupt playback. Caller skips this when the frame
  // is a zero-copy hardware surface libswscale cannot convert.
  final option = 'screenshot-sw'.toNativeUtf8();
  final previous = api.mpv_get_property_string(client, option.cast());
  final enabled = 'yes'.toNativeUtf8();
  final result = calloc<mpv.mpv_node>();
  // Older mpv accepts only the capture mode. Its default is bgr0, as on
  // newer versions, so check the result instead of passing a format argument.
  final args = [
    'screenshot-raw',
    'video',
  ].map((value) => value.toNativeUtf8()).toList();
  final argv = calloc<Pointer<Char>>(args.length + 1);
  for (var i = 0; i < args.length; i++) {
    argv[i] = args[i].cast();
  }
  try {
    if (previous == nullptr ||
        api.mpv_set_property_string(client, option.cast(), enabled.cast()) <
            0) {
      return null;
    }
    int status;
    try {
      status = api.mpv_command_ret(client, argv.cast(), result);
    } finally {
      api.mpv_set_property_string(client, option.cast(), previous);
    }
    if (status < 0 || result.ref.format != mpv.mpv_format.MPV_FORMAT_NODE_MAP) {
      return null;
    }
    final map = result.ref.u.list.ref;
    var w = 0, h = 0, stride = 0;
    String? format;
    Pointer<mpv.mpv_byte_array>? data;
    for (var i = 0; i < map.num; i++) {
      final key = map.keys[i].cast<Utf8>().toDartString();
      final value = map.values[i];
      if (value.format == mpv.mpv_format.MPV_FORMAT_INT64) {
        if (key == 'w') w = value.u.int64;
        if (key == 'h') h = value.u.int64;
        if (key == 'stride') stride = value.u.int64;
      } else if (key == 'format' &&
          value.format == mpv.mpv_format.MPV_FORMAT_STRING) {
        format = value.u.string.cast<Utf8>().toDartString();
      } else if (key == 'data' &&
          value.format == mpv.mpv_format.MPV_FORMAT_BYTE_ARRAY) {
        data = value.u.ba;
      }
    }
    if (format != 'bgr0' ||
        data == null ||
        data == nullptr ||
        w <= 0 ||
        h <= 0 ||
        stride < w * 4 ||
        data.ref.size < stride * h) {
      return null;
    }
    final pixels = data.ref.data.cast<Uint8>().asTypedList(data.ref.size);
    final rect = scanMpvBgra(
      pixels,
      width: w,
      height: h,
      stride: stride,
      sourceWidth: width,
      sourceHeight: height,
    );
    return MpvFrameSample(rect: rect, elapsed: watch.elapsed);
  } finally {
    api.mpv_free_node_contents(result);
    calloc.free(result);
    for (final arg in args) {
      calloc.free(arg);
    }
    calloc.free(argv);
    if (previous != nullptr) api.mpv_free(previous.cast());
    calloc.free(option);
    calloc.free(enabled);
  }
}
