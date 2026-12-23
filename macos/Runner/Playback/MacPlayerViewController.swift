import AppKit
import SwiftUI

/// Puts the Mac player over the Flutter view and owns what isn't drawn: the
/// window, the keyboard and the mouse. It answers to the same calls as the
/// player on iOS and tvOS, so the channel drives either.
@MainActor
final class NativeApplePlayerViewController: NSViewController {
    let model: MacPlayerModel
    private let player: any NativePlayerSession
    private let pictureView = NSView()
    private weak var flutterFocus: NSResponder?
    /// Runs for as long as the player is over the app.
    private var tickTimer: Timer?
    fileprivate var isOnScreen: Bool { tickTimer != nil }
    private var observers: [NSObjectProtocol] = []
    private var pendingShow: (() -> Void)?

    /// How much of the bottom the controls cover.
    var barHeight: CGFloat = 0 { didSet { updateSubtitleClearance() } }
    private var subtitleClearance = 0.0
    private(set) var isMenuOpen = false
    /// The channel sets this while the app shows something of its own over the
    /// picture.
    var keepsPlayingWhileHidden = false

    /// What the window was like before the viewer changed it here.
    private var wasFullScreen: Bool?
    private var wasOnTop: Bool?

    var onEvent: (([String: Any]) -> Void)? {
        get { model.onEvent }
        set { model.onEvent = newValue }
    }

    var isLive: Bool { model.meta.isLive }

    init(player: any NativePlayerSession) {
        self.player = player
        model = MacPlayerModel(player: player)
        super.init(nibName: nil, bundle: nil)
        model.controller = self
    }

    required init?(coder: NSCoder) { fatalError("This player is only created in code") }

    override func loadView() {
        let surface = MacPlayerSurface(controller: self)
        surface.appearance = NSAppearance(named: .darkAqua)
        // The engine's view is black, so it stays out of sight until there's a
        // picture and the app's own loading screen shows through.
        pictureView.alphaValue = 0
        let controls = NSHostingView(rootView: MacPlayerView(model: model))
        controls.sizingOptions = []
        for child in [pictureView, controls] {
            child.frame = surface.bounds
            child.autoresizingMask = [.width, .height]
            surface.addSubview(child)
        }
        view = surface
    }

    // MARK: - On screen

    func show(over presenter: NSViewController) {
        let parent = presenter.view
        flutterFocus = parent.window?.firstResponder
        view.frame = parent.bounds
        view.autoresizingMask = [.width, .height]
        parent.addSubview(view, positioned: .above, relativeTo: nil)
        if player.videoView !== pictureView { player.attachVideoView(pictureView) }
        player.notifySurfaceReady()
        takeFocus()
        syncWindow()
        guard !isOnScreen else { return }
        startTicking()
        pendingShow?()
        pendingShow = nil
    }

    /// Goes under the Flutter view, where the engine can keep drawing.
    func stepAside() {
        guard let parent = view.superview else { return }
        stopTicking()
        model.panel = nil
        parent.addSubview(view, positioned: .below, relativeTo: nil)
        returnFocus(in: view.window)
    }

    func remove() {
        stopTicking()
        model.stopTimers()
        restoreWindow()
        player.detachVideoView(from: pictureView)
        let window = view.window
        view.removeFromSuperview()
        returnFocus(in: window)
    }

    func revealVideo() {
        NSAnimationContext.runAnimationGroup {
            $0.duration = 0.25
            pictureView.animator().alphaValue = 1
        }
    }

    func takeFocus() {
        guard view.superview != nil, isOnScreen || flutterFocus != nil else { return }
        view.window?.makeFirstResponder(view)
    }

    private func returnFocus(in window: NSWindow?) {
        NSCursor.setHiddenUntilMouseMoves(false)
        if let flutterFocus { window?.makeFirstResponder(flutterFocus) }
        flutterFocus = nil
    }

    private func startTicking() {
        // In the common modes, so an open menu or a drag doesn't stop it.
        let timer = Timer(timeInterval: 0.1, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { self?.model.tick() }
        }
        RunLoop.main.add(timer, forMode: .common)
        tickTimer = timer
        let center = NotificationCenter.default
        observers = [
            NSWindow.didEnterFullScreenNotification, NSWindow.didExitFullScreenNotification,
            NSWindow.didResignKeyNotification,
        ].map { name in
            center.addObserver(forName: name, object: view.window, queue: nil) { [weak self] _ in
                MainActor.assumeIsolated {
                    guard let self else { return }
                    self.syncWindow()
                    // The key-up goes to whatever took the keyboard.
                    if name == NSWindow.didResignKeyNotification { self.endSpaceHold(toggles: false) }
                }
            }
        }
    }

