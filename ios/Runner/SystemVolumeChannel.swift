import AVFoundation
import Flutter

/// Sends the device volume to Flutter while a player's volume control listens.
final class SystemVolumeChannel: NSObject, FlutterStreamHandler {
    private var observation: NSKeyValueObservation?

    init(messenger: FlutterBinaryMessenger) {
        super.init()
        FlutterEventChannel(name: "moonfin/system_volume", binaryMessenger: messenger)
            .setStreamHandler(self)
    }

    func onListen(withArguments arguments: Any?, eventSink: @escaping FlutterEventSink)
        -> FlutterError?
    {
        observation = AVAudioSession.sharedInstance().observe(\.outputVolume, options: [.new]) {
            _, change in
            guard let volume = change.newValue else { return }
            DispatchQueue.main.async { eventSink(Double(volume)) }
        }
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        observation = nil
        return nil
    }
}
