import AVFoundation
import AVKit
import Combine
import Flutter
import UIKit
import AetherEngine

/// Picture-in-Picture for the AetherEngine and Prismatic backends.
///
/// Native path: the engine plays through AVPlayer inside the wrapper's render
/// view, so find its `AVPlayerLayer` and build
/// `AVPictureInPictureController(playerLayer:)`. The engine republishes
/// `currentAVPlayer` on every internal reload (audio switch, AirPlay toggle,
/// recovery), and a controller bound to the previous player shows a black PiP
/// window, so the controller is rebuilt on every republish.
///
/// Software path (VP9 / MPEG-2 / VC-1 / software AV1): the engine publishes
/// `softwarePiPSource` (an `AVSampleBufferDisplayLayer` + transport answers)
/// exactly for this, so build a sample-buffer content source around it.
///
/// Prismatic path: the Prismatic engine posts its video layer when it opens,
/// and the player screen's own play state and timeline answer for it, since
/// the engine is driven from Dart.
///
/// Keeps the channel name `org.moonfin.ios/pip` and the inbound Dart contract
/// (`onPiPChanged` / `onPiPAction` / `onScreenLock`) from the previous
/// implementation, plus a new inbound `onPipReady` that arms the Dart side.
@MainActor
final class IosPiPController: NSObject {
    private let channel: FlutterMethodChannel
    private let wrapperProvider: () -> AetherPlayerWrapper?
    private var cancellables = Set<AnyCancellable>()

    private var pipController: AVPictureInPictureController?
    private var boundPlayer: AVPlayer?
    private var boundSoftwareSource: SoftwarePiPSource?
    private weak var boundPrismaticLayer: AVSampleBufferDisplayLayer?
    /// The position the video was last known at, and when that was.
    private var prismaticPosition = CMTime.zero
    private var prismaticKnown = CMTime.zero
    private var prismaticDuration = CMTime.invalid
    private var prismaticPlaying = false
    private var reportedReady = false
    private var inGroup = false { didSet { applySkipButtons() } }
    private weak var nativeSubtitleWrapper: AetherPlayerWrapper?

    private static let prismaticOpened = Notification.Name("PrismaticVideoLayerOpened")
    private static let prismaticClosed = Notification.Name("PrismaticVideoLayerClosed")
    private static let prismaticFloating = Notification.Name("PrismaticPictureInPicture")

