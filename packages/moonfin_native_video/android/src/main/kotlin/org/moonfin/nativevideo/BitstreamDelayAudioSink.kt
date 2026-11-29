package org.moonfin.nativevideo

import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.audio.AudioSink
import androidx.media3.exoplayer.audio.ForwardingAudioSink

/**
 * Applies the user's audio delay to bitstreamed (passthrough) audio.
 *
 * The PCM delay processor can't help there: a bitstream skips the processor
 * chain, and its compressed frames can't be trimmed or padded with silence
 * the way PCM samples can. So for a bitstream this wrapper moves the clock
 * instead of the audio. ExoPlayer releases video frames against the audio
 * sink's position, so reporting the position shifted by the delay makes the
 * picture follow:
 *
 * - A negative delay (audio earlier) reports a position behind the real one,
 *   so each frame waits that much longer. This is the fix for receivers and
 *   speakers that add their own latency after HDMI.
 * - A positive delay reports a position ahead, so frames come out early.
 *
 * Subtitles are timed against the same player position, so they stay with
 * the picture. Decoded PCM passes through untouched, because the delay
 * processor already shifts it, and applying both would double the delay.
 *
 * Tunneled playback syncs video to audio in the platform, below the player
 * clock, so this has no effect there. The player turns tunneling off while a
 * delay is set.
 */
@UnstableApi
class BitstreamDelayAudioSink(
    delegate: AudioSink,
    private val delayUs: () -> Long,
    private val onOutputKind: (bitstream: Boolean) -> Unit = {},
) : ForwardingAudioSink(delegate) {

    @Volatile
    private var configuredForBitstream = false

    override fun configure(
        inputFormat: Format,
        specifiedBufferSize: Int,
        outputChannels: IntArray?,
    ) {
        configuredForBitstream = isBitstreamFormat(inputFormat)
        onOutputKind(configuredForBitstream)
        super.configure(inputFormat, specifiedBufferSize, outputChannels)
    }

    override fun getCurrentPositionUs(sourceEnded: Boolean): Long =
        shiftedPositionUs(
            positionUs = super.getCurrentPositionUs(sourceEnded),
            delayUs = delayUs(),
            bitstream = configuredForBitstream,
        )

    companion object {
        /** True when the sink receives encoded frames rather than PCM. */
        fun isBitstreamFormat(format: Format): Boolean =
            format.sampleMimeType != null && format.sampleMimeType != MimeTypes.AUDIO_RAW

        /**
         * The position to report for a sink position, delay and stream kind.
         * The unset sentinel passes through, so the player keeps falling back
         * to its standalone clock while the sink has no position.
         */
        fun shiftedPositionUs(positionUs: Long, delayUs: Long, bitstream: Boolean): Long {
            if (!bitstream || delayUs == 0L) return positionUs
            if (positionUs == AudioSink.CURRENT_POSITION_NOT_SET) return positionUs
            return positionUs + delayUs
        }
    }
}
