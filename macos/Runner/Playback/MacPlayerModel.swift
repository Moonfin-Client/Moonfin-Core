import AppKit
import Observation

/// What Dart says about the video that's playing.
struct MacPlayerMetadata {
    var title = ""
    var subtitle = ""
    var logoUrl = ""
    var skipForwardMs = 30000
    var skipBackMs = 10000
    var audioTracks: [PlayerTrackOption] = []
    var subtitleTracks: [PlayerTrackOption] = []
    var infoSections: [[String: Any]] = []
    var infoTitle = "Playback Information"
    var droppedFramesLabel = "Dropped Frames"
    var shortcuts: [[String: Any]] = []
    var bitrateMbps = -1
    var hasCast = false
    var canCast = false
    var canMinimize = false
    var canFavorite = false
    var isFavorite = false
    var canDownloadSubtitles = false
    var canBrowseEpisodes = false
    var canBrowseQueue = false
    var buttonOrder: [String]?
    var transportDocked = true
    var syncPlay: SyncPlayGroup?
    var sleepTimer: SleepTimerMenu?
    var people: [PlayerPerson] = []
    var chapters: [PlayerChapter] = []
    var showsChapterMarks = false
    var pauseOverview: String?
    var isLive = false
    var channelNumber = ""
    var program: LiveProgram?
    var record: (series: Bool, timer: Bool)?
    var channels: [ChannelCarouselEntry] = []
    var currentChannelId = ""
    var dimming = 0.0
    var hideDelay: TimeInterval = 5
    var rewindsOnPlay = false
    var quickSubtitleToggle = false
    var scrollWheelAction = "off"
    var uiScale: CGFloat = 1
    var stats: PlaybackStatsInfo?

    init() {}

    init(_ args: [String: Any], previous: MacPlayerMetadata) {
        func text(_ key: String) -> String { (args[key] as? String) ?? "" }
        func flag(_ key: String) -> Bool { (args[key] as? Bool) ?? false }
        func number(_ key: String) -> NSNumber? { args[key] as? NSNumber }
        func list(_ key: String) -> [[String: Any]] { (args[key] as? [[String: Any]]) ?? [] }

        title = text("topTitle")
        subtitle = text("topSubtitle")
        logoUrl = text("logoUrl")
        skipForwardMs = number("skipForwardMs")?.intValue ?? skipForwardMs
        skipBackMs = number("skipBackMs")?.intValue ?? skipBackMs
        audioTracks = PlayerTrackOption.parse(args["audioTracks"])
        subtitleTracks = PlayerTrackOption.parse(args["subtitleTracks"])
        infoSections = list("streamInfoSections")
        if !text("streamInfoTitle").isEmpty { infoTitle = text("streamInfoTitle") }
        if !text("streamInfoDroppedFramesLabel").isEmpty {
            droppedFramesLabel = text("streamInfoDroppedFramesLabel")
        }
        shortcuts = list("shortcuts")
        bitrateMbps = number("selectedBitrateMbps")?.intValue ?? -1
        hasCast = flag("hasCast")
        canCast = flag("canCast")
        canMinimize = flag("canMinimize")
        canFavorite = flag("canFavorite")
        isFavorite = flag("isFavorite")
        canDownloadSubtitles = flag("canDownloadSubtitles")
        canBrowseEpisodes = flag("canBrowseEpisodes")
        canBrowseQueue = flag("canBrowseQueue")
        // A push that carries no arrangement leaves the one in hand alone.
        buttonOrder = (args["osdButtons"] as? [String]) ?? previous.buttonOrder
        transportDocked = (args["transportDocked"] as? Bool) ?? previous.transportDocked
        syncPlay = SyncPlayGroup(args["syncPlay"])
        sleepTimer = SleepTimerMenu(args["sleepTimer"])
        people = PlayerPerson.parse(args["castPeople"])
        chapters = PlayerChapter.parse(args["chapters"])
        showsChapterMarks = flag("showChapterMarkers")
        pauseOverview = ((args["pauseMeta"] as? [String: Any])?["overview"] as? String)
            .flatMap { $0.isEmpty ? nil : $0 }
        isLive = flag("isLive")
        channelNumber = text("liveChannelNumber")
        program = LiveProgram(args["liveProgram"])
        record = (args["liveRecord"] as? [String: Any]).map {
            (($0["series"] as? Bool) ?? false, ($0["timer"] as? Bool) ?? false)
        }
        let rawChannels = list("channelList")
        channels = rawChannels.map(ChannelCarouselEntry.init(dictionary:))
            .filter { !$0.channelId.isEmpty }
        currentChannelId =
            (rawChannels.first { ($0["selected"] as? Bool) == true }?["id"] as? String) ?? ""
        dimming = number("controlsDimming")?.doubleValue ?? 0
        hideDelay = (number("hideDelayMs")?.doubleValue ?? 5000) / 1000
        rewindsOnPlay = flag("rewindsOnPlay")
        quickSubtitleToggle = flag("quickSubtitleToggle")
        scrollWheelAction = text("scrollWheelAction")
        uiScale = CGFloat(number("uiScale")?.doubleValue ?? 1)
        stats = PlaybackStatsInfo(args["playbackStats"])
    }
}

