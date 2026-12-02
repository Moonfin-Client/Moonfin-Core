import AppIntents
import CoreImage.CIFilterBuiltins
import SwiftUI
import WidgetKit

private let moonfinHome = URL(string: "moonfin://home")!

private extension MoonfinWidgetSection {
    var title: LocalizedStringResource {
        switch self {
        case .continueWatching, .lockScreen: "Continue Watching"
        case .nextUp: "Next Up"
        case .recentlyAdded: "Recently Added"
        case .favorites: "Favorites"
        }
    }

    var summary: LocalizedStringResource {
        switch self {
        case .continueWatching: "Resume a movie or episode in Moonfin."
        case .nextUp: "See the next episodes in your shows."
        case .recentlyAdded: "See the latest movies and shows in your library."
        case .favorites: "Open the shows and movies you saved."
        case .lockScreen: "Check your progress and resume from the Lock Screen."
        }
    }

    var icon: String {
        switch self {
        case .continueWatching, .lockScreen: "play.fill"
        case .nextUp: "play.rectangle"
        case .recentlyAdded: "film"
        case .favorites: "heart.fill"
        }
    }

    var emptyTitle: LocalizedStringResource {
        switch self {
        case .continueWatching, .lockScreen: "Nothing to resume"
        case .nextUp: "You’re caught up"
        case .recentlyAdded: "Nothing added yet"
        case .favorites: "No favorites yet"
        }
    }

    var fallbackURL: URL {
        self == .favorites ? URL(string: "moonfin://favorites")! : moonfinHome
    }

    var isPosterCollection: Bool { self == .recentlyAdded || self == .favorites }
}

enum MoonfinWidgetFeed: String, AppEnum {
    case galleryDefault, continueWatching, nextUp, recentlyAdded, favorites

    static let typeDisplayRepresentation = TypeDisplayRepresentation(name: "Widget type")
    static let caseDisplayRepresentations: [Self: DisplayRepresentation] = [
        .galleryDefault: "Gallery default",
        .continueWatching: "Continue Watching",
        .nextUp: "Next Up",
        .recentlyAdded: "Recently Added",
        .favorites: "Favorites",
    ]
}

struct MoonfinWidgetConfiguration: WidgetConfigurationIntent {
    static let title: LocalizedStringResource = "Moonfin Widget"

    @Parameter(title: "Type", default: .galleryDefault)
    var feed: MoonfinWidgetFeed
}

private struct MoonfinWidgetEntry: TimelineEntry {
    let date: Date
    let section: MoonfinWidgetSection
    let items: [MoonfinWidgetItem]
    let palette: MoonfinWidgetPalette
    var hasSnapshot = false
    var demo = false
}

private struct MoonfinWidgetProvider: TimelineProvider, AppIntentTimelineProvider {
    let section: MoonfinWidgetSection
    private var demoEnabled: Bool {
        (Bundle.main.object(forInfoDictionaryKey: "MoonfinWidgetDemo") as? String) == "YES"
    }

    func placeholder(in context: Context) -> MoonfinWidgetEntry {
        sample(for: section)
    }

    func getSnapshot(in context: Context, completion: @escaping (MoonfinWidgetEntry) -> Void) {
        completion(snapshot(for: section, in: context))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MoonfinWidgetEntry>) -> Void) {
        completion(timeline(for: section))
    }

    func snapshot(for configuration: MoonfinWidgetConfiguration, in context: Context) async -> MoonfinWidgetEntry {
        snapshot(for: selectedSection(configuration), in: context)
    }

    func timeline(for configuration: MoonfinWidgetConfiguration, in context: Context) async -> Timeline<MoonfinWidgetEntry> {
        timeline(for: selectedSection(configuration))
    }

    private func selectedSection(_ configuration: MoonfinWidgetConfiguration) -> MoonfinWidgetSection {
        MoonfinWidgetSection(rawValue: configuration.feed.rawValue) ?? section
    }

    private func snapshot(for section: MoonfinWidgetSection, in context: Context) -> MoonfinWidgetEntry {
        if context.isPreview || demoEnabled {
            return sample(for: section, demo: !context.isPreview)
        }
        return entry(for: section, at: .now, snapshot: MoonfinWidgetSnapshot.load(section), palette: .load())
    }

    private func timeline(for section: MoonfinWidgetSection) -> Timeline<MoonfinWidgetEntry> {
        if demoEnabled {
            return Timeline(entries: [sample(for: section, demo: true)], policy: .never)
        }
        let cache = MoonfinWidgetSnapshot.load(section)
        let palette = MoonfinWidgetPalette.load()
        var entries = [entry(for: section, at: .now, snapshot: cache, palette: palette)]
        if let cache {
            entries.append(entry(for: section, at: cache.expiresAt, snapshot: nil, palette: palette))
        }
        return Timeline(entries: entries, policy: .never)
    }

    private func entry(for section: MoonfinWidgetSection, at date: Date, snapshot: MoonfinWidgetSnapshot?,
                       palette: MoonfinWidgetPalette) -> MoonfinWidgetEntry {
        MoonfinWidgetEntry(date: date, section: section, items: snapshot?.items ?? [],
                           palette: palette, hasSnapshot: snapshot != nil)
    }

    private func sample(for section: MoonfinWidgetSection, demo: Bool = false) -> MoonfinWidgetEntry {
        MoonfinWidgetEntry(date: .now, section: section, items: MoonfinWidgetSamples.items(for: section),
                           palette: .load(fallback: .neutralPreview), hasSnapshot: true, demo: demo)
    }
}

