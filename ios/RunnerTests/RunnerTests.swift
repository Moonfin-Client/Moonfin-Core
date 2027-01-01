import AVFoundation
import MediaPlayer
import UIKit
import QuartzCore
import XCTest
@testable import Runner

private func cue(_ text: String, start: Double = 1, end: Double = 3,
                 alignment: Int? = nil, position: CGPoint? = nil) -> SubtitleEvent {
    SubtitleEvent(startTime: start, endTime: end, text: text,
        bitmap: nil, bitmapWidth: 0, bitmapHeight: 0, alignment: alignment, position: position)
}

private func assertReloadEventOrder(_ restoresBeforeReady: Bool,
    readiness: (Bool) -> Bool, restoration: (Bool, Bool) -> Bool) {
    if restoresBeforeReady {
        XCTAssertFalse(restoration(true, false))
        XCTAssertTrue(readiness(true))
    } else {
        XCTAssertFalse(readiness(false))
        XCTAssertTrue(restoration(true, true))
    }
}

@MainActor
private extension SubtitleOverlay {
    var caption: UILabel { subviews.compactMap { $0 as? UILabel }.last! }
    var outline: UILabel { subviews.compactMap { $0 as? UILabel }.first! }
    var groups: [SubtitleOverlay] { subviews.compactMap { $0 as? SubtitleOverlay } }
    var images: [UIImageView] {
        subviews.compactMap { $0 as? UIImageView }.filter { !$0.isHidden && $0.image != nil }
    }
    func show(_ events: [SubtitleEvent], at time: Double = 2) {
        setEvents(events)
        update(currentTime: time)
    }
    func style(fontSize: Double? = nil, offset: Double? = nil) {
        applyStyle(textColor: nil, backgroundColor: nil, strokeColor: nil,
                   fontSize: fontSize, fontWeight: nil, verticalOffset: offset)
    }
    func look(strokeColor: Int? = nil, fontWeight: Int? = nil, strokeScale: Double? = nil,
              shadowColor: Int? = nil, fontPath: String? = nil, boldFontPath: String? = nil) {
        applyStyle(textColor: nil, backgroundColor: nil, strokeColor: strokeColor,
                   fontSize: nil, fontWeight: fontWeight, verticalOffset: nil,
                   strokeScale: strokeScale, shadowColor: shadowColor, shadowOffset: 0.08,
                   shadowBlur: 0.05, fontPath: fontPath, boldFontPath: boldFontPath)
    }
}

@MainActor
private final class OverlayPair {
    let primary = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 800, height: 400))
    let secondary = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 800, height: 400))
    init(stacking: Bool = true) {
        primary.secondaryForStacking = secondary
        secondary.primaryForStacking = primary
        secondary.stackingEnabled = stacking
    }
    func tick(_ time: Double) {
        primary.update(currentTime: time)
        secondary.update(currentTime: time)
    }
    func layout() {
        primary.layoutIfNeeded()
        secondary.layoutIfNeeded()
    }
    func picture(_ rect: CGRect) {
        for overlay in [primary, secondary] {
            overlay.videoRectProvider = { rect }
            overlay.refreshVideoGeometry()
        }
        layout()
    }
}

