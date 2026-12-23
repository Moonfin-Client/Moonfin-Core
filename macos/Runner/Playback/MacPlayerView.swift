import AVKit
import SwiftUI
import prismatic_texture

extension View {
    /// Liquid Glass where the system has it. The dark tint keeps white symbols
    /// readable over a bright picture.
    @ViewBuilder func playerGlass(_ shape: some Shape, tint: Double = 0.3) -> some View {
        if #available(macOS 26.0, *) {
            glassEffect(.regular.tint(.black.opacity(tint)), in: shape)
        } else {
            background(.ultraThinMaterial, in: shape)
                .background(.black.opacity(tint), in: shape)
                .overlay(shape.stroke(.white.opacity(0.14), lineWidth: 1))
        }
    }
}

private let playerSpace = "player"

struct MacPlayerView: View {
    let model: MacPlayerModel
    @State private var timelineFrame = CGRect.zero
    @State private var barHeight: CGFloat = 0

    private var s: CGFloat { model.meta.uiScale }
    private var accent: Color { Color(argb: model.theme.accent) }
    private var shown: Bool { model.controlsShown }
    private var bottomInset: CGFloat { shown && model.hasStarted ? barHeight : 0 }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                if model.isOnAirPlay { airPlayNote }
                if model.trickplay.mode == .full { preview(in: geo.size) }
                pauseOverview(in: geo.size)
                shade
                if shown, model.hasStarted, !model.meta.transportDocked { centerTransport }
                bottomBar(in: geo.size)
                topBar
                if model.trickplay.mode != .full { preview(in: geo.size) }
                prompts
                PartyOverlay(model: model, accent: accent, bottomInset: bottomInset)
                status
                panel(in: geo.size)
                dialogs
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .coordinateSpace(.named(playerSpace))
        .environment(\.colorScheme, .dark)
        .foregroundStyle(.white)
        .tint(accent)
        .animation(.easeInOut(duration: 0.2), value: shown)
        .animation(.easeInOut(duration: 0.2), value: model.panel)
        .ignoresSafeArea()
    }

    private var airPlayNote: some View {
        VStack(spacing: 14 * s) {
            Image(systemName: "airplayvideo").font(.system(size: 56 * s))
            Text(model.strings.label("airPlay")).font(.system(size: 17 * s))
        }
        .opacity(shown ? 0 : 0.7)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
    }

    // MARK: - Controls

    private var shade: some View {
        VStack(spacing: 0) {
            LinearGradient(colors: [.black.opacity(0.5), .clear], startPoint: .top, endPoint: .bottom)
                .frame(height: 110 * s)
            Spacer()
            if model.hasStarted {
                LinearGradient(
                    colors: [.clear, .black.opacity(0.55)], startPoint: .top, endPoint: .bottom)
                    .frame(height: 220 * s)
            }
        }
        .opacity(shown ? 1 : 0)
        .allowsHitTesting(false)
    }

    private var topBar: some View {
        HStack(spacing: 10 * s) {
            roundButton("xmark", model.strings.label("close")) { model.controller?.leave() }
            Spacer()
            if model.hasStarted {
                RoutePicker(model: model, accent: NSColor(accent))
                    .frame(width: 36 * s, height: 36 * s)
                    .playerGlass(Circle())
                    .help("AirPlay")
                if model.meta.canMinimize {
                    roundButton("pip.enter", model.strings.label("minimize")) {
                        model.controller?.minimize()
                    }
                }
            }
        }
        .padding(.horizontal, 24 * s)
        .padding(.top, 20 * s)
        .frame(maxHeight: .infinity, alignment: .top)
        .opacity(shown ? 1 - model.meta.dimming : 0)
        .allowsHitTesting(shown)
    }

    private func roundButton(
        _ symbol: String, _ label: String, action: @escaping () -> Void
    ) -> some View {
        GlyphButton(symbol: symbol, label: label, side: 36 * s, action: action).playerGlass(Circle())
    }

    private var centerTransport: some View {
        HStack(spacing: 22 * s) {
            ForEach(model.transport, id: \.self) { id in
                let side: CGFloat = id == .playPause ? 84 : id == .prev || id == .next ? 52 : 64
                control(id, side: side * s).playerGlass(Circle())
            }
        }
        .opacity(1 - model.meta.dimming)
        .transition(.opacity)
    }

    private func bottomBar(in size: CGSize) -> some View {
        let buttons = model.dock(capacity: max(5, Int((size.width * 0.55) / (38 * s))))
        return VStack(alignment: .leading, spacing: 14 * s) {
            HStack(alignment: .bottom, spacing: 24 * s) {
                header
                Spacer(minLength: 0)
                if !buttons.dock.isEmpty {
                    HStack(spacing: 2 * s) {
                        ForEach(buttons.dock, id: \.self) { id in
                            if id == .more {
                                GlyphButton(
                                    symbol: id.symbol, label: model.label(for: id), side: 36 * s,
                                    menu: { model.moreMenu(buttons.more) }, model: model)
                            } else {
                                control(id, side: 36 * s)
                                if id == .volume { volumeSlider }
                            }
                        }
                    }
                    .padding(4 * s)
                    .playerGlass(Capsule())
                    .fixedSize()
                }
            }
            HStack(spacing: 12 * s) {
                if model.meta.transportDocked {
                    HStack(spacing: 2 * s) {
                        ForEach(model.transport, id: \.self) { control($0, side: 38 * s) }
                    }
                    .padding(4 * s)
                    .playerGlass(Capsule())
                    .fixedSize()
                }
                TimelineBar(model: model, accent: accent, scale: s) { timelineFrame = $0 }
                    .frame(height: 46 * s)
            }
        }
        .padding(.horizontal, 28 * s)
        .padding(.bottom, 24 * s)
        .padding(.top, 12 * s)
        .onGeometryChange(for: CGFloat.self, of: \.size.height) {
            barHeight = $0
            model.controller?.barHeight = $0
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
        .opacity(shown && model.hasStarted ? 1 - model.meta.dimming : 0)
        .allowsHitTesting(shown && model.hasStarted)
    }

    private func control(_ id: PlayerControlId, side: CGFloat) -> some View {
        GlyphButton(
            symbol: model.symbol(for: id), label: model.label(for: id), side: side,
            color: color(for: id), menu: { model.menu(for: id) },
            // A right click or a hold still reaches the menu of a button that
            // has become a switch.
            heldMenu: id == .subtitles ? { model.subtitlesMenu() } : nil, model: model
        ) { model.activate(id) }
    }

    private func color(for id: PlayerControlId) -> Color {
        switch id {
        case .record:
            guard let record = model.meta.record else { return .white }
            return record.timer ? .red : record.series ? .gray : .white
        case .goLive:
            return model.isBehindLive ? .white : .red
        default: return .white
        }
    }

    private var volumeSlider: some View {
        Slider(value: Binding(get: { model.volume }, set: { model.setVolume($0) }), in: 0...1)
            .controlSize(.mini)
            .frame(width: 78 * s)
            .padding(.trailing, 10 * s)
            .accessibilityLabel(model.strings.label("volume"))
    }

    @ViewBuilder private var header: some View {
        VStack(alignment: .leading, spacing: 5 * s) {
            if model.meta.isLive {
                HStack(spacing: 10 * s) {
                    if !model.meta.channelNumber.isEmpty {
                        Text(model.meta.channelNumber)
                            .font(.system(size: 13 * s, weight: .bold))
                            .padding(.horizontal, 8 * s).padding(.vertical, 3 * s)
                            .background(accent.opacity(0.85), in: RoundedRectangle(cornerRadius: 6 * s))
                    }
                    Text(model.meta.title).font(.system(size: 16 * s, weight: .semibold))
                }
                let program = model.meta.program
                HStack(spacing: 8 * s) {
                    if let program, program.hasTimer || program.hasSeriesTimer {
                        RecordingMark(
                            timer: program.hasTimer, series: program.hasSeriesTimer, size: 10 * s)
                    }
                    Text(program?.name ?? model.meta.subtitle)
                        .font(.system(size: 24 * s, weight: .bold))
                }
                metaLine(program?.episodeLine ?? "", size: 13 * s)
            } else {
                RemoteImage(url: model.meta.logoUrl, contentMode: .fit, alignment: .bottomLeading) {
                    Text(model.meta.title).font(.system(size: 26 * s, weight: .bold))
                }
                .frame(maxWidth: 300 * s, maxHeight: 76 * s, alignment: .bottomLeading)
                .fixedSize(horizontal: model.meta.logoUrl.isEmpty, vertical: true)
                if !model.meta.subtitle.isEmpty {
                    Text(model.meta.subtitle).font(.system(size: 15 * s, weight: .medium))
                }
                MetaTimes(model: model, size: 13 * s)
            }
        }
        .lineLimit(1)
        .shadow(color: .black.opacity(0.5), radius: 6)
    }

    // MARK: - Over the picture

    private func pauseOverview(in size: CGSize) -> some View {
        ZStack(alignment: .leading) {
            LinearGradient(
                colors: [.black.opacity(0.85), .black.opacity(0.2)], startPoint: .leading,
                endPoint: .trailing)
            VStack(alignment: .leading, spacing: 12 * s) {
                RemoteImage(url: model.meta.logoUrl, contentMode: .fit, alignment: .leading) {
                    Text(model.meta.title).font(.system(size: 32 * s, weight: .bold))
                }
                .frame(maxWidth: 320 * s, maxHeight: 90 * s, alignment: .leading)
                if !model.meta.subtitle.isEmpty {
                    Text(model.meta.subtitle).font(.system(size: 17 * s, weight: .semibold))
                }
                Text(model.meta.pauseOverview ?? "")
                    .font(.system(size: 15 * s)).lineSpacing(5 * s).lineLimit(8)
                Text(model.strings.paused)
                    .font(.system(size: 13 * s)).foregroundStyle(.white.opacity(0.6))
            }
            .frame(width: min(560 * s, size.width * 0.5), alignment: .leading)
            .padding(.leading, 56 * s)
        }
        .opacity(model.showsPauseOverview && model.meta.pauseOverview != nil ? 1 : 0)
        .animation(.easeInOut(duration: 0.25), value: model.showsPauseOverview)
        .allowsHitTesting(false)
    }

    @ViewBuilder private func preview(in size: CGSize) -> some View {
        let _ = model.scrubVersion
        let store = model.trickplay
        let scrubbed = model.scrub.shownMs
        let hovered = model.hoverFraction.map { Int($0 * Double(model.durationMs)) }
        if shown, !model.meta.isLive, model.duration > 0, let ms = scrubbed ?? hovered {
            let track = timelineFrame
            if store.hasPreview, store.mode == .full {
                // A pointer resting on the timeline doesn't cover the picture.
                if scrubbed != nil, let image = store.tile(atMs: ms, durationMs: model.durationMs) {
                    Image(decorative: image, scale: 1).resizable().scaledToFit()
                        .frame(width: size.width, height: size.height).background(.black)
                        .allowsHitTesting(false)
                }
            } else if store.hasPreview {
                let budget = track.minY - 70 * s
                let tile = store.tileSize(trackWidth: track.width, budget: budget)
                let left = store.tileLeft(
                    fraction: Double(ms) / Double(model.durationMs), trackWidth: track.width,
                    tileWidth: tile.width)
                let travel = store.tileTravel(
                    budget: budget, trackWidth: track.width, tileHeight: tile.height)
                let counts = store.mode == .strip
                    ? TrickplayStore.stripCounts(
                        tileLeft: left, tileWidth: tile.width, trackWidth: track.width) : (0, 0)
                let step = tile.width + TrickplayStore.stripSpacing
                let y = track.minY - 22 * s - travel - tile.height / 2
                ForEach(Array(-counts.0...counts.1), id: \.self) { slot in
                    let at = ms + slot * max(model.meta.skipForwardMs, 1)
                    if let image = store.tile(atMs: at, durationMs: model.durationMs) {
                        Image(decorative: image, scale: 1).resizable()
                            .frame(width: tile.width, height: tile.height)
                            .clipShape(RoundedRectangle(cornerRadius: 8 * s))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8 * s)
                                    .stroke(slot == 0 ? accent : .clear, lineWidth: 2 * s))
                            .overlay(alignment: .bottom) { if slot == 0 { timeTag(at) } }
                            .opacity(slot == 0 ? 1 : 0.6)
                            .position(
                                x: track.minX + left + tile.width / 2 + CGFloat(slot) * step, y: y)
                    }
                }
                .allowsHitTesting(false)
            } else {
                timeTag(ms)
                    .position(
                        x: track.minX + track.width * CGFloat(ms) / CGFloat(max(1, model.durationMs)),
                        y: track.minY - 34 * s)
                    .allowsHitTesting(false)
            }
        }
    }

    private func timeTag(_ ms: Int) -> some View {
        let chapter = model.meta.chapters.last { $0.startMs <= ms }?.title ?? ""
        let time = formatPlaybackTime(Double(ms) / 1000)
        return Text(chapter.isEmpty ? time : "\(time)  \(chapter)")
            .font(.system(size: 12 * s, weight: .semibold).monospacedDigit())
            .lineLimit(1)
            .padding(.horizontal, 8 * s).padding(.vertical, 3 * s)
            .background(.black.opacity(0.7), in: Capsule())
            .padding(.bottom, 6 * s)
    }

    @ViewBuilder private var prompts: some View {
        if let card = model.nextUp {
            NextUpCard(
                card: card, strings: model.strings, unit: card.scale,
                onAction: { model.pressNextUp() }, onClose: { model.dismissNextUp() })
        }
        Group {
            if model.nextUp == nil, let skip = model.skip {
                SkipButton(model: model, skip: skip, accent: accent).transition(.opacity)
            }
        }
        // Always clear of the dock. Moving the pointer here brings the controls
        // up, and the button mustn't jump away then.
        .padding(.trailing, 45).padding(.bottom, 140 * s)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
        .animation(.easeInOut(duration: 0.2), value: model.skip == nil)
    }

    @ViewBuilder private var status: some View {
        if model.isWaiting || model.reconnecting != nil {
            VStack(spacing: 12 * s) {
                ProgressView().controlSize(.large)
                if let label = model.reconnecting { Text(label).font(.system(size: 15 * s, weight: .medium)) }
            }
            .padding(22 * s)
            .background(.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 18 * s))
            .allowsHitTesting(false)
        }
        if model.isSubtitleLoading {
            pill { ProgressView().controlSize(.small); Text(model.strings.fetchingSubtitles) }
                .padding(.leading, 28 * s).padding(.bottom, bottomInset + 24 * s)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        }
        if model.isSpeedHeld {
            pill { Image(systemName: "forward.fill"); Text("2x") }
                .padding(.top, 60 * s).frame(maxHeight: .infinity, alignment: .top)
        }
        if model.showsStats, let stats = model.meta.stats {
            PlaybackStatsOverlay(
                player: model.player, info: { model.meta.stats ?? stats }, strings: model.strings,
                scale: s)
                .padding(.leading, 24 * s).padding(.top, 64 * s)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .allowsHitTesting(false)
        }
    }

    private func pill(@ViewBuilder _ content: () -> some View) -> some View {
        HStack(spacing: 8 * s, content: content)
            .font(.system(size: 13 * s, weight: .medium))
            .padding(.horizontal, 14 * s).padding(.vertical, 8 * s)
            .background(.black.opacity(0.6), in: Capsule())
            .allowsHitTesting(false)
    }

    // MARK: - Panels and dialogs

    @ViewBuilder private func panel(in size: CGSize) -> some View {
        if let open = model.panel {
            MacPlayerPanel(model: model, panel: open, accent: accent)
                .playerGlass(RoundedRectangle(cornerRadius: 22 * s), tint: 0.6)
                .padding(.trailing, 28 * s)
                .padding(.top, 60 * s)
                .padding(.bottom, max(bottomInset, 28 * s))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .transition(.opacity)
        }
    }

    @ViewBuilder private var dialogs: some View {
        if let message = model.message {
            dialog(title: message.title, text: message.text) {
                if let close = message.closeLabel {
                    DialogButton(title: close, accent: nil) { model.closeMessage(act: false) }
                } else {
                    ProgressView().controlSize(.small)
                }
                if let action = message.actionLabel, !action.isEmpty {
                    DialogButton(title: action, accent: accent) { model.closeMessage(act: true) }
                }
            }
        } else if model.isAskingStillWatching {
            let strings = model.strings
            dialog(title: strings.stillWatchingTitle, text: strings.stillWatchingBody) {
                DialogButton(title: strings.stillWatchingStop, accent: nil) {
                    model.answerStillWatching(false)
                }
                DialogButton(title: strings.stillWatchingContinue, accent: accent) {
                    model.answerStillWatching(true)
                }
            }
        }
    }

    private func dialog(
        title: String, text: String, @ViewBuilder buttons: () -> some View
    ) -> some View {
        ZStack {
            Color.black.opacity(0.5).contentShape(Rectangle()).onTapGesture {}
            VStack(spacing: 14 * s) {
                Text(title).font(.system(size: 19 * s, weight: .semibold))
                if !text.isEmpty {
                    Text(text).font(.system(size: 14 * s)).foregroundStyle(.white.opacity(0.75))
                }
                HStack(spacing: 12 * s, content: buttons).padding(.top, 6 * s)
            }
            .multilineTextAlignment(.center)
            .padding(28 * s)
            .frame(width: 400 * s)
            .playerGlass(RoundedRectangle(cornerRadius: 24 * s), tint: 0.6)
        }
    }
}

