import CoreText
import SwiftUI

/// The Next Up card as Dart sends it. What the theme decides comes along in
/// `look`, so the card follows the one the Flutter player draws.
struct NextUp {
    private var values: [String: Any]
    private var look: [String: Any] { (values["look"] as? [String: Any]) ?? [:] }
    private let deadline: Date?
    private let total: TimeInterval
    /// Close takes the focus on a card with no other button.
    var isCloseFocused: Bool

    init(_ values: [String: Any]) {
        self.values = values
        total = ((values["timeoutMs"] as? NSNumber)?.doubleValue ?? 0) / 1000
        deadline = total > 0 ? Date().addingTimeInterval(total) : nil
        isCloseFocused = values["action"] == nil
    }

    mutating func update(_ changes: [String: Any]) { values.merge(changes) { $1 } }

    mutating func moveFocus(toClose: Bool) { isCloseFocused = toClose || action.isEmpty }

    var title: String { string("title") }
    var episodeInfo: String { string("episodeInfo") }
    var airs: String { string("airs") }
    var action: String { string("action") }
    var actionIcon: Int { integer(values["actionIcon"]) }
    var closeIcon: Int { integer(values["closeIcon"]) }
    var isMinimal: Bool { (values["isMinimal"] as? Bool) ?? false }
    /// False when the button sets a reminder instead.
    var playsNext: Bool { (values["playsNext"] as? Bool) ?? false }
    var imageUrl: String { isMinimal ? "" : string("imageUrl") }
    var pills: [(label: String, color: Color)] {
        ((values["pills"] as? [[String: Any]]) ?? []).map {
            (($0["label"] as? String) ?? "", Color(argb: integer($0["color"])))
        }
    }

    var showsTimer: Bool { deadline != nil && countdownParts(string("countdownStyle")).timer }
    var showsRing: Bool {
        playsNext && deadline != nil && countdownParts(string("countdownStyle")).ring
    }
    func remaining(at now: Date) -> TimeInterval { max(0, deadline?.timeIntervalSince(now) ?? 0) }
    func progress(at now: Date) -> Double { total > 0 ? remaining(at: now) / total : 0 }

    var scale: CGFloat { number("scale", 1) }
    var textScale: CGFloat { number("textScale", 1) }
    var spacing: CGFloat { number("spacing") }
    var buttonSpacing: CGFloat { number("buttonSpacing") }
    var density: CGFloat { number("density") }
    var isCentered: Bool { flag("centered") }
    var isSquare: Bool { flag("square") }
    var padsTargets: Bool { flag("padsTargets") }
    var blurs: Bool { flag("blurs") }
    var hasRim: Bool { flag("rim") }
    var font: String { (look["font"] as? String) ?? "" }

    func color(_ key: String) -> Color { Color(argb: integer(look[key])) }

    func border(_ key: String) -> (color: Color, width: CGFloat)? {
        guard let side = look[key] as? [String: Any], let width = side["width"] as? NSNumber
        else { return nil }
        return (Color(argb: integer(side["color"])), CGFloat(width.doubleValue))
    }

    private func string(_ key: String) -> String { (values[key] as? String) ?? "" }
    private func integer(_ value: Any?) -> Int { (value as? NSNumber)?.intValue ?? 0 }
    private func flag(_ key: String) -> Bool { (look[key] as? Bool) ?? false }
    private func number(_ key: String, _ fallback: CGFloat = 0) -> CGFloat {
        (look[key] as? NSNumber).map { CGFloat($0.doubleValue) } ?? fallback
    }
}

/// Matches NextUpOverlay in the Flutter player, down to its sizes and where it
/// sits. A change to one belongs in the other.
struct NextUpCard: View {
    let card: NextUp
    let strings: PromptStrings
    /// Points to a logical pixel of the Flutter player.
    let unit: CGFloat
    let onAction: () -> Void
    let onClose: () -> Void

    private var isMinimal: Bool { card.isMinimal }
    private var inset: CGFloat { (isMinimal ? 10 : 14) * unit }
    private var shape: RoundedRectangle { rounded(18) }