    /// The provider answers with whichever wrapper is hosting the engine right
    /// now, since the Flutter player and the native player each have their own.
    init(
        messenger: FlutterBinaryMessenger,
        wrapperProvider: @escaping () -> AetherPlayerWrapper?,
        engine: AetherEngine?
    ) {
        channel = FlutterMethodChannel(
            name: "org.moonfin.ios/pip", binaryMessenger: messenger)
        self.wrapperProvider = wrapperProvider
        super.init()

        channel.setMethodCallHandler { [weak self] call, result in
            Task { @MainActor in
                self?.handle(call, result: result)
            }
        }

        NotificationCenter.default.addObserver(
            self, selector: #selector(prismaticOpened(_:)), name: Self.prismaticOpened,
            object: nil)
        NotificationCenter.default.addObserver(
            self, selector: #selector(prismaticClosed(_:)), name: Self.prismaticClosed,
            object: nil)

        guard let engine else { return }
        engine.$currentAVPlayer
            .receive(on: DispatchQueue.main)
            .sink { [weak self] player in self?.rebindNative(player: player) }
            .store(in: &cancellables)
        engine.$softwarePiPSource
            .receive(on: DispatchQueue.main)
            .sink { [weak self] source in self?.rebindSoftware(source: source) }
            .store(in: &cancellables)
        engine.$state
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self, self.boundSoftwareSource != nil else { return }
                self.pipController?.invalidatePlaybackState()
            }
            .store(in: &cancellables)
        NotificationCenter.default.publisher(for: AVPlayer.rateDidChangeNotification)
            .filter {
                $0.userInfo?[AVPlayer.rateDidChangeReasonKey] as? AVPlayer.RateDidChangeReason
                    == .setRateCalled
            }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] in self?.askGroup(after: $0.object as? AVPlayer) }
            .store(in: &cancellables)

        NotificationCenter.default.addObserver(
            self, selector: #selector(onLock),
            name: UIApplication.protectedDataWillBecomeUnavailableNotification,
            object: nil)
        NotificationCenter.default.addObserver(
            self, selector: #selector(onUnlock),
            name: UIApplication.protectedDataDidBecomeAvailableNotification,
            object: nil)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "initialize", "configureSharedContextBridge":
            // No-ops kept for channel compatibility. Readiness now arrives
            // through onPipReady.
            result(nil)
        case "startPiP":
            if let pip = pipController, pip.isPictureInPicturePossible {
                pip.startPictureInPicture()
                result(nil)
            } else {
                result(
                    FlutterError(
                        code: "pip_unavailable", message: "No PiP source", details: nil))
            }
        case "dismissPiP":
            pipController?.stopPictureInPicture()
            // The system ignores the stop while the app is in the background,
            // so the engine lets go of a layer it kept there.
            floatPrismatic(false)
            result(nil)
        case "setInGroup":
            inGroup = call.arguments as? Bool ?? false
            result(nil)
        case "updateTimeline", "updatePlaybackState":
            followPrismatic(call.arguments as? [String: Any])
            result(nil)
        default:
            result(nil)
        }
    }

    // MARK: - Source binding

    /// Switching between the Flutter player and the native player moves the
    /// engine into another view, which leaves the controller bound to a layer
    /// that's gone. Rebuilding from the engine's current output finds the new one.
    func rebind() {
        guard boundPrismaticLayer == nil, let engine = AetherPlayerWrapper.sharedEngine() else {
            return
        }
        unbind()
        if let source = engine.softwarePiPSource {
            rebindSoftware(source: source)
        } else {
            rebindNative(player: engine.currentAVPlayer)
        }
    }

    private func rebindNative(player: AVPlayer?) {
        guard let player else {
            if boundPlayer != nil {
                teardownController()
                boundPlayer = nil
            }
            return
        }
        boundSoftwareSource = nil
        guard player !== boundPlayer || pipController == nil else { return }
        boundPlayer = player
        teardownController()

        guard let layer = findPlayerLayer(for: player) else {
            // The layer may not be hosted yet, so retry on the next runloop
            // turn after the engine attaches it.
            DispatchQueue.main.async { [weak self] in
                guard let self, self.boundPlayer === player else { return }
                if let layer = self.findPlayerLayer(for: player) {
                    self.buildController(playerLayer: layer)
                }
            }
            return
        }
        buildController(playerLayer: layer)
    }

    private func rebindSoftware(source: SoftwarePiPSource?) {
        guard let source else {
            if boundSoftwareSource != nil {
                teardownController()
                boundSoftwareSource = nil
            }
            return
        }
        boundPlayer = nil
        boundSoftwareSource = source
        teardownController()
        let contentSource = AVPictureInPictureController.ContentSource(
            sampleBufferDisplayLayer: source.layer, playbackDelegate: self)
        let pip = AVPictureInPictureController(contentSource: contentSource)
        configure(pip)
    }

    @objc private func prismaticOpened(_ note: Notification) {
        guard let layer = note.object as? AVSampleBufferDisplayLayer,
            AVPictureInPictureController.isPictureInPictureSupported()
        else { return }
        unbind()
        boundPrismaticLayer = layer
        prismaticPosition = .zero
        prismaticDuration = .invalid
        prismaticPlaying = false
        let contentSource = AVPictureInPictureController.ContentSource(
            sampleBufferDisplayLayer: layer, playbackDelegate: self)
        configure(AVPictureInPictureController(contentSource: contentSource))
    }

    @objc private func prismaticClosed(_ note: Notification) {
        guard let layer = boundPrismaticLayer, note.object as AnyObject? === layer else { return }
        unbind()
    }

    /// When the video began, on the clock the layer goes by. Picture in picture
    /// shows how far that clock is into the time range. The engine's pictures
    /// need the clock as it is, so the range moves instead.
    private var prismaticStart: CMTime {
        (prismaticPlaying ? prismaticKnown : CMClock.hostTimeClock.time) - prismaticPosition
    }

    private func followPrismatic(_ arguments: [String: Any]?) {
        guard boundPrismaticLayer != nil, let arguments else { return }
        let before = prismaticStart
        let time = { (key: String) in
            (arguments[key] as? Int).map { CMTime(value: CMTimeValue($0), timescale: 1000) }
        }
        let playing = arguments["isPlaying"] as? Bool ?? prismaticPlaying
        let duration = time("durationMs") ?? prismaticDuration
        let position = time("positionMs")
        let changed = playing != prismaticPlaying || duration != prismaticDuration
        if position != nil || (playing && !prismaticPlaying) {
            prismaticPosition = position ?? prismaticPosition
            prismaticKnown = CMClock.hostTimeClock.time
        }
        prismaticPlaying = playing
        prismaticDuration = duration
        if changed || abs((prismaticStart - before).seconds) > 0.5 {
            pipController?.invalidatePlaybackState()
        }
    }

    /// Lets the engine draw in the background while its layer is in picture
    /// in picture.
    private func floatPrismatic(_ active: Bool) {
        guard let layer = boundPrismaticLayer else { return }
        NotificationCenter.default.post(
            name: Self.prismaticFloating, object: layer, userInfo: ["active": active])
    }

    private func buildController(playerLayer: AVPlayerLayer) {
        guard AVPictureInPictureController.isPictureInPictureSupported() else { return }
        guard let pip = AVPictureInPictureController(playerLayer: playerLayer) else {
            return
        }
        configure(pip)
    }

    private func configure(_ pip: AVPictureInPictureController) {
        pip.delegate = self
        pip.canStartPictureInPictureAutomaticallyFromInline = true
        pipController = pip
        applySkipButtons()
        if !reportedReady {
            reportedReady = true
            channel.invokeMethod("onPipReady", arguments: nil)
        }
    }

    // MARK: - Groups

    private var playingWrapper: AetherPlayerWrapper? {
        AetherPlayerWrapper.activePlaybackOwner ?? wrapperProvider()
    }

    /// The lock screen's controls already ask the group.
    private var groupControls: NowPlayingController? {
        inGroup ? playingWrapper?.nowPlaying : nil
    }

    /// iOS doesn't tell the app about a skip on an AVPlayer, so the group would
    /// never hear of it.
    private func applySkipButtons() {
        pipController?.requiresLinearPlayback = inGroup && boundPlayer != nil
    }

    /// The window has already paused or started the AVPlayer by itself. A start
    /// is taken back, since the group starts everyone together.
    private func askGroup(after player: AVPlayer?) {
        guard let controls = groupControls, let player, player === boundPlayer,
            pipController?.isPictureInPictureActive == true,
            let wrapper = playingWrapper, wrapper.wantsPlayback != (player.rate != 0),
            // The engine pauses too while it swaps items.
            wrapper.isPlaying || wrapper.state == .paused
        else { return }
        if player.rate == 0 {
            controls.onPause?()
        } else {
            wrapper.pause()
            controls.onPlay?()
        }
    }

    private func teardownController() {
        if let pip = pipController {
            // didStop may already be queued when a rebind removes the old
            // delegate. Clear its recorded state before identity guards reject
            // that obsolete callback.
            if pip.isPictureInPictureActive || AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive == true {
                AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = false
                floatPrismatic(false)
                channel.invokeMethod("onPiPChanged", arguments: false)
            }
            restoreInlineSubtitles()
        }
        pipController?.delegate = nil
        pipController = nil
    }

    private func unbind() {
        teardownController()
        boundPlayer = nil
        boundSoftwareSource = nil
        boundPrismaticLayer = nil
    }

    private func prepareNativeSubtitles(for pip: AVPictureInPictureController) {
        guard pipController === pip else { return }
        restoreInlineSubtitles()
        // The new native controller may exist before it takes over playback from Flutter.
        // Hide the overlay on the player that currently owns playback, and remember that
        // player so we can restore its overlay when PiP ends.
        let wrapper = playingWrapper
        nativeSubtitleWrapper = wrapper
        wrapper?.setNativeSubtitlePresentationRequired(true)
    }

    private func restoreInlineSubtitles() {
        let wrapper = nativeSubtitleWrapper
        nativeSubtitleWrapper = nil
        wrapper?.setNativeSubtitlePresentationRequired(false)
    }

    private func findPlayerLayer(for player: AVPlayer) -> AVPlayerLayer? {
        guard let root = wrapperProvider()?.renderView.layer else { return nil }
        return Self.firstPlayerLayer(in: root, matching: player)
    }

    private static func firstPlayerLayer(
        in layer: CALayer, matching player: AVPlayer
    ) -> AVPlayerLayer? {
        if let playerLayer = layer as? AVPlayerLayer, playerLayer.player === player {
            return playerLayer
        }
        for sublayer in layer.sublayers ?? [] {
            if let found = firstPlayerLayer(in: sublayer, matching: player) {
                return found
            }
        }
        return nil
    }

    // MARK: - Screen lock

    @objc private func onLock() {
        channel.invokeMethod("onScreenLock", arguments: true)
    }

    @objc private func onUnlock() {
        channel.invokeMethod("onScreenLock", arguments: false)
    }
}