// MARK: - Pieces

private struct DialogButton: View {
    let title: String
    let accent: Color?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title).font(.system(size: 14, weight: .semibold))
                .padding(.horizontal, 18).padding(.vertical, 8)
                .background(accent ?? .white.opacity(0.16), in: Capsule())
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

/// A symbol with a highlight under the pointer. One with a menu opens it above
/// itself.
struct GlyphButton: View {
    let symbol: String
    let label: String
    let side: CGFloat
    var color = Color.white
    var menu: (() -> NSMenu?)?
    var heldMenu: (() -> NSMenu)?
    var model: MacPlayerModel?
    var action: () -> Void = {}

    @State private var isHovered = false
    @State private var frame = CGRect.zero

    var body: some View {
        Button {
            if let menu = menu?() { pop(menu) } else { action() }
        } label: {
            Image(systemName: symbol)
                .font(.system(size: side * 0.42, weight: .medium))
                .foregroundStyle(color)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: side, height: side)
                .background(Circle().fill(.white.opacity(isHovered ? 0.2 : 0)))
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .onGeometryChange(for: CGRect.self) { $0.frame(in: .named(playerSpace)) } action: { frame = $0 }
        .highPriorityGesture(
            LongPressGesture(minimumDuration: 0.5).onEnded { _ in
                if let heldMenu { pop(heldMenu()) }
            }, including: heldMenu == nil ? .subviews : .all)
        .overlay { if let heldMenu { RightClick { pop(heldMenu()) } } }
        .help(label)
        .accessibilityLabel(label)
    }