struct MacPlayerTheme {
    var accent = 0xFF0A_84FF
    var rangeProgress: Int?

    mutating func apply(_ args: [String: Any]) {
        accent = (args["accent"] as? NSNumber)?.intValue ?? accent
        rangeProgress = (args["rangeProgress"] as? NSNumber)?.intValue ?? rangeProgress
    }
}

/// Everything the Mac player knows and everything its buttons and keys do.
/// The view draws it, and the controller owns the window, the keyboard and the
/// mouse.
@MainActor
@Observable
final class MacPlayerModel {
    enum Panel: Equatable {
        case chapters, cast, info, shortcuts, channels, episodes, foundSubtitles, party, syncPlay
        case subtitles(secondary: Bool)
        case audioDelay
    }

    struct Skip {
        var label: String
        var countdownStyle: String
        var startMs: Int
        var endMs: Int
    }

    struct Message {
        var title: String
        var text: String
        var actionLabel: String?
        var closeLabel: String?
        var onAction: () -> Void = {}
    }

    struct Line: Identifiable {
        let id = UUID()
        var name = ""
        var text = ""
        var icon: String?
        var kind = ""
        var drift: CGFloat = 0
    }

    @ObservationIgnored let player: AetherPlayerWrapper
    @ObservationIgnored weak var controller: NativeApplePlayerViewController?
    @ObservationIgnored private(set) lazy var scrub = ScrubSession(
        player: player, trickplay: trickplay)
    @ObservationIgnored let trickplay = TrickplayStore()

    private(set) var meta = MacPlayerMetadata()
    private(set) var strings = PromptStrings()
    private(set) var slots = TimeSlotConfig()
    private(set) var theme = MacPlayerTheme()
    private(set) var subtitleMenu = SubtitleMenuModel()

    // What the engine reports, read ten times a second.
    private(set) var position = 0.0
    private(set) var duration = 0.0
    private(set) var isPaused = false
    private(set) var rate = 1.0
    private(set) var volume = 1.0
    private(set) var zoom = ZoomMode.fit
    private(set) var rewind: ClosedRange<Double>?
    private(set) var isBehindLive = false
    private(set) var isWaiting = false
    private(set) var isSubtitleLoading = false
    private(set) var hasStarted = false
    /// Bumped each tick for what reads the clock.
    private(set) var now = Date()

    private(set) var controlsShown = true
    var isFullScreen = false
    var isOnTop = false
    var panel: Panel? { didSet { panelChanged(from: oldValue) } }
    /// Where the pointer rests on the timeline, from 0 to 1.
    var hoverFraction: Double? { didSet { if hoverFraction != nil { prefetchPreview() } } }
    /// Bumped when the scrubbed spot or a preview image changes.
    private(set) var scrubVersion = 0
    private(set) var reconnecting: String?
    private(set) var nextUp: NextUp?
    private(set) var skip: Skip?
    private(set) var cinema: (active: Bool, generation: Int) = (false, 0)
    private(set) var message: Message?
    private(set) var isAskingStillWatching = false
    private(set) var party: WatchPartyState?
    private(set) var toasts: [Line] = []
    private(set) var chat: [Line] = []
    private(set) var reactions: [Line] = []
    private(set) var episodes: EpisodeBrowserContent?
    private(set) var foundSubtitles: [FoundSubtitle] = []
    private(set) var cues: [(start: Double, end: Double, text: String)] = []
    private(set) var delay = 0.0
    private(set) var showsStats = false
    private(set) var isSpeedHeld = false

    @ObservationIgnored var onEvent: (([String: Any]) -> Void)?
    @ObservationIgnored private var lastShowAt = Date()
    @ObservationIgnored private var controlsDismissed = false
    @ObservationIgnored private var pausedWithDescription = false
    @ObservationIgnored private var waitingSince: Date?
    @ObservationIgnored private var subtitleLoadingSince: Date?
    @ObservationIgnored private var appliedZoom: ZoomMode?
    @ObservationIgnored private var volumeBeforeMute = 1.0
    @ObservationIgnored private var speedBeforeHold = 1.0
    @ObservationIgnored private var audioDelayTimer: Timer?
    /// The clip whose skip button the viewer put away, so moving the pointer
    /// doesn't bring it back.
    @ObservationIgnored private var cinemaDismissed: Int?

