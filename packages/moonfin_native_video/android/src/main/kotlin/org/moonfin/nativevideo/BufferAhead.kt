package org.moonfin.nativevideo

import android.net.Uri
import android.os.StatFs
import android.util.Log
import androidx.media3.common.C
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.TransferListener
import java.io.File
import java.io.IOException
import java.io.InterruptedIOException
import java.io.RandomAccessFile
import java.nio.ByteBuffer

/** How many bytes the disk ring holds past what Media3 keeps in memory. */
internal object BufferAheadPlan {
    const val WHOLE = -1
    private const val MIN_DISK_BYTES = 16L * 1024 * 1024

    /**
     * 0 when memory already covers [seconds]. [bitrate] is the server's figure
     * for the source in bits per second. [storageCap] is the share of free
     * storage the ring may take.
     */
    fun diskBytes(
        seconds: Int,
        contentLength: Long,
        bitrate: Long,
        memoryBytes: Long,
        storageCap: Long,
    ): Long {
        if (seconds == 0 || contentLength <= 0 || storageCap <= 0) return 0
        val wanted = if (seconds == WHOLE) {
            contentLength
        } else {
            if (bitrate <= 0) return 0
            seconds * bitrate / 8 - memoryBytes
        }
        val bytes = minOf(wanted, storageCap)
        return if (bytes < MIN_DISK_BYTES) 0 else bytes
    }
}

/**
 * Feeds the main progressive stream to Media3 through a ring file that a
 * background download keeps filled up to the buffer-ahead choice, so the
 * read-ahead isn't capped by the heap. Bounded reads, streams of unknown
 * length and choices memory already covers go straight to [upstream].
 */
internal class BufferAheadSource(
    private val upstream: DataSource.Factory,
    private val dir: File,
    val uri: Uri,
    val seconds: Int,
    private val bitrate: Long,
    private val memoryBytes: Long,
    private val storageCap: () -> Long = { StatFs(dir.path).availableBytes / 4 },
) : DataSource.Factory {
    private val lock = Any()
    private var ring: BufferAheadRing? = null
    private var closed = false

    override fun createDataSource(): DataSource = Reader()

    /** The live ring's size in bytes, or 0 when none has started. */
    fun ringCapacity(): Long = synchronized(lock) { ring?.capacity ?: 0 }

    /** Bytes the ring holds past the player's read position, 0 without one. */
    fun ringAheadBytes(): Long = synchronized(lock) { ring?.aheadBytes() ?: 0 }

    fun close() {
        synchronized(lock) {
            closed = true
            ring?.close()
            ring = null
        }
    }

    private companion object {
        const val TAG = "BufferAhead"
    }

    private inner class Reader : DataSource {
        private val listeners = mutableListOf<TransferListener>()
        private var openUri: Uri? = null
        private var direct: DataSource? = null
        private var reading: BufferAheadRing? = null
        private var position = 0L

        override fun addTransferListener(transferListener: TransferListener) {
            listeners += transferListener
        }

        override fun open(dataSpec: DataSpec): Long {
            openUri = dataSpec.uri
            val unbounded = dataSpec.length == C.LENGTH_UNSET.toLong()
            val current = synchronized(lock) { ring }
            if (unbounded && current != null && current.uri == dataSpec.uri &&
                current.covers(dataSpec.position)
            ) {
                reading = current
                position = dataSpec.position
                current.moveReader(position)
                Log.i(TAG, "open at ${dataSpec.position}: from ring")
                return current.length - position
            }
            val source = upstream.createDataSource()
            // Media3's bandwidth meter counts a transfer from its start, so it
            // has to be listening before the open.
            listeners.forEach(source::addTransferListener)
            val length = source.open(dataSpec)
            val disk = if (!unbounded || length == C.LENGTH_UNSET.toLong()) {
                0
            } else {
                BufferAheadPlan.diskBytes(
                    seconds,
                    dataSpec.position + length,
                    bitrate,
                    memoryBytes,
                    runCatching(storageCap).getOrDefault(0),
                )
            }
            // On logcat because the app's own log isn't readable over adb.
            Log.i(TAG, "open at ${dataSpec.position}: unbounded=$unbounded length=$length disk=$disk")
            synchronized(lock) {
                if (disk > 0 && !closed) {
                    ring?.close()
                    dir.mkdirs()
                    val next = BufferAheadRing(
                        File.createTempFile("ring", ".bin", dir),
                        disk,
                        source,
                        dataSpec,
                        dataSpec.position + length,
                        upstream,
                    )
                    ring = next
                    reading = next
                    position = dataSpec.position
                    return length
                }
            }
            direct = source
            return length
        }

        override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
            if (length == 0) return 0
            direct?.let { return it.read(buffer, offset, length) }
            val ring = reading ?: throw IOException("Buffer ahead reader isn't open")
            val read = ring.read(position, buffer, offset, length)
            if (read > 0) position += read
            return read
        }

        override fun getUri(): Uri? = openUri

        override fun getResponseHeaders(): Map<String, List<String>> =
            direct?.responseHeaders ?: emptyMap()

        override fun close() {
            val source = direct
            direct = null
            reading = null
            source?.close()
        }
    }
}