    private func pop(_ menu: NSMenu) { model?.controller?.popUp(menu, above: frame) }
}

/// SwiftUI has no right click of its own short of a context menu.
private struct RightClick: NSViewRepresentable {
    let action: () -> Void

    final class Catcher: NSView {
        var action: () -> Void = {}
        override func rightMouseDown(with event: NSEvent) { action() }
        override func hitTest(_ point: NSPoint) -> NSView? {
            NSApp.currentEvent?.type == .rightMouseDown ? super.hitTest(point) : nil
        }
    }

    func makeNSView(context: Context) -> Catcher { Catcher() }
    func updateNSView(_ view: Catcher, context: Context) { view.action = action }
}

private struct RoutePicker: NSViewRepresentable {
    let model: MacPlayerModel
    let accent: NSColor

    func makeNSView(context: Context) -> AVRoutePickerView {
        let view = model.isOnEngine ? PrismaticAirPlay.picker : AVRoutePickerView()
        view.isRoutePickerButtonBordered = false
        view.setRoutePickerButtonColor(.white, for: .normal)
        return view
    }

    func updateNSView(_ view: AVRoutePickerView, context: Context) {
        view.setRoutePickerButtonColor(accent, for: .active)
        _ = model.hasStarted
        if !model.isOnEngine {
            view.player = AetherPlayerWrapper.sharedEngine()?.currentAVPlayer
        }
    }
}

