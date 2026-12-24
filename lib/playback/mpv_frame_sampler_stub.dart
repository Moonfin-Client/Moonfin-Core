import 'mpv_crop_capabilities.dart';
import 'mpv_frame_sample.dart';

MpvCropCapabilities probeMpvCropCapabilities() => const MpvCropCapabilities();

class MpvFrameSampler {
  Future<MpvFrameSample?> capture(int handle, int width, int height) async =>
      null;
}