private enum MoonfinWidgetSamples {
    static func items(for section: MoonfinWidgetSection) -> [MoonfinWidgetItem] {
        switch section {
        case .continueWatching, .lockScreen: [
            item("severance", "Severance", "S1 E9", "The We We Are", 0.61, 18),
            item("dune", "Dune: Part Two", "2024", nil, 0.75, 42),
            item("bear", "The Bear", "S2 E6", "Fishes", 0.53, 31),
        ]
        case .nextUp: [
            item("bear", "The Bear", "S2 E6", "Fishes"),
            item("severance", "Severance", "S1 E9", "The We We Are"),
        ]
        case .recentlyAdded: [
            item("hail-mary", "Project Hail Mary", "2026"),
            item("spider-man", "Spider-Man: Brand New Day", "2026"),
            item("harry-potter", "Harry Potter and the Philosopher’s Stone", "2001"),
            item("dune", "Dune: Part Two", "2024"),
            item("bear", "The Bear", "2022"),
            item("severance", "Severance", "2022"),
        ]
        case .favorites: [
            item("spider-man", "Spider-Man: Brand New Day", "2026"),
            item("harry-potter", "Harry Potter and the Philosopher’s Stone", "2001"),
            item("hail-mary", "Project Hail Mary", "2026"),
            item("severance", "Severance", "2022"),
            item("dune", "Dune: Part Two", "2024"),
            item("bear", "The Bear", "2022"),
        ]
        }
    }

    private static func item(_ art: String, _ title: String, _ detail: String,
                             _ subtitle: String? = nil, _ progress: Double? = nil,
                             _ minutesLeft: Int? = nil) -> MoonfinWidgetItem {
        MoonfinWidgetItem(id: art, title: title, detail: detail, subtitle: subtitle,
                          progress: progress, minutesLeft: minutesLeft,
                          destination: moonfinHome, sampleArt: art)
    }
}

private extension Color {
    init(widgetRGB value: UInt32) {
        self.init(red: Double((value >> 16) & 255) / 255,
                  green: Double((value >> 8) & 255) / 255,
                  blue: Double(value & 255) / 255)
    }
}

private struct WidgetArtwork: View {
    let item: MoonfinWidgetItem
    let wide: Bool
    let palette: MoonfinWidgetPalette
    @Environment(\.widgetRenderingMode) private var mode

    private static let imageContext = CIContext()

    private var image: UIImage? {
        let data = wide ? item.backdrop ?? item.poster : item.poster ?? item.backdrop
        if let data, let image = UIImage(data: data) { return image }
        guard let asset = item.sampleArt else { return nil }
        return UIImage(named: asset + (wide ? "-backdrop" : "-poster"))
    }

    private var renderedImage: UIImage? {
        guard let image, mode == .accented, let input = CIImage(image: image) else {
            return image
        }

        // A luminance mask keeps detail in Tinted and Clear modes.
        // WidgetKit’s image rendering modifier can suppress enclosing links.
        let mask = CIFilter.maskToAlpha()
        mask.inputImage = input
        guard let output = mask.outputImage,
              let pixels = Self.imageContext.createCGImage(output, from: output.extent)
        else { return image }
        return UIImage(cgImage: pixels)
    }

    var body: some View {
        GeometryReader { geometry in
            if let image = renderedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
            } else {
                let sampleTones: [String: UInt32] = [
                    "severance": 0x31535e, "dune": 0x96523b, "bear": 0x77613f,
                    "harry-potter": 0x39454c, "hail-mary": 0x294557, "spider-man": 0x693432,
                ]
                let color = item.sampleArt.flatMap { sampleTones[$0] } ?? palette.surface
                LinearGradient(colors: [Color(widgetRGB: color), Color(widgetRGB: palette.background)],
                               startPoint: .topTrailing, endPoint: .bottomLeading)
                    .overlay {
                        Image(systemName: wide ? "film" : "play.rectangle")
                            .font(.system(.title2, weight: .light))
                            .foregroundStyle(.white.opacity(0.72))
                    }
            }
        }
        .accessibilityHidden(true)
    }
}