final class RunnerTests: XCTestCase {
    @MainActor
    private func image() -> CGImage {
        UIGraphicsImageRenderer(size: CGSize(width: 100, height: 40)).image { context in
            UIColor.white.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 100, height: 40))
        }.cgImage!
    }

    @MainActor
    func testAlignmentOnlyTextUsesTheSameTopAndBottomMarginInEveryColumn() {
        for alignment in 1...9 {
            let f = OverlayPair(stacking: false)
            f.primary.show([cue("Primary", alignment: alignment)])
            let original = f.primary.caption.frame
            for offset in [0.0, 0.36, 0.0] {
                f.primary.style(offset: offset)
                f.layout()
                let frame = f.primary.caption.frame
                let row = (alignment - 1) / 3
                let edge = row == 0 ? frame.maxY : row == 1 ? frame.midY : frame.minY
                let expected = row == 0 ? 400 * (1 - offset) : row == 1 ? 200 : 400 * offset
                XCTAssertEqual(edge, CGFloat(expected), accuracy: 0.1)
                XCTAssertEqual(frame.minX, original.minX, accuracy: 0.1)
            }
        }
    }

    @MainActor
    func testPositionedPrimaryStacksByScreenRegionAndResetsOnPrimaryOff() {
        for (alignment, position) in [(2, CGPoint(x: 0.5, y: 0.1)), (8, CGPoint(x: 0.5, y: 0.9)),
            (2, CGPoint(x: 0.5, y: 0.5)), (7, CGPoint(x: 0.1, y: 0.1)), (9, CGPoint(x: 0.9, y: 0.1))] {
            let f = OverlayPair()
            f.secondary.secondaryVerticalAdjustment = 0.04
            f.primary.show([cue("Primary", alignment: alignment, position: position)])
            f.secondary.show([cue("Secondary", end: 8)])
            let main = f.primary.caption.frame
            var stacked = f.secondary.caption.frame
            XCTAssertTrue(position.y < 1.0 / 3 ? stacked.minY > main.maxY : stacked.maxY < main.minY)
            if position.y == 0.5 {
                XCTAssertEqual((stacked.maxY + main.minY) / 2, 200, accuracy: 0.1)
            }
            func alignmentOfSecondary() -> NSTextAlignment? {
                (f.secondary.caption.attributedText?.attribute(.paragraphStyle, at: 0,
                    effectiveRange: nil) as? NSParagraphStyle)?.alignment
            }
            let expected: NSTextAlignment = alignment == 7 ? .left : alignment == 9 ? .right : .center
            XCTAssertEqual(alignmentOfSecondary(), expected)
            f.secondary.show([cue("One\nTwo\nThree", end: 8)])
            XCTAssertEqual(f.primary.caption.frame, main)
            let expanded = f.secondary.caption.frame
            XCTAssertEqual(position.y < 1.0 / 3 ? expanded.minY : expanded.maxY,
                           position.y < 1.0 / 3 ? stacked.minY : stacked.maxY, accuracy: 0.1)
            stacked = expanded
            f.tick(4)
            XCTAssertEqual(f.secondary.caption.frame, stacked)
            XCTAssertEqual(alignmentOfSecondary(), expected)
            f.primary.clear()
            XCTAssertEqual(f.secondary.caption.frame.maxY, 400, accuracy: 0.1)
            XCTAssertEqual(alignmentOfSecondary(), .center)
            XCTAssertEqual(f.secondary.activeText, "One\nTwo\nThree")
        }
    }

    @MainActor
    func testGapRemeasuresFontSpacingGeometryAndControlsWithoutRedrawingPrimary() {
        for change in ["font", "spacing", "geometry", "offset"] {
            let f = OverlayPair()
            let letterbox = CGRect(x: 0, y: 50, width: 800, height: 300)
            f.picture(letterbox)
            var event = cue("First line\nSecond line", alignment: change == "spacing" ? 5 : 2,
                            position: change == "geometry" ? CGPoint(x: 0.5, y: 0.85) : nil)
            event.styledRuns = [SubtitleStyledRun(text: event.text!, isBold: true, isItalic: true,
                                                isUnderlined: false, isStruckThrough: false)]
            f.primary.show([event])
            f.secondary.show([cue("Secondary", end: 8)])
            let original = f.secondary.caption.frame
            f.tick(4)
            switch change {
            case "font":
                f.primary.style(fontSize: 48)
                f.secondary.applySecondaryStyle(from: f.primary, fontSize: 24, textColor: nil)
                XCTAssertLessThan(f.secondary.caption.frame.maxY, original.maxY)
            case "spacing":
                f.secondary.secondaryVerticalAdjustment = 0.04
                f.layout()
                XCTAssertEqual(f.secondary.caption.frame.maxY, original.maxY - 8, accuracy: 0.1)
            case "geometry":
                f.picture(CGRect(x: 0, y: 0, width: 800, height: 400))
                XCTAssertGreaterThan(f.secondary.caption.frame.midY, original.midY)
            default:
                f.primary.style(offset: 0.12)
                f.secondary.applySecondaryStyle(from: f.primary, fontSize: nil, textColor: nil)
                f.layout()
                XCTAssertEqual(f.secondary.caption.frame.minY, original.minY - 36, accuracy: 0.1)
                for (position, lift) in [(70, 100.0), (93, 36.0), (70, 100.0)] {
                    f.primary.setSubtitlePosition(basePosition: position)
                    f.secondary.setSubtitlePosition(basePosition: position)
                    f.layout()
                    XCTAssertEqual(f.secondary.caption.frame.minY, original.minY - lift, accuracy: 0.1)
                }
            }
            let gap = f.secondary.caption.frame
            XCTAssertTrue(f.primary.caption.isHidden, change)
            XCTAssertEqual(f.primary.activeText, "", change)
            f.tick(2)
            XCTAssertEqual(f.secondary.caption.frame, gap, change)
            if change == "geometry" {
                XCTAssertEqual(f.primary.caption.text, event.text)
                f.tick(4)
                f.picture(letterbox)
                XCTAssertEqual(f.secondary.caption.frame, original)
            }
            if change == "offset" {
                f.primary.clear()
                for (position, bottom) in [(93, 364.0), (70, 300.0), (93, 364.0)] {
                    f.secondary.setSubtitlePosition(basePosition: position)
                    f.layout()
                    XCTAssertEqual(f.secondary.caption.frame.maxY, bottom, accuracy: 0.1)
                }
            }
        }
    }

    @MainActor
    func testSeekResetsPlacementWithoutDiscardingQueuedCues() {
        let f = OverlayPair()
        f.primary.setEvents([cue("Top left", alignment: 7), cue("Later", start: 10, end: 12)])
        f.secondary.setEvents([cue("Secondary", start: 0, end: 15)])
        for target in [6.0, 0.5] {
            f.tick(2)
            let previous = f.secondary.caption.frame
            f.primary.resetPlacement()
            f.tick(target)
            XCTAssertEqual(f.primary.activeText, "")
            XCTAssertEqual(f.secondary.activeText, "Secondary")
            XCTAssertGreaterThan(f.secondary.caption.frame.minY, 200)
            f.primary.resetPlacement()
            f.tick(2)
            XCTAssertEqual(f.primary.activeText, "Top left")
            XCTAssertEqual(f.secondary.caption.frame, previous)
        }
        f.tick(11)
        XCTAssertEqual(f.primary.activeText, "Later")
        XCTAssertEqual(f.secondary.activeText, "Secondary")
    }

    @MainActor
    func testBitmapRegionsStayVisibleAndReservePlacementThroughGapsAndResizes() {
        let f = OverlayPair()
        let bitmap = image()
        func event(_ y: CGFloat) -> SubtitleEvent {
            SubtitleEvent(startTime: 1, endTime: 3, text: nil, bitmap: bitmap,
                bitmapWidth: 100, bitmapHeight: 40,
                normalizedRect: CGRect(x: 0.25, y: y, width: 0.5, height: 0.1),
                canvasSize: CGSize(width: 800, height: 300))
        }
        f.picture(CGRect(x: 0, y: 50, width: 800, height: 300))
        f.secondary.show([cue("Secondary", end: 8)])
        f.primary.show([event(0.65), event(0.8)])
        XCTAssertEqual(f.primary.images.count, 2)
        XCTAssertLessThan(f.secondary.caption.frame.maxY, f.primary.images.map(\.frame.minY).min()!)
        f.primary.show([event(0.8)])
        XCTAssertEqual(f.primary.images.count, 1)
        let original = f.secondary.caption.frame
        XCTAssertLessThan(original.maxY, 290)
        XCTAssertEqual(original.midX, 400, accuracy: 0.1)
        f.tick(4)
        XCTAssertEqual(f.secondary.caption.frame, original)
        f.picture(CGRect(x: 100, y: 50, width: 600, height: 300))
        let resized = f.secondary.caption.frame
        XCTAssertEqual(resized.minY, original.minY - 22.5, accuracy: 0.1)
        f.tick(2)
        XCTAssertEqual(f.secondary.caption.frame, resized)
    }

    @MainActor
    func testAssPrimaryUsesStableTopFallbackAcrossRedraws() {
        let f = OverlayPair()
        f.primary.secondaryUsesTopFallback = true
        f.primary.style(offset: 0.04)
        f.secondary.secondaryVerticalAdjustment = 0.02
        f.secondary.show([cue("Secondary")])
        f.layout()

        let original = f.secondary.caption.frame
        XCTAssertEqual(original.minY, 24, accuracy: 0.1)
        XCTAssertEqual(original.midX, 400, accuracy: 0.1)

        let bitmap = image()
        f.primary.showAssImage(bitmap)
        f.layout()
        XCTAssertEqual(f.secondary.caption.frame, original)
        f.primary.showAssImage(nil)
        f.layout()
        XCTAssertEqual(f.secondary.caption.frame, original)
        f.primary.showAssImage(bitmap)
        f.layout()
        XCTAssertEqual(f.secondary.caption.frame, original)

        f.secondary.secondaryVerticalAdjustment = 0.06
        f.layout()
        XCTAssertEqual(f.secondary.caption.frame.minY, 40, accuracy: 0.1)

        // Fit/fill geometry can move the stable lane, but ASS redraws can't.
        f.picture(CGRect(x: 100, y: 50, width: 600, height: 300))
        let resized = f.secondary.caption.frame
        XCTAssertEqual(resized.minY, 80, accuracy: 0.1)
        XCTAssertEqual(resized.midX, 400, accuracy: 0.1)
        f.primary.showAssImage(bitmap)
        f.layout()
        XCTAssertEqual(f.secondary.caption.frame, resized)
    }

    @MainActor
    func testBothTracksPreserveEmphasisAndCanRestyleIdenticalCues() {
        let f = OverlayPair()
        f.secondary.applySecondaryStyle(from: f.primary, fontSize: 18, textColor: 0xFFFFFF00)
        var event = cue("Normal bold italic underlined")
        event.styledRuns = [
            SubtitleStyledRun(text: "Normal ", isBold: false, isItalic: false, isUnderlined: false, isStruckThrough: false),
            SubtitleStyledRun(text: "bold italic ", isBold: true, isItalic: true, isUnderlined: false, isStruckThrough: false),
            SubtitleStyledRun(text: "underlined", isBold: false, isItalic: false, isUnderlined: true, isStruckThrough: false)]
        for overlay in [f.primary, f.secondary] {
            overlay.show([event])
            let text = overlay.caption.attributedText!
            let font = text.attribute(.font, at: 7, effectiveRange: nil) as! UIFont
            XCTAssertTrue(font.fontDescriptor.symbolicTraits.contains([.traitBold, .traitItalic]))
            XCTAssertEqual(text.attribute(.underlineStyle, at: 19, effectiveRange: nil) as? Int,
                           NSUnderlineStyle.single.rawValue)
            XCTAssertNil(text.attribute(.underlineStyle, at: 0, effectiveRange: nil))
        }
        XCTAssertEqual(f.secondary.caption.attributedText?.attribute(
            .foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .yellow)
        event.styledRuns = nil
        f.primary.setEvents([event])
        let reset = f.primary.caption.attributedText!.attribute(.font, at: 7, effectiveRange: nil) as! UIFont
        XCTAssertFalse(reset.fontDescriptor.symbolicTraits.contains(.traitItalic))
    }

    private static func repoFont(_ name: String) -> String {
        URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .appendingPathComponent("../../assets/fonts/\(name).ttf").standardized.path
    }
    private let robotoRegular = RunnerTests.repoFont("Roboto-Regular")
    private let robotoBold = RunnerTests.repoFont("Roboto-Bold")

    private func font(_ label: UILabel) -> UIFont {
        label.attributedText!.attribute(.font, at: 0, effectiveRange: nil) as! UIFont
    }

    private func shadow(_ label: UILabel) -> NSShadow? {
        label.attributedText!.attribute(.shadow, at: 0, effectiveRange: nil) as? NSShadow
    }

    private func strokeWidth(_ label: UILabel) -> CGFloat {
        label.attributedText!.attribute(.strokeWidth, at: 0, effectiveRange: nil) as! CGFloat
    }

    @MainActor
    func testDownloadedFontReplacesTheSystemFontUntilThePathIsCleared() {
        XCTAssertTrue(FileManager.default.fileExists(atPath: robotoRegular))
        let overlay = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 800, height: 400))
        overlay.show([cue("Font")])
        let system = font(overlay.caption).familyName
        XCTAssertNotEqual(system, "Roboto")
        overlay.look(fontWeight: 400, fontPath: robotoRegular, boldFontPath: robotoBold)
        XCTAssertEqual(font(overlay.caption).familyName, "Roboto")
        XCTAssertEqual(font(overlay.outline).familyName, "Roboto")
        XCTAssertFalse(font(overlay.caption).fontName.contains("Bold"))
        overlay.look(fontWeight: 700)
        XCTAssertTrue(font(overlay.caption).fontName.contains("Bold"))
        overlay.look(fontPath: "", boldFontPath: "")
        XCTAssertEqual(font(overlay.caption).familyName, system)
    }

    @MainActor
    func testShadowRidesTheOutlineCopyWhenThereIsOneAndTheFillOtherwise() {
        let overlay = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 800, height: 400))
        overlay.show([cue("Shadow")])
        XCTAssertNil(shadow(overlay.caption))
        XCTAssertNil(shadow(overlay.outline))
        overlay.look(shadowColor: 0xCC000000)
        let cast = shadow(overlay.outline)!
        XCTAssertNil(shadow(overlay.caption))
        let size = font(overlay.caption).pointSize
        XCTAssertEqual(cast.shadowOffset.width, 0.08 * size, accuracy: 0.01)
        XCTAssertEqual(cast.shadowOffset.height, 0.08 * size, accuracy: 0.01)
        XCTAssertEqual(cast.shadowBlurRadius, 0.05 * size, accuracy: 0.01)
        XCTAssertLessThan(strokeWidth(overlay.outline), 0)
        overlay.look(strokeColor: 0)
        XCTAssertNotNil(shadow(overlay.caption))
        XCTAssertNil(shadow(overlay.outline))
        overlay.look(strokeColor: 0xFF000000, shadowColor: 0)
        XCTAssertNil(shadow(overlay.caption))
        XCTAssertNil(shadow(overlay.outline))
    }

    @MainActor
    func testStrokeScaleWidensTheOutlineCopy() {
        let overlay = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 800, height: 400))
        overlay.show([cue("Stroke")])
        let normal = strokeWidth(overlay.outline)
        XCTAssertGreaterThan(normal, 0)
        overlay.look(strokeScale: 2)
        XCTAssertEqual(strokeWidth(overlay.outline), normal * 2, accuracy: 0.001)
        overlay.look(strokeScale: 1)
        XCTAssertEqual(strokeWidth(overlay.outline), normal, accuracy: 0.001)
    }

    /// The topmost row with ink when the label draws its text, with room
    /// above so nothing that pokes out of the frame is cut off.
    @MainActor
    private func inkTop(_ label: UILabel) -> Int? {
        let margin: CGFloat = 100
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let size = CGSize(width: label.bounds.width, height: label.bounds.height + 2 * margin)
        let cg = UIGraphicsImageRenderer(size: size, format: format).image { context in
            context.cgContext.translateBy(x: 0, y: margin)
            label.drawText(in: label.bounds)
        }.cgImage!
        let (w, h) = (cg.width, cg.height)
        var pixels = [UInt8](repeating: 0, count: w * h * 4)
        // The context writes to the buffer when it draws, so the pointer has to
        // stay valid until the scan is done.
        return pixels.withUnsafeMutableBytes { buffer -> Int? in
            let bitmap = CGContext(data: buffer.baseAddress, width: w, height: h,
                bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
            bitmap.draw(cg, in: CGRect(x: 0, y: 0, width: w, height: h))
            for y in 0..<h {
                for x in 0..<w where buffer[(y * w + x) * 4 + 3] > 64 { return y }
            }
            return nil
        }
    }

    @MainActor
    func testWideOutlineHasNoSpikesAtSharpCorners() throws {
        // The top corners of M are sharp enough that a mitered stroke runs
        // several stroke widths past the letter (#2933).
        let overlay = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 1920, height: 1080))
        overlay.style(fontSize: 48)
        overlay.look(fontWeight: 400, strokeScale: 2, fontPath: robotoRegular,
                     boldFontPath: robotoBold)
        overlay.show([cue("MMM")])
        overlay.layoutIfNeeded()
        let outside = strokeWidth(overlay.outline) / 100 * font(overlay.outline).pointSize / 2
        // See-through text draws its outline another way.
        for textColor in [0xFFFFFFFF, 0x66FFFFFF] {
            overlay.applyStyle(textColor: textColor, backgroundColor: nil, strokeColor: nil,
                               fontSize: nil, fontWeight: nil, verticalOffset: nil)
            overlay.layoutIfNeeded()
            let captionTop = try XCTUnwrap(inkTop(overlay.caption))
            let outlineTop = try XCTUnwrap(inkTop(overlay.outline))
            XCTAssertGreaterThan(captionTop - outlineTop, 0)
            XCTAssertLessThanOrEqual(CGFloat(captionTop - outlineTop), outside + 2)
        }
    }

    /// The opacity of every pixel when the label draws its text.
    @MainActor
    private func opacities(_ label: UILabel) -> [UInt8] {
        let pixels = rgba(label)
        return stride(from: 3, to: pixels.count, by: 4).map { pixels[$0] }
    }

    /// Premultiplied, four bytes a pixel.
    @MainActor
    private func rgba(_ label: UILabel) -> [UInt8] {
        let (w, h) = (Int(label.bounds.width.rounded(.up)), Int(label.bounds.height.rounded(.up)))
        var pixels = [UInt8](repeating: 0, count: w * h * 4)
        pixels.withUnsafeMutableBytes { buffer in
            let context = CGContext(data: buffer.baseAddress, width: w, height: h,
                bitsPerComponent: 8, bytesPerRow: w * 4, space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
            context.translateBy(x: 0, y: CGFloat(h))
            context.scaleBy(x: 1, y: -1)
            UIGraphicsPushContext(context)
            label.drawText(in: label.bounds)
            UIGraphicsPopContext()
        }
        return pixels
    }

    @MainActor
    func testOutlineDoesNotShowThroughSeeThroughText() {
        for (background, shadow) in [(0, 0), (0, 0xFF000000), (0x80FFFFFF, 0)] {
            let overlay = SubtitleOverlay(frame: CGRect(x: 0, y: 0, width: 1920, height: 1080))
            func restyle(text: Int) {
                overlay.applyStyle(textColor: text, backgroundColor: background,
                                   strokeColor: 0xFF000000, fontSize: 48, fontWeight: 700,
                                   verticalOffset: nil, shadowColor: shadow)
                overlay.layoutIfNeeded()
            }
            restyle(text: 0xFFFFFF00)
            overlay.show([cue("Come here")])
            overlay.layoutIfNeeded()
            let letters = opacities(overlay.caption)
            let inside = letters.indices.filter { letters[$0] == 255 }
            XCTAssertFalse(inside.isEmpty)
            let uncut = opacities(overlay.outline)
            XCTAssertTrue(inside.contains { uncut[$0] == 255 })

            restyle(text: 0x66FFFF00)
            let outline = opacities(overlay.outline)
            // The letters over the box, and nothing of the outline, which would add
            // 60 or more. The box itself is drawn a little unevenly.
            let expected = 0x66 + (background >> 24) * (255 - 0x66) / 255
            XCTAssertTrue(inside.allSatisfy { abs(Int(outline[$0]) - expected) <= 30 })
            // Yellow, so all of the blue there comes from the white box.
            let colors = rgba(overlay.outline)
            XCTAssertTrue(inside.allSatisfy {
                abs(Int(colors[$0 * 4]) - expected) <= 30
                    && abs(Int(colors[$0 * 4 + 1]) - expected) <= 30
                    && abs(Int(colors[$0 * 4 + 2]) - (expected - 0x66)) <= 30
            })
            XCTAssertTrue(letters.indices.contains { letters[$0] == 0 && outline[$0] == 255 })
            // Drawn there once, so not a second time by the caption.
            XCTAssertEqual(overlay.caption.alpha, 0)

            // On the smoothed edge of a letter the outline takes up the rest. A seam
            // would take away up to 25.
            if background == 0, shadow == 0 {
                let edges = letters.indices.filter {
                    letters[$0] > 0 && letters[$0] < 255 && uncut[$0] == 255
                }
                XCTAssertFalse(edges.isEmpty)
                XCTAssertTrue(edges.allSatisfy {
                    abs(Int(outline[$0]) - (255 - Int(letters[$0]) * (255 - 0x66) / 255)) <= 8
                })
            }
            restyle(text: 0xFFFFFF00)
            XCTAssertEqual(overlay.caption.alpha, 1)
        }
    }

    @MainActor
    func testSecondaryPicksUpThePrimaryShadowAndFont() {
        let f = OverlayPair()
        f.primary.look(shadowColor: 0xCC000000, fontPath: robotoRegular, boldFontPath: robotoBold)
        f.secondary.applySecondaryStyle(from: f.primary, fontSize: nil, textColor: nil)
        f.secondary.show([cue("Secondary")])
        XCTAssertEqual(font(f.secondary.caption).familyName, "Roboto")
        XCTAssertNotNil(shadow(f.secondary.outline))
    }

    @MainActor
    func testPrimaryGroupsKeepStyleAndAvoidCollisionsThroughControlsAndGaps() {
        for centered in [false, true] {
            let f = OverlayPair(stacking: false)
            if !centered { f.picture(CGRect(x: 0, y: 50, width: 800, height: 300)) }
            f.secondary.secondaryVerticalAdjustment = centered ? 0.06 : 0
            let top = cue("First speaker", alignment: centered ? 5 : 8,
                          position: CGPoint(x: 0.5, y: centered ? 0.5 : 0.1))
            var bottom = cue("Italic", start: 1.1, alignment: centered ? 8 : 2,
                             position: CGPoint(x: 0.5, y: centered ? 0.56 : 0.85))
            bottom.styledRuns = [SubtitleStyledRun(text: "Italic", isBold: false, isItalic: true,
                                                 isUnderlined: false, isStruckThrough: false)]
            f.primary.show([top, bottom])
            var extra = f.primary.groups.first!
            let topFrame = f.primary.caption.frame
            let bottomFrame = extra.caption.frame
            let font = extra.caption.attributedText!.attribute(.font, at: 0, effectiveRange: nil) as! UIFont
            XCTAssertTrue(font.fontDescriptor.symbolicTraits.contains(.traitItalic))
            XCTAssertLessThan(topFrame.maxY, bottomFrame.minY)
            if !centered {
                f.primary.style(offset: 0.04) // Four percent of the picture height is 12pt.
                // Applying style rebuilds the positioned text groups.
                extra = f.primary.groups.first!
                let restyledFont = extra.caption.attributedText!.attribute(.font, at: 0, effectiveRange: nil) as! UIFont
                XCTAssertTrue(restyledFont.fontDescriptor.symbolicTraits.contains(.traitItalic))
                for (position, lift) in [(70, 100.0), (98, 12.0)] {
                    f.primary.setSubtitlePosition(basePosition: position)
                    f.layout()
                    XCTAssertEqual(f.primary.caption.frame.minY, topFrame.minY + 12, accuracy: 0.1)
                    XCTAssertEqual(extra.caption.frame.maxY, bottomFrame.maxY - lift, accuracy: 0.1)
                }
            }
            let main = f.primary.caption.frame
            let lower = extra.caption.frame
            f.secondary.stackingEnabled = true
            f.secondary.show([cue("Secondary", end: 8)])
            f.layout()
            let active = f.secondary.caption.frame
            XCTAssertFalse(active.intersects(main))
            XCTAssertFalse(active.intersects(lower))
            XCTAssertNil(f.secondary.caption.layer.mask)
            if centered {
                f.tick(4)
                XCTAssertEqual(f.primary.activeText, "")
                XCTAssertEqual(f.secondary.caption.frame, active)
                f.secondary.secondaryVerticalAdjustment = 0.04
                f.layout()
                let gap = f.secondary.caption.frame
                XCTAssertNotEqual(gap, active)
                f.tick(2)
                XCTAssertEqual(f.primary.caption.frame, main)
                XCTAssertEqual(f.primary.groups.first!.caption.frame, lower)
                XCTAssertEqual(f.secondary.caption.frame, gap)
                XCTAssertLessThan(gap.maxY, main.minY)
            }
            f.primary.clear()
            XCTAssertTrue(f.primary.groups.isEmpty)
            bottom.alignment = 2
            bottom.position = nil
            f.primary.show([cue("First speaker"), bottom])
            XCTAssertTrue(f.primary.groups.isEmpty)
            XCTAssertEqual(f.primary.caption.text, "First speaker\nItalic")
        }
    }

    @MainActor
    func testSecondarySpacingIncreasesFromDefaultThroughSixPercent() {
        var previousGap: CGFloat?
        for spacing in [0.0, 0.02, 0.04, 0.06] {
            let f = OverlayPair()
            f.primary.show([cue("Primary")])
            f.secondary.secondaryVerticalAdjustment = spacing
            f.secondary.show([cue("Secondary", end: 8)])
            f.layout()
            XCTAssertFalse(f.secondary.caption.frame.intersects(f.primary.caption.frame))
            let gap = f.primary.caption.frame.minY - f.secondary.caption.frame.maxY
            if let previousGap { XCTAssertGreaterThan(gap, previousGap) }
            previousGap = gap
        }
    }

    @MainActor
    func testControlsClearanceNeverLowersAThirtySixPercentUserOffset() {
        let f = OverlayPair(stacking: false)
        f.primary.show([cue("Primary")])

        f.primary.style(offset: 0.36)
        f.layout()
        let high = f.primary.caption.frame
        f.primary.setSubtitlePosition(basePosition: 70)
        f.layout()
        XCTAssertEqual(f.primary.caption.frame, high)

        f.primary.style(offset: 0.20)
        f.layout()
        let lower = f.primary.caption.frame
        f.primary.setSubtitlePosition(basePosition: 70)
        f.layout()
        XCTAssertLessThan(f.primary.caption.frame.maxY, lower.maxY)
    }

    @MainActor
    func testStackedSecondaryPrefersTheIntendedSideBeforeUsingTheNearestGap() {
        for below in [false, true] {
            let anchor = CGRect(x: 50, y: below ? 200 : 700, width: 900, height: 100)
            let obstacle = CGRect(x: 50, y: below ? 360 : 400, width: 900, height: 240)
            let result = SubtitleOverlay.stackedSecondaryTop(
                occupied: [anchor, obstacle], anchor: anchor, x: 100, width: 800,
                height: 100, gap: 15, preferBelow: below, minimumY: 0, maximumY: 1000)
            XCTAssertEqual(result.top, below ? 615 : 285, accuracy: 0.001)
            XCTAssertNil(result.clip)
        }
        let nearTop = CGRect(x: 50, y: 50, width: 900, height: 100)
        let fallback = SubtitleOverlay.stackedSecondaryTop(
            occupied: [nearTop], anchor: nearTop, x: 100, width: 800,
            height: 100, gap: 15, preferBelow: false, minimumY: 0, maximumY: 1000)
        XCTAssertEqual(fallback.top, 165, accuracy: 0.001)
        XCTAssertNil(fallback.clip)
    }

    @MainActor
    func testOversizedSecondaryIsMaskedAndRecoversOnPrimaryOff() {
        let f = OverlayPair()
        f.primary.show([cue("Primary")])
        f.secondary.show([cue(Array(repeating: "Long subtitle line", count: 40).joined(separator: "\n"))])
        let mask = f.secondary.caption.layer.mask as? CAShapeLayer
        XCTAssertNotNil(mask)
        XCTAssertLessThan(mask!.path!.boundingBox.height, f.secondary.caption.frame.height)
        f.primary.clear()
        XCTAssertNil(f.secondary.caption.layer.mask)
    }

    @MainActor
    func testSecondaryReloadRestoresLatestOffInsteadOfOldTrack() {
        var state = SubtitleReloadState<AetherPlayerWrapper.SecondarySubtitleSelection>()
        let old = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: nil,
            url: URL(string: "https://example.com/old.srt")!)
        let off = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: nil, url: nil)
        state.startSource(old)
        state.beginReload(previouslyActive: true)
        state.remember(off)
        // Readiness alone is too early: Aether restores its stale old track
        // afterward. Wait for that activity publication, then overwrite it.
        XCTAssertFalse(state.shouldReapplyAtReadiness(active: false))
        XCTAssertFalse(state.shouldReapplyAfterRestoration(active: false, ready: true))
        XCTAssertTrue(state.shouldReapplyAfterRestoration(active: true, ready: true))
        XCTAssertEqual(state.takeLatest(), off)
        XCTAssertFalse(state.needsReapply)
        XCTAssertNil(state.takeLatest())
    }

    @MainActor
    func testSecondaryReloadRestoresNewerBAndPreviouslyOffSelections() {
        var state = SubtitleReloadState<AetherPlayerWrapper.SecondarySubtitleSelection>()
        let a = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: 1, url: nil)
        let b = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: 2, url: nil)
        state.startSource(a)
        state.beginReload(previouslyActive: true)
        state.remember(b)
        XCTAssertFalse(state.shouldReapplyAtReadiness(active: false))
        XCTAssertEqual(state.takeLatest(force: true), b,
            "A foreground reload completion must use the latest B choice")

        // With the old source Off there is no late active-track publication.
        state.startSource(.init(embeddedTrackId: nil, url: nil))
        state.beginReload(previouslyActive: false)
        state.remember(b)
        XCTAssertTrue(state.shouldReapplyAtReadiness(active: false))
        XCTAssertEqual(state.takeLatest(), b)

        // A new source must invalidate any old reconstruction snapshot.
        state.startSource(a)
        XCTAssertFalse(state.needsReapply)
        XCTAssertNil(state.takeLatest())
        XCTAssertEqual(state.latestChoice, a)
    }

    @MainActor
    func testPrimaryOffWinsAetherReloadForEitherEventOrder() {
        for restoresBeforeReady in [false, true] {
            var state = SubtitleReloadState<PrimarySubtitleChoice>()
            state.remember(.text(1, nil))
            state.beginReload(previouslyActive: true)
            state.remember(.off)
            assertReloadEventOrder(restoresBeforeReady,
                readiness: { state.shouldReapplyAtReadiness(active: $0) },
                restoration: { state.shouldReapplyAfterRestoration(active: $0, ready: $1) })
            XCTAssertEqual(state.takeLatest(), .off)
            XCTAssertNil(state.takeLatest())
        }
    }

    @MainActor
    func testPrimaryReloadReplaysNewerTextCaptionAndPreviouslyOff() {
        var state = SubtitleReloadState<PrimarySubtitleChoice>()
        state.remember(.text(1, nil))
        state.beginReload(previouslyActive: true)
        state.remember(.text(2, "https://example.com/second.srt"))
        XCTAssertEqual(state.takeLatest(force: true),
            .text(2, "https://example.com/second.srt"))

        state.reset()
        state.remember(.off)
        state.beginReload(previouslyActive: false)
        state.remember(.caption(1))
        XCTAssertTrue(state.shouldReapplyAtReadiness(active: false))
        XCTAssertEqual(state.takeLatest(), .caption(1))
        state.reset()
        XCTAssertNil(state.latestChoice)
        XCTAssertFalse(state.needsReapply)
    }

    @MainActor
    func testSecondaryReloadReplaysForEitherRestorationEventOrder() {
        let a = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: 1, url: nil)
        let b = AetherPlayerWrapper.SecondarySubtitleSelection(embeddedTrackId: 2, url: nil)
        for restoresBeforeReady in [false, true] {
            var state = SubtitleReloadState<AetherPlayerWrapper.SecondarySubtitleSelection>()
            state.startSource(a)
            state.beginReload(previouslyActive: true)
            state.remember(b)
            assertReloadEventOrder(restoresBeforeReady,
                readiness: { state.shouldReapplyAtReadiness(active: $0) },
                restoration: { state.shouldReapplyAfterRestoration(active: $0, ready: $1) })
            XCTAssertEqual(state.takeLatest(), b)
            XCTAssertFalse(state.shouldReapplyAtReadiness(active: true))
            XCTAssertFalse(state.shouldReapplyAfterRestoration(active: true, ready: true))
        }
    }

    @MainActor
    func testPositionedGroupsFollowDelayChangesWhilePaused() {
        let f = OverlayPair()
        for time in [42.0, 0.0] {
            f.primary.update(currentTime: 42)
            f.primary.clear()
            // Use the publisher's presentation method without supplying a later clock tick.
            AetherPlayerWrapper.presentSubtitleEvents(
                [cue("New language", start: max(0, time - 1), end: time + 3)], in: f.primary, at: time)
            XCTAssertEqual(f.primary.activeText, "New language")
        }
        f.primary.setEvents([(8.0, 10.0, "Early"), (10.0, 14.0, "Late")].flatMap { start, end, name in
            [cue("\(name) top", start: start, end: end, alignment: 8, position: CGPoint(x: 0.5, y: 0.1)),
             cue("\(name) bottom", start: start, end: end, position: CGPoint(x: 0.5, y: 0.85))]
        })
        for (delay, name) in [(0.0, "Late"), (4.0, "Early"), (3.0, "Early")] {
            f.primary.delaySeconds = delay
            f.primary.update(currentTime: 12)
            let nested = f.primary.groups.first!
            XCTAssertEqual(Set([f.primary.caption.text, nested.caption.text]), Set(["\(name) top", "\(name) bottom"]))
            XCTAssertEqual(nested.delaySeconds, delay, accuracy: 0.001)
        }
    }
}