struct RecordingMark: View {
    let timer: Bool
    let series: Bool
    let size: CGFloat

    var body: some View {
        Image(systemName: series ? "smallcircle.filled.circle" : "circle.fill")
            .font(.system(size: size))
            .foregroundStyle(timer ? .red : .gray)
    }
}

/// An image off the server, over the app's own session so its certificates and
/// headers apply.
struct RemoteImage<Placeholder: View>: View {
    let url: String
    var contentMode = ContentMode.fill
    var alignment = Alignment.center
    @ViewBuilder let placeholder: Placeholder
    @State private var loaded: (url: String, image: CGImage)?

    var body: some View {
        Group {
            if let loaded, loaded.url == url {
                Image(decorative: loaded.image, scale: 1).resizable()
                    .aspectRatio(contentMode: contentMode)
            } else {
                placeholder
            }
        }
        .task(id: url) {
            guard !url.isEmpty, loaded?.url != url else { return }
            let image = await withCheckedContinuation { done in
                loadPlayerImage(url) { done.resume(returning: $0) }
            }
            // A row that moved on to another image can't take this one.
            if let image, !Task.isCancelled { loaded = (url, image) }
        }
    }
}

private struct TimelineBar: View {
    let model: MacPlayerModel
    let accent: Color
    let scale: CGFloat
    let onFrame: (CGRect) -> Void

