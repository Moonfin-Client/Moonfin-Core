import AVFoundation
import AetherEngine
import Combine
import VideoToolbox

#if os(macOS)
import AppKit
import FlutterMacOS
typealias PlayerRootController = NSViewController
#else
import Flutter
import UIKit
typealias PlayerRootController = UIViewController
#endif

@MainActor
final class NativeApplePlayerChannel: NSObject, FlutterStreamHandler {
    private let control: FlutterMethodChannel
    private let events: FlutterEventChannel
    private nonisolated(unsafe) var eventSink: FlutterEventSink?
    private let rootProvider: () -> PlayerRootController?
    private let textures: FlutterTextureRegistry?

    private var player: AetherPlayerWrapper?
    /// Set instead of `player` while the screen shows the Prismatic Engine.
    private var prismatic: PrismaticPlayer?
    /// Set while the player is off screen for Flutter UI with playback still
    /// running, which is how the Live TV guide keeps the channel playing.
    private var suspendedFrames: EngineFrameTexture?
    private var isSuspended = false
    private var parkedView: AetherPlayerView?

    /// The wrapper this channel is playing through, if any.
    var activePlayer: AetherPlayerWrapper? { player }

    /// Fires once the player is on screen and again once it's gone, so PiP can
    /// follow the engine into whichever view is hosting it.
    var onPlayerChanged: (() -> Void)?
    private var playerVC: NativeApplePlayerViewController?
    private var stateTimer: Timer?
    private var lastTextTrackCount = -1
    private var lastClosedCaptionCount = -1
    private var didComplete = false
    private var lastLoggedState: PlayerState?
    private var didReportTerminalError = false
    private var lastMetadata: [String: Any]?
    private var lastSubtitleStyle: [String: Any]?
    private var lastThemeConfig: [String: Any]?
    private var lastPromptStrings: [String: Any]?
    private var lastTimeSlots: [String: Any]?
    private var lastCinemaSkipState: [String: Any]?
    private var lastWatchParty: [String: Any]?
    static var lastCommand = "-"
    #if os(tvOS)
    /// The Now Playing card for what the Prismatic Engine plays, which Dart fills.
    private lazy var engineNowPlaying = makeEngineNowPlaying()
    private var enginePlaying = false
    #endif

