package org.moonfin.nativevideo

import android.app.Activity
import android.content.Intent
import android.media.AudioManager
import android.os.Looper
import android.view.Display
import java.time.Duration
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowDisplayManager
import org.robolectric.util.ReflectionHelpers
import org.robolectric.util.ReflectionHelpers.ClassParameter

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class DisplayRateMatcherTest {
    private lateinit var activity: Activity
    private lateinit var matcher: DisplayRateMatcher
    private val asked get() = activity.window.attributes.preferredDisplayModeId

    @Before
    fun setUp() {
        activity = Robolectric.buildActivity(Activity::class.java).setup().get()
        @Suppress("DEPRECATION")
        val current = activity.windowManager.defaultDisplay.mode.modeId
        ShadowDisplayManager.setSupportedModes(
            Display.DEFAULT_DISPLAY,
            mode(current, 3840, 2160, 60f),
            mode(FILM, 3840, 2160, 23.976f),
            mode(PAL, 3840, 2160, 50f),
            mode(FILM_FULL_HD, 1920, 1080, 23.976f),
        )
        shadowOf(Looper.getMainLooper()).idle()
        matcher = DisplayRateMatcher(activity)
    }

    private fun mode(id: Int, width: Int, height: Int, rate: Float): Display.Mode =
        ReflectionHelpers.callConstructor(
            Display.Mode::class.java,
            ClassParameter.from(Int::class.java, id),
            ClassParameter.from(Int::class.java, width),
            ClassParameter.from(Int::class.java, height),
            ClassParameter.from(Float::class.java, rate),
        )

    private fun match(rate: Float?, scaleOnTv: Boolean = false) = matcher.match(rate, 1920, 1080, scaleOnTv)

    private fun pass(ms: Long) = shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(ms))

    @Test
    fun `a film gets its rate and leaving gives the display back`() {
        val match = match(23.976f)

        assertTrue(match.fits && match.switching)
        assertEquals(FILM, asked)
        matcher.release(now = true)
        assertEquals(0, asked)
    }

    @Test
    fun `scaling on the TV also takes the video's resolution`() {
        assertEquals(1920, match(23.976f, scaleOnTv = true).mode.width)
        assertEquals(FILM_FULL_HD, asked)
    }

    @Test
    fun `the next video keeps the mode when it follows straight away`() {
        match(23.976f)
        matcher.release(now = false)
        pass(DisplayModeSwitchPolicy.RESTORE_GRACE_MS - 1)
        assertEquals(FILM, asked)

        match(23.976f)
        pass(DisplayModeSwitchPolicy.RESTORE_GRACE_MS)
        assertEquals(FILM, asked)

        matcher.release(now = false)
        pass(DisplayModeSwitchPolicy.RESTORE_GRACE_MS)
        assertEquals(0, asked)
    }

    @Test
    fun `a video without a mode that suits it gets the viewer's own`() {
        activity.window.attributes = activity.window.attributes.apply { preferredDisplayModeId = PAL }
        match(23.976f)
        assertEquals(FILM, asked)

        assertFalse(match(null).fits)
        assertEquals(PAL, asked)
    }

    @Test
    fun `a start waits until the display and the HDMI sound are still`() {
        val waits = mutableListOf<Long>()
        match(23.976f)
        matcher.awaitSwitch(startDelayMs = 500) { waits += it }

        pass(1_000)
        activity.sendStickyBroadcast(plug(0))
        pass(3_000)
        assertTrue(waits.isEmpty())
        activity.sendStickyBroadcast(plug(1))
        pass(499)
        assertTrue(waits.isEmpty())
        pass(1)
        assertEquals(listOf(4_500L), waits)

        // The drop is remembered, so the next start expects one.
        assertTrue(DisplayModeHold.expectsHdmiAudioDrop(activity))
    }

    @Test
    fun `leaving calls a wait off at once and only once`() {
        val waits = mutableListOf<Long>()
        match(23.976f)
        matcher.awaitSwitch(startDelayMs = 0) { waits += it }
        pass(200)
        matcher.release(now = true)
        pass(DisplayModeHold.MAX_WAIT_MS)
        assertEquals(listOf(200L), waits)
    }

    private fun plug(state: Int) =
        Intent(AudioManager.ACTION_HDMI_AUDIO_PLUG).putExtra(AudioManager.EXTRA_AUDIO_PLUG_STATE, state)

    private companion object {
        const val FILM = 102
        const val PAL = 103
        const val FILM_FULL_HD = 104
    }
}