    @State private var isHovered = false
    @State private var isDragging = false

    var body: some View {
        let (progress, left, right) = reading
        HStack(spacing: 12 * scale) {
            time(left)
            GeometryReader { geo in
                let width = geo.size.width
                let height = (isHovered || isDragging ? 10 : 7) * scale
                ZStack(alignment: .leading) {
                    Capsule().fill(.white.opacity(0.25)).frame(height: height)
                    if !model.meta.isLive, model.duration > 0 {
                        Capsule().fill(.white.opacity(0.22))
                            .frame(
                                width: width * min(1, model.player.bufferedPosition / model.duration),
                                height: height)
                    }
                    Capsule()
                        .fill(model.theme.rangeProgress.map(Color.init(argb:)) ?? accent)
                        .frame(width: width * progress, height: height)
                    marks(width: width, height: height)
                    if canScrub {
                        Circle().fill(.white).shadow(radius: 2)
                            .frame(width: 16 * scale, height: 16 * scale)
                            .offset(x: width * progress - 8 * scale)
                            .opacity(isHovered || isDragging ? 1 : 0)
                    }
                }
                .frame(maxHeight: .infinity)
                .contentShape(Rectangle())
                .onContinuousHover { phase in
                    guard canScrub, case .active(let point) = phase else {
                        isHovered = false
                        model.hoverFraction = nil
                        return
                    }
                    isHovered = true
                    model.hoverFraction = isDragging ? nil : min(1, max(0, point.x / width))
                }
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged {
                            isDragging = true
                            model.hoverFraction = nil
                            model.scrub(to: $0.location.x / width)
                        }
                        .onEnded { _ in
                            isDragging = false
                            model.scrub.commit()
                        })
                .onGeometryChange(for: CGRect.self) { $0.frame(in: .named(playerSpace)) } action: {
                    onFrame($0)
                }
            }
            time(right)
        }
        .padding(.horizontal, 18 * scale)
        .playerGlass(Capsule())
        .animation(.easeOut(duration: 0.12), value: isHovered)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(left)
        .accessibilityValue(right)
        .accessibilityAdjustableAction { direction in
            let forward = direction == .increment
            model.step(byMs: forward ? model.meta.skipForwardMs : -model.meta.skipBackMs)
        }
    }

    private var canScrub: Bool { model.meta.isLive ? model.rewind != nil : model.duration > 0 }

    @ViewBuilder private func time(_ text: String) -> some View {
        if !text.isEmpty {
            Text(text).font(.system(size: 13 * scale, weight: .medium).monospacedDigit()).fixedSize()
        }
    }

    @ViewBuilder private func marks(width: CGFloat, height: CGFloat) -> some View {
        if model.meta.showsChapterMarks, model.durationMs > 0 {
            ForEach(model.meta.chapters.filter { $0.startMs > 0 }, id: \.startMs) { chapter in
                Rectangle().fill(.black.opacity(0.65)).frame(width: 2 * scale, height: height)
                    .offset(x: width * CGFloat(chapter.startMs) / CGFloat(model.durationMs))
            }
        }
    }

    /// Live has no runtime to lay out, so the rewind window or the program's
    /// bounds take the ends of the timeline.
    private var reading: (progress: CGFloat, left: String, right: String) {
        let position = model.shownPosition
        let clock = model.slots.clock
        guard model.meta.isLive else {
            let part = model.duration > 0 ? position / model.duration : 0
            return (
                clamp(part), model.text(for: model.slots.belowLeft),
                model.text(for: model.slots.belowRight)
            )
        }
        if let range = model.rewind {
            let behind = max(0, range.upperBound - position)
            let live = behind <= AetherPlayerWrapper.liveEdgeSlackSeconds
            return (
                clamp((position - range.lowerBound) / (range.upperBound - range.lowerBound)),
                clock.string(from: model.now.addingTimeInterval(-behind)),
                live ? model.strings.label("live") : "-" + formatPlaybackTime(behind)
            )
        }
        if let program = model.meta.program, program.endMs > program.startMs {
            let start = Date(timeIntervalSince1970: Double(program.startMs) / 1000)
            let end = Date(timeIntervalSince1970: Double(program.endMs) / 1000)
            return (
                clamp(model.now.timeIntervalSince(start) / end.timeIntervalSince(start)),
                clock.string(from: start), clock.string(from: end)
            )
        }
        return (1, clock.string(from: model.now), model.strings.label("live"))
    }

    private func clamp(_ value: Double) -> CGFloat { CGFloat(min(1, max(0, value))) }
}