@MainActor
final class DisplayCadenceTests: XCTestCase {
    private func fits(_ fps: Double, _ hz: Double) -> Bool {
        AetherPlayerWrapper.cadenceFits(contentFps: fps, panelHz: hz)
    }

    private func slows(_ fps: Double, _ hz: Double) -> Bool {
        AetherPlayerWrapper.cadenceSlowdownApplies(contentFps: fps, panelHz: hz)
    }

    func testRatesThatPlayEvenlyAreLeftAlone() {
        XCTAssertTrue(fits(24000.0 / 1001, 60000.0 / 1001))
        XCTAssertTrue(fits(30000.0 / 1001, 60000.0 / 1001))
        XCTAssertTrue(fits(24, 24))
        XCTAssertTrue(fits(24, 60))
        XCTAssertTrue(fits(25, 50))
        XCTAssertFalse(slows(24000.0 / 1001, 60000.0 / 1001))
    }

    // The reporter's Apple TV read 59.941 Hz for a 24.000 fps title.
    func testRatesJustAboveAFitAreSlowedToIt() {
        XCTAssertFalse(fits(24, 59.941))
        XCTAssertTrue(slows(24, 59.941))
        XCTAssertTrue(slows(30, 60000.0 / 1001))
        XCTAssertTrue(slows(60, 60000.0 / 1001))
    }