/**
 * A fixed size file used as a ring: content byte p lives at p % capacity.
 * One thread downloads ahead, never more than [capacity] past the reader, so
 * the reader's bytes are never overwritten.
 */
internal class BufferAheadRing(
    private val file: File,
    val capacity: Long,
    firstSource: DataSource,
    private val spec: DataSpec,
    val length: Long,
    private val upstream: DataSource.Factory,
) {
    val uri: Uri get() = spec.uri

    private val lock = Object()
    private val channel = RandomAccessFile(file, "rw").channel
    private val origin = spec.position
    private var frontier = spec.position
    private var reader = spec.position
    private var end = length
    private var error: IOException? = null
    private var closed = false
    private val thread = Thread({ download(firstSource) }, "BufferAhead").apply {
        isDaemon = true
        start()
    }

    fun covers(position: Long): Boolean = synchronized(lock) {
        // A write in flight may be overwriting up to CHUNK bytes past the
        // oldest kept byte, so those don't count as kept.
        !closed && position >= maxOf(origin, frontier - capacity + CHUNK) &&
            position <= frontier + SLACK_BYTES
    }

    // The reader waiting past the frontier holds nothing ahead.
    fun aheadBytes(): Long = synchronized(lock) { maxOf(0, frontier - reader) }

    fun moveReader(position: Long) = synchronized(lock) {
        reader = position
        lock.notifyAll()
    }

    fun read(position: Long, buffer: ByteArray, offset: Int, length: Int): Int {
        val available: Long
        synchronized(lock) {
            reader = position
            lock.notifyAll()
            try {
                while (!closed && position >= frontier && frontier < end && error == null) {
                    lock.wait(WAIT_MS)
                }
            } catch (e: InterruptedException) {
                Thread.currentThread().interrupt()
                throw InterruptedIOException()
            }
            if (closed) throw IOException("Buffer ahead ring closed")
            if (position >= end) return C.RESULT_END_OF_INPUT
            if (position >= frontier) throw error ?: IOException("Buffer ahead starved")
            // The download never runs more than a ring past the reader, so only
            // a position behind it can have been overwritten.
            if (position < frontier - capacity) throw IOException("Buffer ahead data overwritten")
            available = frontier - position
        }
        val ringOffset = position % capacity
        val count = minOf(length.toLong(), available, capacity - ringOffset).toInt()
        val target = ByteBuffer.wrap(buffer, offset, count)
        var at = ringOffset
        while (target.hasRemaining()) {
            val read = channel.read(target, at)
            if (read < 0) throw IOException("Buffer ahead ring is short")
            at += read
        }
        return count
    }

    fun close() {
        synchronized(lock) {
            closed = true
            lock.notifyAll()
        }
        thread.interrupt()
        runCatching { channel.close() }
        file.delete()
    }

    private fun download(first: DataSource) {
        var source: DataSource? = first
        val buffer = ByteArray(CHUNK.toInt())
        var failures = 0
        try {
            while (true) {
                val from: Long
                val room: Long
                synchronized(lock) {
                    while (!closed && frontier < end && frontier - reader >= capacity) lock.wait(WAIT_MS)
                    from = frontier
                    room = if (closed || frontier >= end) 0 else capacity - (frontier - reader)
                }
                if (room <= 0) return
                try {
                    val open = source ?: upstream.createDataSource().also {
                        it.open(spec.buildUpon().setPosition(from).setLength(C.LENGTH_UNSET.toLong()).build())
                        source = it
                    }
                    val want = minOf(room, CHUNK, capacity - from % capacity).toInt()
                    val read = open.read(buffer, 0, want)
                    if (read == C.RESULT_END_OF_INPUT) {
                        synchronized(lock) {
                            end = from
                            lock.notifyAll()
                        }
                        return
                    }
                    val data = ByteBuffer.wrap(buffer, 0, read)
                    var at = from % capacity
                    while (data.hasRemaining()) at += channel.write(data, at)
                    synchronized(lock) {
                        frontier = from + read
                        error = null
                        lock.notifyAll()
                    }
                    failures = 0
                } catch (e: IOException) {
                    runCatching { source?.close() }
                    source = null
                    synchronized(lock) {
                        if (closed) return
                        error = e
                        lock.notifyAll()
                    }
                    failures++
                    Thread.sleep(minOf(failures * 1000L, 5000L))
                }
            }
        } catch (_: InterruptedException) {
        } finally {
            runCatching { source?.close() }
        }
    }

    companion object {
        const val CHUNK = 256L * 1024
        private const val SLACK_BYTES = 2L * 1024 * 1024
        private const val WAIT_MS = 500L
    }
}
