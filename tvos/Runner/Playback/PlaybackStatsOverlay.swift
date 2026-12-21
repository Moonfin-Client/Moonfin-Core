import SwiftUI

/// What the playback stats need from Dart. The engine has the rest. Nil where
/// the stats aren't offered.
struct PlaybackStatsInfo {
    /// The stream's bitrate as the server reports it.
    let serverBitrate: Int?

    init?(_ raw: Any?) {
        guard let args = raw as? [String: Any] else { return nil }
        serverBitrate = (args["serverBitrate"] as? NSNumber)?.intValue
    }
}

/// Live network and buffer numbers over the video with rolling graphs, the
/// same rows the Flutter player shows.
struct PlaybackStatsOverlay: View {
    let player: any NativePlayerSession
    let info: () -> PlaybackStatsInfo
    let strings: PromptStrings
    /// The player on a television and on a phone draws on a doubled canvas.
    var scale: CGFloat = 1

    private static let historyLength = 60
    @State private var activity: [Double] = []
    @State private var buffer: [Double] = []

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 12 * scale, verticalSpacing: 2 * scale) {
            if let bps = activity.last {
                row("statsNetwork", Self.bitrate(Int(bps))) {
                    graph(activity, color: .orange, bars: true)
                }
            }
            row("statsBuffer", String(format: "%.1f s", buffer.last ?? 0)) {
                graph(buffer, color: .green, bars: false)
            }
            if let bitrate = info().serverBitrate {
                row("bitrate", Self.bitrate(bitrate)) { EmptyView() }
            }
            row("statsRebuffers", "\(player.rebufferCount)") { EmptyView() }
        }
        .font(.system(size: 12 * scale).monospacedDigit())
        .foregroundStyle(.white)
        .padding(8 * scale)
        .background(.black.opacity(0.7), in: RoundedRectangle(cornerRadius: 8 * scale))
        .fixedSize()
        .task {
            while !Task.isCancelled {
                sample()
                try? await Task.sleep(for: .seconds(1))
            }
        }
    }

    private func row(
        _ label: String, _ value: String, @ViewBuilder graph: () -> some View
    ) -> some View {
        GridRow {
            Text(strings.label(label))
            // A fixed width, so the graphs don't shift as the numbers change.
            Text(value).frame(width: 84 * scale, alignment: .leading)
            graph()
        }
    }

    private func graph(_ values: [Double], color: Color, bars: Bool) -> some View {
        Canvas { context, size in
            context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(.white.opacity(0.13)))
            guard let top = values.max(), top > 0 else { return }
            let step = size.width / CGFloat(Self.historyLength - 1)
            // The newest reading sits at the right edge, like a scrolling chart.
            let start = Self.historyLength - values.count
            let points = values.enumerated().map { index, value in
                CGPoint(
                    x: CGFloat(start + index) * step, y: size.height * (1 - CGFloat(value / top)))
            }
            if bars {
                for point in points {
                    let bar = CGRect(
                        x: point.x - step / 2, y: point.y, width: step, height: size.height - point.y)
                    context.fill(Path(bar), with: .color(color))
                }
                return
            }
            var line = Path()
            line.addLines(points)
            context.stroke(line, with: .color(color), lineWidth: 1.5 * scale)
        }
        .frame(width: 80 * scale, height: 16 * scale)
    }

    private func sample() {
        if let bps = player.networkActivityBps { push(Double(bps), to: &activity) }
        push(max(0, player.bufferedPosition - player.currentTime), to: &buffer)
    }

    private func push(_ value: Double, to history: inout [Double]) {
        history.append(value)
        if history.count > Self.historyLength { history.removeFirst() }
    }

    private static func bitrate(_ bps: Int) -> String {
        if bps >= 1_000_000 { return String(format: "%.1f Mbps", Double(bps) / 1_000_000) }
        return bps >= 1000 ? "\(Int((Double(bps) / 1000).rounded())) Kbps" : "\(bps) bps"
    }
}