    func testRatesNoSlowdownCanFixOnlyGetTheTip() {
        XCTAssertFalse(fits(25, 60000.0 / 1001))
        XCTAssertFalse(slows(25, 60000.0 / 1001))
        XCTAssertFalse(fits(50, 60))
        XCTAssertFalse(slows(50, 60))
    }
}

final class NowPlayingSubtitleTrackTests: XCTestCase {
    private let tracks = [
        NowPlayingSubtitleTrack(index: 2, label: "French Forced", language: "fre", forced: true),
        NowPlayingSubtitleTrack(index: 3, label: "English", language: "eng"),
        NowPlayingSubtitleTrack(index: 4, label: "French", language: "fre", hearingImpaired: true),
    ]

    private func option(_ id: String, type: MPNowPlayingInfoLanguageOptionType = .legible)
        -> MPNowPlayingInfoLanguageOption
    {
        MPNowPlayingInfoLanguageOption(
            type: type, languageTag: "en", characteristics: nil, displayName: id, identifier: id)
    }

    func testParsesFlutterTracks() {
        let parsed = NowPlayingSubtitleTrack.parse([
            ["index": 3, "label": "English", "language": "eng", "selected": false],
            ["index": 4, "label": "French", "forced": true, "hearingImpaired": true, "selected": true],
            ["label": "No index"],
            ["index": -1, "label": "Missing stream index"],
        ])

        XCTAssertEqual(parsed.tracks, [
            NowPlayingSubtitleTrack(index: 3, label: "English", language: "eng"),
            NowPlayingSubtitleTrack(
                index: 4, label: "French", forced: true, hearingImpaired: true),
        ])
        XCTAssertEqual(parsed.selected, 4)
        XCTAssertNil(NowPlayingSubtitleTrack.parse(nil).selected)
    }

