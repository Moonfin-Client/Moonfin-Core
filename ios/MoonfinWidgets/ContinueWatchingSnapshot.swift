import Foundation

enum MoonfinWidgetSection: String, CaseIterable {
    case continueWatching
    case nextUp
    case recentlyAdded
    case favorites
    case lockScreen

    var kind: String {
        switch self {
        case .continueWatching: "MoonfinContinueWatching"
        case .nextUp: "MoonfinNextUp"
        case .recentlyAdded: "MoonfinRecentlyAdded"
        case .favorites: "MoonfinFavorites"
        case .lockScreen: "MoonfinLockScreen"
        }
    }

    var filename: String {
        let section = self == .lockScreen ? Self.continueWatching : self
        return "widget-\(section.rawValue).json"
    }
}

struct MoonfinWidgetItem: Codable, Equatable, Identifiable {
    let id: String
    let title: String
    var detail: String?
    var subtitle: String?
    var progress: Double?
    var minutesLeft: Int?
    let destination: URL
    var poster: Data?
    var backdrop: Data?
    var sampleArt: String?
}

struct MoonfinWidgetPalette: Codable, Equatable {
    let background: UInt32
    let surface: UInt32
    let text: UInt32
    let accent: UInt32

    static let midnight = Self(background: 0x131a2e, surface: 0x232e4a, text: 0xedf1fb, accent: 0x79b4ff)

    static let neutralPreview = Self(background: 0x191919, surface: 0x303030, text: 0xf5f5f5, accent: 0xd9d9d9)

    static func load(fallback: Self = .midnight) -> Self {
        MoonfinWidgetStorage.load(Self.self, filename: "widget-palette.json") ?? fallback
    }
}

struct MoonfinWidgetSnapshot: Codable {
    let items: [MoonfinWidgetItem]
    let updatedAt: Date
    let generation: UUID?

    private static let lifetime: TimeInterval = 24 * 60 * 60
    var expiresAt: Date { updatedAt.addingTimeInterval(Self.lifetime) }

    static func load(_ section: MoonfinWidgetSection, in folder: URL? = MoonfinWidgetStorage.container) -> Self? {
        guard let folder,
              let snapshot = MoonfinWidgetStorage.load(Self.self, filename: section.filename, in: folder),
              snapshot.expiresAt > Date()
        else { return nil }
        do {
            return snapshot.generation == (try MoonfinWidgetStorage.generation(in: folder)) ? snapshot : nil
        } catch {
            return nil
        }
    }
}

enum MoonfinWidgetStorage {
    private static let generationFile = "widget-generation.json"

    static var container: URL? {
        guard let group = Bundle.main.object(forInfoDictionaryKey: "MoonfinWidgetAppGroup") as? String,
              !group.isEmpty
        else { return nil }
        return FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group)
    }

    static func generation(in folder: URL) throws -> UUID? {
        do {
            let data = try Data(contentsOf: folder.appendingPathComponent(generationFile))
            return try JSONDecoder().decode(UUID.self, from: data)
        } catch CocoaError.fileReadNoSuchFile {
            return nil
        }
    }

    static func invalidateSnapshots(in folder: URL) throws {
        try save(UUID(), to: folder.appendingPathComponent(generationFile))
    }

    static func load<T: Decodable>(_ type: T.Type, filename: String, in folder: URL? = container) -> T? {
        guard let url = folder?.appendingPathComponent(filename),
              let data = try? Data(contentsOf: url)
        else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    static func save<T: Encodable>(_ value: T, to url: URL) throws {
        // iOS can render a Lock Screen widget after the first unlock. The views
        // separately mark playback details as private in WidgetKit.
        try JSONEncoder().encode(value).write(to: url, options: [
            .atomic, .completeFileProtectionUntilFirstUserAuthentication,
        ])
    }
}
