import AVFoundation
import AVKit
import MediaPlayer
import UIKit

extension AVRoutePickerView {
    /// There's no API to open the list, so this taps the picker's button. That
    /// only works on a visible view, so it's nearly transparent, not hidden.
    func open() {
        alpha = 0.02
        isUserInteractionEnabled = false
        subviews.compactMap { $0 as? UIButton }.first?.sendActions(for: .touchUpInside)
    }
}

final class AirPlayController {
    private var eventSink: FlutterEventSink?
    private(set) var isActive = false
    /// The AirPlay output the player in the app uses, nil without one.
    private var route: String?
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
    private var pendingInitialSeekSeconds: Double = 0
    private var isSeekingInitialPosition = false
    private var isPlayerPresented = false
    private var pendingTitle: String = ""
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
        from presenter: UIViewController
    ) {
        pendingTitle = title

        // Take over the system transport controls only while casting.
        setupRemoteCommands()

        guard let url = URL(string: urlString) else { return }

        stopNativePlayer()
        currentStreamURL = url
        hasRetriedCurrentStream = false
        pendingInitialSeekSeconds = max(0, positionSeconds)
        latestPositionTicks = Int64(pendingInitialSeekSeconds * 10_000_000)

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
            guard let self, self.avPlayer != nil, !self.isHeldForInitialSeek else { return }
            self.recordPosition(time)
            if self.isActive {
                self.emitCurrentPlaybackEvent(force: false)
            }
        }

        presenter.present(pvc, animated: true) { [weak self, weak player] in
            guard let self, let player, self.avPlayer === player else { return }
            self.isPlayerPresented = true
            self.startPlaybackIfReady()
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

    private func openRoutePicker(in host: UIViewController) {
        let picker = routePickerView ?? AVRoutePickerView(
            frame: CGRect(x: 0, y: 0, width: 1, height: 1))
        if picker.superview !== host.view {
            picker.removeFromSuperview()
            host.view.addSubview(picker)
        }
        routePickerView = picker
        picker.open()
    }

    private func onVideoAirPlayActivated() {
        if isActive {
            // A cast started over another keeps the route, and stopping the
            // old player left the state at idle.
            if playbackState == "idle" {
                playbackState = "playing"
                emitCurrentPlaybackEvent(force: true)
            }
            return
        }
        isActive = true
        playbackState = "playing"

        let nowPlayingInfo: [String: Any] = [
            MPMediaItemPropertyTitle: pendingTitle,
            MPNowPlayingInfoPropertyPlaybackRate: 1.0,
            MPNowPlayingInfoPropertyElapsedPlaybackTime: Double(latestPositionTicks) / 10_000_000.0,
        ]
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo

        emitEvent(state: "connected")
        emitCurrentPlaybackEvent(force: true)
    }

    private func onVideoAirPlayDeactivated() {
        guard isActive else { return }
        isActive = false
        emitEvent(state: "disconnected")
    }

    private func stopNativePlayer() {
        removePlayerItemObservers()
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
        pendingInitialSeekSeconds = 0
        isSeekingInitialPosition = false
        isPlayerPresented = false
        playbackState = "idle"
    }

    private func removePlayerItemObservers() {
        if let observer = playerItemFailedObserver {
            NotificationCenter.default.removeObserver(observer)
            playerItemFailedObserver = nil
        }
        playerItemStatusObserver?.invalidate()
        playerItemStatusObserver = nil
    }

    private func attachPlayerItemDebugObservers(_ playerItem: AVPlayerItem) {
        removePlayerItemObservers()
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
                    self.performPendingInitialSeekIfNeeded()
                case .failed:
                    self.retryCurrentStreamOnceIfNeeded()
                default:
                    break
                }
            }
        }
    }

    /// Playback waits for the resume seek, so it never starts at the beginning.
    private var isHeldForInitialSeek: Bool {
        pendingInitialSeekSeconds > 0 || isSeekingInitialPosition
    }

    private func startPlaybackIfReady() {
        guard isPlayerPresented, !isHeldForInitialSeek, playbackState != "paused" else { return }
        avPlayer?.play()
    }

    /// Keeps the last position while the player has none to give.
    private func recordPosition(_ time: CMTime) {
        let seconds = time.seconds
        guard seconds.isFinite, seconds >= 0 else { return }
        latestPositionTicks = Int64(seconds * 10_000_000)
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
                guard let self, let player, self.avPlayer === player,
                      self.isSeekingInitialPosition else { return }
                self.isSeekingInitialPosition = false
                if finished { self.recordPosition(player.currentTime()) }
                self.startPlaybackIfReady()
            }
        }
    }

    private func retryCurrentStreamOnceIfNeeded() {
        guard !hasRetriedCurrentStream else { return }
        guard let player = avPlayer, let url = currentStreamURL else { return }
        hasRetriedCurrentStream = true
        isSeekingInitialPosition = false
        if pendingInitialSeekSeconds <= 0 && latestPositionTicks > 0 {
            pendingInitialSeekSeconds = Double(latestPositionTicks) / 10_000_000.0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self, weak player] in
            guard let self, let player, self.avPlayer === player,
                  self.currentStreamURL == url else { return }
            let retryURL = self.urlWithoutStartTimeTicks(url)
            let retryItem = AVPlayerItem(url: retryURL)
            self.attachPlayerItemDebugObservers(retryItem)
            player.replaceCurrentItem(with: retryItem)
            self.startPlaybackIfReady()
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
        if !isHeldForInitialSeek { avPlayer?.play() }
        updateNowPlayingRate(1.0)
        emitCurrentPlaybackEvent(force: true)
    }

    func seek(positionTicks: Int64) {
        let clampedTicks = max(0, positionTicks)
        let replacesInitialSeek = isHeldForInitialSeek
        pendingInitialSeekSeconds = 0
        isSeekingInitialPosition = false
        latestPositionTicks = clampedTicks
        if let player = avPlayer {
            let seconds = Double(clampedTicks) / 10_000_000.0
            player.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
            // The resume seek this one replaces was holding playback back.
            if replacesInitialSeek { startPlaybackIfReady() }
        }
        updateNowPlayingElapsed(clampedTicks)
        emitCurrentPlaybackEvent(force: true)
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

    private func airPlayRoute() -> String? {
        AVAudioSession.sharedInstance().currentRoute.outputs
            .first { $0.portType == .airPlay }?.uid
    }

    private func refreshRouteStatus() {
        let nextRoute = airPlayRoute()

        guard avPlayer == nil else { return }

        guard nextRoute != route || (nextRoute != nil) != isActive else { return }
        isActive = nextRoute != nil
        route = nextRoute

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
        if state == "connected" { event["route"] = route }
        if let command { event["command"] = command }
        if let positionTicks, positionTicks > 0 { event["positionTicks"] = positionTicks }
        eventSink?(event)
    }
}