@ViewBuilder private func metaLine(_ text: String, size: CGFloat) -> some View {
    if !text.isEmpty {
        Text(text).font(.system(size: size).monospacedDigit()).foregroundStyle(.white.opacity(0.75))
    }
}

/// On its own, so the clock doesn't redraw the rest of the player.
private struct MetaTimes: View {
    let model: MacPlayerModel
    let size: CGFloat

    var body: some View {
        let _ = model.now
        metaLine(dotted(model.slots.besideTitle.map(model.text(for:)), gap: "  "), size: size)
    }
}

private struct SkipButton: View {
    let model: MacPlayerModel
    let skip: MacPlayerModel.Skip
    let accent: Color

    var body: some View {
        let total = skip.endMs - skip.startMs
        let positionMs = Int(model.position * 1000)
        let left = min(max(0, (skip.endMs - positionMs) / 1000), max(0, total / 1000))
        let parts = countdownParts(skip.countdownStyle)
        let showsTimer = total > 0 && parts.timer
        let showsRing = total > 0 && parts.ring
        let numberInRing = showsTimer && showsRing && left < 60
        Button { model.pressSkip() } label: {
            HStack(spacing: 0) {
                Image(systemName: "forward.end.fill")
                    .font(.system(size: 17, weight: .semibold)).foregroundStyle(accent)
                Text(skip.label).font(.system(size: 15, weight: .semibold)).padding(.leading, 9)
                if showsTimer, !numberInRing {
                    Text(model.strings.endsIn(formatCountdown(left)))
                        .font(.system(size: 14, weight: .semibold).monospacedDigit())
                        .foregroundStyle(.white.opacity(0.5)).padding(.leading, 8)
                }
                if showsRing {
                    ZStack {
                        Circle().stroke(.white.opacity(0.16), lineWidth: 3)
                        Circle()
                            .trim(from: 0, to: 1 - Double(positionMs - skip.startMs) / Double(total))
                            .stroke(accent, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                            .rotationEffect(.degrees(-90))
                        if numberInRing {
                            Text("\(left)").font(.system(size: 14, weight: .bold).monospacedDigit())
                        } else {
                            Image(systemName: "forward.end.fill").font(.system(size: 12))
                        }
                    }
                    .frame(width: 36, height: 36).padding(.leading, 13)
                }
            }
            .padding(.vertical, 10).padding(.leading, 20).padding(.trailing, 16)
            .background(.ultraThinMaterial, in: Capsule())
            .background(.black.opacity(0.4), in: Capsule())
            .overlay(Capsule().strokeBorder(accent, lineWidth: 2))
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(skip.label)
    }
}

/// What a party puts over the video. It never takes a click.
private struct PartyOverlay: View {
    let model: MacPlayerModel
    let accent: Color
    let bottomInset: CGFloat

    var body: some View {
        ZStack {
            VStack(spacing: 6) {
                ForEach(model.toasts) { toast in
                    HStack(spacing: 8) {
                        if let icon = toast.icon {
                            Image(systemName: watchPartyToastSymbol(icon)).foregroundStyle(accent)
                                .frame(width: 22, height: 22)
                                .background(accent.opacity(0.25), in: Circle())
                        }
                        Text(toast.text).font(.system(size: 13, weight: .medium))
                    }
                    .padding(.horizontal, 12).padding(.vertical, 7)
                    .background(Color(white: 0.1).opacity(0.9), in: Capsule())
                    .transition(.opacity)
                }
            }
            .padding(.top, 64)
            .frame(maxHeight: .infinity, alignment: .top)

            VStack(alignment: .leading, spacing: 5) {
                ForEach(model.chat) { line in
                    // Without a name it's a notice, such as who joined.
                    (line.name.isEmpty
                        ? Text(line.text).foregroundStyle(.white.opacity(0.7))
                        : Text("\(Text(line.name).bold().foregroundStyle(accent))  \(line.text)"))
                    .font(.system(size: 13)).lineLimit(3)
                    .padding(.horizontal, 10).padding(.vertical, 6)
                    .background(.black.opacity(0.7), in: RoundedRectangle(cornerRadius: 9))
                    .transition(.opacity)
                }
            }
            .frame(maxWidth: 380, alignment: .leading)
            .padding(.leading, 45).padding(.bottom, 30 + bottomInset)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)

            ForEach(model.reactions) { RisingReaction(line: $0) }
                .padding(.trailing, 70).padding(.bottom, 60 + bottomInset)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)

            if let party = model.party { waiting(party) }
        }
        .animation(.easeInOut(duration: 0.3), value: model.toasts.map(\.id))
        .animation(.easeInOut(duration: 0.3), value: model.chat.map(\.id))
        .allowsHitTesting(false)
    }