    func testLanguageOptionUsesCanonicalTagAndCharacteristics() {
        let forced = tracks[0].languageOption
        XCTAssertEqual(forced.languageTag, "fr")
        XCTAssertEqual(forced.identifier, "2")
        XCTAssertEqual(forced.displayName, "French Forced")
        XCTAssertEqual(forced.languageOptionType, .legible)
        XCTAssertEqual(
            forced.languageOptionCharacteristics,
            [MPLanguageOptionCharacteristicContainsOnlyForcedSubtitles])

        let sdh = tracks[2].languageOption
        XCTAssertEqual(
            sdh.languageOptionCharacteristics,
            [
                MPLanguageOptionCharacteristicTranscribesSpokenDialog,
                MPLanguageOptionCharacteristicDescribesMusicAndSound,
            ])
        XCTAssertNil(tracks[1].languageOption.languageOptionCharacteristics)
        XCTAssertEqual(NowPlayingSubtitleTrack(index: 9, label: "Unknown").languageTag, "und")
    }

    func testChosenOptionMapsBackToItsTrack() {
        XCTAssertEqual(NowPlayingSubtitleTrack.index(for: option("4"), in: tracks), 4)
        XCTAssertNil(NowPlayingSubtitleTrack.index(for: option("7"), in: tracks))
        XCTAssertNil(NowPlayingSubtitleTrack.index(for: option("3", type: .audible), in: tracks))
    }

