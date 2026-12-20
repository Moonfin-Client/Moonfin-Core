import AVFoundation
import Flutter
import UIKit

/// Exposes a lightweight audio-capability probe to Dart on tvOS.
///
/// Unlike Android there is no API for a third-party app to learn the receiver's
/// supported codecs, so this probe reports decode-everything and focuses on what
/// tvOS does expose: the output channel count and the route. That drives
/// multichannel-PCM vs stereo-downmix through the shared device-profile builder.
///
/// Method channel `moonfin/appletv_audio` (methods `audioCapabilities` and
/// `activateSession`) +
/// event channel `moonfin/appletv_audio_events` (pushes on route changes).
/// The method channel also tells Dart when the system takes the sound and when
/// it gives it back.
final class AppleTvAudioChannel: NSObject {
    private let methodChannel: FlutterMethodChannel
    private let eventChannel: FlutterEventChannel
    private var eventSink: FlutterEventSink?

    init(messenger: FlutterBinaryMessenger) {
        methodChannel = FlutterMethodChannel(
            name: "moonfin/appletv_audio", binaryMessenger: messenger)
        eventChannel = FlutterEventChannel(
            name: "moonfin/appletv_audio_events", binaryMessenger: messenger)
        super.init()
        methodChannel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        eventChannel.setStreamHandler(self)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(interrupted(_:)),
            name: AVAudioSession.interruptionNotification,
            object: nil)
    }

    @objc private func interrupted(_ notification: Notification) {
        guard let raw = notification.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
            let type = AVAudioSession.InterruptionType(rawValue: raw)
        else { return }
        let options = AVAudioSession.InterruptionOptions(
            rawValue: notification.userInfo?[AVAudioSessionInterruptionOptionKey] as? UInt ?? 0)
        DispatchQueue.main.async { [methodChannel] in
            methodChannel.invokeMethod(
                type == .began ? "interruptionBegan" : "interruptionEnded",
                arguments: options.contains(.shouldResume))
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "audioCapabilities":
            result(AppleTvAudioChannel.currentCapabilities())
        case "activateSession":
            try? AVAudioSession.sharedInstance().setActive(true)
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Reads the current output capabilities, focused on the output channel count.
    static func currentCapabilities() -> [String: Any] {
        let session = AVAudioSession.sharedInstance()
        let maxChannels = max(2, resolvedMaxOutputChannels(session))
        let route = resolveRouteType(session)
        // The engine stream-copies AC3 and EAC3 into the fMP4 it hands AVPlayer, so those
        // reach HDMI as a bitstream and the system decides what the receiver gets. Every
        // other codec is decoded to PCM before the player sees it.
        let bitstreamsToHdmi = route == "hdmi"
        return [
            "maxPcmChannels": maxChannels,
            "activeRouteType": route,
            "routeSupportsHdAudio": false,
            "canDecodeAc3": true,
            "canDecodeEac3": true,
            "canDecodeDts": true,
            "canDecodeDtsHd": true,
            "canDecodeTrueHd": true,
            "canDecodeFlac": true,
            "canPassthroughAc3": bitstreamsToHdmi,
            "canPassthroughEac3": bitstreamsToHdmi,
            "canPassthroughEac3Joc": bitstreamsToHdmi,
            "canPassthroughDts": false,
            "canPassthroughDtsHd": false,
            "canPassthroughDtsX": false,
            "canPassthroughTrueHd": false,
            "canPassthroughTrueHdJoc": false,
        ]
    }

    private static func resolvedMaxOutputChannels(_ session: AVAudioSession) -> Int {
        // The Prismatic Engine leaves the session to the app, so every route needs this.
        if session.category != .playback {
            try? session.setCategory(.playback, mode: .moviePlayback, policy: .longFormAudio)
        }
        let current = session.maximumOutputNumberOfChannels
        if current > 2 {
            return current
        }
        do {
            try session.setActive(true)
            let negotiated = session.maximumOutputNumberOfChannels
            if negotiated > 2 {
                try? session.setPreferredOutputNumberOfChannels(negotiated)
            }
            return negotiated
        } catch {
            return current
        }
    }

    private static func resolveRouteType(_ session: AVAudioSession) -> String {
        for output in session.currentRoute.outputs where output.portType == .HDMI {
            return "hdmi"
        }
        return "other"
    }

    private func emit() {
        let caps = AppleTvAudioChannel.currentCapabilities()
        DispatchQueue.main.async { [weak self] in
            self?.eventSink?(caps)
        }
    }

    @objc private func routeChanged(_ notification: Notification) {
        emit()
    }
}

extension AppleTvAudioChannel: FlutterStreamHandler {
    func onListen(
        withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink
    ) -> FlutterError? {
        eventSink = events
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(routeChanged(_:)),
            name: AVAudioSession.routeChangeNotification,
            object: nil)
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        NotificationCenter.default.removeObserver(
            self, name: AVAudioSession.routeChangeNotification, object: nil)
        eventSink = nil
        return nil
    }
}
