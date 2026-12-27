import SwiftUI

/// The one panel that opens beside the picture, for whatever button asked.
struct MacPlayerPanel: View {
    let model: MacPlayerModel
    let panel: MacPlayerModel.Panel
    let accent: Color

    private var s: CGFloat { model.meta.uiScale }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 10 * s) {
                Text(title).font(.system(size: 17 * s, weight: .semibold)).lineLimit(1)
                Spacer(minLength: 0)
                GlyphButton(
                    symbol: "xmark", label: model.strings.label("close"), side: 28 * s
                ) { model.panel = nil }
            }
            .padding(.leading, 20 * s).padding(.trailing, 12 * s).padding(.vertical, 12 * s)
            content
        }
        .frame(width: 380 * s)
        .font(.system(size: 14 * s))
        // A click on a blank part isn't a click on the picture.
        .contentShape(Rectangle())
        .onTapGesture {}
    }

    private var title: String {
        switch panel {
        case .chapters: return model.strings.label("chapters")
        case .cast: return model.strings.label("cast")
        case .info: return model.meta.infoTitle
        case .shortcuts: return model.strings.label("shortcuts")
        case .channels: return model.strings.label("channels")
        case .episodes: return model.episodes?.title ?? ""
        case .foundSubtitles: return model.strings.label("downloadSubtitles")
        case .party: return model.party?.title ?? ""
        case .syncPlay: return model.meta.syncPlay?.name ?? ""
        case .subtitles(let secondary):
            return model.subtitleMenu.text(secondary ? "title" : "primaryTitle")
        case .audioDelay: return model.strings.label("audio")
        }
    }

    @ViewBuilder private var content: some View {
        switch panel {
        case .chapters: chapters
        case .cast: cast
        case .info: info
        case .shortcuts: fitted { sections(model.meta.shortcuts) }
        case .channels: channels
        case .episodes: if let content = model.episodes { episodes(content) }
        case .foundSubtitles: foundSubtitles
        case .party: if let party = model.party { PartyPanel(model: model, party: party, accent: accent) }
        case .syncPlay: if let group = model.meta.syncPlay { syncPlay(group) }
        case .subtitles(let secondary): subtitles(secondary: secondary)
        case .audioDelay:
            delayRow(model.subtitleMenu.text("audioDelayLabel")).padding([.horizontal, .bottom], 20 * s)
        }
    }

    /// As tall as what it holds, until that runs out of room and scrolls.
    private func fitted(@ViewBuilder _ content: () -> some View) -> some View {
        let padded = content().padding(.horizontal, 20 * s).padding(.bottom, 18 * s)
        return ViewThatFits(in: .vertical) {
            padded
            ScrollView { padded }
        }
    }

    /// Opens at the row that's playing.
    private func list(
        at current: some Hashable, @ViewBuilder _ rows: @escaping () -> some View
    ) -> some View {
        ScrollViewReader { scroll in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 2 * s, content: rows)
                    .padding(.horizontal, 8 * s).padding(.bottom, 10 * s)
            }
            .onAppear { scroll.scrollTo(current, anchor: .center) }
        }
    }

    // MARK: - Lists

    private var chapters: some View {
        let all = model.meta.chapters
        let at = all.lastIndex { Double($0.startMs) <= model.position * 1000 } ?? 0
        return list(at: at) {
            ForEach(Array(all.enumerated()), id: \.offset) { index, chapter in
                PanelRow(isCurrent: index == at, scale: s) {
                    model.open(chapter: chapter)
                } content: {
                    picture(chapter.imageUrl, width: 112, height: 63, symbol: "film")
                    VStack(alignment: .leading, spacing: 3 * s) {
                        Text(chapter.title).fontWeight(.medium).lineLimit(2)
                        detail(formatPlaybackTime(Double(chapter.startMs) / 1000))
                    }
                }
                .id(index)
            }
        }
    }

    private var cast: some View {
        list(at: 0) {
            ForEach(Array(model.meta.people.enumerated()), id: \.offset) { _, person in
                PanelRow(isCurrent: false, scale: s) {
                    guard !person.id.isEmpty else { return }
                    model.panel = nil
                    model.send(["event": "openCastPerson", "personId": person.id])
                } content: {
                    picture(person.imageUrl, width: 46, height: 64, symbol: "person.fill")
                    VStack(alignment: .leading, spacing: 3 * s) {
                        Text(person.name).fontWeight(.medium)
                        detail(person.subtitle)
                    }
                }
            }
        }
    }

    private var channels: some View {
        list(at: model.meta.currentChannelId) {
            ForEach(model.meta.channels, id: \.channelId) { channel in
                PanelRow(isCurrent: channel.channelId == model.meta.currentChannelId, scale: s) {
                    model.panel = nil
                    model.send(["event": "selectChannel", "channelId": channel.channelId])
                } content: {
                    RemoteImage(url: channel.logoUrl, contentMode: .fit) {
                        Text(channel.channelNumber).font(.system(size: 15 * s, weight: .bold))
                    }
                    .frame(width: 56 * s, height: 42 * s)
                    VStack(alignment: .leading, spacing: 3 * s) {
                        HStack(spacing: 6 * s) {
                            detail("\(channel.channelNumber) \(channel.channelName)")
                            if channel.isFavorite {
                                Image(systemName: "heart.fill").font(.system(size: 9 * s))
                            }
                        }
                        if channel.programLoading {
                            ProgressView().controlSize(.mini)
                        } else {
                            HStack(spacing: 6 * s) {
                                if channel.hasTimer || channel.hasSeriesTimer {
                                    RecordingMark(
                                        timer: channel.hasTimer, series: channel.hasSeriesTimer,
                                        size: 9 * s)
                                }
                                Text(channel.programTitle).fontWeight(.medium).lineLimit(1)
                            }
                            detail(dotted([channel.seasonEpisode, channel.episodeTitle, channel.rating]))
                            detail(dotted([channel.timeLabel] + channel.tags))
                            if channel.progress > 0 {
                                bar(
                                    channel.progress,
                                    color: channel.genreARGB.map(Color.init(argb:)) ?? accent)
                            }
                        }
                    }
                }
                .help(channel.overview)
                .id(channel.channelId)
            }
        }
    }

    private func episodes(_ content: EpisodeBrowserContent) -> some View {
        VStack(alignment: .leading, spacing: 8 * s) {
            if content.seasons.count > 1 {
                Menu(content.seasons.first(where: \.selected)?.name ?? "") {
                    ForEach(content.seasons, id: \.id) { season in
                        Button(season.name) {
                            model.send(["event": "selectEpisodesSeason", "seasonId": season.id])
                        }
                    }
                }
                .fixedSize()
                .padding(.horizontal, 20 * s)
            }
            if content.loading {
                ProgressView().frame(maxWidth: .infinity).padding(30 * s)
            } else if content.episodes.isEmpty {
                Text(content.message).foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal, 20 * s).padding(.bottom, 18 * s)
            } else {
                list(at: content.episodes.first(where: \.playing)?.id) {
                    ForEach(content.episodes, id: \.id) { episode in
                        PanelRow(isCurrent: episode.playing, scale: s) {
                            model.send(["event": "selectEpisode", "episodeId": episode.id])
                        } content: {
                            picture(episode.imageUrl, width: 112, height: 63, symbol: "film")
                                .overlay(alignment: .bottom) {
                                    if episode.progress > 0 { bar(episode.progress, color: accent) }
                                }
                            VStack(alignment: .leading, spacing: 3 * s) {
                                HStack(spacing: 6 * s) {
                                    detail(episode.line)
                                    if episode.played {
                                        Image(systemName: "checkmark.circle.fill")
                                            .font(.system(size: 11 * s)).foregroundStyle(accent)
                                    }
                                }
                                Text(episode.title).fontWeight(.medium).lineLimit(2)
                                Text(episode.overview).font(.system(size: 12 * s)).lineLimit(2)
                                    .foregroundStyle(.white.opacity(0.65))
                            }
                        }
                        .id(episode.id)
                    }
                }
                // Another season starts over at its own first or playing row.
                .id(content.seasons.first(where: \.selected)?.id)
            }
        }
    }

    private var foundSubtitles: some View {
        list(at: 0) {
            ForEach(model.foundSubtitles, id: \.id) { found in
                PanelRow(isCurrent: false, scale: s) {
                    model.panel = nil
                    model.send(["event": "downloadSubtitle", "id": found.id])
                } content: {
                    Text(found.name)
                }
            }
        }
    }

    // MARK: - Information

    private var info: some View {
        fitted {
            VStack(alignment: .leading, spacing: 16 * s) {
                sections(
                    playbackInfoSections(
                        model.meta.infoSections, droppedFrames: model.player.droppedFrameCount,
                        label: model.meta.droppedFramesLabel))
                HStack(spacing: 10 * s) {
                    if model.meta.stats != nil {
                        pillButton(model.strings.label(model.showsStats ? "hideStats" : "showStats")) {
                            model.toggleStats()
                        }
                    }
                    if !model.meta.shortcuts.isEmpty {
                        pillButton(model.strings.label("shortcuts")) { model.panel = .shortcuts }
                    }
                }
            }
        }
    }

    private func sections(_ raw: [[String: Any]]) -> some View {
        VStack(alignment: .leading, spacing: 16 * s) {
            ForEach(Array(raw.enumerated()), id: \.offset) { _, section in
                VStack(alignment: .leading, spacing: 7 * s) {
                    Text((section["title"] as? String) ?? "")
                        .font(.system(size: 12 * s, weight: .bold)).foregroundStyle(accent)
                    ForEach(Array(((section["rows"] as? [[String: Any]]) ?? []).enumerated()), id: \.offset) {
                        _, row in
                        if let note = row["note"] as? String {
                            Text(note).font(.system(size: 12 * s)).foregroundStyle(.white.opacity(0.65))
                                .fixedSize(horizontal: false, vertical: true)
                        } else {
                            HStack(alignment: .firstTextBaseline, spacing: 12 * s) {
                                Text((row["label"] as? String) ?? "").foregroundStyle(.white.opacity(0.65))
                                Spacer(minLength: 0)
                                Text((row["value"] as? String) ?? "").multilineTextAlignment(.trailing)
                                    .fontWeight(row["bold"] as? Bool == true ? .semibold : nil)
                                    .textSelection(.enabled)
                            }
                            .font(.system(size: 13 * s))
                        }
                    }
                }
            }
        }
    }

    private func syncPlay(_ group: SyncPlayGroup) -> some View {
        fitted {
            VStack(alignment: .leading, spacing: 12 * s) {
                ForEach(Array(group.participants.enumerated()), id: \.offset) { _, name in
                    Label(name, systemImage: "person.fill")
                }
                Toggle(
                    model.strings.label("ignoreWait"),
                    isOn: Binding(
                        get: { group.ignoreWait },
                        set: { model.send(["event": "syncplayIgnoreWait", "value": $0]) }))
                    .toggleStyle(.switch)
                pillButton(model.strings.label("leaveGroup")) {
                    model.panel = nil
                    model.send(["event": "syncplayLeave"])
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: - Subtitles and delays

    private func subtitles(secondary: Bool) -> some View {
        let menu = model.subtitleMenu
        return fitted {
            VStack(alignment: .leading, spacing: 18 * s) {
                delayRow(menu.text(secondary ? "secondaryDelayLabel" : "delayLabel"))
                if !model.cues.isEmpty { CueTimeline(model: model, accent: accent).frame(height: 62 * s) }
                ForEach(menu.appearanceFields(secondary: secondary), id: \.self) { field in
                    if field == "textColor" {
                        HStack {
                            Text(menu.title(of: field)).foregroundStyle(.white.opacity(0.7))
                            Spacer(minLength: 0)
                            Picker(
                                menu.title(of: field),
                                selection: Binding(
                                    get: { menu.colors.first(where: \.selected)?.value ?? 0 },
                                    set: { model.setAppearance(field, to: $0) })
                            ) {
                                ForEach(menu.colors, id: \.value) { Text($0.title).tag($0.value) }
                            }
                            .labelsHidden().fixedSize()
                        }
                    } else {
                        let steps = menu.steps(for: field)
                        stepper(menu.title(of: field), value: menu.valueText(of: field)) {
                            ForEach(Array(steps.enumerated()), id: \.offset) { _, step in
                                stepButton(step.title) { model.setAppearance(field, to: step.value) }
                            }
                        }
                    }
                }
            }
        }
    }

    private func delayRow(_ label: String) -> some View {
        stepper(label, value: String(format: "%+.1f s", model.delay)) {
            ForEach([-0.5, -0.1], id: \.self) { step in
                stepButton(String(format: "%+.1f", step)) { model.changeDelay(by: step) }
            }
            stepButton(model.subtitleMenu.text("reset")) { model.changeDelay(by: nil) }
            ForEach([0.1, 0.5], id: \.self) { step in
                stepButton(String(format: "%+.1f", step)) { model.changeDelay(by: step) }
            }
        }
    }

    private func stepper(
        _ label: String, value: String, @ViewBuilder buttons: () -> some View
    ) -> some View {
        VStack(alignment: .leading, spacing: 8 * s) {
            HStack {
                Text(label).foregroundStyle(.white.opacity(0.7))
                Spacer(minLength: 0)
                Text(value).fontWeight(.bold).monospacedDigit().foregroundStyle(accent)
            }
            HStack(spacing: 8 * s, content: buttons)
        }
    }

    private func stepButton(_ title: String, action: @escaping () -> Void) -> some View {
        PanelPill(title: title, scale: s, fills: true, action: action)
    }

    private func pillButton(_ title: String, action: @escaping () -> Void) -> some View {
        PanelPill(title: title, scale: s, fills: false, action: action)
    }

    // MARK: - Pieces

    private func detail(_ text: String) -> some View {
        Text(text).font(.system(size: 12 * s)).foregroundStyle(.white.opacity(0.65)).lineLimit(1)
    }

    private func picture(
        _ url: String, width: CGFloat, height: CGFloat, symbol: String
    ) -> some View {
        RemoteImage(url: url) {
            Color.white.opacity(0.08).overlay {
                Image(systemName: symbol).foregroundStyle(.white.opacity(0.4))
            }
        }
        .frame(width: width * s, height: height * s)
        .clipShape(RoundedRectangle(cornerRadius: 7 * s))
    }

    private func bar(_ progress: Double, color: Color) -> some View {
        Rectangle().fill(.white.opacity(0.2)).frame(height: 3 * s)
            .overlay {
                Rectangle().fill(color)
                    .scaleEffect(x: min(1, max(0, progress)), anchor: .leading)
            }
    }
}

private struct PanelRow<Content: View>: View {
    let isCurrent: Bool
    let scale: CGFloat
    let action: () -> Void
    @ViewBuilder let content: Content
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12 * scale) {
                content
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10 * scale).padding(.vertical, 7 * scale)
            .background(
                .white.opacity(isHovered ? 0.18 : isCurrent ? 0.1 : 0),
                in: RoundedRectangle(cornerRadius: 11 * scale))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .accessibilityAddTraits(isCurrent ? .isSelected : [])
    }
}

private struct PanelPill: View {
    let title: String
    let scale: CGFloat
    let fills: Bool
    var tint = Color.white
    let action: () -> Void
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            Text(title).font(.system(size: 13 * scale, weight: .semibold)).lineLimit(1)
                .minimumScaleFactor(0.7)
                .foregroundStyle(tint)
                .padding(.horizontal, (fills ? 4 : 14) * scale).padding(.vertical, 7 * scale)
                .frame(maxWidth: fills ? .infinity : nil)
                .background(.white.opacity(isHovered ? 0.26 : 0.14), in: Capsule())
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
    }
}

