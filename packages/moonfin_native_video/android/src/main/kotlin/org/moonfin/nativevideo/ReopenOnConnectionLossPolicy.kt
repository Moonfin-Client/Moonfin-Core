package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.common.PlaybackException
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.HttpDataSource
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy.LoadErrorInfo

/**
 * Fails a connection lost mid-stream on [mainUri] instead of retrying it.
 *
 * Media3 takes a stream with no length or duration (Silo's progressive remux)
 * for live. It waits for the buffer to run out, then loads the stream again
 * from byte 0 and restarts playback at 0. A failed load reaches the app as a
 * network error instead, and the app opens a new stream at the position.
 *
 * A load that hasn't read anything, other errors and other loads (sidecar
 * subtitles) keep the default retries.
 */
@UnstableApi
internal class ReopenOnConnectionLossPolicy(
    private val mainUri: Uri,
) : DefaultLoadErrorHandlingPolicy() {
    override fun getRetryDelayMsFor(loadErrorInfo: LoadErrorInfo): Long {
        val event = loadErrorInfo.loadEventInfo
        val error = loadErrorInfo.exception
        val connectionLost = error is HttpDataSource.HttpDataSourceException &&
            (
                error.reason == PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_FAILED ||
                    error.reason == PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_TIMEOUT
                )
        if (connectionLost && event.bytesLoaded > 0 && event.dataSpec.uri == mainUri) {
            return C.TIME_UNSET
        }
        return super.getRetryDelayMsFor(loadErrorInfo)
    }
}
