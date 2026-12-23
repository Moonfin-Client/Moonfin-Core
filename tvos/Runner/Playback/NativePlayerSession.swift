import Foundation

#if canImport(UIKit)
import UIKit
#else
import AppKit
#endif

/// What the native player screens drive. AetherEngine serves it here, and the
/// Prismatic Engine serves it from Dart through `PrismaticPlayer`.
@MainActor
protocol NativePlayerSession: AnyObject {
    var state: PlayerState { get }
    var currentTime: TimeInterval { get }
    var duration: TimeInterval { get }
    var bufferedPosition: TimeInterval { get }
    var rate: Float { get }
    var zoomMode: ZoomMode { get }
    var rewindRange: ClosedRange<Double>? { get }
    var isSubtitleLoading: Bool { get }
    var audioDelaySeconds: TimeInterval { get }
    var subtitleDelaySeconds: TimeInterval { get }
    var secondaryDelayAdjustment: Double { get }
    var userVolume: Float { get }
    var rebufferCount: Int { get }
    var networkActivityBps: Int? { get }
    var droppedFrameCount: Int? { get }
    /// Nil when Dart runs the lock screen and the remote's commands.
    var remoteNowPlaying: NowPlayingController? { get }
    var videoView: PlatformView? { get }

    func attachVideoView(_ view: PlatformView)
    func detachVideoView(from view: PlatformView)
    func notifySurfaceReady()
    func pause()
    func resume()
    func stop()
    func seek(to seconds: TimeInterval)
    func seekToLiveEdge()
    func setZoomMode(_ mode: ZoomMode)
    /// Keeps the subtitles out of the bottom `share` of the screen, from 0 to
    /// 1, while the controls are up.
    func setSubtitleClearance(_ share: Double)
    func setAudioDelay(_ interval: TimeInterval)
    func setSubtitleDelay(_ interval: TimeInterval)
    func setSecondarySubtitleDelay(_ seconds: Double)
    func setUserVolume(_ volume: Float)
}

extension NativePlayerSession {
    func cycleZoomMode() {
        setZoomMode(zoomMode.next)
    }

    /// AetherEngine holds video at 2x. The engine goes to 5x, as in the Flutter player.
    var speeds: [Double] {
        self is PrismaticPlayer ? playerSpeeds + [2.5, 3.0, 3.5, 4.0, 5.0] : playerSpeeds
    }

    /// Keeps the delays Dart stores in step with what the viewer set here.
    var delaysEvent: [String: Any] {
        [
            "event": "syncDelays",
            "audioDelayMs": Int((audioDelaySeconds * 1000).rounded()),
            "subtitleDelayMs": Int((subtitleDelaySeconds * 1000).rounded()),
        ]
    }
}

extension AetherPlayerWrapper: NativePlayerSession {
    var subtitleDelaySeconds: TimeInterval { subtitleOverlay.delaySeconds }
    var remoteNowPlaying: NowPlayingController? { nowPlaying }
}

/// The Prismatic Engine that Dart plays. Dart sends its state on every tick,
/// and what the screen asks for goes back as an `engine` event. The engine
/// draws under Flutter's view, so the screen stays see-through and only says
/// where the picture goes. Delays, zoom, speed and volume reach the engine
/// through the events the screen already sends.
@MainActor
final class PrismaticPlayer: NativePlayerSession {
    private(set) var state: PlayerState = .opening
    private(set) var currentTime: TimeInterval = 0
    private(set) var duration: TimeInterval = 0
    private(set) var bufferedPosition: TimeInterval = 0
    private(set) var rate: Float = 1
    private(set) var zoomMode: ZoomMode = .fit
    private(set) var rewindRange: ClosedRange<Double>?
    private(set) var isSubtitleLoading = false
    private(set) var isOnAirPlay = false
    private(set) var audioDelaySeconds: TimeInterval = 0
    private(set) var subtitleDelaySeconds: TimeInterval = 0
    private(set) var secondaryDelayAdjustment: Double = 0
    private(set) var userVolume: Float = 1
    private(set) var rebufferCount = 0
    private(set) var networkActivityBps: Int?
    // The engine doesn't hand this over, so the info panel leaves it out.
    let droppedFrameCount: Int? = nil
    let remoteNowPlaying: NowPlayingController?
    private(set) var videoView: PlatformView?

    private let send: ([String: Any]) -> Void
    private let flutterView: () -> PlatformView?
    private var anchor: PictureAnchor?
    private var placed: CGRect?
    private var clearance = 0.0

    init(
        nowPlaying: NowPlayingController?, send: @escaping ([String: Any]) -> Void,
        flutterView: @escaping () -> PlatformView?
    ) {
        remoteNowPlaying = nowPlaying
        self.send = send
        self.flutterView = flutterView
    }