/// The lines around the playhead on a ten second window. The delay moves the
/// lines rather than the playhead, so they slide under a fixed mark the same
/// way the subtitles shift against the picture.
private struct CueTimeline: View {
    let model: MacPlayerModel
    let accent: Color

    private static let window = 10.0
    private static let rulerHeight: CGFloat = 18

    var body: some View {
        let cues = model.cues
        let delay = model.delay
        TimelineView(.animation(minimumInterval: 1 / 30)) { _ in
            let position = model.player.currentTime
            Canvas { context, size in
                draw(&context, size, cues: cues, position: position, delay: delay)
            }
        }
        .accessibilityHidden(true)
    }

    private func draw(
        _ context: inout GraphicsContext, _ size: CGSize,
        cues: [(start: Double, end: Double, text: String)], position: Double, delay: Double
    ) {
        let start = max(0, position - Self.window / 2)
        let end = start + Self.window
        func x(_ time: Double) -> CGFloat { CGFloat((time - start) / Self.window) * size.width }

        var second = start.rounded(.up)
        while second <= end {
            let label = context.resolve(
                Text(formatPlaybackTime(second)).font(.system(size: 10).monospacedDigit())
                    .foregroundStyle(.white.opacity(0.54)))
            let width = label.measure(in: size).width
            // A time at the very edge would be cut in half, so it's left out.
            if x(second) >= width / 2, x(second) + width / 2 <= size.width {
                context.draw(label, at: CGPoint(x: x(second), y: 0), anchor: .top)
            }
            second += 2
        }

        let track = CGRect(
            x: 0, y: Self.rulerHeight, width: size.width, height: size.height - Self.rulerHeight)
        let shape = Path(roundedRect: track, cornerRadius: 7)
        context.fill(shape, with: .color(.black.opacity(0.35)))
        context.clip(to: shape)
        for cue in cues {
            let from = cue.start + delay
            let to = cue.end + delay
            if from >= end { break }
            if to <= start { continue }
            let active = position >= from && position <= to
            let left = max(0, x(from))
            // A line too short to see still gets a sliver, so it doesn't vanish.
            let bar = CGRect(
                x: left, y: track.minY + 5, width: max(min(size.width, x(to)) - left, 3),
                height: track.height - 10)
            context.fill(
                Path(roundedRect: bar, cornerRadius: 4),
                with: .color(active ? accent.opacity(0.85) : .white.opacity(0.16)))
            context.drawLayer { layer in
                layer.clip(to: Path(bar.insetBy(dx: 5, dy: 0)))
                layer.draw(
                    Text(cue.text).font(.system(size: 11))
                        .foregroundStyle(.white.opacity(active ? 1 : 0.7)),
                    at: CGPoint(x: bar.minX + 5, y: bar.midY), anchor: .leading)
            }
        }
        context.fill(
            Path(CGRect(x: x(position) - 1, y: track.minY, width: 2, height: track.height)),
            with: .color(.white))
    }
}