    func testAutomaticChoicePrefersAFullTrackInThePreferredLanguage() {
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(in: tracks, preferredLanguages: ["fr-CA", "en"]),
            4)
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(in: tracks, preferredLanguages: ["de", "en-GB"]),
            3)
        XCTAssertEqual(NowPlayingSubtitleTrack.automaticIndex(in: tracks, preferredLanguages: ["de"]), 3)
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(in: [tracks[0]], preferredLanguages: ["de"]), 2)
        XCTAssertNil(NowPlayingSubtitleTrack.automaticIndex(in: [], preferredLanguages: ["en"]))
    }

    func testAutomaticChoiceReadsTheAppsThreeLetterLanguages() {
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(in: tracks, preferredLanguages: ["fre", "en"]),
            4)
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(in: tracks, preferredLanguages: ["eng", "fr"]),
            3)
    }

    func testAutomaticChoicePrefersTheTrackThatWasLastOn() {
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(
                in: tracks, previous: tracks[2], preferredLanguages: ["en"]),
            4)
        let earlierEpisode = NowPlayingSubtitleTrack(
            index: 9, label: "French SDH", language: "fra", hearingImpaired: true)
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(
                in: tracks, previous: earlierEpisode, preferredLanguages: ["en"]),
            4)
        let frenchFirst = [
            NowPlayingSubtitleTrack(index: 6, label: "French", language: "fre"),
            NowPlayingSubtitleTrack(index: 7, label: "French SDH", language: "fre", hearingImpaired: true),
        ]
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(
                in: frenchFirst, previous: earlierEpisode, preferredLanguages: ["en"]),
            7)
        let plainFrench = NowPlayingSubtitleTrack(index: 9, label: "Français", language: "fra")
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(
                in: [tracks[2]], previous: plainFrench, preferredLanguages: ["en"]),
            4)
        let german = NowPlayingSubtitleTrack(index: 9, label: "German", language: "ger")
        XCTAssertEqual(
            NowPlayingSubtitleTrack.automaticIndex(
                in: tracks, previous: german, preferredLanguages: ["en"]),
            3)
    }

    @MainActor
    func testRemoteChoiceReachesThePlayer() {
        let controller = NowPlayingController()
        controller.setSubtitleTracks(tracks, selected: nil)
        var chosen: [Int] = []
        controller.onSelectSubtitle = { index in
            chosen.append(index)
            return true
        }

        XCTAssertEqual(controller.selectLanguageOption(option("4"), enable: true), .success)
        XCTAssertEqual(controller.selectLanguageOption(option("4"), enable: false), .success)
        XCTAssertEqual(chosen, [4, -1])
        XCTAssertEqual(controller.selectLanguageOption(option("7"), enable: true), .noSuchContent)
        XCTAssertEqual(
            controller.selectLanguageOption(option("3", type: .audible), enable: false),
            .noSuchContent)
        XCTAssertEqual(chosen, [4, -1])
    }

    @MainActor
    func testRemoteChoiceFailsWithoutAPlayer() {
        let controller = NowPlayingController()
        controller.setSubtitleTracks(tracks, selected: 3)
        XCTAssertEqual(
            controller.selectLanguageOption(option("4"), enable: true),
            .noActionableNowPlayingItem)

        controller.onSelectSubtitle = { _ in false }
        XCTAssertEqual(
            controller.selectLanguageOption(option("4"), enable: true),
            .noActionableNowPlayingItem)

        controller.onSelectSubtitle = { _ in true }
        controller.teardown()
        XCTAssertEqual(controller.selectLanguageOption(option("4"), enable: true), .noSuchContent)
    }
}