    private func stopTicking() {
        endSpaceHold(toggles: false)
        tickTimer?.invalidate()
        tickTimer = nil
        observers.forEach(NotificationCenter.default.removeObserver)
        observers = []
    }

    // MARK: - The window

    private func syncWindow() {
        guard let window = view.window else { return }
        model.isFullScreen = window.styleMask.contains(.fullScreen)
        model.isOnTop = window.level == .floating
    }

    func toggleFullScreen() {
        guard let window = view.window else { return }
        wasFullScreen = wasFullScreen ?? model.isFullScreen
        window.toggleFullScreen(nil)
    }

    func toggleOnTop() {
        guard let window = view.window else { return }
        wasOnTop = wasOnTop ?? model.isOnTop
        window.level = model.isOnTop ? .normal : .floating
        syncWindow()
    }

    /// Puts the window back the way it was, where it was changed here.
    private func restoreWindow() {
        syncWindow()
        if let wasFullScreen, wasFullScreen != model.isFullScreen {
            view.window?.toggleFullScreen(nil)
        }
        if let wasOnTop { view.window?.level = wasOnTop ? .floating : .normal }
        wasFullScreen = nil
        wasOnTop = nil
    }

    func leave() {
        restoreWindow()
        player.stop()
        model.send(["event": "userExited"])
    }

    func minimize() {
        restoreWindow()
        model.send(["event": "minimize"])
    }

    func controlsChanged() {
        updateSubtitleClearance()
        if !model.controlsShown, let surface = view as? MacPlayerSurface, surface.hasPointer {
            NSCursor.setHiddenUntilMouseMoves(true)
        }
    }

    override func viewDidLayout() {
        super.viewDidLayout()
        updateSubtitleClearance()
    }

    /// Lifts the subtitles over the controls while they're up.
    private func updateSubtitleClearance() {
        guard isViewLoaded, view.bounds.height > 0 else { return }
        let raised = model.controlsShown && model.hasStarted && barHeight > 0
        let share = raised ? (barHeight + 8) / view.bounds.height : 0
        guard share != subtitleClearance else { return }
        subtitleClearance = share
        player.setSubtitleClearance(share)
    }

    /// Opens a menu over a frame in the view's own top-left coordinates.
    func popUp(_ menu: NSMenu, above frame: CGRect) {
        // Off the run loop rather than the main queue, which would stand still
        // for as long as the menu is up.
        RunLoop.main.perform(inModes: [.common]) { [weak self] in
            MainActor.assumeIsolated {
                guard let self, !self.isMenuOpen, let controls = self.view.subviews.last else { return }
                menu.appearance = self.view.appearance
                self.isMenuOpen = true
                menu.popUp(
                    positioning: nil,
                    at: NSPoint(x: frame.minX, y: frame.minY - menu.size.height - 6), in: controls)
                self.isMenuOpen = false
                self.model.showControls()
                self.takeFocus()
            }
        }
    }

    // MARK: - The mouse

    /// Only set by a click that changed playback, for a second one to undo.
    private var wasPlayingBeforeClick: Bool?
    private var ignoresHoverUntil: TimeInterval = 0
    private var scrolled: CGFloat = 0

    private var isAsking: Bool { model.message != nil || model.isAskingStillWatching }

    /// A click plays or pauses. A second one takes that back and switches full
    /// screen instead.
    fileprivate func click(count: Int) {
        takeFocus()
        let undo = wasPlayingBeforeClick
        wasPlayingBeforeClick = nil
        guard !isAsking else { return }
        if model.panel != nil {
            model.panel = nil
            return
        }
        guard !model.cinema.active, !model.isPartyHolding else { return }
        if count.isMultiple(of: 2), let undo {
            model.restore(playing: undo)
            toggleFullScreen()
            return
        }
        wasPlayingBeforeClick = !model.isPaused
        model.togglePlayPause()
        model.showControls()
    }

    fileprivate func rightClick(at time: TimeInterval) {
        guard !isAsking, model.dismissTop() else { return }
        // A hand still settling on the mouse would bring them right back.
        ignoresHoverUntil = time + 0.5
    }

