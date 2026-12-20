package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy.LoadErrorInfo

/**
 * Fails a load of [mainUri] on its first error instead of retrying it.
 *
 * For a stream the server cuts on the fly with no length or duration (Silo's
 * progressive remux), media3 can't resume a dropped load: it takes the stream
 * for live, waits for the buffer to run out, then loads it again from byte 0
 * and restarts playback at 0, minutes back. A failed load reaches the
 * player's error handling instead, and the app opens a new stream at the
 * position. Other loads (sidecar subtitles) keep the default retries.
 */
@UnstableApi
internal class ReopenOnConnectionLossPolicy(
    private val mainUri: Uri,
) : DefaultLoadErrorHandlingPolicy() {
    override fun getRetryDelayMsFor(loadErrorInfo: LoadErrorInfo): Long {
        if (loadErrorInfo.loadEventInfo.dataSpec.uri == mainUri) return C.TIME_UNSET
        return super.getRetryDelayMsFor(loadErrorInfo)
    }
}