    init(player: AetherPlayerWrapper) {
        self.player = player
        scrub.isLive = { [weak self] in self?.meta.isLive == true }
        scrub.inParty = { [weak self] in self?.isGroupCoordinated == true }
        scrub.send = { [weak self] in self?.send($0) }
        scrub.onChange = { [weak self] in self?.scrubVersion += 1 }
        trickplay.onLoad = { [weak self] in self?.scrubVersion += 1 }
    }

    func send(_ event: [String: Any]) { onEvent?(event) }

    var durationMs: Int { Int(duration * 1000) }

    /// The spot the timeline shows, which a scrub moves ahead of the video.
    var shownPosition: Double {
        _ = scrubVersion
        return scrub.shownMs.map { Double($0) / 1000 } ?? position
    }

    func text(for slot: TimeSlot) -> String {
        slots.text(slot, current: shownPosition, duration: duration, rate: rate)
    }

    // MARK: - From Dart

    func apply(metadata args: [String: Any]) {
        meta = MacPlayerMetadata(args, previous: meta)
        subtitleMenu = SubtitleMenuModel((args["subtitleControls"] as? [String: Any]) ?? [:])
        player.nowPlaying.setSkipIntervals(
            forward: Double(meta.skipForwardMs) / 1000, backward: Double(meta.skipBackMs) / 1000)
        let remote = NowPlayingSubtitleTrack.parse(args["subtitleTracks"])
        player.nowPlaying.setSubtitleTracks(
            remote.tracks, selected: remote.selected, languages: subtitleMenu.languages)
        trickplay.apply(args["trickplay"])
        scrubVersion += 1
        if !meta.isLive, let wanted = (args["zoomMode"] as? String).flatMap(ZoomMode.init(wire:)),
            wanted != appliedZoom
        {
            appliedZoom = wanted
            player.setZoomMode(wanted)
        }
        tick()
    }

    func apply(theme args: [String: Any]) { theme.apply(args) }
    func apply(strings args: [String: Any]) { strings.apply(args) }
    func apply(slots args: [String: Any]) { slots.apply(args) }

    func apply(cinema args: [String: Any]) {
        let wasActive = cinema.active
        cinema = ((args["active"] as? Bool) ?? false, (args["generation"] as? NSNumber)?.intValue ?? 0)
        guard cinema.active else {
            if wasActive { skip = nil }
            return
        }
        if !wasActive { dismissControls() }
        skip = (args["visible"] as? Bool) == true
            ? Skip(
                label: (args["skipLabel"] as? String) ?? "Skip",
                countdownStyle: (args["countdownStyle"] as? String) ?? "progressBar", startMs: 0,
                endMs: (args["durationMs"] as? NSNumber)?.intValue ?? 0)
            : nil
    }

    func apply(party args: [String: Any]?) {
        let wasHeld = isPartyHolding
        party = args.map(WatchPartyState.init)
        if isPartyHolding, !wasHeld { dismissControls() }
        if party == nil {
            toasts = []
            chat = []
            if panel == .party { panel = nil }
        }
    }

    var isGroupCoordinated: Bool { party != nil || meta.syncPlay != nil }

    /// The party is waiting for everyone, or counting down to the start.
    var isPartyHolding: Bool { party?.waitingTitle != nil || party?.countdownTo != nil }

    func setReconnecting(_ label: String?) { reconnecting = label.flatMap { $0.isEmpty ? nil : $0 } }

    func showNextUp(_ card: NextUp) {
        scrub.abandon()
        nextUp = card
        panel = nil
        dismissControls()
    }

    func hideNextUp() { nextUp = nil }
    func updateNextUp(_ changes: [String: Any]) { nextUp?.update(changes) }
    func moveNextUpFocus(toClose: Bool) { nextUp?.moveFocus(toClose: toClose) }
    func showSkip(_ value: Skip) { skip = value }
    func hideSkip() { skip = nil }

    func show(message value: Message) { message = value }

    func askStillWatching() {
        nextUp = nil
        panel = nil
        isAskingStillWatching = true
    }

    func answerStillWatching(_ carryOn: Bool) {
        guard isAskingStillWatching else { return }
        isAskingStillWatching = false
        send(["event": carryOn ? "stillWatchingContinue" : "stillWatchingStop"])
    }