    fileprivate func pointerMoved(at time: TimeInterval) {
        if isOnScreen, time > ignoresHoverUntil { model.pointerMoved() }
    }

    /// A trackpad spreads one notch of a wheel over many small events, so they
    /// add up to a notch before anything happens.
    fileprivate func scroll(by delta: CGFloat) {
        guard delta != 0, !isAsking, !model.cinema.active else { return }
        if (delta < 0) != (scrolled < 0) { scrolled = 0 }
        scrolled += delta
        guard abs(scrolled) >= 40 else { return }
        let isUp = scrolled > 0
        scrolled = 0
        switch model.meta.scrollWheelAction {
        case "volume":
            model.setVolume(model.volume + (isUp ? 0.05 : -0.05))
            model.showControls()
        case "seek":
            model.step(byMs: isUp ? model.meta.skipForwardMs : -model.meta.skipBackMs)
            model.showControls()
        default: break
        }
    }

    // MARK: - The keyboard

    private var spaceTimer: Timer?
    private var isSpaceDown = false
    private var seekRepeats = 0

    private enum Key {
        static let space: UInt16 = 49, escape: UInt16 = 53, tab: UInt16 = 48
        static let enter: Set<UInt16> = [36, 76]
        static let delete: Set<UInt16> = [51, 117]
        static let left: UInt16 = 123, right: UInt16 = 124, down: UInt16 = 125, up: UInt16 = 126
        static let f1: UInt16 = 122, f11: UInt16 = 103
    }

    fileprivate func pressed(_ event: NSEvent) {
        // The app's own keys for full screen, which Flutter doesn't get here.
        if event.keyCode == Key.f11
            || (Key.enter.contains(event.keyCode) && event.modifierFlags.contains(.option))
        {
            if !event.isARepeat { toggleFullScreen() }
            return
        }
        guard event.modifierFlags.isDisjoint(with: [.command, .control, .option]) else { return }
        let isRepeat = event.isARepeat
        if isAsking {
            if !isRepeat, Key.enter.contains(event.keyCode) { confirm() }
            if !isRepeat, event.keyCode == Key.escape { goBack() }
            return
        }
        seekRepeats = isRepeat ? seekRepeats + 1 : 0
        switch event.keyCode {
        case Key.space: spaceDown(isRepeat: isRepeat)
        case Key.escape: if !isRepeat { goBack() }
        case Key.tab: view.window?.makeFirstResponder(view.subviews.last)
        case _ where Key.enter.contains(event.keyCode): if !isRepeat { confirm() }
        case _ where Key.delete.contains(event.keyCode): if !isRepeat { _ = model.dismissTop() }
        case Key.left: seek(forward: false)
        case Key.right: seek(forward: true)
        case Key.up: changeVolume(by: 0.05)
        case Key.down: changeVolume(by: -0.05)
        case Key.f1: if !isRepeat { toggleShortcuts() }
        default:
            letterDown(
                event.charactersIgnoringModifiers?.lowercased() ?? "",
                shift: event.modifierFlags.contains(.shift), isRepeat: isRepeat)
        }
    }

    private func letterDown(_ key: String, shift: Bool, isRepeat: Bool) {
        switch key {
        case "j": seek(forward: false)
        case "l": seek(forward: true)
        case ",", "<": model.stepSpeed(-1)
        case ".", ">": model.stepSpeed(1)
        case _ where isRepeat: break
        case "k": playPause()
        case "h": leave()
        case "n" where shift: model.send(["event": "next"])
        case "p" where shift: model.send(["event": "previous"])
        case "s": model.pressSkip()
        case "m":
            model.toggleMute()
            model.showControls()
        case "c": model.send(["event": "toggleSubtitles"])
        case "i": model.activate(.info)
        case "f": toggleFullScreen()
        case "?", "/" where shift: toggleShortcuts()
        default: break
        }
    }

    fileprivate func released(_ event: NSEvent) {
        if event.keyCode == Key.space { endSpaceHold(toggles: true) }
    }

    private func playPause() {
        guard !model.cinema.active, !model.isPartyHolding else { return }
        model.togglePlayPause()
        model.showControls()
    }