private struct PartyPanel: View {
    let model: MacPlayerModel
    let party: WatchPartyState
    let accent: Color
    @State private var message = ""

    private var s: CGFloat { model.meta.uiScale }

    var body: some View {
        VStack(alignment: .leading, spacing: 14 * s) {
            Text(party.subtitle).foregroundStyle(.white.opacity(0.6))
            if party.reactions {
                HStack(spacing: 4 * s) {
                    ForEach(WatchPartyGlyphs.kinds, id: \.self) { kind in
                        Button { model.send(["event": "partyReaction", "kind": kind]) } label: {
                            if let image = WatchPartyGlyphs.images[kind] {
                                Image(decorative: image, scale: 1).resizable()
                                    .frame(width: 34 * s, height: 34 * s)
                            }
                        }
                        .buttonStyle(.plain)
                        .frame(maxWidth: .infinity)
                        .help(party.reactionNames[kind] ?? "")
                        .accessibilityLabel(party.reactionNames[kind] ?? kind)
                    }
                }
            }
            if party.chat {
                ForEach(party.replies, id: \.self) { reply in
                    PanelPill(title: reply, scale: s, fills: false) { say(reply) }
                }
                TextField(party.string("sendToParty", "Send to the party"), text: $message)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        say(message)
                        message = ""
                    }
            }
            Divider()
            ScrollView {
                VStack(alignment: .leading, spacing: 10 * s) {
                    ForEach(Array(party.members.enumerated()), id: \.offset) { _, member in
                        HStack(spacing: 10 * s) {
                            Avatar(initial: member.initial, side: 28 * s, accent: accent)
                            Text(member.name).fontWeight(.medium)
                            Spacer(minLength: 0)
                            Circle().fill(Color(argb: member.statusARGB)).frame(width: 8 * s, height: 8 * s)
                            Text(member.status).font(.system(size: 12 * s))
                                .foregroundStyle(.white.opacity(0.65))
                        }
                    }
                }
            }
            HStack(spacing: 10 * s) {
                PanelPill(title: party.leaveLabel, scale: s, fills: false) { leave("partyLeave") }
                if let end = party.endLabel {
                    PanelPill(title: end, scale: s, fills: false, tint: .red) { leave("partyEnd") }
                }
            }
        }
        .padding(.horizontal, 20 * s).padding(.bottom, 18 * s)
    }

    private func say(_ text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        model.send(["event": "partyChat", "text": String(trimmed.prefix(500))])
    }

    private func leave(_ event: String) {
        model.panel = nil
        model.send(["event": event])
    }
}
