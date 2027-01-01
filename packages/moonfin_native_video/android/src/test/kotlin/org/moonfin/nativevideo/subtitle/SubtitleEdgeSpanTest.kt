package org.moonfin.nativevideo.subtitle

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Rect
import android.graphics.Typeface
import android.view.View
import androidx.core.graphics.ColorUtils
import androidx.media3.common.text.Cue
import androidx.media3.ui.CaptionStyleCompat
import androidx.media3.ui.SubtitleView
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import kotlin.math.abs

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
class SubtitleEdgeSpanTest {

    private val seeThroughRed = Color.argb(0x80, 0xFF, 0, 0)

    private fun render(
        cue: Cue,
        span: SubtitleEdgeSpan?,
        outlined: Boolean = true,
        backgroundColor: Int = Color.TRANSPARENT,
        textColor: Int = Color.WHITE,
        video: Int = Color.TRANSPARENT,
    ): Bitmap {
        val view = SubtitleView(RuntimeEnvironment.getApplication())
        // Off, as with "use embedded styles" off, so the spans have to survive it.
        // A cue's own window only draws with them on.
        view.setApplyEmbeddedStyles(cue.windowColorSet)
        view.setStyle(
            CaptionStyleCompat(
                textColor,
                backgroundColor,
                Color.TRANSPARENT,
                if (outlined) CaptionStyleCompat.EDGE_TYPE_OUTLINE else CaptionStyleCompat.EDGE_TYPE_NONE,
                Color.RED,
                Typeface.DEFAULT,
            ),
        )
        view.setEdgedCues(listOf(cue), span, cue.windowColorSet)
        val bitmap = Bitmap.createBitmap(1280, 720, Bitmap.Config.ARGB_8888)
        bitmap.eraseColor(video)
        view.measure(
            View.MeasureSpec.makeMeasureSpec(1280, View.MeasureSpec.EXACTLY),
            View.MeasureSpec.makeMeasureSpec(720, View.MeasureSpec.EXACTLY),
        )
        view.layout(0, 0, 1280, 720)
        view.draw(Canvas(bitmap))
        return bitmap
    }

    private fun inkBounds(span: SubtitleEdgeSpan?, outlined: Boolean = true): Rect =
        inkBounds(render(Cue.Builder().setText("Subtitle").build(), span, outlined))

    private fun inkBounds(bitmap: Bitmap): Rect {
        val bounds = Rect(1280, 720, 0, 0)
        for (y in 0 until bitmap.height) for (x in 0 until bitmap.width) {
            if (Color.alpha(bitmap.getPixel(x, y)) > 32) {
                bounds.left = minOf(bounds.left, x)
                bounds.top = minOf(bounds.top, y)
                bounds.right = maxOf(bounds.right, x + 1)
                bounds.bottom = maxOf(bounds.bottom, y + 1)
            }
        }
        assertTrue("Subtitle must draw visible pixels", bounds.width() > 0)
        return bounds
    }

    @Test
    fun largeOutlineDrawsWiderThanMedia3sOwn() {
        val plain = inkBounds(null)
        val large = inkBounds(SubtitleEdgeSpan.of(2f, true, 0, 0f, 0f))
        assertTrue("$large should be wider than $plain", large.width() > plain.width() + 4)
    }

    @Test
    fun shadowFallsDownAndRightWithOrWithoutAnOutline() {
        for (outlined in listOf(true, false)) {
            val plain = inkBounds(null, outlined)
            val shadowed = inkBounds(
                SubtitleEdgeSpan.of(1f, outlined, Color.BLACK, 0.1f, 0f),
                outlined,
            )
            assertTrue("outlined=$outlined", shadowed.right > plain.right + 2)
            assertTrue("outlined=$outlined", shadowed.bottom > plain.bottom + 2)
            assertEquals("outlined=$outlined", plain.left, shadowed.left)
        }
    }

    /** The box color in the wide gap between two letters, clear of their shadows. */
    private fun boxColor(cue: Cue, span: SubtitleEdgeSpan?, outlined: Boolean, background: Int): Int {
        val bitmap = render(cue, span, outlined, background)
        val box = inkBounds(bitmap)
        return bitmap.getPixel(box.centerX(), box.centerY())
    }

