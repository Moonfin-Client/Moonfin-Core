package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.common.PlaybackException
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.HttpDataSource
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy.LoadErrorInfo

/**
 * Fails a dropped connection on [mainUri] instead of retrying it.
 *
 * For a stream the server cuts on the fly with no length or duration (Silo's
 * progressive remux), media3 can't resume a dropped load: it takes the stream
 * for live, waits for the buffer to run out, then loads it again from byte 0
 * and restarts playback at 0, minutes back. A failed load reaches the
 * player's error handling instead, which reports it as a network error, and
 * the app opens a new stream at the position.
 *
 * Only a connection lost after the stream started counts. A load that hasn't
 * read anything yet, other errors, and other loads (sidecar subtitles) keep
 * the default retries.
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