    @ViewBuilder private func waiting(_ party: WatchPartyState) -> some View {
        let _ = model.now
        let left = party.countdownTo?.timeIntervalSinceNow ?? 0
        if left > 0 {
            VStack(spacing: 0) {
                Text("\(min(3, max(1, Int(left.rounded(.up)))))").font(.system(size: 110, weight: .heavy))
                Text(party.string("startingTogether", "Starting together"))
                    .font(.system(size: 17, weight: .medium))
            }
            .shadow(color: .black.opacity(0.6), radius: 12)
        } else if party.countdownTo == nil, let title = party.waitingTitle {
            VStack(spacing: 8) {
                HStack(spacing: 7) {
                    ForEach(Array(party.waitingFaces.enumerated()), id: \.offset) { _, face in
                        Avatar(initial: face.initial, side: 36, accent: accent)
                            .opacity(face.ready ? 1 : 0.4)
                    }
                }
                Text(title).font(.system(size: 17, weight: .semibold)).padding(.top, 6)
                if let detail = party.waitingDetail {
                    Text(detail).font(.system(size: 13)).foregroundStyle(.white.opacity(0.7))
                }
            }
            .padding(24)
            .background(Color(white: 0.06).opacity(0.9), in: RoundedRectangle(cornerRadius: 14))
        }
    }
}

struct Avatar: View {
    let initial: String
    let side: CGFloat
    let accent: Color

    var body: some View {
        Text(initial).font(.system(size: side * 0.45, weight: .semibold))
            .frame(width: side, height: side).background(accent, in: Circle())
    }
}

private struct RisingReaction: View {
    let line: MacPlayerModel.Line
    @State private var start = Date()

    var body: some View {
        TimelineView(.animation) { context in
            let t = min(1, context.date.timeIntervalSince(start) / 2.4)
            VStack(spacing: 1) {
                if let image = WatchPartyGlyphs.images[line.kind] {
                    Image(decorative: image, scale: 1).resizable().frame(width: 36, height: 36)
                }
                Text(line.name).font(.system(size: 10, weight: .medium)).shadow(radius: 2)
            }
            .offset(x: -line.drift + sin(t * .pi * 2) * 8, y: -200 * t)
            .opacity(1 - t)
        }
    }
}