final class SubtitleFallbackFontTests: XCTestCase {
    /// One line in a style font the file never attached and the device doesn't
    /// have, the usual case for fansubs.
    private func render(_ text: String) -> Data? {
        let header = """
            [Script Info]
            ScriptType: v4.00+
            PlayResX: 1200
            PlayResY: 200

            [V4+ Styles]
            Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, \
            BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, \
            BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
            Style: Default,Missing Font,60,&H00FFFFFF,&H000000FF,&H00000000,&H00000000,\
            0,0,0,0,100,100,0,0,1,0,0,7,10,10,10,1

            [Events]
            Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
            """
        let renderer = AssRenderer()
        guard renderer.configure(header: header.data(using: .utf8)) else { return nil }
        renderer.setFrameSize(width: 1200, height: 200)
        renderer.processEvent(
            "0,0,Default,,0,0,0,,{\\pos(20,20)}\(text)", startMs: 0, durationMs: 5000)
        guard case .image(let image) = renderer.render(atTimeMs: 1000) else { return nil }
        return image.dataProvider?.data as Data?
    }

    func testEveryBundledScriptDrawsWithItsOwnFont() {
        let samples = [
            ("Noto Sans", "Subtitles 0123"),
            ("Noto Sans CJK SC", "中文字幕，繁體한국어カタカナ"),
            ("Noto Sans Thai", "ภาษาไทย"),
            ("Noto Sans Arabic", "العربية"),
            ("Noto Sans Hebrew", "עברית"),
            ("Noto Sans Devanagari", "हिन्दी"),
            ("Noto Sans Telugu", "తెలుగు"),
            ("Noto Sans Malayalam", "മലയാളം"),
            ("Noto Sans Sinhala", "සිංහල"),
            ("Noto Sans Khmer", "ភាសាខ្មែរ"),
            ("Noto Sans Myanmar", "မြန်မာ"),
            ("Noto Sans Georgian", "ქართული"),
            ("Noto Sans Armenian", "Հայերեն"),
            ("Noto Sans Ethiopic", "አማርኛ"),
            ("Noto Sans Symbols 2", "✗✘"),
            ("Noto Music", "𝄞𝄢"),
        ]
        for (family, text) in samples {
            let fallback = render(text)
            XCTAssertNotNil(fallback, family)
            XCTAssertEqual(fallback, render("{\\fn\(family)}\(text)"), family)
            // Missing glyphs all draw the same box, so only real ones change when reversed.
            XCTAssertNotEqual(fallback, render(String(text.reversed())), family)
        }
    }
}

@MainActor
final class AirPlayControllerTests: XCTestCase {
    // Spins the main run loop until the condition holds, for up to 30 seconds
    // since CI simulators are slow.
    @discardableResult
    private func waitUntil(_ condition: () -> Bool) -> Bool {
        let deadline = Date().addingTimeInterval(30)
        while !condition() && Date() < deadline {
            RunLoop.current.run(until: Date(timeIntervalSinceNow: 0.05))
        }
        return condition()
    }

    // The app uses UIScene, so a window must belong to the connected scene to be
    // shown, or the player's presentation never completes.
    private func makeHostController() throws -> UIViewController {
        let scene = try XCTUnwrap(
            UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first,
            "No connected window scene"
        )
        let window = UIWindow(windowScene: scene)
        let hostVC = UIViewController()
        window.rootViewController = hostVC
        window.makeKeyAndVisible()
        addTeardownBlock { @MainActor in
            window.isHidden = true
            window.rootViewController = nil
        }
        return hostVC
    }