    /// Space plays or pauses when it comes up, and plays at double speed for as
    /// long as it's held.
    private func spaceDown(isRepeat: Bool) {
        guard !isRepeat, !isSpaceDown else { return }
        isSpaceDown = true
        let timer = Timer(timeInterval: 0.42, repeats: false) { [weak self] _ in
            MainActor.assumeIsolated { self?.holdSpeed() }
        }
        RunLoop.main.add(timer, forMode: .common)
        spaceTimer = timer
    }

    private func holdSpeed() {
        spaceTimer = nil
        if isSpaceDown { _ = model.holdSpeed(true) }
    }

    private func endSpaceHold(toggles: Bool) {
        guard isSpaceDown else { return }
        isSpaceDown = false
        spaceTimer?.invalidate()
        spaceTimer = nil
        if model.isSpeedHeld {
            _ = model.holdSpeed(false)
        } else if toggles {
            playPause()
        }
    }

    /// Steps grow the longer the key is held.
    private func seek(forward: Bool) {
        guard !model.cinema.active, !model.isPartyHolding else { return }
        let growth = seekRepeats > 18 ? 12 : seekRepeats > 10 ? 6 : seekRepeats > 4 ? 2 : 1
        model.step(byMs: growth * (forward ? model.meta.skipForwardMs : -model.meta.skipBackMs))
        model.showControls()
    }

    private func changeVolume(by change: Double) {
        model.setVolume(model.volume + change)
        model.showControls()
    }

    private func toggleShortcuts() {
        guard !model.meta.shortcuts.isEmpty else { return }
        model.panel = model.panel == .shortcuts ? nil : .shortcuts
    }

    /// What Enter does, and Select on a game controller or a session remote.
    private func confirm() {
        if model.message != nil {
            model.closeMessage(act: model.message?.actionLabel?.isEmpty == false)
        } else if model.isAskingStillWatching {
            model.answerStillWatching(true)
        } else if let card = model.nextUp {
            if card.isCloseFocused { model.dismissNextUp() } else { model.pressNextUp() }
        } else if model.skip != nil {
            model.pressSkip()
        } else if model.controlsShown {
            playPause()
        } else {
            model.pointerMoved()
        }
    }

    private func goBack() {
        if model.message != nil {
            model.closeMessage(act: false)
        } else if model.isAskingStillWatching {
            model.answerStillWatching(false)
        } else if model.panel != nil {
            model.panel = nil
        } else if model.isFullScreen {
            toggleFullScreen()
        } else {
            leave()
        }
    }

    /// From a session remote or a game controller. The arrows do what they do
    /// on the keyboard.
    func handleRemoteNavigation(_ command: String) {
        guard isOnScreen else { return }
        seekRepeats = 0
        switch command {
        case "select": confirm()
        case "back": if isAsking || !model.dismissTop() { goBack() }
        case _ where isAsking: break
        case _ where model.nextUp != nil:
            if command == "moveleft" || command == "moveright" {
                model.moveNextUpFocus(toClose: command == "moveright")
            }
        case "moveleft": seek(forward: false)
        case "moveright": seek(forward: true)
        case "moveup": changeVolume(by: 0.05)
        case "movedown": changeVolume(by: -0.05)
        default: break
        }
    }

    // MARK: - From the channel

    func applyUiMetadata(_ args: [String: Any]) { model.apply(metadata: args) }
    func applyThemeConfig(_ args: [String: Any]) { model.apply(theme: args) }
    func applyPromptStrings(_ args: [String: Any]) { model.apply(strings: args) }
    func applyTimeSlots(_ args: [String: Any]) { model.apply(slots: args) }
    func applyCinemaSkipState(_ args: [String: Any]) { model.apply(cinema: args) }
    func applyWatchParty(_ args: [String: Any]?) { model.apply(party: args) }
    func showWatchPartyEvent(_ args: [String: Any]) { model.showPartyEvent(args) }
    func setReconnecting(_ label: String?) { model.setReconnecting(label) }
    func showToast(_ text: String) { model.showToast(text) }

    /// Centered over the bar, because the subtitle button can be hidden or in
    /// the More menu.
    func showSubtitleMenu() {
        let menu = model.subtitlesMenu()
        let origin = CGPoint(
            x: view.bounds.midX - menu.size.width / 2, y: view.bounds.height - barHeight)
        model.showControls()
        popUp(menu, above: CGRect(origin: origin, size: .zero))
    }

