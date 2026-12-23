package org.moonfin.nativevideo

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.hardware.display.DisplayManager
import android.media.AudioManager
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import androidx.annotation.OptIn
import androidx.core.content.getSystemService
import androidx.media3.common.util.UnstableApi
import androidx.media3.common.util.Util

/**
 * Keeps a start back while the television switches its display mode, and runs
 * [onSettled] once [settle] says the display and the HDMI audio are still.
 */
@OptIn(UnstableApi::class)
internal class DisplayModeHold(
    private val context: Context,
    private val settle: DisplayModeSettle,
    private val onSettled: () -> Unit,
) {
    private val main = Handler(Looper.getMainLooper())
    private val finish = Runnable {
        cancel()
        onSettled()
    }
    private val displayListener = object : DisplayManager.DisplayListener {
        override fun onDisplayAdded(displayId: Int) {}
        override fun onDisplayRemoved(displayId: Int) {}
        override fun onDisplayChanged(displayId: Int) = noteChange()
    }

    // The capabilities return with this broadcast, about 0.3s after the
    // device itself, so only it counts as the route being back.
    private val plugReceiver = object : BroadcastReceiver() {
        override fun onReceive(receiverContext: Context, intent: Intent) {
            if (isInitialStickyBroadcast) return
            val state = intent.getIntExtra(AudioManager.EXTRA_AUDIO_PLUG_STATE, -1)
            if (state < 0) return
            noteHdmiAudio(present = state == 1)
        }
    }

    fun start() {
        context.getSystemService<DisplayManager>()?.registerDisplayListener(displayListener, main)
        runCatching {
            Util.registerReceiverNotExported(context, plugReceiver, IntentFilter(AudioManager.ACTION_HDMI_AUDIO_PLUG))
        }
        noteChange()
    }

    fun cancel() {
        main.removeCallbacks(finish)
        context.getSystemService<DisplayManager>()?.unregisterDisplayListener(displayListener)
        runCatching { context.unregisterReceiver(plugReceiver) }
    }

    /** The display or an audio device changed, so the wait for them to be still starts over. */
    fun noteChange() {
        main.removeCallbacks(finish)
        main.postDelayed(finish, settle.delayAfterChange(SystemClock.elapsedRealtime()))
    }

    fun noteHdmiAudio(present: Boolean) {
        settle.noteHdmiAudio(present)
        if (!present) rememberHdmiAudioDrop()
        noteChange()
    }

    private fun rememberHdmiAudioDrop() {
        if (expectsHdmiAudioDrop(context)) return
        runCatching { prefs(context).edit().putBoolean(PREF_HDMI_AUDIO_DROPS_ON_SWITCH, true).apply() }
    }

    companion object {
        /** How long the display and audio devices have to be still before a held start runs. */
        const val QUIET_MS = 1_500L

        /**
         * The most a held start waits, which leaves the startup ready check
         * on the Dart side time for the stream itself to come up.
         */
        const val MAX_WAIT_MS = 8_000L

        /**
         * How long after a switch the start waits for an expected HDMI audio
         * drop to be announced (observed at 1.6-2.2s on a Fire TV Cube).
         */
        const val HDMI_AUDIO_DROP_WINDOW_MS = 3_000L

        private const val PREF_HDMI_AUDIO_DROPS_ON_SWITCH = "hdmi_audio_drops_on_mode_switch"

        private fun prefs(context: Context) =
            context.getSharedPreferences("moonfin_native_video", Context.MODE_PRIVATE)

        /**
         * Learned once per device: some sinks drop HDMI audio after every mode
         * switch, and the drop is announced too late to rely on seeing it first.
         */
        fun expectsHdmiAudioDrop(context: Context): Boolean =
            runCatching { prefs(context).getBoolean(PREF_HDMI_AUDIO_DROPS_ON_SWITCH, false) }.getOrDefault(false)
    }
}