    var body: some View {
        VStack(spacing: 0) {
            if !card.imageUrl.isEmpty { picture }
            VStack(alignment: .leading, spacing: 0) {
                if card.imageUrl.isEmpty {
                    header
                    titles.padding(.top, (isMinimal ? 6 : 8) * unit)
                        .padding(.bottom, (isMinimal ? 10 : 14) * unit)
                }
                buttons
            }
            .padding(inset)
        }
        .frame(width: (isMinimal ? 300 : 340) * unit)
        .background { pane }
        .overlay { if card.hasRim && !card.blurs { sheen } }
        .clipShape(shape)
        .overlay { edge(shape, card.border("cardBorder")) }
        .background {
            shape.fill(.black.opacity(0.54)).blur(radius: 12 * unit).offset(y: 4 * unit)
        }
        .padding(.trailing, 24 * unit)
        .padding(.bottom, card.isCentered ? 0 : 120 * unit)
        .frame(
            maxWidth: .infinity, maxHeight: .infinity,
            alignment: card.isCentered ? .trailing : .bottomTrailing)
        .ignoresSafeArea()
        .environment(\.colorScheme, .dark)
    }

    private var pane: some View {
        ZStack {
            if card.blurs {
                Rectangle().fill(.ultraThinMaterial)
                // Takes out the gray the material lays over its blur, so the
                // pane comes out as dark as Flutter's does over a video.
                #if os(tvOS)
                Color.black.opacity(0.4)
                #elseif os(macOS)
                Color(white: 0.93).blendMode(.plusDarker)
                #else
                Color(white: 0.88).blendMode(.plusDarker)
                #endif
            }
            card.color("fill")
            if card.blurs { shape.strokeBorder(.white.opacity(0.2), lineWidth: unit) }
        }
    }

    /// The glass look without a blur gets its light on top of everything.
    private var sheen: some View {
        ZStack {
            LinearGradient(
                stops: [
                    .init(color: .white.opacity(0.08), location: 0),
                    .init(color: .clear, location: 0.35),
                ], startPoint: .top, endPoint: .bottom)
            shape.strokeBorder(
                LinearGradient(
                    colors: [.white.opacity(0.35), .white.opacity(0.06)], startPoint: .top,
                    endPoint: .bottom),
                lineWidth: unit)
        }
        .allowsHitTesting(false)
    }

    private var picture: some View {
        CardPicture(url: card.imageUrl, failure: card.color("surfaceVariant"))
            .overlay {
                LinearGradient(
                    stops: [
                        .init(color: .black.opacity(0.87), location: 0.04),
                        .init(color: .clear, location: 0.55),
                    ], startPoint: .bottom, endPoint: .top)
            }
            .overlay(alignment: .top) {
                header.padding(.horizontal, 14 * unit).padding(.top, 12 * unit)
            }
            .overlay(alignment: .bottomLeading) {
                titles.padding(.horizontal, 14 * unit).padding(.bottom, 10 * unit)
            }
    }

    private var header: some View {
        HStack(spacing: 0) {
            text(
                strings.upNext, size: isMinimal ? 11 : 12, weight: 600, spacing: 1.2,
                color: .white.opacity(0.85))
            Spacer(minLength: 0)
            if card.showsTimer {
                TimelineView(.periodic(from: .now, by: 0.1)) { now in
                    let seconds = Int(card.remaining(at: now.date).rounded(.up))
                    text(
                        strings.endsIn(formatCountdown(seconds)), size: isMinimal ? 11 : 12,
                        weight: 600, color: .white.opacity(0.7), tabular: true)
                }
            }
        }
    }