extension IosPiPController: AVPictureInPictureControllerDelegate {
    nonisolated func pictureInPictureControllerWillStartPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            guard pipController === pictureInPictureController else { return }
            if boundPrismaticLayer != nil {
                floatPrismatic(true)
            } else {
                prepareNativeSubtitles(for: pictureInPictureController)
            }
        }
    }

    nonisolated func pictureInPictureControllerDidStartPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            guard pipController === pictureInPictureController else { return }
            AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = true
            channel.invokeMethod("onPiPChanged", arguments: true)
        }
    }

    nonisolated func pictureInPictureControllerDidStopPictureInPicture(
        _ pictureInPictureController: AVPictureInPictureController
    ) {
        Task { @MainActor in
            guard pipController === pictureInPictureController else { return }
            AetherPlayerWrapper.sharedEngine()?.pictureInPictureActive = false
            floatPrismatic(false)
            restoreInlineSubtitles()
            wrapperProvider()?.nowPlaying.reclaim()
            channel.invokeMethod("onPiPChanged", arguments: false)
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        failedToStartPictureInPictureWithError error: Error
    ) {
        Task { @MainActor in
            guard pipController === pictureInPictureController else { return }
            floatPrismatic(false)
            restoreInlineSubtitles()
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        restoreUserInterfaceForPictureInPictureStopWithCompletionHandler
            completionHandler: @escaping (Bool) -> Void
    ) {
        Task { @MainActor in
            channel.invokeMethod("onPiPAction", arguments: "restore")
            completionHandler(true)
        }
    }
}

extension IosPiPController: AVPictureInPictureSampleBufferPlaybackDelegate {
    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController, setPlaying playing: Bool
    ) {
        Task { @MainActor in
            if boundSoftwareSource == nil, boundPrismaticLayer != nil {
                // The player screen asks the group by itself.
                channel.invokeMethod("onPiPAction", arguments: playing ? "play" : "pause")
            } else if let controls = groupControls {
                playing ? controls.onPlay?() : controls.onPause?()
            } else {
                boundSoftwareSource?.setPlaying(playing)
            }
        }
    }

    nonisolated func pictureInPictureControllerTimeRangeForPlayback(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> CMTimeRange {
        MainActor.assumeIsolated {
            if let source = boundSoftwareSource {
                return source.timeRange()
            }
            // Live TV has no duration, which picture in picture shows as live.
            if boundPrismaticLayer != nil, prismaticDuration.isNumeric,
                prismaticDuration > .zero
            {
                return CMTimeRange(start: prismaticStart, duration: prismaticDuration)
            }
            return CMTimeRange(start: .negativeInfinity, duration: .positiveInfinity)
        }
    }

    nonisolated func pictureInPictureControllerIsPlaybackPaused(
        _ pictureInPictureController: AVPictureInPictureController
    ) -> Bool {
        MainActor.assumeIsolated {
            boundSoftwareSource?.isPaused ?? !prismaticPlaying
        }
    }

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        didTransitionToRenderSize newRenderSize: CMVideoDimensions
    ) {}

    nonisolated func pictureInPictureController(
        _ pictureInPictureController: AVPictureInPictureController,
        skipByInterval skipInterval: CMTime,
        completion completionHandler: @escaping () -> Void
    ) {
        Task { @MainActor in
            if boundSoftwareSource == nil, boundPrismaticLayer != nil {
                // The player screen skips by the viewer's own skip length.
                channel.invokeMethod(
                    "onPiPAction", arguments: skipInterval.seconds < 0 ? "skipBackward" : "skipForward")
            } else if let controls = groupControls {
                controls.onSkip?(skipInterval.seconds)
            } else {
                boundSoftwareSource?.skip(by: skipInterval.seconds)
            }
            completionHandler()
        }
    }
}