private struct MoonfinHomeWidgetView: View {
    let entry: MoonfinWidgetEntry
    @Environment(\.widgetFamily) private var family
    @Environment(\.widgetRenderingMode) private var mode

    private var ink: Color { mode == .fullColor ? Color(widgetRGB: entry.palette.text) : .primary }
    private var accent: Color { mode == .fullColor ? Color(widgetRGB: entry.palette.accent) : .primary }
    private var section: MoonfinWidgetSection { entry.section }
    private var items: [MoonfinWidgetItem] { entry.items }
    private var backgroundDestination: URL {
        if family == .systemSmall, let first = items.first {
            return first.destination
        }
        return section.fallbackURL
    }

    var body: some View {
        Group {
            if let first = items.first {
                switch family {
                case .systemSmall:
                    feature(first, compact: true)
                        .overlay(alignment: .topLeading) {
                            header(overArtwork: true).padding(.horizontal, 12).padding(.top, 12)
                        }
                default:
                    if section.isPosterCollection {
                        collection
                    } else {
                        playback(first)
                    }
                }
            } else {
                empty
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .foregroundStyle(ink)
        .containerBackground(for: .widget) { Color(widgetRGB: entry.palette.background) }
        .widgetURL(backgroundDestination)
    }

    private func header(overArtwork: Bool = false) -> some View {
        HStack(spacing: 5) {
            Image(systemName: section.icon)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(overArtwork ? .white : accent)
                .accessibilityHidden(true)
            Text(section.title)
                .font(.caption.weight(.semibold))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 4)
            if entry.demo {
                Text("Sample")
                    .font(.caption2.weight(.medium))
                    .lineLimit(1)
            }
        }
        .foregroundStyle(overArtwork ? .white : ink)
    }

    private func feature(_ item: MoonfinWidgetItem, compact: Bool) -> some View {
        WidgetArtwork(item: item, wide: true, palette: entry.palette)
            .overlay {
                if mode == .fullColor {
                    LinearGradient(stops: [
                        .init(color: .black.opacity(compact ? 0.68 : 0.12), location: 0),
                        .init(color: .black.opacity(0.13), location: 0.32),
                        .init(color: .black.opacity(0.92), location: 1),
                    ], startPoint: .top, endPoint: .bottom)
                }
            }
            .overlay(alignment: .bottomLeading) {
                itemCaption(item, feature: true)
                    .foregroundStyle(mode == .fullColor ? .white : ink)
                    .padding(compact ? 12 : 10)
            }
            .accessibilityElement(children: .combine)
            .privacySensitive()
    }

    private func playback(_ first: MoonfinWidgetItem) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            header()
            if family == .systemMedium {
                HStack(spacing: 11) {
                    itemLink(first) {
                        feature(first, compact: false)
                            .clipShape(.rect(cornerRadius: 11))
                    }
                    if items.count > 1 {
                        VStack(spacing: 6) {
                            ForEach(items.dropFirst().prefix(2)) { item in
                                mediaRow(item)
                            }
                            Spacer(minLength: 0)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            } else {
                itemLink(first) {
                    feature(first, compact: false)
                        .clipShape(.rect(cornerRadius: 12))
                        .frame(maxHeight: .infinity)
                }
                ForEach(items.dropFirst().prefix(3)) { item in
                    mediaRow(item)
                }
            }
        }
        .padding(13)
    }

    private func itemLink<Label: View>(
        _ item: MoonfinWidgetItem,
        @ViewBuilder label: () -> Label
    ) -> some View {
        Link(destination: item.destination) {
            label().contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func mediaRow(_ item: MoonfinWidgetItem) -> some View {
        itemLink(item) {
            HStack(spacing: 7) {
                WidgetArtwork(item: item, wide: true, palette: entry.palette)
                    .frame(width: 43, height: 32)
                    .clipShape(.rect(cornerRadius: 5))
                itemCaption(item, feature: false)
                Spacer(minLength: 0)
            }
            .frame(minHeight: 44)
            .accessibilityElement(children: .combine)
            .privacySensitive()
        }
    }

    private var collection: some View {
        VStack(alignment: .leading, spacing: 8) {
            header()
            let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 3)
            LazyVGrid(columns: columns, alignment: .leading, spacing: 8) {
                ForEach(items.prefix(family == .systemMedium ? 3 : 6)) { item in
                    itemLink(item) {
                        VStack(alignment: .leading, spacing: 4) {
                            WidgetArtwork(item: item, wide: false, palette: entry.palette)
                                .frame(height: family == .systemMedium ? 80 : 105)
                                .clipShape(.rect(cornerRadius: 8))
                            Text(item.title)
                                .font(.caption.weight(.semibold))
                                .lineLimit(1)
                                .truncationMode(.tail)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityElement(children: .combine)
                        .privacySensitive()
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .padding(13)
    }

    private func itemCaption(_ item: MoonfinWidgetItem, feature: Bool) -> some View {
        VStack(alignment: .leading, spacing: feature ? 4 : 2) {
            Text(item.title)
                .font(feature ? .subheadline.weight(.bold) : .caption.weight(.semibold))
                .lineLimit(feature && family == .systemSmall ? 2 : 1)
            if feature, section == .continueWatching, let minutes = item.minutesLeft {
                Text("\(minutes) min left").font(.caption2).lineLimit(1)
                    .foregroundStyle(.opacity(0.9))
            } else if let detail = item.detail ?? item.subtitle {
                if let subtitle = item.subtitle, subtitle != detail, !feature || family != .systemSmall {
                    Text("\(detail) · \(subtitle)").font(.caption2).lineLimit(1)
                        .foregroundStyle(.opacity(0.88))
                } else {
                    Text(detail).font(.caption2).lineLimit(1).foregroundStyle(.opacity(0.88))
                }
            }
            if let progress = item.progress {
                GeometryReader { geometry in
                    Capsule().fill(.foreground.opacity(0.24))
                        .overlay(alignment: .leading) {
                            Capsule().fill(accent).widgetAccentable()
                                .frame(width: geometry.size.width * progress)
                        }
                }
                .frame(height: 3)
                .accessibilityLabel(Text("Playback progress"))
                .accessibilityValue(Text(progress, format: .percent.precision(.fractionLength(0))))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var empty: some View {
        VStack(alignment: .leading, spacing: 5) {
            header()
            Spacer(minLength: 3)
            Text(entry.hasSnapshot ? section.emptyTitle : "Open Moonfin to sync")
                .font(.subheadline.weight(.semibold))
                .lineLimit(2)
            if entry.hasSnapshot {
                Text("Open Moonfin")
                    .font(.caption)
                    .foregroundStyle(accent)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .padding(13)
    }
}

private struct MoonfinLockWidgetView: View {
    let entry: MoonfinWidgetEntry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        let item = entry.items.first
        Group {
            switch family {
            case .accessoryCircular:
                if let item, let progress = item.progress {
                    Gauge(value: progress) {
                        Image(systemName: "play.fill")
                    }
                    .gaugeStyle(.accessoryCircularCapacity)
                    .accessibilityLabel(Text("Playback progress"))
                    .accessibilityValue(Text(progress, format: .percent.precision(.fractionLength(0))))
                } else {
                    ZStack {
                        AccessoryWidgetBackground()
                        Image(systemName: "play.fill").font(.headline)
                    }
                    .accessibilityLabel(Text("Open Moonfin"))
                }
            case .accessoryInline:
                if let item {
                    if let minutes = item.minutesLeft {
                        Label("\(item.title) · \(minutes) min left", systemImage: "play.fill")
                    } else {
                        Label(item.title, systemImage: "play.fill")
                    }
                } else {
                    Label("Open Moonfin", systemImage: "play.fill")
                }
            default:
                VStack(alignment: .leading, spacing: 3) {
                    Text(item?.title ?? String(localized: "Open Moonfin"))
                        .font(.headline)
                        .lineLimit(1)
                    if let detail = item?.detail {
                        Text(detail).font(.caption).lineLimit(1)
                    }
                    if let progress = item?.progress {
                        ProgressView(value: progress)
                            .accessibilityLabel(Text("Playback progress"))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .privacySensitive()
        .containerBackground(.clear, for: .widget)
        .widgetURL(item?.destination ?? moonfinHome)
    }
}

private struct MoonfinMediaWidget: Widget {
    let section: MoonfinWidgetSection

    init() { self.init(section: .continueWatching) }
    init(section: MoonfinWidgetSection) { self.section = section }

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: section.kind, intent: MoonfinWidgetConfiguration.self,
                               provider: MoonfinWidgetProvider(section: section)) { entry in
            MoonfinHomeWidgetView(entry: entry)
        }
        .configurationDisplayName(Text(section.title))
        .description(Text(section.summary))
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
        .contentMarginsDisabled()
    }
}

private struct MoonfinLockWidget: Widget {
    private let section = MoonfinWidgetSection.lockScreen

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: section.kind, provider: MoonfinWidgetProvider(section: section)) { entry in
            MoonfinLockWidgetView(entry: entry)
        }
        .configurationDisplayName(Text(section.title))
        .description(Text(section.summary))
        .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryInline])
        .contentMarginsDisabled()
    }
}

@main
struct MoonfinWidgets: WidgetBundle {
    var body: some Widget {
        MoonfinMediaWidget(section: .continueWatching)
        MoonfinMediaWidget(section: .nextUp)
        MoonfinMediaWidget(section: .recentlyAdded)
        MoonfinMediaWidget(section: .favorites)
        MoonfinLockWidget()
    }
}
