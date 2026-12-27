package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.common.PlaybackException
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.HttpDataSource
import androidx.media3.exoplayer.source.LoadEventInfo
import androidx.media3.exoplayer.source.MediaLoadData
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy.LoadErrorInfo
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.IOException

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class ReopenOnConnectionLossPolicyTest {

    private val stream = Uri.parse("https://silo.test/api/v2/stream/session?st=token")
    private val policy = ReopenOnConnectionLossPolicy(stream)

    private fun failed(
        uri: Uri = stream,
        bytesLoaded: Long = 4_000_000L,
        errorCode: Int = PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_FAILED,
    ): LoadErrorInfo {
        val dataSpec = DataSpec(uri)
        return LoadErrorInfo(
            LoadEventInfo(1L, dataSpec, uri, emptyMap(), 0L, 0L, bytesLoaded),
            MediaLoadData(C.DATA_TYPE_MEDIA),
            HttpDataSource.HttpDataSourceException(
                IOException("unexpected end of stream"),
                dataSpec,
                errorCode,
                HttpDataSource.HttpDataSourceException.TYPE_READ,
            ),
            1,
        )
    }

    @Test
    fun `a connection lost mid-stream fails instead of retrying`() {
        assertEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(failed()))
        val timeout = failed(errorCode = PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_TIMEOUT)
        assertEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(timeout))
    }

    @Test
    fun `a stream that hasn't started keeps the default retries`() {
        assertNotEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(failed(bytesLoaded = 0L)))
    }

    @Test
    fun `errors the app doesn't reconnect keep the default retries`() {
        val other = failed(errorCode = PlaybackException.ERROR_CODE_IO_UNSPECIFIED)
        assertNotEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(other))
    }

    @Test
    fun `other loads keep the default retries`() {
        val subtitle = Uri.parse("https://silo.test/api/v2/subtitles/1.vtt")
        assertNotEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(failed(uri = subtitle)))
    }
}
