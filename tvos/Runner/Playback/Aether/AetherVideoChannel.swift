import AVFoundation
import AetherEngine
#if canImport(Flutter)
import Flutter
#elseif canImport(FlutterMacOS)
import FlutterMacOS
#endif

/// Playback channel driving the shared AetherPlayerWrapper for the Flutter
/// player on iOS, macOS and tvOS.
/// One wrapper lives for the app's lifetime while video surfaces attach and
/// detach around it, so background audio and PiP survive a route pop.
@MainActor
final class AetherVideoChannel: NSObject, FlutterStreamHandler {
    private let control: FlutterMethodChannel
    private let events: FlutterEventChannel
    private nonisolated(unsafe) var eventSink: FlutterEventSink?

    private var playerCreated = false

    private(set) lazy var player: AetherPlayerWrapper = {
        let created = AetherPlayerWrapper()
        created.onPlayerError = { [weak self] payload in
            self?.send(payload)
        }
        created.onNowPlayingCommand = { [weak self] payload in
            self?.send(payload)
        }
        self.playerCreated = true
        return created
    }()

    /// The wrapper if something has already asked for it, so PiP can look for
    /// a layer without building a player nobody is using.
    var playerIfCreated: AetherPlayerWrapper? { playerCreated ? player : nil }

    private var stateTimer: Timer?
    private var lastTextTrackCount = -1
    private var lastClosedCaptionCount = -1
    private var didComplete = false
    private var didReportTerminalError = false