    /// Takes down a message that had no way to close it. Only a failure leaves
    /// one behind.
    func endProgress(message text: String?) {
        if message?.closeLabel == nil { message = nil }
        guard let text, !text.isEmpty else { return }
        show(message: Message(title: text, text: "", closeLabel: "OK"))
    }

    func closeMessage(act: Bool) {
        let closing = message
        // Work still going on can't be waved away.
        guard closing?.closeLabel != nil else { return }
        message = nil
        if act { closing?.onAction() }
    }

    func showToast(_ text: String, icon: String? = nil) {
        toasts.insert(Line(text: text, icon: icon), at: 0)
        if toasts.count > 3 { toasts.removeLast() }
        let id = toasts[0].id
        expire(after: 3.5) { $0.toasts.removeAll { $0.id == id } }
    }

    func showPartyEvent(_ args: [String: Any]) {
        guard party != nil else { return }
        let text = (args["text"] as? String) ?? ""
        let name = (args["name"] as? String) ?? ""
        switch args["type"] as? String {
        case "toast": showToast(text, icon: (args["icon"] as? String) ?? "")
        case "chat":
            let line = Line(name: name, text: text)
            chat.append(line)
            if chat.count > 3 { chat.removeFirst() }
            expire(after: 6) { $0.chat.removeAll { $0.id == line.id } }
        case "reaction":
            guard reactions.count < 12 else { return }
            let line = Line(
                name: name, kind: (args["kind"] as? String) ?? "", drift: .random(in: 0...45))
            reactions.append(line)
            expire(after: 2.4) { $0.reactions.removeAll { $0.id == line.id } }
        default: break
        }
    }

    private func expire(after seconds: Double, _ change: @escaping (MacPlayerModel) -> Void) {
        Task { [weak self] in
            try? await Task.sleep(for: .seconds(seconds))
            if let self { change(self) }
        }
    }

    func showEpisodes(_ args: [String: Any]) {
        guard nextUp == nil, message == nil, !isAskingStillWatching else {
            send(["event": "episodesClosed"])
            return
        }
        episodes = EpisodeBrowserContent(args)
        panel = .episodes
        showControls()
    }

    func updateEpisodes(_ args: [String: Any]) {
        if panel == .episodes { episodes = EpisodeBrowserContent(args) }
    }

    func hideEpisodes() { if panel == .episodes { panel = nil } }

    func showFoundSubtitles(_ results: [[String: Any]]) {
        message = nil
        foundSubtitles = FoundSubtitle.parse(results)
        if foundSubtitles.isEmpty {
            show(message: Message(title: strings.label("noSubtitlesFound"), text: "", closeLabel: "OK"))
        } else {
            panel = .foundSubtitles
        }
    }

    func showCues(_ args: [String: Any]) {
        guard panel == .subtitles(secondary: (args["secondary"] as? Bool) ?? false) else { return }
        cues = parseSubtitleCues(args["cues"])
    }

    // MARK: - The tick

    private func update<T: Equatable>(_ path: ReferenceWritableKeyPath<MacPlayerModel, T>, _ value: T) {
        if self[keyPath: path] != value { self[keyPath: path] = value }
    }

    func tick() {
        let time = Date()
        now = time
        update(\.position, player.currentTime)
        update(\.duration, player.duration)
        update(\.isPaused, player.state == .paused)
        if player.rate > 0 { update(\.rate, Double(player.rate)) }
        update(\.volume, Double(player.userVolume))
        update(\.zoom, player.zoomMode)
        update(\.rewind, meta.isLive ? player.rewindRange : nil)
        update(
            \.isBehindLive,
            (rewind?.upperBound ?? 0) - position > AetherPlayerWrapper.liveEdgeSlackSeconds)
        // A resume seeds the time with its start position before the stream
        // opens, so time alone doesn't count while still opening.
        if !hasStarted,
            (player.currentTime > 0 && player.state != .opening) || player.state == .playing
                || player.state == .error
        {
            start(at: time)
        }

        switch player.state {
        case .buffering, .opening: waitingSince = waitingSince ?? time
        default: waitingSince = nil
        }
        // A short stall isn't worth flashing the spinner for, and a cached
        // subtitle answers before its pill would show.
        update(\.isWaiting, hasStarted && waitingSince.map { time.timeIntervalSince($0) >= 0.7 } ?? false)
        subtitleLoadingSince =
            hasStarted && player.isSubtitleLoading ? subtitleLoadingSince ?? time : nil
        update(\.isSubtitleLoading, subtitleLoadingSince.map { time.timeIntervalSince($0) >= 0.5 } ?? false)

        if scrub.shownMs == nil, !meta.isLive {
            trickplay.prefetch(
                aroundMs: scrub.positionMs, durationMs: durationMs, forward: true, sheetsAhead: 1)
        }
        updateControls(time)
    }

