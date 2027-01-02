import CoreGraphics
import Foundation
import ImageIO

/// Text pushed from Dart. The literals are the English fallback for the window
/// before the push arrives.
struct PromptStrings {
    var endsInTemplate = "Ends in {time}"
    var upNext = "Up Next"
    var stillWatchingTitle = "Still Watching?"
    var stillWatchingBody = "Playback has been paused. Are you still watching?"
    var stillWatchingContinue = "Continue"
    var stillWatchingStop = "Stop"
    var fetchingSubtitles = "Fetching subtitles"
    var paused = "Paused"
    /// What the buttons and the menus they open are called.
    private var labels = [
        "prev": "Previous",
        "skipBack": "Seek Back",
        "play": "Play",
        "pause": "Pause",
        "skipForward": "Seek Forward",
        "next": "Next",
        "speed": "Playback Speed",
        "sleepTimer": "Sleep timer",
        "chapters": "Chapters",
        "episodes": "Episodes",
        "queue": "Playback Queue",
        "subtitles": "Subtitles",
        "audio": "Audio",
        "cast": "Cast & Crew",
        "castDevices": "Cast",
        "quality": "Quality",
        "auto": "Auto",
        "zoom": "Zoom Mode",
        "info": "Playback Information",
        "channels": "Channels",
        "guide": "Guide",
        "favorite": "Add to Favorites",
        "unfavorite": "Remove from Favorites",
        "syncplay": "SyncPlay",
        "goLive": "Jump to Live",
        "live": "LIVE",
        "record": "Record",
        "cancelRecording": "Cancel Recording",
        "orientationLock": "Lock Landscape",
        "orientationUnlock": "Unlock Orientation",
        "longPressToUnlock": "Long press to unlock",
        "more": "More",
        "volume": "Volume",
        "mute": "Mute",
        "unmute": "Unmute",
        "fullscreen": "Enter Fullscreen",
        "exitFullscreen": "Exit Fullscreen",
        "floatOnTop": "Float on Top",
        "exitFloatOnTop": "Disable Float on Top",
        "minimize": "Minimize Player",
        "close": "Close",
        "cancel": "Cancel",
        "downloadSubtitles": "Download Subtitles",
        "noSubtitlesFound": "No subtitles found.",
        "leaveGroup": "Leave group",
        "ignoreWait": "Ignore wait",
        "showStats": "Show Playback Stats",
        "hideStats": "Hide Playback Stats",
        "statsNetwork": "Network Activity",
        "statsBuffer": "Buffer Health",
        "statsRebuffers": "Rebuffers",
        "bitrate": "Bitrate",
        "shortcuts": "Keyboard shortcuts",
    ]

    func label(_ key: String) -> String { labels[key] ?? key }

    func quality(_ mbps: Int) -> String { mbps < 0 ? label("auto") : "\(mbps) Mbps" }

    func endsIn(_ time: String) -> String {
        endsInTemplate.replacingOccurrences(of: "{time}", with: time)
    }

    mutating func apply(_ args: [String: Any]) {
        let strings = args.compactMapValues { $0 as? String }
        endsInTemplate = strings["endsIn"] ?? endsInTemplate
        upNext = strings["upNext"] ?? upNext
        stillWatchingTitle = strings["stillWatchingTitle"] ?? stillWatchingTitle
        stillWatchingBody = strings["stillWatchingBody"] ?? stillWatchingBody
        stillWatchingContinue = strings["stillWatchingContinue"] ?? stillWatchingContinue
        stillWatchingStop = strings["stillWatchingStop"] ?? stillWatchingStop
        fetchingSubtitles = strings["fetchingSubtitles"] ?? fetchingSubtitles
        paused = strings["paused"] ?? paused
        for key in labels.keys {
            if let text = strings[key] { labels[key] = text }
        }
    }
}

/// Mirrors the Dart PlaybackTimeSlot enum by name.
enum TimeSlot: String {
    case none, elapsed, totalDuration, timeRemaining, endsAt, time
}

/// Defaults match the Dart preferences, so the bar reads the same before the
/// host has pushed anything.
struct TimeSlotConfig {
    private(set) var aboveLeft = TimeSlot.none
    private(set) var aboveCenter = TimeSlot.none
    private(set) var aboveRight = TimeSlot.endsAt
    private(set) var belowLeft = TimeSlot.elapsed
    private(set) var belowCenter = TimeSlot.none
    private(set) var belowRight = TimeSlot.totalDuration
    private var endsAtTemplate = "Ends at {time}"
    private(set) var clock = Self.makeClock(use24Hour: false)

