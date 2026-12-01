import Foundation

/// The fonts bundled with the app that libass draws subtitles with. Apple
/// platforms have no fontconfig, and libass can't open some of the fonts Core
/// Text falls back to, PingFang for Chinese among them.
enum SubtitleFontLocator {
    /// libass only falls back within a single family, so every bundled script
    /// font also answers to this name and the first one that has a character
    /// draws it.
    static let fallbackFamily = "Moonfin Subtitle Fallback"

    static func bundledFontsDirectory() -> String? {
        var candidates: [String] = []
        if let frameworksPath = Bundle.main.privateFrameworksPath {
            candidates.append("\(frameworksPath)/App.framework/flutter_assets/assets/fonts")
            candidates.append(
                "\(frameworksPath)/App.framework/Resources/flutter_assets/assets/fonts")
        }
        if let resourcePath = Bundle.main.resourcePath {
            candidates.append("\(resourcePath)/flutter_assets/assets/fonts")
        }
        return candidates.first {
            FileManager.default.fileExists(atPath: "\($0)/NotoSans-Regular.ttf")
        }
    }

    /// Every bundled font, the script fonts first under `fallbackFamily`.
    /// Noto Sans leads so Latin keeps its look, and the CJK font comes last
    /// so a script's own font wins for characters both of them have.
    static func bundledFonts() -> [(filename: String, data: Data)] {
        guard let directory = bundledFontsDirectory() else { return [] }
        let fonts = URL(fileURLWithPath: directory)
        func files(in folder: URL) -> [URL] {
            let all = (try? FileManager.default.contentsOfDirectory(
                at: folder, includingPropertiesForKeys: nil)) ?? []
            return all.filter { ["ttf", "otf"].contains($0.pathExtension.lowercased()) }
                .sorted { $0.lastPathComponent < $1.lastPathComponent }
        }
        let scripts = fonts.deletingLastPathComponent().appendingPathComponent("subtitle_fonts")
        let fallbacks = [fonts.appendingPathComponent("NotoSans-Regular.ttf")]
            + files(in: scripts)
            + [fonts.appendingPathComponent("NotoSansCJK-Regular.otf")]
        let fallbackNames = Set(fallbacks.map(\.lastPathComponent))
        let others = files(in: fonts).filter { !fallbackNames.contains($0.lastPathComponent) }
        func load(_ url: URL) -> Data? { try? Data(contentsOf: url, options: .mappedIfSafe) }
        return fallbacks.compactMap { url in
            load(url).map { (url.lastPathComponent, addingFamily(fallbackFamily, to: $0)) }
        } + others.compactMap { url in load(url).map { (url.lastPathComponent, $0) } }
    }

    /// Returns `font` with one more Windows family name, its name table copied
    /// to the end of the file with the new record added. The font keeps its own
    /// names, so a style asking for it by name still finds it. A font it can't
    /// parse comes back unchanged.
    private static func addingFamily(_ family: String, to font: Data) -> Data {
        func read(_ offset: Int, _ size: Int) -> Int {
            (0..<size).reduce(0) { $0 << 8 | Int(font[offset + $1]) }
        }
        guard font.count >= 12 else { return font }
        let tables = read(4, 2)
        guard 12 + tables * 16 <= font.count,
            let entry = (0..<tables).map({ 12 + $0 * 16 })
                .first(where: { font[$0..<$0 + 4] == Data("name".utf8) })
        else { return font }
        let table = read(entry + 8, 4)
        let length = read(entry + 12, 4)
        guard table + 6 <= font.count, table + length <= font.count, read(table, 2) == 0
        else { return font }
        let count = read(table + 2, 2)
        let strings = table + read(table + 4, 2)
        guard table + 6 + count * 12 <= strings, strings <= table + length,
            let name = family.data(using: .utf16BigEndian),
            table + length - strings + name.count <= 0xFFFF
        else { return font }

        var bytes: [UInt8] = []
        func write(_ values: Int...) {
            for value in values { bytes += [UInt8(value >> 8 & 0xFF), UInt8(value & 0xFF)] }
        }
        write(0, count + 1, 6 + (count + 1) * 12)
        bytes += font[(table + 6)..<(table + 6 + count * 12)]
        // German, so FreeType keeps reporting the font's English name as its own.
        write(3, 1, 0x0407, 1, name.count, table + length - strings)
        bytes += font[strings..<(table + length)]
        bytes += name

        var patched = font
        patched.append(contentsOf: [UInt8](repeating: 0, count: (4 - patched.count % 4) % 4))
        let offset = patched.count
        patched.append(contentsOf: bytes)
        let location = [offset, bytes.count].flatMap { value in
            stride(from: 24, through: 0, by: -8).map { UInt8(value >> $0 & 0xFF) }
        }
        patched.replaceSubrange((entry + 8)..<(entry + 16), with: location)
        return patched
    }
}