    private var titles: some View {
        VStack(alignment: .leading, spacing: 0) {
            if !card.episodeInfo.isEmpty {
                pill(
                    card.episodeInfo, size: 11, weight: 600, spacing: nil, text: .white,
                    color: card.color("accent"), fill: 0.22, border: 0.4, lineWidth: 0.5,
                    padding: 8, radius: 6, scale: 1
                )
                .padding(.bottom, 6 * unit)
            }
            title
            if !card.airs.isEmpty {
                text(
                    card.airs, size: isMinimal ? 12 : 13, weight: 400, color: .white.opacity(0.85)
                )
                .padding(.top, 4 * unit)
            }
            if !card.pills.isEmpty {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 4 * unit * animeScale) { animePills }
                    VStack(alignment: .leading, spacing: 2 * unit * animeScale) { animePills }
                }
                .padding(.top, 6 * unit)
            }
        }
    }

    private var title: some View {
        let line = text(card.title, size: isMinimal ? 14 : 16, weight: 600)
        return VStack(alignment: .leading, spacing: 0) {
            if isMinimal {
                line
            } else {
                ForEach(line.broken(at: 312 * unit), id: \.self) {
                    text($0, size: 16, weight: 600)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(card.title)
    }

    private var animeScale: CGFloat { isMinimal ? 0.8 : 0.9 }

    private var animePills: some View {
        ForEach(card.pills, id: \.label) {
            pill(
                $0.label, size: 10, weight: 700, spacing: 0.5, text: $0.color, color: $0.color,
                fill: 0.18, border: 0.7, lineWidth: 1, padding: 6, radius: 4, scale: animeScale)
        }
    }

    private var buttons: some View {
        HStack(spacing: 10 * unit) {
            if card.action.isEmpty {
                Spacer(minLength: 0)
            } else {
                Button(action: onAction) { actionLabel }
            }
            Button(action: onClose) { closeLabel }
                .accessibilityLabel(strings.label("close"))
                .help(strings.label("close"))
        }
        .buttonStyle(
            PressTint(
                shape: rounded(12), cell: card.padsTargets ? (48 + card.density) * unit : 0))
    }

    private var buttonInset: CGFloat { max(0, (isMinimal ? 8 : 11) + card.density) * unit }

    private var actionLabel: some View {
        HStack(spacing: 9 * unit) {
            if card.showsRing {
                TimelineView(.animation) { now in
                    ZStack {
                        Circle().stroke(.white.opacity(0.24), lineWidth: 2.5 * unit)
                        Circle().trim(from: 0, to: card.progress(at: now.date))
                            .stroke(.white, lineWidth: 2.5 * unit)
                            .rotationEffect(.degrees(-90))
                    }
                }
                .frame(width: 22 * unit, height: 22 * unit)
                .overlay { icon(card.actionIcon, size: 12) }
            } else {
                icon(card.actionIcon, size: 20)
            }
            text(card.action, size: 14, weight: 500, spacing: card.buttonSpacing)
        }
        .padding(.vertical, buttonInset).padding(.horizontal, (isMinimal ? 10 : 16) * unit)
        .frame(maxWidth: .infinity, minHeight: (40 + card.density) * unit)
        .background(
            card.isCloseFocused ? card.color("surfaceVariant").opacity(0.9) : card.color("accent"),
            in: rounded(12)
        )
        .background {
            rounded(12).fill(.black.opacity(0.3)).blur(radius: 1.5 * unit).offset(y: 1.5 * unit)
        }
        .overlay {
            if !card.isCloseFocused { edge(rounded(12), card.border("focusBorder")) }
        }
    }

    private var closeLabel: some View {
        icon(card.closeIcon, size: 20)
            .padding(.vertical, buttonInset).padding(.horizontal, (isMinimal ? 8 : 11) * unit)
            .frame(minWidth: (44 + card.density) * unit, minHeight: (44 + card.density) * unit)
            .background(
                card.isCloseFocused ? card.color("accent").opacity(0.24) : .white.opacity(0.08),
                in: rounded(12)
            )
            .overlay {
                edge(rounded(12), card.border(card.isCloseFocused ? "focusBorder" : "chipBorder"))
            }
    }

    // MARK: - Pieces

    private func rounded(_ radius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: card.isSquare ? 0 : radius * unit, style: .circular)
    }

    @ViewBuilder private func edge(
        _ shape: RoundedRectangle, _ border: (color: Color, width: CGFloat)?
    ) -> some View {
        if let border { shape.strokeBorder(border.color, lineWidth: border.width * unit) }
    }

    private func icon(_ code: Int, size: CGFloat) -> some View {
        Text(UnicodeScalar(code).map { String(Character($0)) } ?? "")
            .font(Font(FlutterFonts.font("MaterialIcons", size: size * unit, weight: 400).font))
            .foregroundStyle(.white)
            .frame(width: size * unit, height: size * unit)
            .accessibilityHidden(true)
    }

    private func text(
        _ string: String, size: CGFloat, weight: Int, spacing: CGFloat? = nil,
        color: Color = .white, tabular: Bool = false
    ) -> FlutterText {
        FlutterText(
            string, family: card.font, size: size * card.textScale, weight: weight,
            spacing: spacing ?? card.spacing, unit: unit, color: color, tabular: tabular)
    }

    private func pill(
        _ label: String, size: CGFloat, weight: Int, spacing: CGFloat?, text: Color, color: Color,
        fill: Double, border: Double, lineWidth: CGFloat, padding: CGFloat, radius: CGFloat,
        scale: CGFloat
    ) -> some View {
        self.text(label, size: size * scale, weight: weight, spacing: spacing, color: text)
            .padding(.horizontal, (padding * scale + lineWidth) * unit)
            .padding(.vertical, (2 * scale + lineWidth) * unit)
            .background(color.opacity(fill), in: rounded(radius * scale))
            .overlay { edge(rounded(radius * scale), (color.opacity(border), lineWidth)) }
    }
}

/// As wide as the card and as tall as the picture asks for.
private struct CardPicture: View {
    let url: String
    let failure: Color
    @State private var image: CGImage?
    @State private var failed = false

    var body: some View {
        Group {
            if let image {
                Image(decorative: image, scale: 1).resizable().aspectRatio(contentMode: .fit)
            } else {
                (failed ? failure : .clear).aspectRatio(16 / 9, contentMode: .fit)
                    .overlay { if !failed { ProgressView() } }
            }
        }
        .task(id: url) {
            image = await withCheckedContinuation { done in
                loadPlayerImage(url) { done.resume(returning: $0) }
            }
            failed = image == nil
        }
    }
}

private struct PressTint: ButtonStyle {
    let shape: RoundedRectangle
    /// The least room a button takes up, which on a touch screen is more than
    /// it shows.
    let cell: CGFloat

    func makeBody(configuration: Configuration) -> some View {
        Tinted(style: self, isPressed: configuration.isPressed, label: configuration.label)
    }

    /// The light tint a Flutter button takes under the pointer and while
    /// pressed.
    private struct Tinted<Label: View>: View {
        let style: PressTint
        let isPressed: Bool
        let label: Label
        @State private var isHovered = false

        var body: some View {
            label
                .overlay { style.shape.fill(.white.opacity(isPressed ? 0.1 : isHovered ? 0.08 : 0)) }
                .frame(minWidth: style.cell, minHeight: style.cell)
                .contentShape(Rectangle())
                #if !os(tvOS)
                .onHover { isHovered = $0 }
                #endif
        }
    }
}

/// One line of text as Flutter sets it. SwiftUI's own text leaves out the
/// thicker strokes a font without a bold face gets, and it moves a word down to
/// even out two lines.
struct FlutterText: View {
    @Environment(\.displayScale) private var pixels
    private let words: NSAttributedString
    private let line: CTLine
    private let color: Color
    private let width: CGFloat
    private let height: CGFloat
    private let baseline: CGFloat

    init(
        _ string: String, family: String, size: CGFloat, weight: Int, spacing: CGFloat,
        unit: CGFloat, color: Color, tabular: Bool
    ) {
        let face = FlutterFonts.font(family, size: size * unit, weight: weight, tabular: tabular)
        var attributes: [NSAttributedString.Key: Any] = [
            .font: face.font,
            .tracking: spacing * unit + FlutterFonts.tightening(of: face.font),
        ]
        // A 32nd of the size, in percent. Below zero keeps the letters filled.
        if face.lacksBold {
            attributes[.strokeWidth] = -100.0 / 32
        } else {
            #if os(macOS)
            // Flutter's text gets the Mac's font smoothing, which thickens it.
            attributes[.strokeWidth] = -1.5
            #endif
        }
        words = NSAttributedString(string: string, attributes: attributes)
        line = CTLineCreateWithAttributedString(words)
        self.color = color
        width = CTLineGetTypographicBounds(line, nil, nil, nil)
        // A line is 1.43 times as tall as its type, with the extra room split
        // evenly above and below.
        height = (size * 1.43).rounded() * unit
        baseline =
            (size * 1.43 * unit + CTFontGetAscent(face.font) - CTFontGetDescent(face.font)) / 2
    }

    var body: some View {
        color.mask {
            Canvas { context, size in
                context.withCGContext { canvas in
                    canvas.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
                    canvas.textPosition = CGPoint(x: 0, y: (baseline * pixels).rounded() / pixels)
                    CTLineDraw(fitted(to: size.width), canvas)
                }
            }
        }
        .frame(idealWidth: width, maxWidth: width)
        .frame(height: height)
        .accessibilityElement()
        .accessibilityLabel(words.string)
    }

    /// What goes on the first line, and then the rest.
    func broken(at limit: CGFloat) -> [String] {
        let setter = CTTypesetterCreateWithAttributedString(words)
        let end = CTTypesetterSuggestLineBreak(setter, 0, Double(limit))
        let string = words.string as NSString
        return [string.substring(to: end), string.substring(from: end)].filter { !$0.isEmpty }
    }

    private func fitted(to room: CGFloat) -> CTLine {
        guard room < width - 1, words.length > 0 else { return line }
        let dots = NSAttributedString(
            string: "\u{2026}", attributes: words.attributes(at: 0, effectiveRange: nil))
        return CTLineCreateTruncatedLine(
            line, Double(room), .end, CTLineCreateWithAttributedString(dots)) ?? line
    }
}

/// The fonts bundled for Flutter, by the family names its themes use.
enum FlutterFonts {
    private static let families: [String: [(weight: Int, font: CTFontDescriptor)]] = {
        // A debug build for Apple TV keeps the assets beside the app.
        let homes = [
            Bundle.main.privateFrameworksURL?.appendingPathComponent("App.framework"),
            Bundle.main.bundleURL,
        ]
        let manifest = homes.lazy.compactMap { $0.flatMap(Bundle.init(url:)) }.compactMap {
            $0.url(
                forResource: "FontManifest", withExtension: "json", subdirectory: "flutter_assets")
        }.first
        guard let manifest, let data = try? Data(contentsOf: manifest),
            let entries = try? JSONSerialization.jsonObject(with: data) as? [[String: Any]]
        else { return [:] }
        var families: [String: [(weight: Int, font: CTFontDescriptor)]] = [:]
        for entry in entries {
            guard let family = entry["family"] as? String,
                let fonts = entry["fonts"] as? [[String: Any]]
            else { continue }
            families[family] = fonts.compactMap { font in
                guard let asset = font["asset"] as? String,
                    let found = CTFontManagerCreateFontDescriptorsFromURL(
                        manifest.deletingLastPathComponent().appendingPathComponent(asset) as CFURL)
                        as? [CTFontDescriptor],
                    let first = found.first
                else { return nil }
                return ((font["weight"] as? Int) ?? 400, first)
            }.sorted { $0.weight < $1.weight }
        }
        return families
    }()

    /// The system font stands in for a family that isn't bundled. `lacksBold`
    /// says the face is too light for a bold weight.
    static func font(_ family: String, size: CGFloat, weight: Int, tabular: Bool = false) -> (
        font: CTFont, lacksBold: Bool
    ) {
        var lacksBold = false
        let font: CTFont
        if let faces = families[family], let last = faces.last, let first = faces.first {
            let face =
                weight > 500
                ? faces.first { $0.weight >= weight } ?? last
                : faces.last { $0.weight <= weight } ?? first
            font = CTFontCreateWithFontDescriptor(face.font, size, nil)
            lacksBold = weight >= 600 && weight - face.weight >= 200
        } else {
            #if os(macOS)
            font = NSFont.systemFont(ofSize: size, weight: systemWeight(weight))
            #else
            font = UIFont.systemFont(ofSize: size, weight: systemWeight(weight))
            #endif
        }
        guard tabular else { return (font, lacksBold) }
        let figures: [CFString: Any] = [
            kCTFontFeatureSettingsAttribute: [
                [kCTFontOpenTypeFeatureTag: "tnum", kCTFontOpenTypeFeatureValue: 1] as [CFString: Any]
            ]
        ]
        return (
            CTFontCreateCopyWithAttributes(
                font, 0, nil, CTFontDescriptorCreateWithAttributes(figures as CFDictionary)),
            lacksBold
        )
    }

    /// Apple pulls the letters of its own font together as they grow. Flutter
    /// doesn't, so this is what each letter needs back.
    static func tightening(of font: CTFont) -> CGFloat {
        var glyph = CTFontGetGlyphWithName(font, "n" as CFString)
        var plain: Int32 = 0
        let face = CTFontCopyGraphicsFont(font, nil)
        guard face.getGlyphAdvances(glyphs: &glyph, count: 1, advances: &plain) else { return 0 }
        return CGFloat(plain) * CTFontGetSize(font) / CGFloat(face.unitsPerEm)
            - CTFontGetAdvancesForGlyphs(font, .horizontal, &glyph, nil, 1)
    }

    #if os(macOS)
    private typealias SystemWeight = NSFont.Weight
    #else
    private typealias SystemWeight = UIFont.Weight
    #endif

    private static func systemWeight(_ weight: Int) -> SystemWeight {
        switch weight {
        case 700...: return .bold
        case 600: return .semibold
        case 500: return .medium
        default: return .regular
        }
    }
}

extension Color {
    init(argb value: Int) {
        self.init(
            .sRGB, red: Double((value >> 16) & 0xFF) / 255, green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255, opacity: Double((value >> 24) & 0xFF) / 255)
    }
}
