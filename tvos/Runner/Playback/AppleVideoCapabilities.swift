import VideoToolbox

#if os(macOS)
import AppKit
#else
import UIKit
#endif

/// What an iPhone, iPad or Mac decodes and shows, for the device profile. HEVC
/// and H.264 decode in hardware everywhere this builds. AV1 has hardware on the
/// newest chips with software covering the rest, and VP9, MPEG-2, VC-1 and
/// interlaced H.264 route through the engine's software path.
///
/// Every iOS device that reaches the deployment floor has an HDR capable
/// screen. A Mac may be driving anything, so there HDR and Dolby Vision are
/// advertised only when the display has the headroom to show them, and an SDR
/// monitor gets a tone mapped transcode instead. Profile 5 is advertised on any
/// display, since AVPlayer tone maps it where the chip decodes Dolby Vision.
enum AppleVideoCapabilities {
    private static var displaySupportsHdr: Bool {
        #if os(macOS)
            guard let screen = NSScreen.main else { return false }
            return screen.maximumPotentialExtendedDynamicRangeColorComponentValue > 1.0
        #else
            return true
        #endif
    }

    private static var deviceModel: String {
        #if os(macOS)
            return "Mac"
        #else
            return UIDevice.current.model
        #endif
    }

    // Even an M1 decodes heavy 4K HDR10 AV1 at about 2.9x real time, so Apple
    // Silicon Macs and M1 or M2 iPads lift the 1080p SDR cap. Those iPads are
    // the only iOS devices with 8 GB or more and no AV1 hardware. iOS reports a
    // little under the real size, which is why the check is 7 GB.
    private static var softwareAv1HandlesUhd: Bool {
        #if os(macOS) && arch(arm64)
            return true
        #elseif os(iOS)
            return ProcessInfo.processInfo.physicalMemory >= 7 << 30
        #else
            return false
        #endif
    }

    static func deviceProfileCapabilities() -> [String: Any] {
        let hardwareAv1 = VTIsHardwareDecodeSupported(kCMVideoCodecType_AV1)
        let fullAv1 = hardwareAv1 || softwareAv1HandlesUhd
        let av1Width = fullAv1 ? 3840 : 1920
        let av1Height = fullAv1 ? 2160 : 1080
        let hdr = displaySupportsHdr
        return [
            "supportsAvc": true,
            "avcMainLevel": 52,
            "supportsAvcHigh10": true,
            "avcHigh10Level": 52,
            "supportsHevc": true,
            "hevcMainLevel": 153,
            "supportsHevcMain10": true,
            "hevcMain10Level": 153,
            "supportsHevcDolbyVision": hdr,
            "supportsHevcDolbyVisionEl": hdr,
            "supportsHevcHdr10": hdr,
            "supportsHevcHdr10Plus": hdr,
            "supportsDvP5": hdr || VTIsHardwareDecodeSupported(kCMVideoCodecType_DolbyVisionHEVC),
            "supportsDvP7": hdr,
            "supportsDvP8": hdr,
            "knownHevcDoviHdr10PlusBug": false,
            "supportsVc1": true,
            "supportsAv1": true,
            "supportsAv1Main10": true,
            "supportsAv1Hdr10": fullAv1 && hdr,
            "supportsAv1Hdr10Plus": false,
            "supportsAv1DolbyVision": false,
            "maxResolutionAvc": ["width": 3840, "height": 2160],
            "maxResolutionHevc": ["width": 3840, "height": 2160],
            "maxResolutionAv1": ["width": av1Width, "height": av1Height],
            "maxResolutionVc1": ["width": 1920, "height": 1080],
            "deviceModel": deviceModel,
        ]
    }
}