    /// The ones that don't sit at the ends of the timeline, in reading order.
    var besideTitle: [TimeSlot] { [aboveLeft, aboveCenter, aboveRight, belowCenter] }

    mutating func apply(_ args: [String: Any]) {
        func slot(_ key: String, _ current: TimeSlot) -> TimeSlot {
            (args[key] as? String).flatMap(TimeSlot.init(rawValue:)) ?? current
        }
        aboveLeft = slot("aboveLeft", aboveLeft)
        aboveCenter = slot("aboveCenter", aboveCenter)
        aboveRight = slot("aboveRight", aboveRight)
        belowLeft = slot("belowLeft", belowLeft)
        belowCenter = slot("belowCenter", belowCenter)
        belowRight = slot("belowRight", belowRight)
        if let use24Hour = args["use24Hour"] as? Bool { clock = Self.makeClock(use24Hour: use24Hour) }
        endsAtTemplate = (args["endsAt"] as? String) ?? endsAtTemplate
    }

    /// Same fallbacks as the Dart formatter: a slot that can't be computed
    /// shows the total duration rather than going blank.
    func text(
        _ slot: TimeSlot, current: TimeInterval, duration: TimeInterval, rate: Double
    ) -> String {
        switch slot {
        case .none:
            return ""
        case .elapsed:
            return formatPlaybackTime(current)
        case .totalDuration:
            return formatPlaybackTime(duration)
        case .timeRemaining:
            return duration > 0
                ? "-" + formatPlaybackTime(max(0, duration - current)) : formatPlaybackTime(duration)
        case .endsAt:
            let remaining = max(0, duration - current) / max(0.01, rate)
            guard duration > 0, remaining > 0 else { return formatPlaybackTime(duration) }
            return endsAtTemplate.replacingOccurrences(
                of: "{time}", with: clock.string(from: Date().addingTimeInterval(remaining)))
        case .time:
            return clock.string(from: Date())
        }
    }

    /// A fixed locale so the label reads the same as the Dart formatter on the
    /// other platforms instead of following the device region.
    private static func makeClock(use24Hour: Bool) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = use24Hour ? "HH:mm" : "h:mm a"
        return formatter
    }
}

func formatPlaybackTime(_ t: TimeInterval) -> String {
    guard t.isFinite, t >= 0 else { return "0:00" }
    let total = Int(t.rounded())
    let h = total / 3600
    let m = (total % 3600) / 60
    let s = total % 60
    return h > 0
        ? String(format: "%d:%02d:%02d", h, m, s)
        : String(format: "%d:%02d", m, s)
}

/// The countdown on the skip button and the Next Up card, ":09" or "1:05".
func formatCountdown(_ seconds: Int) -> String {
    let rest = String(format: "%02d", seconds % 60)
    return seconds >= 60 ? "\(seconds / 60):\(rest)" : ":\(rest)"
}

/// Whether the countdown setting asks for the time left, the ring or both.
func countdownParts(_ style: String) -> (timer: Bool, ring: Bool) {
    (style == "timer" || style == "both", style == "progressBar" || style == "both")
}

/// The parts that say something, with a dot between them.
func dotted(_ parts: [String], gap: String = " ") -> String {
    parts.filter { !$0.isEmpty }.joined(separator: "\(gap)\u{00B7}\(gap)")
}

enum PlayerControlId: String {
    case prev, skipBack, playPause, skipForward, next
    case speed, chapters, episodes, queue, subtitles, audio, cast, castDevices, quality, zoom, info
    case channels, favorite, guide, syncplay, goLive, record, orientation, more
    case volume, fullscreen, floatOnTop, sleepTimer

    /// The id the player button settings know it by. The transport and the
    /// channel controls carry no switch, so they answer to no id.
    private var settingsId: String? {
        switch self {
        case .cast: return "castAndCrew"
        case .castDevices: return "cast"
        case .syncplay: return "syncPlay"
        case .sleepTimer: return "sleep"
        case .speed, .chapters, .episodes, .queue, .subtitles, .audio, .quality, .zoom, .info,
            .favorite, .orientation, .volume, .fullscreen, .floatOnTop:
            return rawValue
        case .prev, .skipBack, .playPause, .skipForward, .next, .channels, .guide, .goLive,
            .record, .more:
            return nil
        }
    }

