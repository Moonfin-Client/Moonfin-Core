package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.C
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.TransferListener
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import java.io.ByteArrayOutputStream

@RunWith(RobolectricTestRunner::class)
class BufferedReadDataSourceTest {
    private class Source(private val content: ByteArray) : DataSource {
        var reads = 0
        private var at = 0
        private var end = 0

        override fun addTransferListener(transferListener: TransferListener) = Unit
        override fun open(dataSpec: DataSpec): Long {
            at = dataSpec.position.toInt()
            end = if (dataSpec.length == C.LENGTH_UNSET.toLong()) content.size else at + dataSpec.length.toInt()
            return (end - at).toLong()
        }

        override fun read(target: ByteArray, offset: Int, length: Int): Int {
            reads++
            if (at == end) return C.RESULT_END_OF_INPUT
            val count = minOf(length, end - at)
            System.arraycopy(content, at, target, offset, count)
            at += count
            return count
        }

        override fun getUri(): Uri? = null
        override fun close() = Unit
    }

    private val content = ByteArray(200_000) { (it * 31 + it / 251).toByte() }
    private val source = Source(content)
    private val buffered = BufferedReadDataSource(source, 1024)

    private fun spec(position: Long, length: Long = C.LENGTH_UNSET.toLong()) =
        DataSpec.Builder().setUri("http://host/file").setPosition(position).setLength(length).build()

    private fun drain(step: (Int) -> Int): ByteArray {
        val out = ByteArrayOutputStream()
        var i = 0
        while (true) {
            val chunk = ByteArray(step(i++))
            val read = buffered.read(chunk, 0, chunk.size)
            if (read == C.RESULT_END_OF_INPUT) return out.toByteArray()
            out.write(chunk, 0, read)
        }
    }

    @Test
    fun `mixed read sizes return every byte in order`() {
        buffered.open(spec(0))
        assertArrayEquals(content, drain { if (it % 7 == 0) 3000 else it % 13 + 1 })
    }

    @Test
    fun `small reads don't each reach the source`() {
        buffered.open(spec(0))
        assertArrayEquals(content, drain { 4 })
        assertTrue("${source.reads} reads", source.reads < 250)
    }

    @Test
    fun `reopening elsewhere drops what was buffered`() {
        buffered.open(spec(0))
        buffered.read(ByteArray(8), 0, 8)
        buffered.close()
        buffered.open(spec(5_000, 100))
        assertArrayEquals(content.copyOfRange(5_000, 5_100), drain { 9 })
    }

    @Test
    fun `an empty read asks for nothing`() {
        buffered.open(spec(0))
        assertEquals(0, buffered.read(ByteArray(0), 0, 0))
        assertEquals(0, source.reads)
    }
}
