import AVFoundation
import AVKit
import MediaPlayer
import UIKit

final class AirPlayController {
    private var eventSink: FlutterEventSink?
    private(set) var isActive = false
    private var playbackState = "idle"
    private(set) var latestPositionTicks: Int64 = 0

    private(set) var avPlayer: AVPlayer?
    private var playerViewController: AVPlayerViewController?
    private var avPlayerTimeObserver: Any?
    private var externalPlaybackObserver: NSKeyValueObservation?
    private var playerItemStatusObserver: NSKeyValueObservation?
    private var playerItemFailedObserver: NSObjectProtocol?
    private var currentStreamURL: URL?
    private var hasRetriedCurrentStream = false
    private var streamTimelineOffsetSeconds: Double = 0
    private var pendingInitialSeekSeconds: Double = 0
    private var isSeekingInitialPosition = false
    private var isReplacingStream = false
    /// Counts replacements, so an older one's check doesn't end a newer one.
    private var streamReplacement = 0
    private var isPlayerPresented = false
    private var pendingTitle: String = ""
    private var pendingPositionSeconds: Double = 0
    private var remoteCommandTargets: [(MPRemoteCommand, Any)] = []
    private var routePickerView: AVRoutePickerView?
    private var pendingRoutePickerRequest = false

    init() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleRouteChange(_:)),
            name: AVAudioSession.routeChangeNotification,
            object: nil
        )
        refreshRouteStatus()
    }

    deinit {
        stopNativePlayer()
        NotificationCenter.default.removeObserver(self)
        teardownRemoteCommands()
    }

    // MARK: - Native AirPlay playback (detail-screen cast)

    func presentPlayerForAirPlay(
        urlString: String,
        title: String,
        positionSeconds: Double,
        timelineOffsetSeconds: Double = 0,
        from presenter: UIViewController
    ) {
        let clampedPositionSeconds = positionSeconds.isFinite && positionSeconds > 0
            ? positionSeconds
            : 0
        let clampedTimelineOffsetSeconds = timelineOffsetSeconds.isFinite && timelineOffsetSeconds > 0
            ? timelineOffsetSeconds
            : 0
        let initialMediaSeconds = clampedTimelineOffsetSeconds + clampedPositionSeconds
        pendingTitle = title
        pendingPositionSeconds = initialMediaSeconds

        // Take over the system transport controls only while casting.
        setupRemoteCommands()

        guard let url = URL(string: urlString) else { return }

        stopNativePlayer()
        currentStreamURL = url
        hasRetriedCurrentStream = false
        streamTimelineOffsetSeconds = clampedTimelineOffsetSeconds
        pendingInitialSeekSeconds = clampedPositionSeconds
        isSeekingInitialPosition = false
        isPlayerPresented = false
        latestPositionTicks = Self.ticks(fromSeconds: initialMediaSeconds)

        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {}

        let playerItem = AVPlayerItem(url: url)
        let player = AVPlayer(playerItem: playerItem)
        player.allowsExternalPlayback = true
        player.usesExternalPlaybackWhileExternalScreenIsActive = true
        avPlayer = player
        attachPlayerItemDebugObservers(playerItem)

        let pvc = AVPlayerViewController()
        pvc.player = player
        pvc.allowsPictureInPicturePlayback = false
        pvc.modalPresentationStyle = .fullScreen
        playerViewController = pvc

        externalPlaybackObserver = player.observe(\.isExternalPlaybackActive, options: [.new]) { [weak self] player, _ in
            guard let self else { return }
            DispatchQueue.main.async {
                if player.isExternalPlaybackActive {
                    self.onVideoAirPlayActivated()
                } else {
                    self.onVideoAirPlayDeactivated()
                }
            }
        }

        avPlayerTimeObserver = player.addPeriodicTimeObserver(
            forInterval: CMTime(seconds: 1, preferredTimescale: 600),
            queue: .main
        ) { [weak self] time in
            guard let self, self.avPlayer != nil else { return }
            guard self.pendingInitialSeekSeconds <= 0, !self.isSeekingInitialPosition else {
                return
            }
            let seconds = time.seconds
            guard seconds.isFinite, seconds >= 0 else { return }
            self.latestPositionTicks = Self.ticks(
                fromSeconds: self.streamTimelineOffsetSeconds + seconds
            )
            if self.isActive {
                self.emitCurrentPlaybackEvent(force: false)
            }
        }

        presenter.present(pvc, animated: true) { [weak self, weak player] in
            guard let self, let player, self.avPlayer === player else { return }
            self.isPlayerPresented = true
            if self.pendingInitialSeekSeconds <= 0,
               !self.isSeekingInitialPosition,
               self.playbackState != "paused" {
                player.play()
            }
            guard self.pendingRoutePickerRequest else { return }
            self.pendingRoutePickerRequest = false
            self.openRoutePicker(in: pvc)
        }
    }

    /// Opens the system AirPlay device sheet so the user picks the TV right
    /// away instead of hunting for the AirPlay glyph in the player's transport
    /// bar. The request can arrive while the player is still animating in, so
    /// it waits for the presentation to finish in that case.
    func presentRoutePicker() {
        guard let pvc = playerViewController else { return }
        guard pvc.viewIfLoaded?.window != nil else {
            pendingRoutePickerRequest = true
            return
        }
        openRoutePicker(in: pvc)
    }

    /// There is no API to open the picker directly, so host an
    /// `AVRoutePickerView` and tap its button. It has to be in the hierarchy
    /// and visible to work, hence the near transparent single point frame.
    private func openRoutePicker(in host: UIViewController) {
        let picker = routePickerView ?? AVRoutePickerView(
            frame: CGRect(x: 0, y: 0, width: 1, height: 1))
        picker.alpha = 0.02
        if picker.superview !== host.view {
            picker.removeFromSuperview()
            host.view.addSubview(picker)
        }
        routePickerView = picker
        picker.subviews.compactMap { $0 as? UIButton }.first?
            .sendActions(for: .touchUpInside)
    }

    private func onVideoAirPlayActivated() {
        if isActive {
            // A new player took over a route that stayed up (a cast started
            // over another): stopping the old one left the state at idle.
            if playbackState == "idle" {
                playbackState = "playing"
                emitCurrentPlaybackEvent(force: true)
            }
            return
        }
        isActive = true
        playbackState = "playing"

        let elapsedSeconds = latestPositionTicks > 0
            ? Double(latestPositionTicks) / 10_000_000.0
            : pendingPositionSeconds
        let nowPlayingInfo: [String: Any] = [
            MPMediaItemPropertyTitle: pendingTitle,
            MPNowPlayingInfoPropertyPlaybackRate: 1.0,
            MPNowPlayingInfoPropertyElapsedPlaybackTime: elapsedSeconds,
        ]
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
        pendingPositionSeconds = 0

        emitEvent(state: "connected")
        emitCurrentPlaybackEvent(force: true)
    }

    /// The route can drop while the player changes streams, which isn't the
    /// cast ending. One that hasn't come back shortly after has ended.
    private func endStreamReplacement() {
        guard isReplacingStream else { return }
        let replacement = streamReplacement
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self, weak player = avPlayer] in
            guard let self, let player, self.avPlayer === player,
                  self.streamReplacement == replacement else { return }
            self.isReplacingStream = false
            guard !player.isExternalPlaybackActive else { return }
            self.onVideoAirPlayDeactivated()
        }
    }

    private func onVideoAirPlayDeactivated() {
        guard isActive, !isReplacingStream else { return }
        isActive = false
        emitEvent(state: "disconnected")
    }

    private func stopNativePlayer() {
        if let observer = playerItemFailedObserver {
            NotificationCenter.default.removeObserver(observer)
            playerItemFailedObserver = nil
        }
        playerItemStatusObserver?.invalidate()
        playerItemStatusObserver = nil
        externalPlaybackObserver?.invalidate()
        externalPlaybackObserver = nil
        if let observer = avPlayerTimeObserver {
            avPlayer?.removeTimeObserver(observer)
            avPlayerTimeObserver = nil
        }
        avPlayer?.pause()
        avPlayer = nil
        if let pvc = playerViewController {
            pvc.player = nil
            if pvc.presentingViewController != nil {
                pvc.dismiss(animated: true)
            }
            playerViewController = nil
        }
        routePickerView?.removeFromSuperview()
        routePickerView = nil
        pendingRoutePickerRequest = false
        currentStreamURL = nil
        hasRetriedCurrentStream = false
        streamTimelineOffsetSeconds = 0
        pendingInitialSeekSeconds = 0
        isSeekingInitialPosition = false
        isReplacingStream = false
        isPlayerPresented = false
        playbackState = "idle"
    }

    private func attachPlayerItemDebugObservers(_ playerItem: AVPlayerItem) {
        if let observer = playerItemFailedObserver {
            NotificationCenter.default.removeObserver(observer)
            playerItemFailedObserver = nil
        }
        playerItemStatusObserver?.invalidate()
        playerItemStatusObserver = nil

        playerItemFailedObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemFailedToPlayToEndTime,
            object: playerItem,
            queue: .main
        ) { [weak self] _ in
            self?.retryCurrentStreamOnceIfNeeded()
        }

        playerItemStatusObserver = playerItem.observe(\.status, options: [.initial, .new]) { [weak self] item, _ in
            DispatchQueue.main.async {
                guard let self, self.avPlayer?.currentItem === item else { return }
                switch item.status {
                case .readyToPlay:
                    self.endStreamReplacement()
                    self.performPendingInitialSeekIfNeeded()
                case .failed:
                    self.endStreamReplacement()
                    self.retryCurrentStreamOnceIfNeeded()
                default:
                    break
                }
            }
        }
    }

    private func performPendingInitialSeekIfNeeded() {
        let seekSeconds = pendingInitialSeekSeconds
        guard seekSeconds > 0, !isSeekingInitialPosition, let player = avPlayer else {
            return
        }
        pendingInitialSeekSeconds = 0
        isSeekingInitialPosition = true
        let target = CMTime(seconds: seekSeconds, preferredTimescale: 600)
        player.seek(to: target, toleranceBefore: .zero, toleranceAfter: .zero) { [weak self, weak player] finished in
            DispatchQueue.main.async {
                guard let self, let player, self.avPlayer === player else { return }
                guard self.isSeekingInitialPosition else { return }
                self.isSeekingInitialPosition = false
                if finished {
                    let current = player.currentTime().seconds
                    if current.isFinite && current >= 0 {
                        self.latestPositionTicks = Self.ticks(
                            fromSeconds: self.streamTimelineOffsetSeconds + current
                        )
                    }
                }
                if self.isPlayerPresented && self.playbackState != "paused" {
                    player.play()
                }
            }
        }
    }

    /// Puts another stream of the same item in the player that's up, starting
    /// at `positionSeconds` in it. The player stays, and the AirPlay route with
    /// it, paused if it was.
    func replaceStream(
        urlString: String, positionSeconds: Double, timelineOffsetSeconds: Double
    ) {
        guard let player = avPlayer, let url = URL(string: urlString) else { return }
        // Paused or played from the player itself or the Apple TV remote, which
        // `playbackState` doesn't hear about.
        if isPlayerPresented, pendingInitialSeekSeconds <= 0, !isSeekingInitialPosition {
            playbackState = player.timeControlStatus == .paused ? "paused" : "playing"
        }
        isReplacingStream = true
        streamReplacement += 1
        currentStreamURL = url
        hasRetriedCurrentStream = false
        streamTimelineOffsetSeconds = max(0, timelineOffsetSeconds)
        pendingInitialSeekSeconds = max(0, positionSeconds)
        isSeekingInitialPosition = false
        latestPositionTicks = Self.ticks(
            fromSeconds: streamTimelineOffsetSeconds + pendingInitialSeekSeconds
        )
        let item = AVPlayerItem(url: url)
        attachPlayerItemDebugObservers(item)
        // Held for the seek within the new stream, when there is one.
        if pendingInitialSeekSeconds > 0 { player.pause() }
        player.replaceCurrentItem(with: item)
        if pendingInitialSeekSeconds <= 0, isPlayerPresented, playbackState != "paused" {
            player.play()
        }
        updateNowPlayingElapsed(latestPositionTicks)
        emitCurrentPlaybackEvent(force: true)
    }

    private func retryCurrentStreamOnceIfNeeded() {
        guard !hasRetriedCurrentStream else { return }
        guard let player = avPlayer, let url = currentStreamURL else { return }
        hasRetriedCurrentStream = true
        isSeekingInitialPosition = false
        let retryURL = urlWithoutStartTimeTicks(url)
        if retryURL != url {
            streamTimelineOffsetSeconds = 0
        }
        if pendingInitialSeekSeconds <= 0 && latestPositionTicks > 0 {
            let mediaSeconds = Double(latestPositionTicks) / 10_000_000.0
            pendingInitialSeekSeconds = max(0, mediaSeconds - streamTimelineOffsetSeconds)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self, weak player] in
            guard let self, let player, self.avPlayer === player,
                  self.currentStreamURL == url else { return }
            let retryItem = AVPlayerItem(url: retryURL)
            self.attachPlayerItemDebugObservers(retryItem)
            player.replaceCurrentItem(with: retryItem)
            if self.pendingInitialSeekSeconds <= 0,
               !self.isSeekingInitialPosition,
               self.isPlayerPresented,
               self.playbackState != "paused" {
                player.play()
            }
        }
    }

    private func urlWithoutStartTimeTicks(_ url: URL) -> URL {
        guard var components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let items = components.queryItems, !items.isEmpty else {
            return url
        }

        let filtered = items.filter { $0.name.caseInsensitiveCompare("StartTimeTicks") != .orderedSame }
        guard filtered.count != items.count else { return url }
        components.queryItems = filtered
        return components.url ?? url
    }

    func setEventSink(_ sink: FlutterEventSink?) {
        eventSink = sink
        guard sink != nil else { return }
        emitEvent(state: isActive ? "connected" : "disconnected")
        emitCurrentPlaybackEvent(force: true)
    }

    // MARK: - Transport control (called from Flutter method channel)

    func pause() {
        avPlayer?.pause()
        updateNowPlayingRate(0.0)
        playbackState = "paused"
        emitCurrentPlaybackEvent(force: true)
    }

    func play() {
        playbackState = "playing"
        if pendingInitialSeekSeconds <= 0 && !isSeekingInitialPosition {
            avPlayer?.play()
        }
        updateNowPlayingRate(1.0)
        emitCurrentPlaybackEvent(force: true)
    }

    func seek(positionTicks: Int64) {
        let clampedTicks = max(0, positionTicks)
        // The resume seek held play back; this seek replaces it, so it has to
        // start playback once it lands.
        let replacesInitialSeek = pendingInitialSeekSeconds > 0 || isSeekingInitialPosition
        pendingInitialSeekSeconds = 0
        isSeekingInitialPosition = false
        latestPositionTicks = clampedTicks
        if let player = avPlayer {
            let mediaSeconds = Double(clampedTicks) / 10_000_000.0
            let streamSeconds = max(0, mediaSeconds - streamTimelineOffsetSeconds)
            player.seek(to: CMTime(seconds: streamSeconds, preferredTimescale: 600))
            // Once presented, nothing else starts it: the presentation skipped
            // play() for the resume seek. Before that, presenting starts it.
            if replacesInitialSeek && isPlayerPresented && playbackState != "paused" {
                player.play()
            }
        }
        updateNowPlayingElapsed(clampedTicks)
        emitCurrentPlaybackEvent(force: true)
    }

    private static func ticks(fromSeconds seconds: Double) -> Int64 {
        guard seconds.isFinite, seconds > 0 else { return 0 }
        let raw = seconds * 10_000_000.0
        let maxSafe = Double(Int64.max / 2)
        return Int64(min(raw, maxSafe))
    }

    func updatePlaybackState(isPlaying: Bool, isBuffering: Bool, positionTicks: Int64) {
        if avPlayer != nil {
            stopNativePlayer()
        }
        latestPositionTicks = max(0, positionTicks)
        if isBuffering {
            playbackState = "buffering"
        } else if isPlaying {
            playbackState = "playing"
        } else {
            playbackState = "paused"
        }

        updateNowPlayingElapsed(latestPositionTicks)
        updateNowPlayingRate(isPlaying && !isBuffering ? 1.0 : 0.0)
        emitCurrentPlaybackEvent(force: false)
    }

    func stop() {
        stopNativePlayer()
        teardownRemoteCommands()
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
        if isActive {
            isActive = false
            emitEvent(state: "disconnected")
        }
        playbackState = "idle"
        latestPositionTicks = 0
        emitCurrentPlaybackEvent(force: true)
    }

    // MARK: - Private

    private func detectAirPlay() -> Bool {
        return AVAudioSession.sharedInstance().currentRoute.outputs.contains {
            $0.portType == .airPlay
        }
    }

    private func refreshRouteStatus() {
        let nextActive = detectAirPlay()
        let wasActive = isActive

        guard avPlayer == nil else { return }

        isActive = nextActive
        guard wasActive != isActive else { return }

        DispatchQueue.main.async {
            self.emitEvent(state: self.isActive ? "connected" : "disconnected")
            self.emitCurrentPlaybackEvent(force: true)
        }
    }

    @objc private func handleRouteChange(_ notification: Notification) {
        refreshRouteStatus()
    }

    private func setupRemoteCommands() {
        guard remoteCommandTargets.isEmpty else { return }
        let cc = MPRemoteCommandCenter.shared()

        cc.playCommand.isEnabled = true
        let playToken = cc.playCommand.addTarget { [weak self] _ in
            self?.playbackState = "playing"
            self?.emitEvent(state: "command", command: "play")
            return .success
        }
        remoteCommandTargets.append((cc.playCommand, playToken))

        cc.pauseCommand.isEnabled = true
        let pauseToken = cc.pauseCommand.addTarget { [weak self] _ in
            self?.playbackState = "paused"
            self?.emitEvent(state: "command", command: "pause")
            return .success
        }
        remoteCommandTargets.append((cc.pauseCommand, pauseToken))

        cc.changePlaybackPositionCommand.isEnabled = true
        let seekToken = cc.changePlaybackPositionCommand.addTarget { [weak self] event in
            guard let posEvent = event as? MPChangePlaybackPositionCommandEvent else {
                return .commandFailed
            }
            let ticks = Int64(posEvent.positionTime * 10_000_000)
            self?.emitEvent(state: "command", command: "seek", positionTicks: ticks)
            return .success
        }
        remoteCommandTargets.append((cc.changePlaybackPositionCommand, seekToken))
    }

    private func teardownRemoteCommands() {
        for (command, token) in remoteCommandTargets {
            command.removeTarget(token)
        }
        remoteCommandTargets.removeAll()
    }

    private func emitCurrentPlaybackEvent(force: Bool) {
        guard isActive || force else { return }
        emitEvent(state: playbackState, positionTicks: latestPositionTicks)
    }

    private func updateNowPlayingRate(_ rate: Double) {
        var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
        info[MPNowPlayingInfoPropertyPlaybackRate] = rate
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }

    private func updateNowPlayingElapsed(_ positionTicks: Int64) {
        let seconds = Double(max(0, positionTicks)) / 10_000_000.0
        var info = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
        info[MPNowPlayingInfoPropertyElapsedPlaybackTime] = seconds
        MPNowPlayingInfoCenter.default().nowPlayingInfo = info
    }

    private func emitEvent(state: String, command: String? = nil, positionTicks: Int64? = nil) {
        var event: [String: Any] = [
            "kind": "airPlay",
            "state": state,
        ]
        if let command { event["command"] = command }
        if let positionTicks, positionTicks > 0 { event["positionTicks"] = positionTicks }
        eventSink?(event)
    }
}