    private func start(at time: Date) {
        hasStarted = true
        lastShowAt = time
        controller?.revealVideo()
        controller?.controlsChanged()
        send(["event": "pictureShown"])
    }

    private func updateControls(_ time: Date) {
        // A pause with a description puts the controls away at once so it
        // shows. The pause a scrub makes for its preview doesn't count.
        let describing = isPaused && meta.pauseOverview != nil
        if describing, !pausedWithDescription, scrub.shownMs == nil { controlsDismissed = true }
        pausedWithDescription = describing

        let held =
            (isPaused && !describing) || scrub.shownMs != nil || panel != nil
            || controller?.isMenuOpen == true || time.timeIntervalSince(lastShowAt) < meta.hideDelay
        let shows =
            !hasStarted
            || (!cinema.active && !controlsDismissed && nextUp == nil && !isAdjustingDelay && held)
        guard shows != controlsShown else { return }
        controlsShown = shows
        controller?.controlsChanged()
    }

    /// The delay panel stands clear of the subtitles it moves, so the controls
    /// step aside for it.
    private var isAdjustingDelay: Bool {
        switch panel {
        case .subtitles, .audioDelay: return true
        default: return false
        }
    }

    var showsPauseOverview: Bool {
        isPaused && hasStarted && !controlsShown && !cinema.active && nextUp == nil && panel == nil
            && !isPartyHolding
    }

    func showControls() {
        guard !cinema.active else { return }
        lastShowAt = Date()
        controlsDismissed = false
        updateControls(Date())
    }

    func dismissControls() {
        controlsDismissed = true
        updateControls(Date())
    }

    /// Moving the pointer brings up the controls, or the skip button while a
    /// pre-roll plays.
    func pointerMoved() {
        guard cinema.active else {
            showControls()
            return
        }
        if skip == nil, cinemaDismissed != cinema.generation { sendCinema("reveal") }
    }

    /// Puts away the top thing over the picture. False when there was nothing.
    func dismissTop() -> Bool {
        if cinema.active, skip != nil {
            cinemaDismissed = cinema.generation
            skip = nil
            sendCinema("hide")
        } else if nextUp != nil {
            dismissNextUp()
        } else if skip != nil {
            skip = nil
        } else if panel != nil {
            panel = nil
        } else if controlsShown, hasStarted {
            dismissControls()
        } else {
            return false
        }
        return true
    }

    private func sendCinema(_ action: String) {
        send(["event": "cinemaSkipAction", "action": action, "generation": cinema.generation])
    }

    func pressSkip() {
        guard skip != nil else { return }
        if cinema.active {
            sendCinema("activate")
        } else {
            skip = nil
            send(["event": "skipSegment"])
        }
    }

    func pressNextUp() {
        guard let card = nextUp else { return }
        if card.playsNext { nextUp = nil }
        send(["event": card.playsNext ? "nextUpPlay" : "nextUpRemind"])
    }

    func dismissNextUp() {
        nextUp = nil
        send(["event": "nextUpDismiss"])
    }

    // MARK: - Buttons

    var transport: [PlayerControlId] {
        PlayerControlId.transport(live: meta.isLive, canRewind: rewind != nil)
    }

    func dock(capacity: Int) -> (dock: [PlayerControlId], more: [PlayerControlId]) {
        PlayerControlId.splitDock(
            PlayerControlId.secondary(live: meta.isLive, order: meta.buttonOrder, has: offers),
            live: meta.isLive, capacity: capacity)
    }

    private func offers(_ id: PlayerControlId) -> Bool {
        switch id {
        case .favorite: return meta.canFavorite
        case .sleepTimer: return meta.sleepTimer != nil
        case .chapters: return meta.chapters.count > 1
        case .episodes: return meta.canBrowseEpisodes
        case .queue: return meta.canBrowseQueue
        case .subtitles:
            return !meta.subtitleTracks.isEmpty || (!meta.isLive && meta.canDownloadSubtitles)
        case .audio: return !meta.isLive || meta.audioTracks.count > 1
        case .cast: return meta.hasCast
        case .castDevices: return meta.canCast
        case .syncplay: return isGroupCoordinated
        case .info: return !meta.infoSections.isEmpty
        case .channels: return !meta.channels.isEmpty
        case .record: return meta.record != nil
        case .orientation: return false
        case .floatOnTop: return !isFullScreen
        default: return true
        }
    }