    /// The root is looked up per presentation because on iOS the Flutter window
    /// can be missing when CarPlay starts the engine and come later.
    init(
        messenger: FlutterBinaryMessenger, textures: FlutterTextureRegistry?,
        rootProvider: @escaping () -> PlayerRootController?
    ) {
        control = FlutterMethodChannel(
            name: "moonfin/native_apple_player_control", binaryMessenger: messenger)
        events = FlutterEventChannel(
            name: "moonfin/native_apple_player_events", binaryMessenger: messenger)
        self.rootProvider = rootProvider
        self.textures = textures
        super.init()
        control.setMethodCallHandler { [weak self] call, result in
            if call.method == "getCapabilities" {
                #if os(tvOS)
                result(VideoCapabilityDetector.deviceProfileCapabilities())
                #else
                result(AetherVideoCapabilities.deviceProfileCapabilities())
                #endif
                return
            }
            if call.method == "showStillWatching" {
                // The Dart side blocks on the answer, so it must know whether
                // the modal is actually on screen before it starts waiting.
                Task { @MainActor in
                    result(self?.playerVC?.presentStillWatching() ?? false)
                }
                return
            }
            if call.method == "suspend" {
                Task { @MainActor in self?.suspend(result: result) }
                return
            }
            if call.method == "present" {
                // Dart sends the video right after this, so it waits until
                // there's a player to take it.
                Task { @MainActor in
                    guard let self else { return result(nil) }
                    let args = call.arguments as? [String: Any] ?? [:]
                    Self.lastCommand = call.method
                    self.present(
                        audioOnly: (args["audioOnly"] as? Bool) ?? false,
                        engine: (args["engine"] as? Bool) ?? false,
                        subtitleDelay: self.ms(args["subtitleDelayMs"])
                    ) { result(nil) }
                }
                return
            }
            if call.method == "setVolume" {
                Task { @MainActor in
                    guard let player = self?.player else {
                        result(FlutterError(code: "no_player", message: "No playback session", details: nil))
                        return
                    }
                    let args = call.arguments as? [String: Any]
                    guard let value = (args?["volume"] as? NSNumber)?.doubleValue, value.isFinite else {
                        result(FlutterError(code: "invalid_volume", message: "Expected a finite percentage", details: nil))
                        return
                    }
                    Self.lastCommand = call.method
                    player.setUserVolume(Float(min(max(value, 0), 100) / 100))
                    result(nil)
                }
                return
            }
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
        Self.lastCommand = call.method
        switch call.method {
        case "engineState":
            prismatic?.update(args)
        case "dismiss":
            dismiss()
        case "resume":
            resumePresentation()
        case "setReconnecting":
            playerVC?.setReconnecting(args["label"] as? String)
        case "setWatchParty":
            lastWatchParty = args["party"] as? [String: Any]
            playerVC?.applyWatchParty(lastWatchParty)
        case "showWatchPartyEvent":
            if args["type"] as? String == "glyphs" {
                let glyphs = (args["glyphs"] as? [String: FlutterStandardTypedData]) ?? [:]
                WatchPartyGlyphs.store(glyphs.mapValues { $0.data })
            } else {
                playerVC?.showWatchPartyEvent(args)
            }
        case "showMessage":
            playerVC?.presentMessage(
                (args["message"] as? String) ?? "",
                title: args["title"] as? String,
                actionLabel: args["actionLabel"] as? String,
                closeLabel: (args["closeLabel"] as? String) ?? "OK"
            ) { [weak self] in
                self?.send(["event": "messageAction"])
            }
        case "remoteNavigation":
            if let command = args["command"] as? String {
                playerVC?.handleRemoteNavigation(command)
            }
        case "setSource":
            setSource(args)
        case "updateRequestHeaders":
            var headers: [String: String] = [:]
            if let raw = args["headers"] as? [String: Any] {
                for (key, value) in raw { headers[key] = "\(value)" }
            }
            player?.updateRequestHeaders(headers)
        case "setEngineLogForwarding":
            setEngineLogForwarding((args["enabled"] as? Bool) == true)
        case "setAllowUntrustedTls":
            EngineTLS.serverTrustEvaluator = EngineTrustPolicy.evaluator(from: args)
        case "setClientCertificates":
            ClientIdentityStore.setClientCertificates(
                (args["certificates"] as? [[String: Any]]) ?? [])
        case "setUiMetadata":
            lastMetadata = args
            playerVC?.applyUiMetadata(args)
            player?.applyNowPlayingMetadata(args)
        #if os(tvOS)
        case "setEngineNowPlaying":
            showEngineNowPlaying(args)
        case "clearEngineNowPlaying":
            engineNowPlaying.teardown()
        #endif
        case "showNextUp":
            playerVC?.showNextUpCard(args)
        case "updateNextUp":
            playerVC?.updateNextUpCard(args)
        case "showToast":
            playerVC?.showToast((args["text"] as? String) ?? "")
        case "hideNextUp":
            playerVC?.hideNextUpCard()
        case "setCinemaSkipState":
            // Save the latest Cinema Skip state until the native player is ready.
            lastCinemaSkipState = args
            playerVC?.applyCinemaSkipState(args)
        case "showSkipSegment":
            // Don't show regular Skip Segment prompts during Cinema Mode trailers.
            if (lastCinemaSkipState?["active"] as? Bool) != true {
                playerVC?.showSkipSegment(
                    label: (args["label"] as? String) ?? "Skip",
                    countdownStyle: (args["countdownStyle"] as? String) ?? "both",
                    segmentStartMs: (args["segmentStartMs"] as? NSNumber)?.intValue ?? 0,
                    segmentEndMs: (args["segmentEndMs"] as? NSNumber)?.intValue ?? 0)
            }
        case "hideSkipSegment":
            if (lastCinemaSkipState?["active"] as? Bool) != true {
                playerVC?.hideSkipSegment()
            }
        case "showEpisodeBrowser":
            playerVC?.showEpisodeBrowser(args)
        case "updateEpisodeBrowser":
            playerVC?.updateEpisodeBrowser(args)
        case "hideEpisodeBrowser":
            playerVC?.hideEpisodeBrowser()
        case "showRemoteSubtitles":
            let results = (args["results"] as? [[String: Any]]) ?? []
            playerVC?.presentRemoteSubtitleResults(results)
        case "showSubtitleCues":
            playerVC?.showSubtitleCues(args)
        case "showSubtitleProgress":
            playerVC?.showSubtitleProgress((args["message"] as? String) ?? "Working\u{2026}")
        case "hideSubtitleProgress":
            playerVC?.hideSubtitleProgress(message: args["message"] as? String)
        case "configureSubtitleStyle":
            lastSubtitleStyle = args
            applySubtitleStyle(args)
        case "setThemeConfig":
            lastThemeConfig = args
            playerVC?.applyThemeConfig(args)
        case "setPromptStrings":
            lastPromptStrings = args
            playerVC?.applyPromptStrings(args)
        case "setTimeSlots":
            lastTimeSlots = args
            playerVC?.applyTimeSlots(args)
        case "play":
            player?.resume()
        case "pause":
            player?.pause()
        case "stop":
            player?.stop()
        case "seek":
            // Through the player screen when it is up, so a seek the app sends
            // (a remote skip, a segment skip) drops any scrub in progress.
            if let vc = playerVC {
                vc.seekFromHost(toSeconds: ms(args["positionMs"]))
            } else {
                player?.seek(to: ms(args["positionMs"]))
            }
            // State is otherwise only pushed by the 0.25s timer, so until the
            // next tick Dart still reads the pre-seek position with the player
            // reported as playing. Anything measuring how far behind we are
            // takes that sample as real and corrects against a position the
            // seek has already left. Android emits on the same discontinuity
            // for the same reason (Media3VideoView.onPositionDiscontinuity).
            markSeekInFlight()
        case "setSpeed":
            player?.setRate((args["speed"] as? NSNumber)?.floatValue ?? 1.0)
        case "setAudioTrack":
            player?.setAudioTrack((args["index"] as? NSNumber)?.int32Value ?? -1)
        case "setSubtitleTrack":
            let isExternal = (args["isExternalSubtitle"] as? Bool) == true
            let externalUrl = isExternal ? args["externalSubtitleUrl"] as? String : nil
            // The player keys its external tracks by the url addExternalSubtitle
            // built, so a selection takes the same conversion or the lookup misses
            // and selection falls back to guessing by position.
            player?.selectSubtitleTrack(
                (args["index"] as? NSNumber)?.int32Value ?? -1,
                externalUrl: externalUrl.flatMap { urlFrom($0)?.absoluteString } ?? externalUrl
            )
        case "addExternalSubtitle":
            addExternalSubtitle(args)
        case "setClosedCaptionTrack":
            player?.setClosedCaptionTrack((args["id"] as? NSNumber)?.int32Value ?? 0)
        case "disableSubtitleTrack":
            player?.disableSubtitles()
        case "setSecondarySubtitle":
            player?.setSecondarySubtitle(
                embeddedTrackId: (args["embeddedTrackId"] as? NSNumber)?.intValue,
                url: (args["url"] as? String).flatMap { urlFrom($0) })
        case "setSecondarySubtitleDelay":
            player?.setSecondarySubtitleDelay(ms(args["delayMs"]))
        case "configureSecondarySubtitleStyle":
            player?.configureSecondarySubtitleStyle(
                fontSize: (args["fontSize"] as? NSNumber)?.doubleValue,
                verticalOffset: (args["verticalOffset"] as? NSNumber)?.doubleValue,
                textColor: (args["textColor"] as? NSNumber)?.intValue)
        case "setAudioDelay":
            player?.setAudioDelay(ms(args["delayMs"]))
        case "setSubtitleDelay":
            player?.setSubtitleDelay(ms(args["delayMs"]))
        default:
            break
        }
    }

    private func ms(_ value: Any?) -> TimeInterval {
        ((value as? NSNumber)?.doubleValue ?? 0) / 1000.0
    }

    #if os(tvOS)
    private func makeEngineNowPlaying() -> NowPlayingController {
        let nowPlaying = NowPlayingController()
        nowPlaying.onPlay = { [weak self] in self?.send(["event": "play"]) }
        nowPlaying.onPause = { [weak self] in self?.send(["event": "pause"]) }
        nowPlaying.onToggle = { [weak self] in
            guard let self else { return }
            self.send(["event": self.enginePlaying ? "pause" : "play"])
        }
        nowPlaying.onSeek = { [weak self] seconds in
            self?.send(["event": "seek", "positionMs": Int((seconds * 1000).rounded())])
        }
        nowPlaying.onSkip = { [weak self] seconds in
            self?.send(["event": "skip", "deltaMs": Int((seconds * 1000).rounded())])
        }
        nowPlaying.onNext = { [weak self] in self?.send(["event": "next"]) }
        nowPlaying.onPrevious = { [weak self] in self?.send(["event": "previous"]) }
        return nowPlaying
    }

    private func showEngineNowPlaying(_ args: [String: Any]) {
        let duration = ms(args["durationMs"])
        let audio = (args["audio"] as? Bool) ?? false
        enginePlaying = (args["isPlaying"] as? Bool) ?? false
        engineNowPlaying.registerCommands()
        engineNowPlaying.setIntervalSkipsEnabled(!audio)
        engineNowPlaying.setSkipIntervals(
            forward: ms(args["skipForwardMs"]), backward: ms(args["skipBackMs"]))
        engineNowPlaying.setQueueCapabilities(
            hasNext: (args["hasNext"] as? Bool) ?? false, hasPrevious: true)
        engineNowPlaying.updateMetadata(
            title: (args["title"] as? String) ?? "",
            subtitle: (args["artist"] as? String) ?? "",
            durationSeconds: duration,
            artworkURL: args["artworkUrl"] as? String,
            audio: audio)
        engineNowPlaying.updatePlaybackState(
            isPlaying: enginePlaying, elapsed: ms(args["positionMs"]), duration: duration,
            rate: Float((args["rate"] as? NSNumber)?.doubleValue ?? 1))
    }
    #endif

    private func urlFrom(_ string: String) -> URL? {
        string.hasPrefix("/") ? URL(fileURLWithPath: string) : URL(string: string)
    }

    @discardableResult
    private func addExternalSubtitle(_ args: [String: Any]) -> Bool {
        guard let urlString = args["url"] as? String, let url = urlFrom(urlString) else {
            return false
        }
        // The name and language ride along, or the track lists as a bare entry
        // and nothing can match it by language.
        player?.addSubtitle(
            url: url,
            title: args["title"] as? String,
            language: args["language"] as? String)
        return true
    }

    private func applySubtitleStyle(_ args: [String: Any]) {
        guard let player = player else { return }
        applySubtitleStyle(args, on: player, vc: playerVC)
    }

    private func applySubtitleStyle(
        _ args: [String: Any], on player: AetherPlayerWrapper,
        vc: NativeApplePlayerViewController?
    ) {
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
        vc?.baseSubtitlePos = player.baseSubtitlePos
        vc?.reapplySubtitleClearance()
    }

    /// With `engine` set the screen shows the Prismatic Engine that Dart plays,
    /// and a screen up for the other engine is swapped for a new one. `ready`
    /// runs once the player is there.
    private func present(
        audioOnly: Bool, engine: Bool, subtitleDelay: TimeInterval, ready: @escaping () -> Void
    ) {
        if engine ? player != nil : prismatic != nil {
            dismiss { [weak self] in
                guard let self else { return ready() }
                self.present(
                    audioOnly: audioOnly, engine: engine, subtitleDelay: subtitleDelay, ready: ready)
            }
            return
        }
        defer { ready() }
        if player != nil || prismatic != nil {
            send(["event": "presented"])
            return
        }
        let session: any NativePlayerSession
        if engine {
            #if os(tvOS)
            let nowPlaying: NowPlayingController? = engineNowPlaying
            #else
            let nowPlaying: NowPlayingController? = nil
            #endif
            let created = PrismaticPlayer(
                nowPlaying: nowPlaying,
                send: { [weak self] in self?.send($0) },
                flutterView: { [weak self] in self?.rootProvider()?.view })
            created.setSubtitleDelay(subtitleDelay)
            prismatic = created
            session = created
        } else {
            let created = AetherPlayerWrapper()
            player = created
            created.onNowPlayingCommand = { [weak self] payload in
                self?.send(payload)
            }
            created.onPlayerError = { [weak self] payload in
                self?.send(payload)
            }
            if audioOnly {
                startStateTimer()
                send(["event": "presented"])
                return
            }
            session = created
        }
        let vc = NativeApplePlayerViewController(player: session)
        #if !os(macOS)
        vc.modalPresentationStyle = .overFullScreen
        #endif
        session.remoteNowPlaying?.onSelectSubtitle = { [weak vc] index in
            vc?.selectSubtitleFromRemote(index) ?? false
        }
        vc.onEvent = { [weak self] event in
            self?.send(event)
        }
        if let meta = lastMetadata {
            vc.applyUiMetadata(meta)
        }
        if let style = lastSubtitleStyle, let player {
            applySubtitleStyle(style, on: player, vc: vc)
        }
        if let theme = lastThemeConfig {
            vc.applyThemeConfig(theme)
        }
        if let strings = lastPromptStrings {
            vc.applyPromptStrings(strings)
        }
        if let slots = lastTimeSlots {
            vc.applyTimeSlots(slots)
        }
        if let cinema = lastCinemaSkipState {
            vc.applyCinemaSkipState(cinema)
        }
        if let party = lastWatchParty {
            vc.applyWatchParty(party)
        }
        guard let presenter = presentingController() else {
            player?.shutdown()
            player = nil
            prismatic = nil
            send(["event": "error", "error": "No window to show the player in"])
            // Dart marks the player presented before asking, so without this it
            // would skip every later present and the next video would never show.
            send(["event": "dismissed"])
            return
        }
        playerVC = vc
        show(vc, over: presenter) { [weak self] in
            if !engine { self?.startStateTimer() }
            self?.send(["event": "presented"])
            self?.onPlayerChanged?()
        }
    }

    private func show(
        _ vc: NativeApplePlayerViewController, over presenter: PlayerRootController,
        completion: (() -> Void)? = nil
    ) {
        #if os(macOS)
        vc.show(over: presenter)
        completion?()
        #else
        #if os(iOS)
        let presented: UIViewController = IosNativePlayerHostController(content: vc)
        #else
        let presented: UIViewController = vc
        #endif
        presenter.present(presented, animated: false) {
            Task { @MainActor in completion?() }
        }
        #endif
    }

    private func presentingController() -> PlayerRootController? {
        var top = rootProvider()
        #if os(iOS)
        // Something like the AirPlay picker can already be up over Flutter,
        // and UIKit refuses to present from a controller that is covered.
        while let next = top?.presentedViewController, !next.isBeingDismissed {
            top = next
        }
        #endif
        return top
    }

    /// With `next` the screen goes quietly, and `next` runs once it's gone.
    private func dismiss(then next: (() -> Void)? = nil) {
        lastCinemaSkipState = nil
        lastWatchParty = nil
        stopStateTimer()
        player?.shutdown()
        suspendedFrames?.teardown()
        suspendedFrames = nil
        unpark()
        #if !os(macOS)
        let wasSuspended = isSuspended
        #endif
        isSuspended = false
        #if os(iOS)
        IosNativePlayerHostController.orientationLock = nil
        #endif
        let vc = playerVC
        playerVC = nil
        player = nil
        prismatic = nil
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1
        didComplete = false
        let gone: () -> Void = { [weak self] in
            guard let next else {
                self?.send(["event": "dismissed"])
                return
            }
            next()
        }
        if let vc {
            // A prompt answers for itself when it leaves unanswered, which the
            // session being torn down must not hear.
            vc.onEvent = nil
            #if os(macOS)
            vc.remove()
            gone()
            #else
            // A sheet or panel can be up over the player, and dismissing the
            // player itself would only close that. Dismissing from whatever
            // presented the player closes the whole stack. On iOS the player
            // sits inside the scaling host, which is what was presented.
            let top = vc.parent ?? vc
            if wasSuspended {
                // Already off screen, so there's nothing for UIKit to dismiss.
                #if os(iOS)
                vc.restoreBrightness()
                #endif
                gone()
            } else if let presenter = top.presentingViewController {
                presenter.dismiss(animated: false) {
                    Task { @MainActor in gone() }
                }
            } else {
                vc.dismiss(animated: false) {
                    Task { @MainActor in gone() }
                }
            }
            #endif
        } else {
            gone()
        }
        onPlayerChanged?()
    }

    /// The remote's Guide button, which tvOS sends as an app activity rather
    /// than a press. It still reaches a Live TV player that stepped aside for
    /// its guide.
    func handleGuideButton() {
        guard playerVC?.isLive == true else { return }
        send(["event": "guideButton"])
    }

    /// Takes the player off screen while the engine keeps playing, so Flutter
    /// can show the Live TV guide or a dialog over the live picture.
    private func suspend(result: @escaping FlutterResult) {
        guard let vc = playerVC, !isSuspended else {
            result(suspendedFrames?.textureId)
            return
        }
        isSuspended = true
        vc.keepsPlayingWhileHidden = true
        // The Prismatic Engine already draws under Flutter's view.
        if player != nil, let textures {
            suspendedFrames = EngineFrameTexture(textures: textures)
        }
        hostLog("suspended, frames \(suspendedFrames == nil ? "unavailable" : "shared")")
        #if os(macOS)
        // Its view stays in the window behind Flutter, so the engine can keep
        // drawing into it.
        vc.stepAside()
        result(suspendedFrames?.textureId)
        #else
        let top = vc.parent ?? vc
        guard let presenter = top.presentingViewController else {
            result(suspendedFrames?.textureId)
            return
        }
        presenter.dismiss(animated: false) { [weak self] in
            Task { @MainActor in
                self?.parkBehindFlutter(in: presenter.view.window)
                result(self?.suspendedFrames?.textureId)
            }
        }
        #endif
    }

    #if !os(macOS)
    /// The software path's display layer only takes new frames while it's in
    /// a window, so the engine draws under Flutter's view while the player is
    /// away. Unbinding hands the picture back to the player's own view.
    private func parkBehindFlutter(in window: UIWindow?) {
        guard isSuspended, player != nil, let window, let engine = AetherPlayerWrapper.sharedEngine(),
            engine.softwarePiPSource != nil
        else { return }
        let view = AetherPlayerView(frame: window.bounds)
        window.insertSubview(view, at: 0)
        engine.bind(view: view)
        parkedView = view
    }
    #endif

    private func unpark() {
        guard let view = parkedView else { return }
        parkedView = nil
        AetherPlayerWrapper.sharedEngine()?.unbind(view: view)
        view.removeFromSuperview()
    }

    private func resumePresentation() {
        guard isSuspended, let vc = playerVC else { return }
        isSuspended = false
        unpark()
        suspendedFrames?.teardown()
        suspendedFrames = nil
        vc.keepsPlayingWhileHidden = false
        guard let presenter = presentingController() else { return }
        show(vc, over: presenter)
    }

    /// Engine lines otherwise only reach the device console, which a remote
    /// user can't capture, so a report says nothing about what the reader and
    /// demuxer saw before the failure.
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

    /// Rides the same event the engine lines use, so a report carries the open
    /// in order rather than as two separate streams.
    private func hostLog(_ line: String) {
        send(["event": "engineLog", "line": "[NativeApplePlayerChannel] \(line)"])
    }

    private func setSource(_ args: [String: Any]) {
        guard let player = player, let url = args["url"] as? String else { return }
        didComplete = false
        didReportTerminalError = false
        lastTextTrackCount = -1
        lastClosedCaptionCount = -1
        let startMs = (args["startPositionMs"] as? NSNumber)?.doubleValue ?? 0
        let audioOnly = (args["mediaType"] as? String) == "audio"
        let autoPlay = (args["autoPlay"] as? Bool) ?? true

        var headers: [String: String] = [:]
        if let raw = args["headers"] as? [String: Any] {
            for (key, value) in raw { headers[key] = "\(value)" }
        }
        player.configureSource(
            AetherPlayerWrapper.SourceConfiguration(
                headers: headers,
                isLive: (args["isLive"] as? Bool) ?? false,
                autoPlay: autoPlay,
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
        if let volume = (args["volume"] as? NSNumber)?.doubleValue, volume.isFinite {
            player.setUserVolume(Float(min(max(volume, 0), 100) / 100))
        }

        Task {
            let started = Date()
            await player.play(
                streamUrl: url, startPosition: startMs / 1000.0, audioOnly: audioOnly)
            let elapsed = Int(Date().timeIntervalSince(started) * 1000)
            hostLog(
                "play returned after \(elapsed)ms state=\(player.state) "
                    + "duration=\(Int(player.duration))s audioTracks=\(player.audioTracks.count) "
                    + "subtitleTracks=\(player.subtitleTracks.count)")
            if let speed = (args["speed"] as? NSNumber)?.floatValue, speed != 1.0 {
                player.setRate(speed)
            }
        }
    }

    private func startStateTimer() {
        stateTimer?.invalidate()
        let timer = Timer(timeInterval: 0.25, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.pushState() }
        }
        // An open menu on the Mac holds up the default mode.
        RunLoop.main.add(timer, forMode: .common)
        stateTimer = timer
    }

    private func stopStateTimer() {
        stateTimer?.invalidate()
        stateTimer = nil
    }

    /// Reports the seek immediately rather than waiting for the next timer
    /// tick. The engine has not moved its clock yet, so the position is still
    /// the old one; what matters is that it goes out flagged as buffering, so
    /// nothing downstream mistakes it for a settled measurement.
    private func markSeekInFlight() {
        guard let p = player else { return }
        send(statePayload(p, isPlaying: false, isBuffering: true))
    }

    private func statePayload(_ p: AetherPlayerWrapper, isPlaying: Bool, isBuffering: Bool) -> [String: Any] {
        [
            "event": "state",
            "positionMs": Int((p.currentTime * 1000).rounded()),
            "durationMs": Int((p.duration * 1000).rounded()),
            "bufferedMs": Int((p.duration * Double(p.bufferProgress) * 1000).rounded()),
            "isPlaying": isPlaying,
            "isBuffering": isBuffering,
        ]
    }

    private func pushState() {
        guard let p = player else { return }
        if p.state != lastLoggedState {
            lastLoggedState = p.state
            hostLog(
                "state \(p.state) at \(String(format: "%.2f", p.currentTime))s "
                    + "buffered=\(Int(p.bufferProgress * 100))%")
        }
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

        send(statePayload(p, isPlaying: isPlaying, isBuffering: isBuffering))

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

/// The picture the engine is playing, as a Flutter texture. While the player
/// is suspended this is what keeps the live channel moving in the guide's
/// mini player, from the same stream rather than a second tune.
@MainActor
final class EngineFrameTexture: NSObject, FlutterTexture {
    private let textures: FlutterTextureRegistry
    private(set) var textureId: Int64 = -1
    // Flutter copies frames on its raster thread while the main thread swaps
    // or clears the output.
    private let outputLock = NSLock()
    nonisolated(unsafe) private var lockedOutput: AVPlayerItemVideoOutput?
    nonisolated private var output: AVPlayerItemVideoOutput? {
        get {
            outputLock.lock()
            defer { outputLock.unlock() }
            return lockedOutput
        }
        set {
            outputLock.lock()
            lockedOutput = newValue
            outputLock.unlock()
        }
    }
    private var item: AVPlayerItem?
    private var itemSubscription: AnyCancellable?
    private var displayLink: CADisplayLink?

    // The software path has no AVPlayer item, so its picture is read off the
    // engine's display layer instead and copied down to the mini player's size.
    private static let softwareFrameSize = (width: 640, height: 360)
    private var softwareLayer: AVSampleBufferDisplayLayer?
    private var softwareSubscription: AnyCancellable?
    private var lastDisplayed: CVPixelBuffer?
    private var transfer: VTPixelTransferSession?
    private var framePool: CVPixelBufferPool?
    nonisolated(unsafe) private var lockedSoftwareFrame: CVPixelBuffer?
    nonisolated private var softwareFrame: CVPixelBuffer? {
        get {
            outputLock.lock()
            defer { outputLock.unlock() }
            return lockedSoftwareFrame
        }
        set {
            outputLock.lock()
            lockedSoftwareFrame = newValue
            outputLock.unlock()
        }
    }

    /// Nil when the engine has no picture to share yet.
    init?(textures: FlutterTextureRegistry) {
        guard let engine = AetherPlayerWrapper.sharedEngine(),
            engine.currentAVPlayerItem != nil || engine.softwarePiPSource != nil
        else { return nil }
        self.textures = textures
        super.init()
        textureId = textures.register(self)
        // The engine swaps items in place on an audio switch or a recovery.
        itemSubscription = engine.$currentAVPlayerItem
            .receive(on: DispatchQueue.main)
            .sink { [weak self] item in self?.attach(to: item) }
        softwareSubscription = engine.$softwarePiPSource
            .receive(on: DispatchQueue.main)
            .sink { [weak self] source in
                self?.softwareLayer = source?.layer
                self?.lastDisplayed = nil
            }
        #if os(macOS)
        let link = NSScreen.main?.displayLink(target: self, selector: #selector(onFrame))
        #else
        let link: CADisplayLink? = CADisplayLink(target: self, selector: #selector(onFrame))
        #endif
        link?.add(to: .main, forMode: .common)
        displayLink = link
    }

    private func attach(to newItem: AVPlayerItem?) {
        guard newItem !== item else { return }
        if let item, let output { item.remove(output) }
        item = newItem
        output = nil
        guard let newItem else { return }
        let output = AVPlayerItemVideoOutput(pixelBufferAttributes: [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
            kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
        ])
        newItem.add(output)
        self.output = output
    }

    @objc private func onFrame() {
        if let output, let item {
            if output.hasNewPixelBuffer(forItemTime: item.currentTime()) {
                textures.textureFrameAvailable(textureId)
            }
            return
        }
        guard let shown = softwareLayer?.sampleBufferRenderer.displayedPixelBuffer(),
            shown !== lastDisplayed
        else { return }
        lastDisplayed = shown
        guard let frame = scaledCopy(of: shown) else { return }
        softwareFrame = frame
        textures.textureFrameAvailable(textureId)
    }

    /// The software path hands over planar YUV, often 10-bit, which a Flutter
    /// texture can't draw, so the frame goes to BGRA on the way down in size.
    private func scaledCopy(of source: CVPixelBuffer) -> CVPixelBuffer? {
        if transfer == nil {
            VTPixelTransferSessionCreate(allocator: nil, pixelTransferSessionOut: &transfer)
        }
        if framePool == nil {
            let size = Self.softwareFrameSize
            let attributes: [String: Any] = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
                kCVPixelBufferWidthKey as String: size.width,
                kCVPixelBufferHeightKey as String: size.height,
                kCVPixelBufferIOSurfacePropertiesKey as String: [:] as [String: Any],
            ]
            CVPixelBufferPoolCreate(nil, nil, attributes as CFDictionary, &framePool)
        }
        var copy: CVPixelBuffer?
        guard let transfer, let framePool,
            CVPixelBufferPoolCreatePixelBuffer(nil, framePool, &copy) == kCVReturnSuccess,
            let copy,
            VTPixelTransferSessionTransferImage(transfer, from: source, to: copy) == noErr
        else { return nil }
        return copy
    }

    nonisolated func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
        guard let output else {
            return softwareFrame.map { Unmanaged.passRetained($0) }
        }
        let time = output.itemTime(forHostTime: CACurrentMediaTime())
        guard output.hasNewPixelBuffer(forItemTime: time),
            let buffer = output.copyPixelBuffer(forItemTime: time, itemTimeForDisplay: nil)
        else { return nil }
        return Unmanaged.passRetained(buffer)
    }

    func teardown() {
        displayLink?.invalidate()
        displayLink = nil
        itemSubscription = nil
        softwareSubscription = nil
        softwareLayer = nil
        lastDisplayed = nil
        softwareFrame = nil
        if let transfer { VTPixelTransferSessionInvalidate(transfer) }
        transfer = nil
        framePool = nil
        if let item, let output { item.remove(output) }
        item = nil
        output = nil
        if textureId >= 0 {
            textures.unregisterTexture(textureId)
            textureId = -1
        }
    }
}
