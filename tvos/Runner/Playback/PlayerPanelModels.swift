import CoreGraphics
import Foundation

/// The watch party the native player follows, as the host screen sends it.
/// Every word in it comes from the app, already translated.
struct WatchPartyState {
    struct Member {
        let name: String
        let initial: String
        let status: String
        let statusARGB: Int
    }

    struct Face {
        let initial: String
        let ready: Bool
    }

    let title: String
    let subtitle: String
    let chat: Bool
    let reactions: Bool
    let members: [Member]
    let waitingTitle: String?
    let waitingDetail: String?
    let waitingFaces: [Face]
    let countdownTo: Date?
    let leaveLabel: String
    let endLabel: String?
    let strings: [String: String]
    let replies: [String]
    let reactionNames: [String: String]

    init(_ args: [String: Any]) {
        title = (args["title"] as? String) ?? ""
        subtitle = (args["subtitle"] as? String) ?? ""
        chat = (args["chat"] as? Bool) ?? false
        reactions = (args["reactions"] as? Bool) ?? false
        members = ((args["members"] as? [[String: Any]]) ?? []).map {
            Member(
                name: ($0["name"] as? String) ?? "",
                initial: ($0["initial"] as? String) ?? "?",
                status: ($0["status"] as? String) ?? "",
                statusARGB: ($0["statusColor"] as? NSNumber)?.intValue ?? 0xFF8A_8A8A)
        }
        waitingTitle = args["waitingTitle"] as? String
        waitingDetail = args["waitingDetail"] as? String
        waitingFaces = ((args["waitingFaces"] as? [[String: Any]]) ?? []).map {
            Face(initial: ($0["initial"] as? String) ?? "?", ready: ($0["ready"] as? Bool) ?? false)
        }
        countdownTo = (args["countdownTo"] as? NSNumber).map {
            Date(timeIntervalSince1970: $0.doubleValue / 1000)
        }
        leaveLabel = (args["leaveLabel"] as? String) ?? "Leave"
        endLabel = args["endLabel"] as? String
        strings = (args["strings"] as? [String: String]) ?? [:]
        replies = (args["replies"] as? [String]) ?? []
        reactionNames = (args["reactionNames"] as? [String: String]) ?? [:]
    }

    func string(_ key: String, _ fallback: String) -> String { strings[key] ?? fallback }
}

/// The six reactions, drawn by the app so they look the same everywhere.
enum WatchPartyGlyphs {
    static let kinds = ["love", "haha", "wow", "sad", "fire", "popcorn"]
    private(set) static var images: [String: CGImage] = [:]

    static func store(_ glyphs: [String: Data]) {
        images.merge(glyphs.compactMapValues(decodePlayerImage)) { $1 }
    }
}

func watchPartyToastSymbol(_ kind: String) -> String {
    switch kind {
    case "paused": return "pause.fill"
    case "resumed": return "play.fill"
    case "skipped": return "forward.fill"
    case "joined": return "person.badge.plus"
    case "left": return "person.badge.minus"
    case "youAreHost", "newHost": return "crown.fill"
    case "policyChanged": return "person.3.fill"
    case "switched": return "film"
    case "noAccess": return "nosign"
    case "reconnecting": return "wifi"
    case "reconnected": return "checkmark"
    case "ended": return "xmark"
    case "hostOnly": return "lock.fill"
    default: return "person.2.fill"
    }
}

struct PlayerPerson {
    let id: String
    let name: String
    let subtitle: String
    let imageUrl: String

    static func parse(_ raw: Any?) -> [PlayerPerson] {
        ((raw as? [[String: Any]]) ?? []).compactMap { entry in
            guard let name = entry["name"] as? String, !name.isEmpty else { return nil }
            return PlayerPerson(
                id: (entry["personId"] as? String) ?? "",
                name: name,
                subtitle: (entry["subtitle"] as? String) ?? "",
                imageUrl: (entry["imageUrl"] as? String) ?? "")
        }
    }
}

struct PlayerChapter {
    let title: String
    let startMs: Int
    let imageUrl: String

    static func parse(_ raw: Any?) -> [PlayerChapter] {
        ((raw as? [[String: Any]]) ?? []).compactMap { entry in
            guard let startMs = (entry["startMs"] as? NSNumber)?.intValue else { return nil }
            return PlayerChapter(
                title: (entry["title"] as? String) ?? "",
                startMs: startMs,
                imageUrl: (entry["imageUrl"] as? String) ?? "")
        }
    }
}

/// What's on the tuned channel right now.
struct LiveProgram {
    let name: String
    let episodeLine: String
    let startMs: Int
    let endMs: Int
    let hasTimer: Bool
    let hasSeriesTimer: Bool

    init?(_ raw: Any?) {
        guard let args = raw as? [String: Any], let name = args["name"] as? String else { return nil }
        self.name = name
        episodeLine = (args["episodeLine"] as? String) ?? ""
        startMs = (args["startMs"] as? NSNumber)?.intValue ?? 0
        endMs = (args["endMs"] as? NSNumber)?.intValue ?? 0
        hasTimer = (args["hasTimer"] as? Bool) ?? false
        hasSeriesTimer = (args["hasSeriesTimer"] as? Bool) ?? false
    }
}