    func symbol(for id: PlayerControlId) -> String {
        switch id {
        case .playPause: return isPaused ? "play.fill" : "pause.fill"
        // The usual arrows are the full screen button's here.
        case .zoom: return zoom == .fit ? "aspectratio" : "aspectratio.fill"
        case .favorite: return meta.isFavorite ? "heart.fill" : "heart"
        case .sleepTimer: return meta.sleepTimer?.symbol ?? id.symbol
        case .record: return meta.record?.series == true ? "smallcircle.filled.circle" : "circle.fill"
        case .volume:
            return volume == 0
                ? "speaker.slash.fill" : volume < 0.5 ? "speaker.wave.1.fill" : "speaker.wave.2.fill"
        case .fullscreen: return isFullScreen ? "arrow.down.right.and.arrow.up.left" : id.symbol
        case .floatOnTop: return isOnTop ? "pin.fill" : "pin"
        default: return id.symbol
        }
    }

    func label(for id: PlayerControlId) -> String {
        switch id {
        case .playPause: return strings.label(isPaused ? "play" : "pause")
        case .favorite: return strings.label(meta.isFavorite ? "unfavorite" : "favorite")
        case .syncplay where party != nil: return party?.string("button", "Watch Party") ?? ""
        case .record: return strings.label(meta.record?.timer == true ? "cancelRecording" : "record")
        case .volume: return strings.label(volume == 0 ? "unmute" : "mute")
        case .fullscreen: return strings.label(isFullScreen ? "exitFullscreen" : "fullscreen")
        case .floatOnTop: return strings.label(isOnTop ? "exitFloatOnTop" : "floatOnTop")
        default: return strings.label(id.rawValue)
        }
    }

    /// The buttons that open a list instead of acting.
    func menu(for id: PlayerControlId) -> NSMenu? {
        switch id {
        case .subtitles: return togglesSubtitles ? nil : subtitlesMenu()
        case .audio: return audioMenu()
        case .sleepTimer: return meta.sleepTimer.map(sleepTimerMenu)
        case .speed:
            return choices(playerSpeeds, current: { abs($0 - self.rate) < 0.01 }) {
                String(format: "%gx", $0)
            } pick: { self.send(["event": "setSpeed", "speed": $0]) }
        case .quality:
            return choices(playerBitrates, current: { $0 == self.meta.bitrateMbps }) {
                self.strings.quality($0)
            } pick: { self.send(["event": "setBitrate", "mbps": $0]) }
        default: return nil
        }
    }

    func activate(_ id: PlayerControlId) {
        switch id {
        case .prev: send(["event": "previous"])
        case .next: send(["event": "next"])
        case .skipBack: step(byMs: -meta.skipBackMs)
        case .skipForward: step(byMs: meta.skipForwardMs)
        case .playPause: togglePlayPause()
        case .chapters: toggle(.chapters)
        case .episodes: panel == .episodes ? panel = nil : send(["event": "openEpisodes"])
        case .queue: panel == .episodes ? panel = nil : send(["event": "openQueue"])
        case .cast: toggle(.cast)
        case .castDevices: send(["event": "openCast"])
        case .zoom:
            player.cycleZoomMode()
            appliedZoom = player.zoomMode
            send(["event": "setZoomMode", "mode": player.zoomMode.wire])
        case .info: toggle(.info)
        case .channels: toggle(.channels)
        case .guide: send(["event": "openGuide"])
        case .favorite: send(["event": "toggleFavorite"])
        case .syncplay: toggle(party == nil ? .syncPlay : .party)
        case .goLive:
            player.seekToLiveEdge()
            if isPaused { togglePlayPause() }
        case .record: send(["event": "record"])
        case .volume: toggleMute()
        case .fullscreen: controller?.toggleFullScreen()
        case .floatOnTop: controller?.toggleOnTop()
        case .subtitles: if togglesSubtitles { send(["event": "toggleSubtitles"]) }
        case .speed, .sleepTimer, .quality, .audio, .more, .orientation: break
        }
        tick()
    }

    private func toggle(_ value: Panel) { panel = panel == value ? nil : value }

    /// Quick Subtitle Toggle turns the button into a switch, and holding it or
    /// a right click opens the menu. With no track to switch on the menu is all
    /// it has.
    var togglesSubtitles: Bool {
        meta.quickSubtitleToggle && !meta.isLive && !meta.subtitleTracks.isEmpty
    }

    // MARK: - Playback

    func togglePlayPause() {
        // A pause before the first frame would otherwise wait out of sight.
        if !hasStarted { start(at: now) }
        if isGroupCoordinated {
            if scrub.targetMs != nil {
                scrub.commit()
            } else {
                send(["event": isPaused ? "play" : "pause"])
            }
            return
        }
        if scrub.targetMs != nil {
            scrub.resumesAfter = true
            scrub.commit()
            return
        }
        isPaused ? play() : player.pause()
    }