    /// The symbol for the ones that don't change with the player's state.
    var symbol: String {
        switch self {
        case .prev: return "backward.end.fill"
        case .skipBack: return "backward.fill"
        case .playPause: return "play.fill"
        case .skipForward: return "forward.fill"
        case .next: return "forward.end.fill"
        case .speed: return "gauge.with.dots.needle.67percent"
        case .sleepTimer: return "moon"
        case .chapters: return "list.bullet"
        case .episodes: return "rectangle.stack"
        case .queue: return "text.line.first.and.arrowtriangle.forward"
        case .subtitles: return "captions.bubble"
        case .audio: return "speaker.wave.2"
        case .cast: return "person.2"
        case .castDevices: return "tv.badge.wifi"
        case .quality: return "line.3.horizontal.decrease"
        case .zoom: return "arrow.up.left.and.arrow.down.right"
        case .info: return "info.circle"
        case .channels: return "square.grid.3x2"
        case .guide: return "list.bullet.rectangle"
        case .favorite: return "heart"
        case .syncplay: return "person.2.wave.2"
        case .goLive: return "dot.radiowaves.left.and.right"
        case .record: return "circle.fill"
        case .orientation: return "lock.rotation"
        case .more: return "ellipsis"
        case .volume: return "speaker.wave.2.fill"
        case .fullscreen: return "arrow.up.backward.and.arrow.down.forward"
        case .floatOnTop: return "pin"
        }
    }

    /// `order` is the buttons the player button settings left switched on.
    /// Without one every button shows.
    private func shows(in order: [String]?) -> Bool {
        guard let order, let settingsId else { return true }
        return order.contains(settingsId)
    }

    static func transport(live: Bool, canRewind: Bool) -> [PlayerControlId] {
        if live { return canRewind ? [.skipBack, .playPause, .skipForward, .goLive] : [.playPause] }
        // Both ends always show, because they step chapters before they step
        // the queue, so they have something to do on a lone movie.
        return [.prev, .skipBack, .playPause, .skipForward, .next]
    }

    /// The buttons past the transport, out of the ones `has` says there is
    /// something for. The player button settings decide which of them show and,
    /// outside Live TV, in what order.
    static func secondary(
        live: Bool, order: [String]?, has: (PlayerControlId) -> Bool
    ) -> [PlayerControlId] {
        guard live else {
            let offered = [
                .favorite, .speed, .chapters, .episodes, .queue, .subtitles, .audio, .cast,
                .castDevices, .syncplay, .volume, .quality, .zoom, .orientation, .sleepTimer, .info,
                .fullscreen, .floatOnTop,
            ].filter(has)
            // Walking the arrangement rather than the buttons is what drops the
            // switched-off ones, since those never appear in it.
            return order.map { $0.compactMap { id in offered.first { $0.settingsId == id } } }
                ?? offered
        }
        return [
            .channels, .guide, .record, .subtitles, .audio, .orientation, .volume, .quality,
            .favorite, .sleepTimer, .info, .fullscreen, .floatOnTop,
        ].filter { has($0) && $0.shows(in: order) }
    }

    /// What doesn't fit goes behind the More button. Subtitles and audio are
    /// the last to go there, and on Live TV the channel tools with them.
    static func splitDock(
        _ ids: [PlayerControlId], live: Bool, capacity: Int
    ) -> (dock: [PlayerControlId], more: [PlayerControlId]) {
        guard ids.count > capacity else { return (ids, []) }
        let kept: [PlayerControlId] =
            live ? [.channels, .guide, .record, .subtitles, .audio] : [.subtitles, .audio]
        let docked = (kept.filter(ids.contains) + ids.filter { !kept.contains($0) })
            .prefix(capacity - 1)
        return (ids.filter(docked.contains) + [.more], ids.filter { !docked.contains($0) })
    }
}

/// An audio or subtitle track as Dart lists it.
struct PlayerTrackOption: Equatable {
    let index: Int
    let label: String
    let subtitle: String
    let selected: Bool

    var name: String { dotted([label, subtitle]) }

    static func parse(_ raw: Any?) -> [PlayerTrackOption] {
        ((raw as? [[String: Any]]) ?? []).compactMap { entry in
            guard let index = (entry["index"] as? NSNumber)?.intValue else { return nil }
            return PlayerTrackOption(
                index: index,
                label: (entry["label"] as? String) ?? "Track",
                subtitle: (entry["subtitle"] as? String) ?? "",
                selected: (entry["selected"] as? Bool) ?? false)
        }
    }
}

