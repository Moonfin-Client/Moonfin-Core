package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.TransferListener

/**
 * Serves small reads from memory. An extractor asks for a few bytes at a time,
 * and media3's file source turns each ask into its own system call, which cost
 * a slow TV over a second of CPU before its first frame. HTTP sources don't
 * need this since their stream already buffers.
 */
@UnstableApi
internal class BufferedReadDataSource(
    private val upstream: DataSource,
    bufferBytes: Int = DEFAULT_BUFFER_BYTES,
) : DataSource {
    private val buffer = ByteArray(bufferBytes)
    private var position = 0
    private var limit = 0

    override fun addTransferListener(transferListener: TransferListener) =
        upstream.addTransferListener(transferListener)

    override fun open(dataSpec: DataSpec): Long {
        position = 0
        limit = 0
        return upstream.open(dataSpec)
    }

    override fun read(target: ByteArray, offset: Int, length: Int): Int {
        if (length == 0) return 0
        if (position == limit) {
            // A read as big as the buffer gains nothing from passing through it.
            if (length >= buffer.size) return upstream.read(target, offset, length)
            val read = upstream.read(buffer, 0, buffer.size)
            if (read == C.RESULT_END_OF_INPUT) return read
            position = 0
            limit = read
        }
        val count = minOf(length, limit - position)
        System.arraycopy(buffer, position, target, offset, count)
        position += count
        return count
    }

    override fun getUri(): Uri? = upstream.uri

    override fun getResponseHeaders(): Map<String, List<String>> = upstream.responseHeaders

    override fun close() {
        position = 0
        limit = 0
        upstream.close()
    }

    class Factory(private val upstream: DataSource.Factory) : DataSource.Factory {
        override fun createDataSource(): DataSource = BufferedReadDataSource(upstream.createDataSource())
    }

    private companion object {
        const val DEFAULT_BUFFER_BYTES = 64 * 1024
    }
}