    @Test
    fun theBackgroundCastsNoShadow() {
        val gap = Cue.Builder().setText("I" + "\u00A0".repeat(20) + "I")
        val cues = mapOf(
            "style background" to (gap.build() to seeThroughRed),
            "cue window" to (gap.setWindowColor(seeThroughRed).build() to Color.TRANSPARENT),
        )
        for ((name, case) in cues) for (outlined in listOf(true, false)) {
            val (cue, background) = case
            val plain = boxColor(cue, null, outlined, background)
            assertEquals("$name outlined=$outlined", 0x80, Color.alpha(plain))
            for (shadow in listOf(Color.BLACK, Color.argb(0xCC, 0, 0, 0))) {
                val span = SubtitleEdgeSpan.of(1f, outlined, shadow, 0.05f, 0.05f)
                assertEquals(
                    "$name outlined=$outlined shadow=${Integer.toHexString(shadow)}",
                    Integer.toHexString(plain),
                    Integer.toHexString(boxColor(cue, span, outlined, background)),
                )
            }
        }
    }

    private fun assertClose(message: String, expected: Int, actual: Int, tolerance: Int = 3) {
        val channels = listOf<(Int) -> Int>(Color::alpha, Color::red, Color::green, Color::blue)
        assertTrue(
            "$message: expected ${Integer.toHexString(expected)}, got ${Integer.toHexString(actual)}",
            channels.all { abs(it(expected) - it(actual)) <= tolerance },
        )
    }

    // A screen this size lets the view draw in its layer without a GPU.
    @Test
    @Config(qualifiers = "w1920dp-h1080dp-mdpi")
    fun seeThroughLettersShowTheVideoAndNotTheOutline() {
        val seeThroughWhite = Color.argb(0x80, 0xFF, 0xFF, 0xFF)
        for (text in listOf("Subtitle", "\u0645\u0631\u062D\u0628\u0627 hello")) {
            val cue = Cue.Builder().setText(text).build()
            val letters = render(cue, null, outlined = false, textColor = seeThroughWhite)
            val inside = (0 until 720).flatMap { y -> (0 until 1280).map { x -> x to y } }
                .filter { (x, y) -> Color.alpha(letters.getPixel(x, y)) == 0x80 }
            assertTrue(text, inside.size > 200)
            val edges = (0 until 720).flatMap { y -> (0 until 1280).map { x -> x to y } }
                .filter { (x, y) -> Color.alpha(letters.getPixel(x, y)) in 0x10..0x70 }
            assertTrue(text, edges.size > 200)
            fun inLetter(box: Int) = ColorUtils.compositeColors(
                seeThroughWhite, ColorUtils.compositeColors(box, Color.BLUE),
            )
            for (scale in listOf(1f, 2f)) for (shadow in listOf(0, Color.BLACK)) {
                for (box in listOf(Color.TRANSPARENT, seeThroughRed)) {
                    val name = "$text scale=$scale shadow=${shadow != 0} box=${box != 0}"
                    val expected = render(
                        cue, null, outlined = false, backgroundColor = box,
                        textColor = seeThroughWhite, video = Color.BLUE,
                    )
                    fun outlined(spanTextColor: Int) = render(
                        cue,
                        SubtitleEdgeSpan.of(scale, true, shadow, 0.05f, 0.05f, spanTextColor, box),
                        backgroundColor = box,
                        textColor = seeThroughWhite,
                        video = Color.BLUE,
                    )
                    val cut = outlined(seeThroughWhite)
                    for ((x, y) in inside) {
                        assertClose("$name at $x,$y", expected.getPixel(x, y), cut.getPixel(x, y))
                    }
                    // Where a letter's edge covers part of a pixel, the outline shows
                    // in the rest of it. Not with a shadow, which adds to it. Smoothing
                    // depends a little on the color, which the box changes.
                    val outlineOnly = render(
                        cue, SubtitleEdgeSpan.of(scale, true, 0, 0f, 0f), backgroundColor = box,
                        textColor = Color.TRANSPARENT, video = Color.BLUE,
                    )
                    if (shadow == 0) for ((x, y) in edges) {
                        val covered = Color.alpha(letters.getPixel(x, y)) / 128f
                        val mixed = ColorUtils.blendARGB(outlineOnly.getPixel(x, y), inLetter(box), covered)
                        assertClose("$name edge at $x,$y", mixed, cut.getPixel(x, y), if (box == 0) 3 else 12)
                    }
                    // The same look without the cut, to show the check can fail.
                    val (x, y) = inside[inside.size / 2]
                    val uncut = Color.blue(outlined(Color.WHITE).getPixel(x, y))
                    assertTrue(name, abs(uncut - Color.blue(expected.getPixel(x, y))) > 30)
                    // Redder than the box and without the white of the letters.
                    val outline = (0 until 720).sumOf { row ->
                        (0 until 1280).count {
                            val pixel = cut.getPixel(it, row)
                            Color.red(pixel) > 150 && Color.green(pixel) < 60
                        }
                    }
                    assertTrue("$name keeps its outline, $outline pixels", outline > 200)
                }
            }
        }
    }