/// The sleep timer and its menu as Dart lists them. Dart runs the timer, so a
/// pick only goes back to it.
struct SleepTimerMenu {
    struct Choice {
        let kind: String
        let minutes: Int?
        let label: String
        let selected: Bool
        /// The lengths behind Custom, empty for every other row.
        let choices: [Choice]

        var event: [String: Any] {
            var event: [String: Any] = ["event": "setSleepTimer", "kind": kind]
            event["minutes"] = minutes
            return event
        }

        static func parse(_ raw: Any?) -> [Choice] {
            ((raw as? [[String: Any]]) ?? []).compactMap { entry in
                guard let kind = entry["kind"] as? String else { return nil }
                return Choice(
                    kind: kind,
                    minutes: (entry["minutes"] as? NSNumber)?.intValue,
                    label: (entry["label"] as? String) ?? "",
                    selected: (entry["selected"] as? Bool) ?? false,
                    choices: parse(entry["choices"]))
            }
        }
    }

    let isActive: Bool
    /// How long is left, worded for the viewer. Nil while no timer runs.
    let remaining: String?
    let choices: [Choice]

    var symbol: String { isActive ? "moon.fill" : "moon" }

    init?(_ raw: Any?) {
        guard let args = raw as? [String: Any] else { return nil }
        isActive = (args["active"] as? Bool) ?? false
        remaining = (args["remaining"] as? String).flatMap { $0.isEmpty ? nil : $0 }
        choices = Choice.parse(args["choices"])
    }
}

let playerSpeeds: [Double] = [0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0]
/// In Mbps, where -1 leaves the choice to the app.
let playerBitrates = [-1, 40, 20, 12, 8, 4, 2]

/// The subtitle menu's wording and the current look of both slots, from Dart.
struct SubtitleMenuModel {
    private var values: [String: Any]

    init(_ values: [String: Any] = [:]) { self.values = values }

    var languages: [String] { (values["languages"] as? [String]) ?? [] }
    var secondaryTracks: [PlayerTrackOption] { PlayerTrackOption.parse(values["tracks"]) }

    func text(_ key: String) -> String { (values[key] as? String) ?? "" }

    func appearanceFields(secondary: Bool) -> [String] {
        if secondary { return ["sizeAdjustment", "textColor", "verticalOffset"] }
        return (values["showPrimaryAppearance"] as? Bool ?? true)
            ? ["primaryFontSize", "primaryVerticalOffset"] : []
    }

    func title(of field: String) -> String {
        text(Self.isSize(field) ? "sizeLabel" : field == "textColor" ? "colorLabel" : "positionLabel")
    }

    func valueText(of field: String) -> String {
        let current = number(field) ?? 0
        if !Self.isPrimary(field) && current == 0 { return text("defaultLabel") }
        if field == "primaryFontSize" { return String(format: "%.0f", current) }
        return String(
            format: Self.isPrimary(field) ? "%.0f%%" : "%+.0f%%",
            Self.isSize(field) ? current : current * 100)
    }

    var colors: [(title: String, value: Double, selected: Bool)] {
        let current = number("textColor") ?? 0
        return ((values["colors"] as? [[String: Any]]) ?? []).compactMap { entry in
            guard let value = (entry["value"] as? NSNumber)?.doubleValue,
                let title = entry["label"] as? String
            else { return nil }
            return (title, value, value == current)
        }
    }

    /// One step down and one step up, each with the value it lands on.
    func steps(for field: String) -> [(title: String, value: Double)] {
        let primary = Self.isPrimary(field)
        let current = number(field) ?? 0
        let prefix = primary ? "primary" : "secondary"
        return [-1.0, 1.0].map { direction in
            let next: Double
            let title: String
            if Self.isSize(field) {
                let step = direction * (primary ? 2 : 10)
                let limits = primary ? 12.0...48.0 : -50.0...50.0
                next = min(max(current + step, limits.lowerBound), limits.upperBound)
                title = String(format: primary ? "%+.0f" : "%+.0f%%", step)
            } else {
                let size = number("\(prefix)OffsetStep") ?? 0.02
                next = Self.nextOffset(
                    stored: number("\(prefix)StoredVerticalOffset") ?? current,
                    proposed: current + direction * size,
                    minimum: number("\(prefix)OffsetMin") ?? 0,
                    maximum: number("\(prefix)OffsetMax") ?? (primary ? 0.36 : 0.06),
                    step: size)
                title = String(format: "%+.0f%%", direction * size * 100)
            }
            return (title, (next * 100).rounded() / 100)
        }
    }