    // 10 s of black 64x64 H.264 at 2 fps, every frame a keyframe so seeks land
    // where asked. Encoded ahead of time, since the encoder can stall on CI.
    private static let testVideoBase64 = """
        AAAAIGZ0eXBpc29tAAACAGlzb21pc28yYXZjMW1wNDEAAALqbW9vdgAAAGxtdmhkAAAAAAAAAAAAAAAAAAAD6AAAJxAAAQAAAQAA
        AAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAABAAAAAAAAAAAAAAAAAABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAA
        Ajl0cmFrAAAAXHRraGQAAAADAAAAAAAAAAAAAAABAAAAAAAAJxAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAABAAAA
        AAAAAAAAAAAAAABAAAAAAEAAAABAAAAAAAAkZWR0cwAAABxlbHN0AAAAAAAAAAEAACcQAAAAAAABAAAAAAGxbWRpYQAAACBtZGhk
        AAAAAAAAAAAAAAAAAABAAAACgABVxAAAAAAALWhkbHIAAAAAAAAAAHZpZGUAAAAAAAAAAAAAAABWaWRlb0hhbmRsZXIAAAABXG1p
        bmYAAAAUdm1oZAAAAAEAAAAAAAAAAAAAACRkaW5mAAAAHGRyZWYAAAAAAAAAAQAAAAx1cmwgAAAAAQAAARxzdGJsAAAAuHN0c2QA
        AAAAAAAAAQAAAKhhdmMxAAAAAAAAAAEAAAAAAAAAAAAAAAAAAAAAAEAAQABIAAAASAAAAAAAAAABDExhdmMgbGlieDI2NAAAAAAA
        AAAAAAAAAAAAAAAAAAAAGP//AAAALmF2Y0MBQsAK/+EAFmdCwArcQmwEQAAAAwBAAAADAQPEieABAAVozgOSyAAAABBwYXNwAAAA
        AQAAAAEAAAAUYnRydAAAAAAAAAGwAAAAAAAAABhzdHRzAAAAAAAAAAEAAAAUAAAgAAAAABxzdHNjAAAAAAAAAAEAAAABAAAAFAAA
        AAEAAAAUc3RzegAAAAAAAAAbAAAAFAAAABRzdGNvAAAAAAAAAAEAAAMaAAAAPXVkdGEAAAA1bWV0YQAAAAAAAAAhaGRscgAAAAAA
        AAAAbWRpcmFwcGwAAAAAAAAAAAAAAAAIaWxzdAAAAAhmcmVlAAACJG1kYXQAAAAXZYiEBLyYoAAjPycnJ1111111111114AAAAAX
        ZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddd
        deAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ111
        1111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAAL
        b8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiE
        B7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AA
        AAAXZYiCAe8mKAALb8nJyddddddddddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddd
        dddddeAAAAAXZYiEB7yYoAAtvycnJ1111111111114AAAAAXZYiCAe8mKAALb8nJyddddddddddddeA=
        """

    private func makeTestVideoURL() throws -> URL {
        let data = try XCTUnwrap(
            Data(base64Encoded: Self.testVideoBase64, options: .ignoreUnknownCharacters)
        )
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("airplay-resume-\(UUID().uuidString).mp4")
        try data.write(to: url)
        addTeardownBlock { try? FileManager.default.removeItem(at: url) }
        return url
    }

    func testPresentPlayerForAirPlaySeeksToResumePositionWithoutDoubleCounting() throws {
        let videoURL = try makeTestVideoURL()
        let hostVC = try makeHostController()

        let controller = AirPlayController()
        defer { controller.stop() }

        controller.presentPlayerForAirPlay(
            urlString: videoURL.absoluteString,
            title: "Resume Test",
            positionSeconds: 5.0,
            from: hostVC
        )

        // Past 6 s the periodic time observer has fired after the seek to 5 s.
        var firstPosition: Double?
        waitUntil {
            let current = controller.avPlayer?.currentTime().seconds ?? 0
            if firstPosition == nil, current > 0 { firstPosition = current }
            return current >= 6.0 && controller.latestPositionTicks >= 60_000_000
        }

        // Playing from the start would reach 6s too, so check where it began.
        XCTAssertGreaterThanOrEqual(firstPosition ?? -1, 4.5, "Expected playback to begin at ~5s")

        let currentSeconds = controller.avPlayer?.currentTime().seconds ?? -1
        XCTAssertGreaterThanOrEqual(currentSeconds, 6.0, "Expected AVPlayer to seek to ~5s and play past 6s, got \(currentSeconds)")
        XCTAssertLessThan(currentSeconds, 10.0, "Expected AVPlayer near 6s, got \(currentSeconds)")

        let reportedSeconds = Double(controller.latestPositionTicks) / 10_000_000.0
        XCTAssertGreaterThanOrEqual(reportedSeconds, 5.0)
        XCTAssertLessThan(reportedSeconds, 10.0, "Reported position must not double-count start offset, got \(reportedSeconds)")

        controller.pause()
        controller.seek(positionTicks: Int64(2.0 * 10_000_000))
        waitUntil {
            let current = controller.avPlayer?.currentTime().seconds ?? 99
            return current >= 1.5 && current <= 3.5
        }

        let afterSeek = controller.avPlayer?.currentTime().seconds ?? -1
        XCTAssertGreaterThanOrEqual(afterSeek, 1.5)
        XCTAssertLessThanOrEqual(afterSeek, 3.5)
    }

    func testSeekDuringResumeSeekStillPlays() throws {
        let hostVC = try makeHostController()

        let controller = AirPlayController()
        defer { controller.stop() }

        // A stream that never gets ready, so the resume seek stays pending.
        controller.presentPlayerForAirPlay(
            urlString: "http://10.255.255.1/never/master.m3u8",
            title: "Seek During Resume",
            positionSeconds: 600.0,
            from: hostVC
        )

        XCTAssertTrue(waitUntil {
            hostVC.presentedViewController.map { !$0.isBeingPresented } ?? false
        }, "Player was never presented")
        XCTAssertEqual(controller.avPlayer?.rate ?? -1, 0)

        controller.seek(positionTicks: Int64(120.0 * 10_000_000))
        XCTAssertGreaterThan(controller.avPlayer?.rate ?? 0, 0)
    }
}

/// iOS hides its own volume slider while the helper's view is in a window.
@MainActor
final class SystemVolumeTests: XCTestCase {
    func testTheViewIsOnlyThereWhileTheVolumeChanges() async throws {
        let volume = SystemVolume.shared
        XCTAssertNil(volume.volumeView.window)

        // Longer than the wait before removal, the way a slow swipe is.
        for step in 0..<15 {
            volume.set(Float(step) / 20)
            XCTAssertNotNil(volume.volumeView.window)
            try await Task.sleep(for: .milliseconds(100))
        }
        try await Task.sleep(for: .milliseconds(1200))
        XCTAssertNil(volume.volumeView.window)
    }

    func testAQuickFlickKeepsItsLastValue() async throws {
        let volume = SystemVolume.shared
        // The simulator's volume view has no slider of its own.
        let slider = UISlider()
        volume.volumeView.insertSubview(slider, at: 0)
        defer { slider.removeFromSuperview() }

        for value: Float in [0.2, 0.5, 0.75] { volume.set(value) }
        XCTAssertEqual(slider.value, 0)
        await withCheckedContinuation { done in volume.set(0.8) { done.resume() } }
        XCTAssertEqual(slider.value, 0.8, accuracy: 0.001)
        volume.set(0.3)
        XCTAssertEqual(slider.value, 0.3, accuracy: 0.001)
        try await Task.sleep(for: .milliseconds(1200))
        XCTAssertNil(volume.volumeView.window)
    }
}