    init(messenger: FlutterBinaryMessenger) {
        control = FlutterMethodChannel(
            name: "moonfin/ios_aether_control", binaryMessenger: messenger)
        events = FlutterEventChannel(
            name: "moonfin/ios_aether_events", binaryMessenger: messenger)
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            result(nil)
            Task { @MainActor in self?.handle(call) }
        }
        events.setStreamHandler(self)
    }

    nonisolated func onListen(withArguments arguments: Any?, eventSink: @escaping FlutterEventSink)
        -> FlutterError?
    {
        self.eventSink = eventSink
        return nil
    }

    nonisolated func onCancel(withArguments arguments: Any?) -> FlutterError? {
        eventSink = nil
        return nil
    }

    nonisolated private func send(_ payload: [String: Any]) {
        eventSink?(payload)
    }

    private func handle(_ call: FlutterMethodCall) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "setSource":
            setSource(args)
        case "updateRequestHeaders":
            var headers: [String: String] = [:]
            if let raw = args["headers"] as? [String: Any] {
                for (key, value) in raw { headers[key] = "\(value)" }
            }
            player.updateRequestHeaders(headers)
        case "play":
            player.resume()
        case "pause":
            player.pause()
        case "stop":
            player.stop()
            stopStateTimer()
        case "seek":
            player.seek(to: ms(args["positionMs"]))
        case "setSpeed":
            player.setRate((args["speed"] as? NSNumber)?.floatValue ?? 1.0)
        case "setVolume":
            let volume = (args["volume"] as? NSNumber)?.floatValue ?? 100
            player.setUserVolume(volume / 100.0)
        case "setAudioTrack":
            player.setAudioTrack((args["index"] as? NSNumber)?.int32Value ?? -1)
        case "setSubtitleTrack":
            let isExternal = (args["isExternalSubtitle"] as? Bool) == true
            let externalUrl = isExternal ? args["externalSubtitleUrl"] as? String : nil
            // The player keys its external tracks by the url addExternalSubtitle built,
            // and a downloaded sidecar comes back here as the bare path it was added
            // with, so it takes the same conversion or the lookup misses.
            player.selectSubtitleTrack(
                (args["index"] as? NSNumber)?.int32Value ?? -1,
                externalUrl: externalUrl.flatMap { urlFrom($0)?.absoluteString } ?? externalUrl
            )
        case "addExternalSubtitle":
            if let urlString = args["url"] as? String, let url = urlFrom(urlString) {
                player.addSubtitle(
                    url: url,
                    title: args["title"] as? String,
                    language: args["language"] as? String)
            }
        case "setClosedCaptionTrack":
            player.setClosedCaptionTrack((args["id"] as? NSNumber)?.int32Value ?? 0)
        case "disableSubtitleTrack":
            player.disableSubtitles()
        case "setSecondarySubtitle":
            player.setSecondarySubtitle(
                embeddedTrackId: (args["embeddedTrackId"] as? NSNumber)?.intValue,
                url: (args["url"] as? String).flatMap { urlFrom($0) })
        case "setSecondarySubtitleDelay":
            player.setSecondarySubtitleDelay(ms(args["delayMs"]))
        case "configureSecondarySubtitleStyle":
            player.configureSecondarySubtitleStyle(
                fontSize: (args["fontSize"] as? NSNumber)?.doubleValue,
                verticalOffset: (args["verticalOffset"] as? NSNumber)?.doubleValue,
                textColor: (args["textColor"] as? NSNumber)?.intValue)
        case "setAudioDelay":
            player.setAudioDelay(ms(args["delayMs"]))
        case "setSubtitleDelay":
            player.setSubtitleDelay(ms(args["delayMs"]))
        case "configureSubtitleStyle":
            player.applySubtitleStyle(
                textColor: (args["textColor"] as? NSNumber)?.intValue,
                backgroundColor: (args["backgroundColor"] as? NSNumber)?.intValue,
                strokeColor: (args["strokeColor"] as? NSNumber)?.intValue,
                fontSize: (args["fontSize"] as? NSNumber)?.doubleValue,
                fontWeight: (args["fontWeight"] as? NSNumber)?.intValue,
                verticalOffset: (args["verticalOffset"] as? NSNumber)?.doubleValue,
                strokeScale: (args["strokeScale"] as? NSNumber)?.doubleValue,
                shadowColor: (args["shadowColor"] as? NSNumber)?.intValue,
                shadowOffset: (args["shadowOffset"] as? NSNumber)?.doubleValue,
                shadowBlur: (args["shadowBlur"] as? NSNumber)?.doubleValue,
                fontPath: args["fontPath"] as? String,
                boldFontPath: args["boldFontPath"] as? String)
        case "setSubtitleClearance":
            player.setSubtitleClearance((args["share"] as? NSNumber)?.doubleValue ?? 0)
        case "setAllowUntrustedTls":
            EngineTLS.serverTrustEvaluator = EngineTrustPolicy.evaluator(from: args)
        case "setClientCertificates":
            ClientIdentityStore.setClientCertificates(
                (args["certificates"] as? [[String: Any]]) ?? [])
        case "setSubtitleRendererMode":
            // The host overlay is the only subtitle renderer on this path.
            break
        case "setEngineLogForwarding":
            setEngineLogForwarding((args["enabled"] as? Bool) == true)
        case "setUiMetadata":
            player.applyNowPlayingMetadata(args)
        default:
            break
        }
    }

    /// Engine lines otherwise only reach the device console, which a remote
    /// user cannot capture, so a report says nothing about what the reader and
    /// demuxer saw before the failure.
    ///
    /// The sink only accepts calls from the platform thread and the engine logs
    /// from whichever thread did the work, so every line hops before it is sent.
    private func setEngineLogForwarding(_ enabled: Bool) {
        guard enabled else {
            EngineLog.handler = nil
            return
        }
        EngineLog.handler = { [weak self] line in
            DispatchQueue.main.async {
                self?.send(["event": "engineLog", "line": line])
            }
        }
    }

    private func ms(_ value: Any?) -> TimeInterval {
        ((value as? NSNumber)?.doubleValue ?? 0) / 1000.0
    }

    private func urlFrom(_ string: String) -> URL? {
        string.hasPrefix("/") ? URL(fileURLWithPath: string) : URL(string: string)
    }

    private func setSource(_ args: [String: Any]) {
        guard let url = args["url"] as? String else { return }
        didComplete = false
        didReportTerminalError = false
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1

        var headers: [String: String] = [:]
        if let raw = args["headers"] as? [String: Any] {
            for (key, value) in raw { headers[key] = "\(value)" }
        }
        player.configureSource(
            AetherPlayerWrapper.SourceConfiguration(
                headers: headers,
                isLive: (args["isLive"] as? Bool) ?? false,
                autoPlay: (args["autoPlay"] as? Bool) ?? true,
                audioStreamIndex: (args["audioStreamIndex"] as? NSNumber).flatMap {
                    $0.intValue >= 0 ? Int32($0.intValue) : nil
                },
                audioBridgeLossless: (args["audioBridgeLossless"] as? Bool) ?? false,
                dolbyVisionBaseLayerOnly: (args["dolbyVisionBaseLayerOnly"] as? Bool) ?? false,
                externalSubtitles: AetherPlayerWrapper.externalSubtitleTracks(
                    from: args["externalSubtitles"]),
                subtitleDelay: ((args["subtitleDelayMs"] as? NSNumber)?.doubleValue ?? 0) / 1000,
                audioDelay: ms(args["audioDelayMs"]),
                secondarySubtitle: AetherPlayerWrapper.secondarySubtitleConfiguration(from: args),
                cadenceSlowdown: (args["cadenceSlowdown"] as? Bool) ?? false,
                cadenceTip: AetherPlayerWrapper.cadenceTip(from: args),
                upscaleLowResolution: (args["upscaleLowResolution"] as? Bool) ?? false,
                upscaleFullHD: (args["upscaleFullHD"] as? Bool) ?? false,
                upscaleLineArt: (args["upscaleLineArt"] as? Bool) ?? false,
                toneMapPeakNits: (args["toneMapPeakNits"] as? NSNumber)?.doubleValue,
                nightMode: (args["nightMode"] as? Bool) ?? false,
                binaural: (args["binaural"] as? Bool) ?? false,
                loudnessTargetLUFS: (args["loudnessTargetLufs"] as? NSNumber)?.doubleValue,
                atmosLayout: (args["atmosSpeakerLayout"] as? String)
                    .flatMap(SpatialSpeakerLayout.init(rawValue:)),
                declaredDuration: (args["declaredDurationMs"] as? NSNumber).map {
                    $0.doubleValue / 1000
                },
                forwardBufferSegments: (args["forwardBufferSegments"] as? NSNumber)?.intValue))
        player.setForceSubtitlesDisabledOnStart(
            (args["forceSubtitlesDisabledOnStart"] as? Bool) ?? false)
        player.setReplayGainDb((args["normalizationGainDb"] as? NSNumber)?.doubleValue)

        let audioOnly = (args["mediaType"] as? String) == "audio"
        let startMs = (args["startPositionMs"] as? NSNumber)?.doubleValue ?? 0
        startStateTimer()
        Task {
            await player.play(
                streamUrl: url, startPosition: startMs / 1000.0, audioOnly: audioOnly)
            if let speed = (args["speed"] as? NSNumber)?.floatValue, speed != 1.0 {
                player.setRate(speed)
            }
        }
    }

    private func startStateTimer() {
        stateTimer?.invalidate()
        stateTimer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) {
            [weak self] _ in
            Task { @MainActor in self?.pushState() }
        }
    }

    private func stopStateTimer() {
        stateTimer?.invalidate()
        stateTimer = nil
    }

    private func pushState() {
        let p = player
        var isPlaying = false
        var isBuffering = false
        switch p.state {
        case .playing:
            isPlaying = true
        case .opening, .buffering:
            isBuffering = true
        default:
            break
        }

        var state: [String: Any] = [
            "event": "state",
            "positionMs": Int((p.currentTime * 1000).rounded()),
            "durationMs": Int((p.duration * 1000).rounded()),
            "bufferedMs": Int((p.duration * Double(p.bufferProgress) * 1000).rounded()),
            "bufferedPositionMs": Int((p.bufferedPosition * 1000).rounded()),
            "isPlaying": isPlaying,
            "isBuffering": isBuffering,
            "isSubtitleLoading": p.isSubtitleLoading,
            "rebuffers": p.rebufferCount,
        ]
        if let bps = p.networkActivityBps { state["networkActivityBps"] = bps }
        if let range = p.seekableLiveRange {
            state["liveWindowStartMs"] = Int((range.lowerBound * 1000).rounded())
            state["liveEdgeMs"] = Int((range.upperBound * 1000).rounded())
        }
        send(state)

        // Captions can turn up part way through a live stream, so a change in
        // either list re-emits tracksChanged.
        let textCount = p.subtitleTracks.count
        let ccCount = p.closedCaptionTracks.count
        if mediaIsOpen(p.state),
            textCount != lastTextTrackCount || ccCount != lastClosedCaptionCount
        {
            lastTextTrackCount = textCount
            lastClosedCaptionCount = ccCount
            send([
                "event": "tracksChanged",
                "textTrackCount": textCount,
                "closedCaptionTracks": p.closedCaptionTracks.map(\.captionPayload),
            ])
        }

        if p.state == .ended, !didComplete {
            didComplete = true
            send(["event": "completed", "completed": true])
        }

        if p.state == .error, !didReportTerminalError {
            didReportTerminalError = true
            send(["event": "error", "error": "Playback error"])
        }
    }
}