    /// Takes the value and answers with the event that tells Dart, or nil when
    /// nothing changed.
    mutating func set(_ field: String, to value: Double) -> [String: Any]? {
        let storedKey: String?
        switch field {
        case "primaryVerticalOffset": storedKey = "primaryStoredVerticalOffset"
        case "verticalOffset": storedKey = "secondaryStoredVerticalOffset"
        default: storedKey = nil
        }
        // A legacy stored value can already display at the current clamp (for
        // example 50% displayed as 36%). Persist the normalized value even when
        // the effective number on screen doesn't visibly change.
        let needsNormalizing = storedKey.flatMap(number).map { $0 != value } ?? false
        guard number(field) != value || needsNormalizing else { return nil }
        values[field] = value
        if let storedKey { values[storedKey] = value }
        switch field {
        case "primaryFontSize": return ["event": "setSubtitleSize", "fontSize": value]
        case "primaryVerticalOffset": return ["event": "setSubtitlePosition", "verticalOffset": value]
        default: return ["event": "configureSecondarySubtitleStyle", field: value]
        }
    }

    private func number(_ key: String) -> Double? { (values[key] as? NSNumber)?.doubleValue }

    private static func isPrimary(_ field: String) -> Bool { field.hasPrefix("primary") }

    private static func isSize(_ field: String) -> Bool {
        field == "sizeAdjustment" || field == "primaryFontSize"
    }

    private static func nextOffset(
        stored: Double, proposed: Double, minimum: Double, maximum: Double, step: Double
    ) -> Double {
        let clampedStored = min(max(stored, minimum), maximum)
        guard step > 0 else { return clampedStored }
        if stored < minimum || stored > maximum { return clampedStored }

        let stepIndex = (stored - minimum) / step
        let nearest = stepIndex.rounded()
        if abs(stepIndex - nearest) > 0.000001 {
            if proposed > stored {
                return min(max(minimum + ceil(stepIndex) * step, minimum), maximum)
            }
            if proposed < stored {
                return min(max(minimum + floor(stepIndex) * step, minimum), maximum)
            }
            return clampedStored
        }
        return min(max(proposed, minimum), maximum)
    }
}

/// The cues Dart sends for the delay panel, as `[start, end, text]` entries.
func parseSubtitleCues(_ raw: Any?) -> [(start: Double, end: Double, text: String)] {
    ((raw as? [[Any]]) ?? []).compactMap { entry in
        guard entry.count == 3,
            let start = (entry[0] as? NSNumber)?.doubleValue,
            let end = (entry[1] as? NSNumber)?.doubleValue,
            let text = entry[2] as? String
        else { return nil }
        return (start, end, text.replacingOccurrences(of: "\n", with: " "))
    }
}

/// Dart sends every row of the info panel except the dropped frame count,
/// which only the engine knows.
func playbackInfoSections(
    _ sections: [[String: Any]], droppedFrames: Int?, label: String
) -> [[String: Any]] {
    guard let droppedFrames,
        let index = sections.firstIndex(where: { ($0["id"] as? String) == "technical" })
    else { return sections }
    var sections = sections
    let rows = (sections[index]["rows"] as? [[String: Any]]) ?? []
    sections[index]["rows"] = rows + [["label": label, "value": "\(droppedFrames)"]]
    return sections
}

func decodePlayerImage(_ data: Data) -> CGImage? {
    CGImageSourceCreateWithData(data as CFData, nil)
        .flatMap { CGImageSourceCreateImageAtIndex($0, 0, nil) }
}

func loadPlayerImage(
    _ urlString: String, headers: [String: String] = [:],
    completion: @escaping @MainActor (CGImage?) -> Void
) {
    guard !urlString.isEmpty, let url = URL(string: urlString) else {
        Task { @MainActor in completion(nil) }
        return
    }
    var request = URLRequest(url: url)
    for (key, value) in headers {
        request.setValue(value, forHTTPHeaderField: key)
    }
    MoonfinURLSession.shared.dataTask(with: request) { data, _, _ in
        let image = data.flatMap(decodePlayerImage)
        Task { @MainActor in completion(image) }
    }.resume()
}

/// The server's preview images and how the trickplay settings want them shown.
@MainActor
final class TrickplayStore {
    enum Mode: String { case disabled, single, strip, full }