    private func play() {
        if meta.rewindsOnPlay, !meta.isLive, player.state == .paused {
            send(["event": "play"])
        } else {
            player.resume()
        }
    }

    /// Undoes the first half of a double click. `isPaused` can still be from
    /// before that click, so it isn't asked.
    func restore(playing: Bool) {
        if isGroupCoordinated {
            send(["event": playing ? "play" : "pause"])
        } else {
            playing ? player.resume() : player.pause()
        }
    }

    func step(byMs delta: Int) {
        guard !meta.isLive || rewind != nil else { return }
        let fromMs = party == nil ? scrub.stepBaseMs : scrub.positionMs
        scrub.jump(toMs: (scrub.shownMs ?? fromMs) + delta)
    }

    func scrub(to fraction: Double) {
        guard let range = scrub.bounds, !cinema.active else { return }
        let span = Double(range.upperBound - range.lowerBound)
        scrub.move(toMs: range.lowerBound + Int(min(1, max(0, fraction)) * span))
    }

    func stepSpeed(_ direction: Int) {
        let nearest = playerSpeeds.indices.min {
            abs(playerSpeeds[$0] - rate) < abs(playerSpeeds[$1] - rate)
        }
        let next = playerSpeeds[min(max((nearest ?? 3) + direction, 0), playerSpeeds.count - 1)]
        showControls()
        guard abs(next - rate) > 0.001 else { return }
        // A second press can come before the player reports the new speed.
        rate = next
        send(["event": "setSpeed", "speed": next])
    }

    func holdSpeed(_ held: Bool) -> Bool {
        if held {
            guard player.state == .playing, !cinema.active, !isGroupCoordinated else {
                return false
            }
            speedBeforeHold = rate
            isSpeedHeld = true
            send(["event": "setSpeed", "speed": 2.0])
        } else if isSpeedHeld {
            isSpeedHeld = false
            send(["event": "setSpeed", "speed": speedBeforeHold])
        }
        return true
    }

    func setVolume(_ value: Double) {
        let level = min(1, max(0, value))
        player.setUserVolume(Float(level))
        volume = level
        send(["event": "volumeChanged", "volume": level * 100])
    }

    func toggleMute() {
        if volume > 0 {
            volumeBeforeMute = volume
            setVolume(0)
        } else {
            setVolume(volumeBeforeMute)
        }
    }

    private func prefetchPreview() {
        guard let fraction = hoverFraction, !meta.isLive else { return }
        trickplay.prefetch(
            aroundMs: Int(fraction * Double(durationMs)), durationMs: durationMs, forward: true,
            sheetsAhead: 1)
    }

    // MARK: - Menus

    private func choices<T>(
        _ values: [T], current: (T) -> Bool, title: (T) -> String, pick: @escaping (T) -> Void
    ) -> NSMenu {
        let menu = NSMenu()
        for value in values {
            menu.addItem(PlayerMenuItem(title(value), on: current(value)) { pick(value) })
        }
        return menu
    }

    private func sleepTimerMenu(_ timer: SleepTimerMenu) -> NSMenu {
        let menu = sleepTimerMenu(timer.choices)
        if let remaining = timer.remaining {
            menu.insertItem(.separator(), at: 0)
            menu.insertItem(NSMenuItem(title: remaining, action: nil, keyEquivalent: ""), at: 0)
        }
        return menu
    }

    private func sleepTimerMenu(_ choices: [SleepTimerMenu.Choice]) -> NSMenu {
        let menu = NSMenu()
        for choice in choices {
            let item = PlayerMenuItem(choice.label, on: choice.selected) { self.send(choice.event) }
            if !choice.choices.isEmpty { item.submenu = sleepTimerMenu(choice.choices) }
            menu.addItem(item)
        }
        return menu
    }

    private func audioMenu() -> NSMenu {
        let menu = choices(meta.audioTracks, current: \.selected, title: \.name) {
            self.send(["event": "selectAudio", "index": $0.index])
        }
        let label = subtitleMenu.text("audioDelayLabel")
        if !label.isEmpty {
            menu.addItem(.separator())
            menu.addItem(PlayerMenuItem(label + "\u{2026}") { self.panel = .audioDelay })
        }
        return menu
    }

    func subtitlesMenu() -> NSMenu {
        let secondary = subtitleMenu.secondaryTracks
        guard !secondary.isEmpty else {
            return subtitleChoices(meta.subtitleTracks, secondary: false)
        }
        let menu = NSMenu()
        for (key, tracks, isSecondary) in [
            ("primaryTitle", meta.subtitleTracks, false), ("title", secondary, true),
        ] {
            let item = NSMenuItem(title: subtitleMenu.text(key), action: nil, keyEquivalent: "")
            item.submenu = subtitleChoices(tracks, secondary: isSecondary)
            menu.addItem(item)
        }
        return menu
    }

