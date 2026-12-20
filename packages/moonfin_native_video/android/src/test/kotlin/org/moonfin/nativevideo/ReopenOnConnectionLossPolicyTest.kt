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

    private fun dropped(uri: Uri, errorCount: Int = 1): LoadErrorInfo {
        val dataSpec = DataSpec(uri)
        return LoadErrorInfo(
            LoadEventInfo(1L, dataSpec, 0L),
            MediaLoadData(C.DATA_TYPE_MEDIA),
            HttpDataSource.HttpDataSourceException(
                IOException("unexpected end of stream"),
                dataSpec,
                PlaybackException.ERROR_CODE_IO_NETWORK_CONNECTION_FAILED,
                HttpDataSource.HttpDataSourceException.TYPE_READ,
            ),
            errorCount,
        )
    }

    @Test
    fun `a dropped load of the stream fails instead of retrying`() {
        assertEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(dropped(stream)))
    }

    @Test
    fun `other loads keep the default retries`() {
        val subtitle = Uri.parse("https://silo.test/api/v2/subtitles/1.vtt")
        assertNotEquals(C.TIME_UNSET, policy.getRetryDelayMsFor(dropped(subtitle)))
    }
}