    func update(_ args: [String: Any]) {
        func seconds(_ key: String) -> TimeInterval {
            ((args[key] as? NSNumber)?.doubleValue ?? 0) / 1000
        }
        currentTime = seconds("positionMs")
        duration = seconds("durationMs")
        bufferedPosition = seconds("bufferedMs")
        rate = (args["rate"] as? NSNumber)?.floatValue ?? rate
        isSubtitleLoading = (args["subtitleLoading"] as? Bool) ?? false
        isOnAirPlay = (args["airPlay"] as? Bool) ?? false
        rebufferCount = (args["rebuffers"] as? NSNumber)?.intValue ?? 0
        networkActivityBps = (args["networkActivityBps"] as? NSNumber)?.intValue
        let edge = seconds("liveEdgeMs")
        rewindRange = edge >= 60 ? 0...edge : nil
        state =
            switch args["state"] as? String {
            case "opening": .opening
            case "buffering": .buffering(0)
            case "playing": .playing
            case "error": .error
            default: .paused
            }
    }

    func attachVideoView(_ view: PlatformView) {
        anchor?.removeFromSuperview()
        let anchor = PictureAnchor(frame: view.bounds) { [weak self] in self?.place() }
        #if canImport(UIKit)
        anchor.isUserInteractionEnabled = false
        anchor.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.insertSubview(anchor, at: 0)
        #else
        anchor.autoresizingMask = [.width, .height]
        view.addSubview(anchor, positioned: .below, relativeTo: nil)
        #endif
        self.anchor = anchor
        videoView = view
        place()
    }

    func detachVideoView(from view: PlatformView) {
        guard videoView === view else { return }
        anchor?.removeFromSuperview()
        anchor = nil
        videoView = nil
        place()
    }

    func notifySurfaceReady() {
        place()
    }

    /// Where the picture goes, in the points of Flutter's view from its top
    /// left, or nothing while the screen is off the window.
    private func place() {
        var rect = CGRect.zero
        if let anchor, anchor.window != nil, let flutter = flutterView(), flutter.window === anchor.window {
            rect = anchor.convert(anchor.bounds, to: flutter)
            #if os(macOS)
            if !flutter.isFlipped { rect.origin.y = flutter.bounds.height - rect.maxY }
            #endif
        }
        guard rect != placed else { return }
        placed = rect
        send([
            "event": "engine", "op": "place",
            "x": rect.minX, "y": rect.minY, "width": rect.width, "height": rect.height,
        ])
        // The new shape changes how much of the picture the controls cover.
        setSubtitleClearance(clearance)
    }

    func pause() {
        state = .paused
        send(["event": "engine", "op": "pause"])
    }

    func resume() {
        state = .playing
        send(["event": "engine", "op": "resume"])
    }

    /// Leaving the screen ends the session through Dart, which stops the engine.
    func stop() {}

    func seek(to seconds: TimeInterval) {
        send(["event": "engine", "op": "seek", "positionMs": Int((seconds * 1000).rounded())])
    }

    func seekToLiveEdge() {
        send(["event": "engine", "op": "liveEdge"])
    }

    func setUserVolume(_ volume: Float) {
        userVolume = volume
        send(["event": "engine", "op": "volume", "volume": Double(volume) * 100])
    }

    func setZoomMode(_ mode: ZoomMode) { zoomMode = mode }
    func setAudioDelay(_ interval: TimeInterval) { audioDelaySeconds = interval }
    func setSubtitleDelay(_ interval: TimeInterval) { subtitleDelaySeconds = interval }
    func setSecondarySubtitleDelay(_ seconds: Double) { secondaryDelayAdjustment = seconds }

    func setSubtitleClearance(_ share: Double) {
        clearance = share
        guard let placed, placed.height > 0 else { return }
        send([
            "event": "engine", "op": "subtitleClearance",
            "share": share, "aspectRatio": placed.width / placed.height,
        ])
    }
}

/// A see-through view filling the screen's picture area, which reports each
/// time it moves into a window or changes size.
private final class PictureAnchor: PlatformView {
    private let onMove: () -> Void

    init(frame: CGRect, onMove: @escaping () -> Void) {
        self.onMove = onMove
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) { fatalError("Only created in code") }

    #if canImport(UIKit)
    override func layoutSubviews() {
        super.layoutSubviews()
        onMove()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        onMove()
    }
    #else
    override func setFrameSize(_ newSize: NSSize) {
        super.setFrameSize(newSize)
        onMove()
    }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        onMove()
    }

    override func hitTest(_ point: NSPoint) -> NSView? { nil }
    #endif
}