    private func subtitleChoices(_ tracks: [PlayerTrackOption], secondary: Bool) -> NSMenu {
        let menu = NSMenu()
        menu.addItem(
            PlayerMenuItem(subtitleMenu.text("off"), on: !tracks.contains(where: \.selected)) {
                self.selectSubtitle(-1, secondary: secondary)
            })
        for track in tracks {
            menu.addItem(
                PlayerMenuItem(track.name, on: track.selected) {
                    self.selectSubtitle(track.index, secondary: secondary)
                })
        }
        menu.addItem(.separator())
        let adjust = [subtitleMenu.text("delayLabel")]
            + subtitleMenu.appearanceFields(secondary: secondary).map(subtitleMenu.title(of:))
        menu.addItem(
            PlayerMenuItem(adjust.joined(separator: ", ") + "\u{2026}") {
                self.panel = .subtitles(secondary: secondary)
            })
        if !secondary, meta.canDownloadSubtitles {
            menu.addItem(
                PlayerMenuItem(strings.label("downloadSubtitles") + "\u{2026}") {
                    self.send(["event": "searchSubtitles"])
                })
        }
        return menu
    }

    func moreMenu(_ ids: [PlayerControlId]) -> NSMenu {
        let menu = NSMenu()
        for id in ids {
            let item = PlayerMenuItem(label(for: id)) { self.activate(id) }
            item.image = NSImage(systemSymbolName: symbol(for: id), accessibilityDescription: nil)
            item.submenu = self.menu(for: id)
            menu.addItem(item)
        }
        return menu
    }

    func selectSubtitle(_ index: Int, secondary: Bool) {
        send(["event": secondary ? "selectSecondarySubtitle" : "selectSubtitle", "index": index])
    }

    // MARK: - Panels

    private func panelChanged(from old: Panel?) {
        guard panel != old else { return }
        if old == .episodes { send(["event": "episodesClosed"]) }
        cues = []
        switch panel {
        case .subtitles(let secondary):
            delay = secondary ? player.secondaryDelayAdjustment : player.subtitleOverlay.delaySeconds
            if !meta.isLive { send(["event": "loadSubtitleCues", "secondary": secondary]) }
        case .audioDelay:
            delay = player.audioDelaySeconds
        default: break
        }
        if panel == nil { showControls() }
        updateControls(Date())
        controller?.takeFocus()
    }

    /// Steps the delay the open panel is for, or clears it with nil.
    func changeDelay(by step: Double?) {
        let wanted = step.map { ((delay + $0) * 10).rounded() / 10 } ?? 0
        switch panel {
        case .subtitles(secondary: true):
            delay = min(max(wanted, -5), 5)
            player.setSecondarySubtitleDelay(delay)
            send([
                "event": "setSecondarySubtitleDelay", "delayMs": Int((delay * 1000).rounded()),
            ])
        case .subtitles:
            delay = wanted
            player.setSubtitleDelay(delay)
            send(player.delaysEvent)
        case .audioDelay:
            // The engine carries 2 s either way.
            delay = min(max(wanted, -2), 2)
            applyAudioDelay(delay)
        default: break
        }
    }

    /// Each change re-cuts the stream at the playhead, so a run of clicks is
    /// applied once.
    private func applyAudioDelay(_ seconds: Double) {
        audioDelayTimer?.invalidate()
        audioDelayTimer = Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false) {
            [weak self] _ in
            Task { @MainActor in
                guard let self else { return }
                self.player.setAudioDelay(seconds)
                self.send(self.player.delaysEvent)
            }
        }
    }

    func setAppearance(_ field: String, to value: Double) {
        if let event = subtitleMenu.set(field, to: value) { send(event) }
    }

    func toggleStats() {
        showsStats.toggle()
        panel = nil
    }

    func open(chapter: PlayerChapter) {
        panel = nil
        scrub.jump(toMs: chapter.startMs)
    }

    func stopTimers() {
        scrub.stopWaiting()
        audioDelayTimer?.invalidate()
    }
}

final class PlayerMenuItem: NSMenuItem {
    private let run: () -> Void

    init(_ title: String, on: Bool = false, run: @escaping () -> Void) {
        self.run = run
        super.init(title: title, action: #selector(pick), keyEquivalent: "")
        target = self
        state = on ? .on : .off
    }

    required init(coder: NSCoder) { fatalError("This item is only created in code") }

    @objc private func pick() { run() }
}
