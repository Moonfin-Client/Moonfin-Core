package org.moonfin.nativevideo.subtitle

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Rect
import android.graphics.Typeface
import android.view.View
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
        asPair: Boolean = true,
    ): Bitmap {
        val view = SubtitleView(RuntimeEnvironment.getApplication())
        // Off, as with "use embedded styles" off, so the spans have to survive it.
        // A cue's own window only draws with them on.
        view.setApplyEmbeddedStyles(cue.windowColorSet)
        view.setStyle(
            CaptionStyleCompat(
                Color.WHITE,
                backgroundColor,
                Color.TRANSPARENT,
                if (outlined) CaptionStyleCompat.EDGE_TYPE_OUTLINE else CaptionStyleCompat.EDGE_TYPE_NONE,
                Color.RED,
                Typeface.DEFAULT,
            ),
        )
        val cues = listOf(cue.withEdges(span))
        if (asPair) view.setEdgedCues(cues) else view.setCues(cues)
        val bitmap = Bitmap.createBitmap(1280, 720, Bitmap.Config.ARGB_8888)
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

    @Test
    fun rightToLeftTextIsDrawnAsOneCue() {
        val span = SubtitleEdgeSpan.of(1f, true, Color.BLACK, 0.05f, 0.05f)
        for (text in listOf("\n\u05E9\u05DC\u05D5\u05DD", "\u0645\u0631\u062D\u0628\u0627 hello")) {
            val cue = Cue.Builder().setText(text).build()
            assertTrue(
                text,
                render(cue, span, backgroundColor = seeThroughRed)
                    .sameAs(render(cue, span, backgroundColor = seeThroughRed, asPair = false)),
            )
        }
    }

    @Test
    fun theDefaultLookNeedsNoSpan() {
        assertNull(SubtitleEdgeSpan.of(1f, true, 0, 0f, 0f))
        assertNull(SubtitleEdgeSpan.of(2f, false, 0, 0f, 0f))
    }
}