    func presentMessage(
        _ message: String, title: String? = nil, actionLabel: String?, closeLabel: String,
        onAction: @escaping () -> Void
    ) {
        let titled = !(title ?? "").isEmpty
        let show = { [model] in
            model.show(
                message: .init(
                    title: titled ? title! : message, text: titled ? message : "",
                    actionLabel: actionLabel, closeLabel: closeLabel, onAction: onAction))
        }
        if isOnScreen { show() } else { pendingShow = show }
    }

    /// Answers whether the prompt will be on screen, because Dart waits for
    /// what the viewer picks.
    func presentStillWatching() -> Bool {
        guard isOnScreen else { return false }
        model.askStillWatching()
        return true
    }

    func showNextUpCard(_ args: [String: Any]) { model.showNextUp(.init(args)) }
    func updateNextUpCard(_ changes: [String: Any]) { model.updateNextUp(changes) }
    func hideNextUpCard() { model.hideNextUp() }

    func showSkipSegment(
        label: String, countdownStyle: String, segmentStartMs: Int, segmentEndMs: Int
    ) {
        model.showSkip(
            .init(
                label: label, countdownStyle: countdownStyle, startMs: segmentStartMs,
                endMs: segmentEndMs))
    }

    func hideSkipSegment() { model.hideSkip() }
    func showEpisodeBrowser(_ args: [String: Any]) { model.showEpisodes(args) }
    func updateEpisodeBrowser(_ args: [String: Any]) { model.updateEpisodes(args) }
    func hideEpisodeBrowser() { model.hideEpisodes() }
    func presentRemoteSubtitleResults(_ results: [[String: Any]]) { model.showFoundSubtitles(results) }
    func showSubtitleCues(_ args: [String: Any]) { model.showCues(args) }

    func showSubtitleProgress(_ message: String) {
        model.show(message: .init(title: message, text: ""))
    }

    func hideSubtitleProgress(message: String?) { model.endProgress(message: message) }

    func seekFromHost(toSeconds seconds: TimeInterval) {
        model.scrub.abandon()
        player.seek(to: seconds)
    }

    func selectSubtitleFromRemote(_ index: Int) -> Bool {
        guard index == -1 || model.meta.subtitleTracks.contains(where: { $0.index == index }) else {
            return false
        }
        model.selectSubtitle(index, secondary: false)
        return true
    }
}

/// The player's own view. What its buttons don't take stops here, or it would
/// go on to the Flutter view underneath.
final class MacPlayerSurface: NSView {
    private weak var controller: NativeApplePlayerViewController?
    private(set) var hasPointer = false

    init(controller: NativeApplePlayerViewController) {
        self.controller = controller
        super.init(frame: NSRect(x: 0, y: 0, width: 1280, height: 720))
        addTrackingArea(
            NSTrackingArea(
                rect: .zero,
                options: [.mouseMoved, .mouseEnteredAndExited, .activeInActiveApp, .inVisibleRect],
                owner: self))
    }

    required init?(coder: NSCoder) { fatalError("This view is only created in code") }

    override var acceptsFirstResponder: Bool { true }
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { false }

    /// Under the app it has no part in the mouse. AppKit finds it there even so.
    override func hitTest(_ point: NSPoint) -> NSView? {
        controller?.isOnScreen == true ? super.hitTest(point) : nil
    }

    override func mouseDown(with event: NSEvent) { controller?.click(count: event.clickCount) }
    override func mouseUp(with event: NSEvent) {}
    override func mouseDragged(with event: NSEvent) {}
    override func rightMouseDown(with event: NSEvent) { controller?.rightClick(at: event.timestamp) }
    override func rightMouseUp(with event: NSEvent) {}
    override func otherMouseDown(with event: NSEvent) {}
    override func otherMouseUp(with event: NSEvent) {}

    override func mouseEntered(with event: NSEvent) { hasPointer = true }
    override func mouseExited(with event: NSEvent) { hasPointer = false }

    override func mouseMoved(with event: NSEvent) {
        hasPointer = true
        controller?.pointerMoved(at: event.timestamp)
    }

    override func scrollWheel(with event: NSEvent) {
        // A wheel counts in lines, at about a notch each.
        controller?.scroll(by: event.scrollingDeltaY * (event.hasPreciseScrollingDeltas ? 1 : 40))
    }

    override func keyDown(with event: NSEvent) { controller?.pressed(event) }
    override func keyUp(with event: NSEvent) { controller?.released(event) }
    override func flagsChanged(with event: NSEvent) {}
}
