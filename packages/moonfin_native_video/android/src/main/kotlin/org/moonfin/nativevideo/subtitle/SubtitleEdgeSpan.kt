package org.moonfin.nativevideo.subtitle

import android.graphics.Color
import android.graphics.Paint
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.text.SpannableString
import android.text.Spanned
import android.text.TextPaint
import android.text.style.CharacterStyle
import android.text.style.UpdateAppearance
import android.view.View
import androidx.core.graphics.ColorUtils
import androidx.media3.common.text.Cue
import androidx.media3.common.text.LanguageFeatureSpan
import androidx.media3.ui.SubtitleView
import java.text.Bidi

// Large comes out near the 6 px outline of a typical anime ASS track at the
// default size on a 1080p screen.
private const val OUTLINE_PER_TEXT_SIZE = 0.111f

/**
 * Widens Media3's outline and adds a drop shadow, neither of which its caption
 * style offers. Media3 draws the outline as its own FILL_AND_STROKE pass under
 * the fill, so the paint style tells the two passes apart. The shadow goes on
 * the outline pass when there is one, so it falls behind the whole outlined
 * letter rather than across the outline. A language feature span, so it stays
 * when embedded styles are off.
 *
 * The outline pass fills the letters too, which only solid text covers up. With
 * [cutsOut] the letters replace what is under them instead of blending with it,
 * so see-through text shows the video and not the outline. [boxColor] is the
 * background box they replace along with it.
 */
class SubtitleEdgeSpan(
    private val strokeScale: Float,
    private val outlined: Boolean,
    private val shadowColor: Int,
    private val shadowOffset: Float,
    private val shadowBlur: Float,
    val cutsOut: Boolean = false,
    private val boxColor: Int = Color.TRANSPARENT,
) : CharacterStyle(), UpdateAppearance, LanguageFeatureSpan {

    val castsShadow: Boolean get() = shadowColor != 0

    override fun updateDrawState(paint: TextPaint) {
        val outlinePass = paint.style == Paint.Style.FILL_AND_STROKE
        if (outlinePass && strokeScale > 1f) {
            paint.strokeWidth = maxOf(
                paint.strokeWidth,
                paint.textSize * OUTLINE_PER_TEXT_SIZE * strokeScale,
            )
        }
        if (shadowColor != 0 && outlinePass == outlined) {
            val offset = shadowOffset * paint.textSize
            // A zero radius would remove the shadow rather than draw it sharp.
            paint.setShadowLayer(
                maxOf(shadowBlur * paint.textSize, 0.1f),
                offset,
                offset,
                shadowColor,
            )
        }
        if (cutsOut && !outlinePass) {
            // The outline pass has drawn the box already, a cue's own one too.
            val box = if (Color.alpha(paint.bgColor) > 0) paint.bgColor else boxColor
            paint.color = ColorUtils.compositeColors(paint.color, box)
            paint.bgColor = Color.TRANSPARENT
            paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC)
        }
    }

    companion object {
        /** Null when the style needs nothing Media3 doesn't already draw. */
        fun of(
            strokeScale: Float,
            outlined: Boolean,
            shadowColor: Int,
            shadowOffset: Float,
            shadowBlur: Float,
            textColor: Int = Color.WHITE,
            boxColor: Int = Color.TRANSPARENT,
        ): SubtitleEdgeSpan? {
            val cutsOut = outlined && Color.alpha(textColor) < 255
            return if ((outlined && strokeScale > 1f) || shadowColor != 0 || cutsOut) {
                SubtitleEdgeSpan(
                    strokeScale,
                    outlined,
                    shadowColor,
                    shadowOffset,
                    shadowBlur,
                    cutsOut,
                    boxColor,
                )
            } else {
                null
            }
        }
    }
}

/** Leaves only the background box, for the cue under the letters. */
private object BoxOnlySpan : CharacterStyle(), UpdateAppearance, LanguageFeatureSpan {
    override fun updateDrawState(paint: TextPaint) {
        paint.color = Color.TRANSPARENT
        paint.clearShadowLayer()
        paint.xfermode = null
    }
}

/** Leaves out the background box, for the cue over it. */
private object LettersOnlySpan : CharacterStyle(), UpdateAppearance, LanguageFeatureSpan {
    override fun updateDrawState(paint: TextPaint) {
        paint.bgColor = Color.TRANSPARENT
    }
}

internal fun Cue.withEdges(span: SubtitleEdgeSpan?): Cue = if (span == null) this else withSpan(span)

private fun Cue.edgeSpans(): List<SubtitleEdgeSpan> =
    (text as? Spanned)?.let { it.getSpans(0, it.length, SubtitleEdgeSpan::class.java).toList() }.orEmpty()

private fun Cue.withSpan(span: CharacterStyle): Cue {
    val text = text ?: return this
    val styled = SpannableString(text)
    styled.setSpan(span, 0, styled.length, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
    return buildUpon().setText(styled).build()
}

/**
 * Android draws the background box with the same paint as the letters, so a
 * shadow on that paint falls from the box too and darkens a see-through one.
 * A cue with a shadow is drawn as two, the box and then the letters over it.
 * Both hold the same text, so they lay out alike. Only for the final draw, as
 * anything placing cues would count the pair as two.
 */
internal fun SubtitleView.setEdgedCues(cues: List<Cue>) {
    // Letters that cut out the outline must not cut into anything behind the
    // subtitles, so those are drawn in a layer of their own. Only on the view
    // Media3 draws in, as an ASS overlay can sit next to it.
    val cutsOut = cues.any { cue -> cue.edgeSpans().any { it.cutsOut } }
    getChildAt(0)?.setLayerType(if (cutsOut) View.LAYER_TYPE_HARDWARE else View.LAYER_TYPE_NONE, null)
    setCues(
        cues.flatMap { cue ->
            val text = cue.text
            // Media3 moves spans when it wraps right to left text and can leave
            // the end of a line out of both cues, so that text stays one cue.
            val asPair = text is Spanned &&
                cue.edgeSpans().any { it.castsShadow } &&
                !Bidi.requiresBidi(text.toString().toCharArray(), 0, text.length)
            if (asPair) {
                listOf(
                    cue.withSpan(BoxOnlySpan),
                    cue.withSpan(LettersOnlySpan).buildUpon().clearWindowColor().build(),
                )
            } else {
                listOf(cue)
            }
        },
    )
}