    private struct Sheets {
        let urls: [String]
        let headers: [String: String]
        let width: Int
        let height: Int
        let cols: Int
        let rows: Int
        let intervalMs: Int
        /// Set when every image is a single frame of its own.
        let timestampsMs: [Int]
    }

    private var sheets: Sheets?
    private var images: [Int: CGImage] = [:]
    private var loading: Set<Int> = []
    private(set) var mode = Mode.single
    private(set) var verticalPercent = 0
    private(set) var followScrub = true
    private(set) var pauseWhileScrubbing = true
    private var scalePercent = 30
    /// Called when a sheet arrives.
    var onLoad: (() -> Void)?

    var hasPreview: Bool { mode != .disabled && sheets != nil }

    func apply(_ raw: Any?) {
        guard let dict = raw as? [String: Any],
            let urls = dict["urls"] as? [String],
            let width = (dict["width"] as? NSNumber)?.intValue,
            let height = (dict["height"] as? NSNumber)?.intValue,
            let cols = (dict["cols"] as? NSNumber)?.intValue,
            let rows = (dict["rows"] as? NSNumber)?.intValue,
            let intervalMs = (dict["intervalMs"] as? NSNumber)?.intValue,
            width > 0, height > 0, cols > 0, rows > 0, intervalMs > 0
        else {
            clear()
            return
        }
        let timestampsMs = (dict["timestampsMs"] as? [NSNumber])?.map(\.intValue) ?? []
        guard timestampsMs.isEmpty || timestampsMs.count == urls.count else {
            clear()
            return
        }
        // A settings change resends the same sheets, which are worth keeping.
        if sheets?.urls != urls { clear() }
        sheets = Sheets(
            urls: urls, headers: (dict["headers"] as? [String: String]) ?? [:],
            width: width, height: height, cols: cols, rows: rows,
            intervalMs: intervalMs, timestampsMs: timestampsMs)
        mode = (dict["mode"] as? String).flatMap(Mode.init(rawValue:)) ?? .single
        scalePercent = (dict["scalePercent"] as? NSNumber)?.intValue ?? 30
        verticalPercent = (dict["verticalPositionPercent"] as? NSNumber)?.intValue ?? 0
        followScrub = (dict["followScrub"] as? Bool) ?? true
        pauseWhileScrubbing = (dict["pauseWhileScrubbing"] as? Bool) ?? true
    }

    private func clear() {
        sheets = nil
        images.removeAll()
        loading.removeAll()
    }

    /// The same sizing rule as the Flutter player: the slider maps 10 to 100
    /// percent onto half to double the space between the overlays, and a tile
    /// never grows past that space or the track width.
    func tileSize(trackWidth: CGFloat, budget: CGFloat) -> CGSize {
        guard let sheets else { return .zero }
        let aspect = CGFloat(sheets.height) / CGFloat(sheets.width)
        let percent = CGFloat(min(100, max(10, scalePercent)))
        let scale = 0.5 + (percent - 10) / 90 * 1.5
        let safeBudget = max(budget, 32)
        let desired = min(max(safeBudget * (scale / 2), 24), safeBudget)
        let height = min(desired, max(trackWidth, 24) * aspect)
        return CGSize(width: height / aspect, height: height)
    }

    /// Where the tile for the scrubbed spot starts along the track.
    func tileLeft(fraction: Double, trackWidth: CGFloat, tileWidth: CGFloat) -> CGFloat {
        guard followScrub else { return (trackWidth - tileWidth) / 2 }
        let thumbX = 7 + CGFloat(min(1, max(0, fraction))) * max(trackWidth - 14, 0)
        return min(max(thumbX - tileWidth / 2, 0), max(trackWidth - tileWidth, 0))
    }

    /// How far the tile rises off the timeline.
    func tileTravel(budget: CGFloat, trackWidth: CGFloat, tileHeight: CGFloat) -> CGFloat {
        let maxTravel = max(min(budget - tileHeight, trackWidth), 0)
        return CGFloat(min(100, max(0, verticalPercent))) / 100 * maxTravel
    }

    static let stripSpacing: CGFloat = 4

    /// How many tiles the strip fits on each side of the scrubbed one.
    static func stripCounts(
        tileLeft: CGFloat, tileWidth: CGFloat, trackWidth: CGFloat
    ) -> (left: Int, right: Int) {
        let overflow: CGFloat = 24
        let step = tileWidth + stripSpacing
        func fitting(_ room: CGFloat) -> Int { min(500, max(0, Int((room / step).rounded(.down)) + 1)) }
        return (
            fitting(tileLeft + overflow),
            fitting(trackWidth + overflow - tileLeft - tileWidth)
        )
    }