    @Test
    @Config(qualifiers = "w1920dp-h1080dp-mdpi")
    fun seeThroughLettersKeepTheCuesOwnWindow() {
        val seeThroughWhite = Color.argb(0x80, 0xFF, 0xFF, 0xFF)
        val plain = Cue.Builder().setText("Subtitle").build()
        val letters = render(plain, null, outlined = false, textColor = seeThroughWhite)
        val inside = (0 until 720).flatMap { y -> (0 until 1280).map { x -> x to y } }
            .filter { (x, y) -> Color.alpha(letters.getPixel(x, y)) == 0x80 }
        val seeThroughGreen = Color.argb(0x80, 0, 0xFF, 0)
        for (window in listOf(Color.BLACK, seeThroughGreen)) for (shadow in listOf(0, Color.BLACK)) {
            for (box in listOf(Color.TRANSPARENT, seeThroughRed)) {
                val cue = plain.buildUpon().setWindowColor(window).build()
                val expected = render(
                    cue, null, outlined = false, backgroundColor = box,
                    textColor = seeThroughWhite, video = Color.BLUE,
                )
                val cut = render(
                    cue,
                    SubtitleEdgeSpan.of(1f, true, shadow, 0.05f, 0.05f, seeThroughWhite, box),
                    backgroundColor = box,
                    textColor = seeThroughWhite,
                    video = Color.BLUE,
                )
                val name = "window=${Integer.toHexString(window)} shadow=${shadow != 0} box=${box != 0}"
                for ((x, y) in inside) {
                    assertClose("$name at $x,$y", expected.getPixel(x, y), cut.getPixel(x, y))
                }
            }
        }
    }

    @Test
    fun onlyACutOutNeedsALayer() {
        val view = SubtitleView(RuntimeEnvironment.getApplication())
        val cue = Cue.Builder().setText("Subtitle").build()
        fun layerFor(textColor: Int): Int {
            view.setEdgedCues(listOf(cue), SubtitleEdgeSpan.of(1f, true, 0, 0f, 0f, textColor))
            return view.getChildAt(0).layerType
        }
        assertEquals(View.LAYER_TYPE_HARDWARE, layerFor(seeThroughRed))
        assertEquals(View.LAYER_TYPE_NONE, layerFor(Color.RED))
    }

    @Test
    fun rightToLeftTextIsDrawnAsOneCue() {
        val span = SubtitleEdgeSpan.of(1f, true, Color.BLACK, 0.05f, 0.05f)
        for (text in listOf("\n\u05E9\u05DC\u05D5\u05DD", "\u0645\u0631\u062D\u0628\u0627 hello")) {
            val cue = Cue.Builder().setText(text).build()
            val view = SubtitleView(RuntimeEnvironment.getApplication())
            view.setEdgedCues(listOf(cue), span)
            val drawn = SubtitleView::class.java.getDeclaredField("cues").apply { isAccessible = true }
                .get(view) as List<*>
            assertEquals(text, 1, drawn.size)
        }
    }

    @Test
    fun theDefaultLookNeedsNoSpan() {
        assertNull(SubtitleEdgeSpan.of(1f, true, 0, 0f, 0f))
        assertNull(SubtitleEdgeSpan.of(2f, false, 0, 0f, 0f))
    }
}
