package org.moonfin.nativevideo

import android.app.Activity
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.Display
import androidx.annotation.RequiresApi

@RequiresApi(Build.VERSION_CODES.M)
internal fun Display.Mode.toOption(): DisplayModeOption =
    DisplayModeOption(modeId, physicalWidth, physicalHeight, refreshRate)

/**
 * Switches the television to the refresh rate that suits a video, for a
 * player that draws in a view of its own.
 */
@RequiresApi(Build.VERSION_CODES.M)
internal class DisplayRateMatcher(private val activity: Activity) {
    private val main = Handler(Looper.getMainLooper())
    private val restoreLater = Runnable { restore() }

    /** What the display was at and what the window asked for before the first video, while a mode is held. */
    private var before: Pair<DisplayModeOption, Int>? = null
    private var hold: DisplayModeHold? = null
    private var settled: (() -> Unit)? = null

    /** What the display is going to, whether that suits the video, and whether it has to switch to get there. */
    data class Match(val mode: DisplayModeOption, val fits: Boolean, val switching: Boolean)

    /** Asks for the mode that suits [frameRate], or for the viewer's own when there is none. */
    fun match(frameRate: Float?, width: Int, height: Int, allowResolutionChange: Boolean): Match {
        main.removeCallbacks(restoreLater)
        endHold()
        val now = display().mode.toOption()
        val viewers = before?.first ?: now
        val chosen = frameRate?.let {
            DisplayModeChooser.choose(
                modes = modes(),
                currentMode = viewers,
                contentFrameRate = DisplayModeChooser.normalizeFrameRate(it),
                allowResolutionChange = allowResolutionChange,
                videoWidth = width,
                videoHeight = height,
                displayMode = now,
            )
        }
        if (chosen == null) {
            restore()
        } else {
            if (before == null) before = now to activity.window.attributes.preferredDisplayModeId
            prefer(chosen.modeId)
        }
        val target = chosen ?: viewers
        return Match(
            mode = target,
            fits = chosen != null,
            switching = DisplayModeSwitchPolicy.requestChangesPhysicalMode(now.modeId, target.modeId),
        )
    }

    /** Calls [onSettled] with how long it took once the switch [match] asked for is over, or when it's called off. */
    fun awaitSwitch(startDelayMs: Long, onSettled: (Long) -> Unit) {
        endHold()
        val startedAtMs = SystemClock.elapsedRealtime()
        settled = { onSettled(SystemClock.elapsedRealtime() - startedAtMs) }
        hold = DisplayModeHold(
            activity,
            DisplayModeSettle(
                quietMs = DisplayModeHold.QUIET_MS + startDelayMs,
                maxWaitMs = DisplayModeHold.MAX_WAIT_MS,
                startedAtMs = startedAtMs,
                audioReturnSettleMs = startDelayMs,
                expectHdmiAudioDrop = DisplayModeHold.expectsHdmiAudioDrop(activity),
                hdmiAudioDropWindowMs = DisplayModeHold.HDMI_AUDIO_DROP_WINDOW_MS,
            ),
            ::endHold,
        ).also { it.start() }
    }

    /** Gives the display back, a little later unless [now], so a video that follows straight away keeps the mode. */
    fun release(now: Boolean) {
        main.removeCallbacks(restoreLater)
        endHold()
        if (now) restore() else main.postDelayed(restoreLater, DisplayModeSwitchPolicy.RESTORE_GRACE_MS)
    }

    fun modes(): List<DisplayModeOption> = display().supportedModes.map { it.toOption() }

    @Suppress("DEPRECATION")
    private fun display(): Display = activity.windowManager.defaultDisplay

    private fun endHold() {
        hold?.cancel()
        hold = null
        settled.also { settled = null }?.invoke()
    }

    private fun restore() {
        val asked = before?.second ?: return
        before = null
        prefer(asked)
    }

    private fun prefer(modeId: Int) {
        val window = activity.window
        if (window.attributes.preferredDisplayModeId == modeId) return
        window.attributes = window.attributes.apply { preferredDisplayModeId = modeId }
    }
}