    /// The cropped thumbnail for a position, or nil while its sheet is still
    /// on its way. Asking for it is what starts the download.
    func tile(atMs ms: Int, durationMs: Int) -> CGImage? {
        guard let sheets, ms >= 0, ms <= durationMs else { return nil }
        let (image, offset) = location(sheets, ofMs: min(ms, max(0, durationMs - 1)))
        guard let sheet = images[image] else {
            load(image)
            return nil
        }
        guard sheets.timestampsMs.isEmpty else { return sheet }
        return sheet.cropping(
            to: CGRect(
                x: (offset % sheets.cols) * sheets.width, y: (offset / sheets.cols) * sheets.height,
                width: sheets.width, height: sheets.height))
    }

    func prefetch(aroundMs ms: Int, durationMs: Int, forward: Bool, sheetsAhead: Int) {
        guard hasPreview, let sheets, durationMs > 0, sheetsAhead > 0 else { return }
        let last = location(sheets, ofMs: durationMs - 1).image
        let current = location(sheets, ofMs: max(0, ms)).image
        for ahead in 1...sheetsAhead {
            let index = forward ? current + ahead : current - ahead
            if index < 0 || index > last { break }
            load(index)
        }
    }

    private func location(_ sheets: Sheets, ofMs ms: Int) -> (image: Int, offset: Int) {
        guard sheets.timestampsMs.isEmpty else {
            let after = sheets.timestampsMs.partitionPoint { $0 > ms }
            return (min(max(after - 1, 0), sheets.timestampsMs.count - 1), 0)
        }
        let tile = ms / sheets.intervalMs
        let perImage = sheets.cols * sheets.rows
        return (tile / perImage, tile % perImage)
    }

    private func load(_ index: Int) {
        guard let sheets, sheets.urls.indices.contains(index),
            images[index] == nil, loading.insert(index).inserted
        else { return }
        let url = sheets.urls[index]
        loadPlayerImage(url, headers: sheets.headers) { [weak self] image in
            // Another video's sheets can be in place by the time this lands.
            guard let self, let current = self.sheets, current.urls.indices.contains(index),
                current.urls[index] == url
            else { return }
            self.loading.remove(index)
            guard let image else { return }
            self.images[index] = image
            self.onLoad?()
        }
    }
}

extension Array {
    /// The first index the sorted array's predicate holds for, or the count.
    fileprivate func partitionPoint(_ isPast: (Element) -> Bool) -> Int {
        var low = 0
        var high = count
        while low < high {
            let middle = low + (high - low) / 2
            if isPast(self[middle]) { high = middle } else { low = middle + 1 }
        }
        return low
    }
}

/// Moving along the timeline, from the first step until the player lands on
/// the spot it was let go at.
@MainActor
final class ScrubSession {
    private let player: AetherPlayerWrapper
    private let trickplay: TrickplayStore
    /// The spot being scrubbed to. The one real seek happens on commit.
    private(set) var targetMs: Int?
    /// Shown on the timeline from the commit until the player has landed, so
    /// it never jumps back to the old position for a frame.
    private(set) var frozenMs: Int?
    /// Whether playback carries on once the player lands.
    var resumesAfter = false
    /// Bumped whenever a new gesture or an outside seek starts, so an older
    /// commit still waiting to land can't resume playback under the new one.
    private var commitId = 0
    private var landingTimer: Timer?
    /// Where the group was last asked to go. It runs out in case the group refuses.
    private var asked: (ms: Int, until: TimeInterval)?

    var isLive: () -> Bool = { false }
    /// A party or SyncPlay group is asked to seek, and it moves this player.
    var inParty: () -> Bool = { false }
    var send: ([String: Any]) -> Void = { _ in }
    var onChange: () -> Void = {}

    init(player: AetherPlayerWrapper, trickplay: TrickplayStore) {
        self.player = player
        self.trickplay = trickplay
    }

    /// Whether the video holds still under the preview.
    var pausesVideo: Bool {
        trickplay.hasPreview && trickplay.pauseWhileScrubbing && !inParty()
    }

    var shownMs: Int? { targetMs ?? frozenMs }
    var positionMs: Int { Int(player.currentTime * 1000) }
    /// Where a skip counts from in SyncPlay. The player waits for the group's
    /// seek, so a quick second skip adds to the first.
    var stepBaseMs: Int {
        if let asked, ProcessInfo.processInfo.systemUptime < asked.until { return asked.ms }
        return positionMs
    }

