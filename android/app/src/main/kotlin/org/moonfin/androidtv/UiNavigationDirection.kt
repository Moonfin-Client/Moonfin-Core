package org.moonfin.androidtv

/**
 * Which way a pad points for moving UI focus: its d-pad (the hat axes) wins,
 * its left stick counts only while the d-pad is centred.
 */
internal object UiNavigationDirection {
    /** How far an axis has to lean to count as pressed. */
    const val PRESS_THRESHOLD = 0.5f

    /** -1, 0 or 1 for one axis; [hat] and [stick] are raw axis values. */
    fun of(hat: Float, stick: Float): Int = direction(hat).takeIf { it != 0 } ?: direction(stick)

    private fun direction(value: Float): Int = when {
        value <= -PRESS_THRESHOLD -> -1
        value >= PRESS_THRESHOLD -> 1
        else -> 0
    }
}