struct SyncPlayGroup {
    let name: String
    let participants: [String]
    let ignoreWait: Bool

    init?(_ raw: Any?) {
        guard let args = raw as? [String: Any] else { return nil }
        name = (args["groupName"] as? String) ?? "SyncPlay"
        participants = (args["participants"] as? [String]) ?? []
        ignoreWait = (args["ignoreWait"] as? Bool) ?? false
    }
}

/// A subtitle the server's search turned up.
struct FoundSubtitle {
    let id: String
    let name: String

    static func parse(_ results: [[String: Any]]) -> [FoundSubtitle] {
        results.compactMap { result in
            guard let id = result["id"] as? String, !id.isEmpty else { return nil }
            return FoundSubtitle(
                id: id,
                name: dotted([
                    (result["label"] as? String) ?? "Subtitle", (result["subtitle"] as? String) ?? "",
                ]))
        }
    }
}

struct EpisodeBrowserContent {
    struct Season {
        let id: String
        let name: String
        let selected: Bool
    }

    struct Episode {
        let id: String
        let line: String
        let title: String
        let overview: String
        let imageUrl: String
        let progress: CGFloat
        let played: Bool
        let playing: Bool
    }

    let title: String
    let logoUrl: String
    let seasons: [Season]
    let episodes: [Episode]
    let loading: Bool
    let message: String

    init(_ args: [String: Any]) {
        title = (args["title"] as? String) ?? ""
        logoUrl = (args["logoUrl"] as? String) ?? ""
        seasons = ((args["seasons"] as? [[String: Any]]) ?? []).compactMap { entry in
            guard let id = entry["id"] as? String, !id.isEmpty else { return nil }
            return Season(
                id: id,
                name: (entry["name"] as? String) ?? "",
                selected: (entry["selected"] as? Bool) ?? false)
        }
        episodes = ((args["episodes"] as? [[String: Any]]) ?? []).compactMap { entry in
            guard let id = entry["id"] as? String, !id.isEmpty else { return nil }
            return Episode(
                id: id,
                line: (entry["line"] as? String) ?? "",
                title: (entry["title"] as? String) ?? "",
                overview: (entry["overview"] as? String) ?? "",
                imageUrl: (entry["imageUrl"] as? String) ?? "",
                progress: CGFloat((entry["progress"] as? NSNumber)?.doubleValue ?? 0),
                played: (entry["played"] as? Bool) ?? false,
                playing: (entry["playing"] as? Bool) ?? false)
        }
        loading = (args["loading"] as? Bool) ?? false
        message = (args["message"] as? String) ?? ""
    }
}

/// One channel's already resolved presentation data. The strip does no
/// fetching and no formatting: the host precomputes every field.
struct ChannelCarouselEntry {
    let channelId: String
    let channelNumber: String
    let channelName: String
    let logoUrl: String
    let isFavorite: Bool
    let programTitle: String
    let episodeTitle: String
    let overview: String
    /// Broadcast window, already localized by the host.
    let timeLabel: String
    let rating: String
    let tags: [String]
    let genre: String
    let isLive: Bool
    let progress: Double
    let hasTimer: Bool
    let hasSeriesTimer: Bool
    let seasonEpisode: String

    /// No program yet because the channel's schedule is still unfetched, as
    /// opposed to one whose schedule is loaded and simply has no entry.
    let programLoading: Bool

    init(dictionary entry: [String: Any]) {
        channelId = (entry["id"] as? String) ?? ""
        channelNumber = (entry["number"] as? String) ?? ""
        channelName = (entry["name"] as? String) ?? ""
        logoUrl = (entry["logoUrl"] as? String) ?? ""
        isFavorite = (entry["isFavorite"] as? Bool) ?? false
        programTitle = (entry["programName"] as? String) ?? ""
        episodeTitle = (entry["episodeTitle"] as? String) ?? ""
        overview = (entry["overview"] as? String) ?? ""
        timeLabel = (entry["timeLabel"] as? String) ?? ""
        rating = (entry["rating"] as? String) ?? ""
        tags = (entry["tags"] as? [String]) ?? []
        seasonEpisode = (entry["seasonEpisode"] as? String) ?? ""
        isLive = (entry["isLive"] as? Bool) ?? false
        progress = (entry["progress"] as? NSNumber)?.doubleValue ?? 0
        hasTimer = (entry["hasTimer"] as? Bool) ?? false
        hasSeriesTimer = (entry["hasSeriesTimer"] as? Bool) ?? false
        programLoading = (entry["programLoading"] as? Bool) ?? false
        genre = (entry["genre"] as? String) ?? ""
    }

    /// The same five genre accents the guide cells use.
    var genreARGB: Int? {
        switch genre {
        case "movie": return 0xFF6B_4AD9
        case "series": return 0xFF2E_7D8A
        case "sports": return 0xFF2E_8C57
        case "news": return 0xFFBF_8A2E
        case "kids": return 0xFFBF_4A7A
        default: return nil
        }
    }
}
