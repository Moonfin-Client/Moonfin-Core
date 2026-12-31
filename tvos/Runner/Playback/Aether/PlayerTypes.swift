import Foundation
import CoreGraphics
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

// Engine-agnostic playback types shared by the player wrapper, the platform
// channel, and the native player UI. Nothing in this file may reference
// AetherEngine.

/// The host view type for the platform this file compiles into. The wrapper
/// and overlay are shared across iOS, tvOS and macOS, so surface plumbing is
/// written against this alias.
#if canImport(UIKit)
typealias PlatformView = UIView
#elseif canImport(AppKit)
typealias PlatformView = NSView
#endif

protocol StringRepresentableEnum {
    var rawValue: String { get }
    init?(rawValue: String)
}

enum PlayerState: Equatable {
    case idle
    case opening
    case buffering(Float)
    case playing
    case paused
    case stopped
    case ended
    case error
}

/// Reduces a libass event line to readable text. ASS markup is preserved on
/// load so libass can render it, but a track that arrives without a style
/// header falls back to the plain label, and showing the line as it stands
/// puts the raw `ReadOrder,Layer,Style,...` fields and `{\override}` blocks
/// on screen.
func plainTextFromAssMarkup(_ raw: String) -> String {
    var text = raw

    // A libass chunk carries nine leading fields before the dialogue itself.
    // Only the first two are numeric, which keeps ordinary subtitle lines that
    // happen to contain commas from being mistaken for one.
    let fields = text.split(
        separator: ",", maxSplits: 8, omittingEmptySubsequences: false)
    if fields.count == 9,
        Int(fields[0].trimmingCharacters(in: .whitespaces)) != nil,
        Int(fields[1].trimmingCharacters(in: .whitespaces)) != nil
    {
        text = String(fields[8])
    }

    var stripped = ""
    var depth = 0
    for character in text {
        switch character {
        case "{":
            depth += 1
        case "}":
            depth = max(0, depth - 1)
        default:
            if depth == 0 { stripped.append(character) }
        }
    }

    return stripped
        .replacingOccurrences(of: "\\N", with: "\n")
        .replacingOccurrences(of: "\\n", with: "\n")
        .replacingOccurrences(of: "\\h", with: " ")
}

/// Whether the engine has opened the media, and so knows its tracks. Track
/// reporting waits on this, since Dart treats the first report as tracks being
/// ready and applies the startup audio and subtitle selection against it. An
/// empty list announced during loading matches nothing, which leaves subtitles
/// switched on but not rendering until the user picks them again.
func mediaIsOpen(_ state: PlayerState) -> Bool {
    switch state {
    case .idle, .opening:
        return false
    case .buffering, .playing, .paused, .stopped, .ended, .error:
        return true
    }
}

enum ZoomMode: String, StringRepresentableEnum, CaseIterable {
    case fit = "Fit"
    case zoomToFill = "Zoom to Fill"
    case stretch = "Stretch"

    var displayName: String { rawValue }

    /// The name of the Dart enum's value.
    var wire: String {
        switch self {
        case .fit: return "fit"
        case .zoomToFill: return "autoCrop"
        case .stretch: return "stretch"
        }
    }

    init?(wire: String) {
        guard let mode = Self.allCases.first(where: { $0.wire == wire }) else { return nil }
        self = mode
    }

    var next: ZoomMode {
        let all = ZoomMode.allCases
        let idx = all.firstIndex(of: self)!
        return all[(idx + 1) % all.count]
    }

    var iconName: String {
        switch self {
        case .fit: return "arrow.down.right.and.arrow.up.left"
        case .zoomToFill: return "arrow.up.left.and.arrow.down.right"
        case .stretch: return "arrow.left.and.right"
        }
    }
}

struct PlayerTrack: Identifiable, Equatable {
    let id: Int32
    let name: String
    let language: String?
    let title: String?
    let isDefault: Bool
    let isForced: Bool
    let codec: String?
    let isExternal: Bool
    let externalFilename: String?

    init(
        id: Int32,
        name: String,
        language: String? = nil,
        title: String? = nil,
        isDefault: Bool = false,
        isForced: Bool = false,
        codec: String? = nil,
        isExternal: Bool = false,
        externalFilename: String? = nil
    ) {
        self.id = id
        self.name = name
        self.language = language
        self.title = title
        self.isDefault = isDefault
        self.isForced = isForced
        self.codec = codec
        self.isExternal = isExternal
        self.externalFilename = externalFilename
    }

    /// How a caption track is reported to Flutter.
    var captionPayload: [String: Any] {
        ["id": Int(id), "label": name, "language": language ?? "", "isDefault": isDefault]
    }

    /// How an audio or subtitle track is reported to Flutter, so a file with no
    /// server item can still list its tracks. `id` is the 1-based position the
    /// track is selected by.
    var trackPayload: [String: Any] {
        [
            "id": Int(id), "name": name, "language": language ?? "", "title": title ?? "",
            "codec": codec ?? "", "isDefault": isDefault, "isForced": isForced,
            "isExternal": isExternal,
        ]
    }
}

/// Text traits retained from the subtitle file. Global font and colors remain user-controlled.
struct SubtitleStyledRun: Equatable {
    let text: String
    let isBold: Bool
    let isItalic: Bool
    let isUnderlined: Bool
    let isStruckThrough: Bool
}

/// A timed subtitle cue in source-clock seconds. Text cues carry `text`.
/// Bitmap cues carry a pre-rendered `bitmap` positioned by `normalizedRect`
/// within `canvasSize`, the authored composition canvas that gets mapped onto
/// the video rect width-aligned and center-anchored, with the pixel size
/// fields as a fallback when no canvas is known.
struct SubtitleEvent {
    let startTime: TimeInterval
    let endTime: TimeInterval
    let text: String?
    let bitmap: CGImage?
    let bitmapWidth: Int
    let bitmapHeight: Int
    var normalizedRect: CGRect? = nil
    var canvasSize: CGSize? = nil
    /// SRT/WebVTT alignment from 1 to 9. Nil defaults to bottom-center alignment, but an
    /// explicit position can still place the cue elsewhere.
    var alignment: Int? = nil
    var position: CGPoint? = nil
    var styledRuns: [SubtitleStyledRun]? = nil
}
