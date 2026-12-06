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
        // Matroska parsing reads a few bytes at a time, hundreds of reads per
        // MB. They're served from this copy of the ring instead of each taking
        // the ring's lock and a file read.
        private var window: ByteArray? = null
        private var windowStart = 0L
        private var windowLength = 0

        override fun addTransferListener(transferListener: TransferListener) {
            listeners += transferListener
        }

        override fun open(dataSpec: DataSpec): Long {
            openUri = dataSpec.uri
            windowLength = 0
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
            synchronized(lock) {
                val disk = if (!unbounded || length == C.LENGTH_UNSET.toLong() || closed) {
                    0
                } else {
                    // The old ring goes first so its file doesn't count
                    // against the storage share the new one is sized from.
                    ring?.close()
                    ring = null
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
                if (disk > 0) {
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
            var at = position - windowStart
            if (at < 0 || at >= windowLength) {
                val target = window ?: ByteArray(BufferAheadRing.WINDOW_BYTES).also { window = it }
                val read = ring.read(position, target, 0, target.size)
                if (read == C.RESULT_END_OF_INPUT) return read
                windowStart = position
                windowLength = read
                at = 0L
            }
            val count = minOf(length, windowLength - at.toInt())
            System.arraycopy(window!!, at.toInt(), buffer, offset, count)
            position += count
            return count
        }

        override fun getUri(): Uri? = openUri

        override fun getResponseHeaders(): Map<String, List<String>> =
            direct?.responseHeaders ?: emptyMap()

        override fun close() {
            val source = direct
            direct = null
            reading = null
            windowLength = 0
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
    private val errorTimeoutMs: Long = ERROR_TIMEOUT_MS,
    // Tests swap in a file that fails writes.
    private val output: RandomAccessFile = RandomAccessFile(file, "rw"),
) {
    val uri: Uri get() = spec.uri

    private val lock = Object()
    // Plain files, not a FileChannel: Media3 interrupts its loader thread to
    // cancel a load, and an interrupt during a channel read closes the
    // channel for good. Writes never sync, so they stay in the page cache.
    private val input = RandomAccessFile(file, "r")
    private val origin = spec.position
    private var frontier = spec.position
    private var reader = spec.position
    private var end = length
    private var error: IOException? = null
    private var errorSinceMs = 0L
    // Volatile so the download sees a close between socket reads.
    @Volatile
    private var closed = false
    @Volatile
    private var readerWaiting = false
    private var downloaderWaiting = false
    // For the throughput line on logcat.
    private var reportAtMs = nowMs()
    private var reportFrontier = spec.position
    private var reportReader = spec.position
    private var readerStalls = 0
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

    /**
     * Up to [length] bytes at [position]. Waits for the download to reach
     * it, through the download's own retries, and fails only once the
     * download has been failing for [errorTimeoutMs].
     */
    fun read(position: Long, buffer: ByteArray, offset: Int, length: Int): Int {
        val available: Long
        synchronized(lock) {
            reader = position
            // Reads come a window at a time, so each one frees enough room
            // to be worth waking the download for.
            if (downloaderWaiting) lock.notifyAll()
            try {
                if (position >= frontier && frontier < end && !closed) readerStalls++
                while (!closed && position >= frontier && frontier < end && !errorExpired()) {
                    readerWaiting = true
                    lock.wait(WAIT_MS)
                }
            } catch (e: InterruptedException) {
                Thread.currentThread().interrupt()
                throw InterruptedIOException()
            } finally {
                readerWaiting = false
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
        synchronized(input) {
            input.seek(ringOffset)
            input.readFully(buffer, offset, count)
        }
        return count
    }

    fun close() {
        synchronized(lock) {
            closed = true
            lock.notifyAll()
        }
        thread.interrupt()
        runCatching { output.close() }
        runCatching { input.close() }
        file.delete()
    }

    private fun nowMs(): Long = System.nanoTime() / 1_000_000

    private fun errorExpired(): Boolean =
        error != null && nowMs() - errorSinceMs >= errorTimeoutMs

    private fun download(first: DataSource) {
        var source: DataSource? = first
        val buffer = ByteArray(CHUNK.toInt())
        var failures = 0
        try {
            while (true) {
                val from: Long
                val room: Long
                synchronized(lock) {
                    downloaderWaiting = true
                    while (!closed && frontier < end && frontier - reader >= capacity) {
                        report()
                        lock.wait(WAIT_MS)
                    }
                    downloaderWaiting = false
                    report()
                    from = frontier
                    room = if (closed || frontier >= end) 0 else capacity - (frontier - reader)
                }
                if (room <= 0) return
                val want = minOf(room, CHUNK, capacity - from % capacity).toInt()
                var filled = 0
                var ended = false
                var failure: IOException? = null
                try {
                    val open = source ?: upstream.createDataSource().also {
                        source = it
                        it.open(spec.buildUpon().setPosition(from).setLength(C.LENGTH_UNSET.toLong()).build())
                    }
                    // A socket read gives a few KB, and one write per chunk
                    // costs far less than one per read. A reader waiting at
                    // the frontier gets what has arrived instead.
                    while (filled < want && !closed) {
                        val read = open.read(buffer, filled, want - filled)
                        if (read == C.RESULT_END_OF_INPUT) {
                            ended = true
                            break
                        }
                        filled += read
                        if (readerWaiting) break
                    }
                } catch (e: IOException) {
                    failure = e
                }
                try {
                    if (filled > 0) {
                        output.seek(from % capacity)
                        output.write(buffer, 0, filled)
                    }
                } catch (e: IOException) {
                    // Nothing was kept, so this isn't the end yet: retry
                    // from the same place instead of ending short.
                    filled = 0
                    ended = false
                    failure = failure ?: e
                }
                synchronized(lock) {
                    if (closed) return
                    frontier = from + filled
                    if (ended) end = frontier
                    if (failure == null) {
                        error = null
                    } else if (error == null || filled > 0) {
                        // Bytes that arrived before the failure are progress,
                        // so the timeout counts from the latest failure.
                        error = failure
                        errorSinceMs = nowMs()
                    }
                    lock.notifyAll()
                }
                if (ended) return
                // A connection that delivered something starts the back-off over.
                if (failure == null || filled > 0) failures = 0
                if (failure != null) {
                    runCatching { source?.close() }
                    source = null
                    failures++
                    Thread.sleep(minOf(failures * 1000L, 5000L))
                }
            }
        } catch (_: InterruptedException) {
        } finally {
            runCatching { source?.close() }
        }
    }

    // At most one line per REPORT_MS while the ring runs. Called under lock.
    private fun report() {
        val now = nowMs()
        val elapsed = now - reportAtMs
        if (elapsed < REPORT_MS) return
        Log.i(
            TAG,
            "ring: download ${(frontier - reportFrontier) * 8 / 1000 / elapsed} Mbit/s, " +
                "read ${(reader - reportReader) * 8 / 1000 / elapsed} Mbit/s, " +
                "ahead ${maxOf(0, frontier - reader) / MB} of ${capacity / MB} MB, " +
                "reader stalls $readerStalls, error ${error?.javaClass?.simpleName}",
        )
        reportAtMs = now
        reportFrontier = frontier
        reportReader = reader
        readerStalls = 0
    }

    companion object {
        const val CHUNK = 1024L * 1024
        const val WINDOW_BYTES = 1024 * 1024
        // Matches the 20 s stream timeouts in Media3VideoView.
        const val ERROR_TIMEOUT_MS = 20_000L
        private const val SLACK_BYTES = 2L * 1024 * 1024
        private const val WAIT_MS = 500L
        private const val REPORT_MS = 10_000L
        private const val MB = 1024L * 1024
        private const val TAG = "BufferAhead"
    }
}