    /// How far it may move, nil while there's nothing to scrub.
    var bounds: ClosedRange<Int>? {
        let range = isLive() ? player.rewindRange : player.duration > 0 ? 0...player.duration : nil
        return range.map { Int($0.lowerBound * 1000)...Int($0.upperBound * 1000) }
    }

    // Pauses once per session so the preview has a still frame to sit on,
    // unless the setting is off. Without a preview scrubbing leaves playback
    // alone.
    private func begin() {
        commitId += 1
        stopWaiting()
        frozenMs = nil
        guard pausesVideo, !resumesAfter else { return }
        resumesAfter = player.state != .paused
        if resumesAfter { player.pause() }
    }

    /// A quick press after a release lands while the last commit is still
    /// converging, when the player still reads the old position, so a step
    /// counts from the spot on the timeline.
    func adjust(byMs deltaMs: Int) { move(toMs: (shownMs ?? positionMs) + deltaMs) }

    func move(toMs ms: Int) {
        guard let bounds else { return }
        if targetMs == nil { begin() }
        targetMs = min(bounds.upperBound, max(bounds.lowerBound, ms))
        onChange()
    }

    func commit() {
        guard let target = targetMs else { return }
        targetMs = nil
        frozenMs = target
        commitId += 1
        let id = commitId
        seek(toMs: target, fromMs: positionMs)
        onChange()
        let deadline = ProcessInfo.processInfo.systemUptime + 2.0
        landingTimer?.invalidate()
        landingTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.checkLanded(id: id, targetMs: target, deadline: deadline) }
        }
    }

    // The frozen timeline lets go once the player reads close to the target,
    // or after two seconds so a seek that never lands can't hold it forever.
    private func checkLanded(id: Int, targetMs: Int, deadline: TimeInterval) {
        guard id == commitId, frozenMs != nil else { return }
        guard
            abs(positionMs - targetMs) <= 800 || ProcessInfo.processInfo.systemUptime >= deadline
        else { return }
        stopWaiting()
        frozenMs = nil
        resumeIfNeeded()
        onChange()
    }

    /// A skip, a chapter jump or a seek sent from the app lands somewhere the
    /// session knows nothing about, so the session is dropped rather than left
    /// to commit its stale target the next time play is pressed.
    func abandon() {
        asked = nil
        guard shownMs != nil || resumesAfter else { return }
        commitId += 1
        stopWaiting()
        targetMs = nil
        frozenMs = nil
        resumeIfNeeded()
        onChange()
    }

    /// Seeks straight to a spot, without a preview.
    func jump(toMs ms: Int) {
        abandon()
        let clamped = bounds.map { min($0.upperBound, max($0.lowerBound, ms)) } ?? max(0, ms)
        let fromMs = positionMs
        // Live playback can run a little past the edge it reports, and holding
        // a skip forward to that edge would go back.
        guard ms <= fromMs || clamped > fromMs else { return }
        seek(toMs: clamped, fromMs: fromMs)
    }

    private func seek(toMs: Int, fromMs: Int) {
        if inParty() {
            asked = (toMs, ProcessInfo.processInfo.systemUptime + 2.0)
        } else {
            player.seek(to: Double(toMs) / 1000.0)
        }
        send(["event": "userSeeked", "positionMs": toMs, "fromMs": fromMs])
    }

    func stopWaiting() {
        landingTimer?.invalidate()
        landingTimer = nil
    }

    private func resumeIfNeeded() {
        guard resumesAfter else { return }
        resumesAfter = false
        player.resume()
    }
}

extension AetherPlayerWrapper {
    /// How far behind the edge still counts as live.
    static let liveEdgeSlackSeconds: Double = 10

    /// The stretch of a live stream worth rewinding through. A window shorter
    /// than a minute is the engine's own buffer.
    var rewindRange: ClosedRange<Double>? {
        guard let range = seekableLiveRange, range.upperBound - range.lowerBound >= 60 else {
            return nil
        }
        return range
    }

    /// Keeps the delays Dart stores in step with what the viewer set here.
    var delaysEvent: [String: Any] {
        [
            "event": "syncDelays",
            "audioDelayMs": Int((audioDelaySeconds * 1000).rounded()),
            "subtitleDelayMs": Int((subtitleOverlay.delaySeconds * 1000).rounded()),
        ]
    }
}
