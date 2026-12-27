package org.moonfin.nativevideo

/**
 * Works out which byte ranges of a file Media3 reads before its first frame,
 * from the file's first bytes alone: the header up to the media, the first
 * seconds of media, and an index the extractor jumps to (Matroska Cues or an
 * MP4 moov at the end of the file). Ranges are [start, end) and come back in
 * the order they're needed, index first since it's small and the extractor
 * stops for it.
 */
internal object StartupLayout {
    private const val MAX_INDEX_BYTES = 8L * 1024 * 1024

    fun rangesFor(probe: ByteArray, contentLength: Long, mediaBytes: Long): List<LongRange> {
        val layout = matroska(probe) ?: mp4(probe) ?: Layout(mediaStart = 0, indexStart = null)
        val ranges = mutableListOf<LongRange>()
        layout.indexStart?.takeIf { it > layout.mediaStart && it < contentLength }?.let { start ->
            // Cues and an end-of-file moov run to or near the end, so a short
            // tail is taken whole.
            val end = if (contentLength - start <= MAX_INDEX_BYTES) contentLength else start + MAX_INDEX_BYTES
            ranges += start until end
        }
        val headEnd = minOf(contentLength, layout.mediaStart + mediaBytes)
        if (headEnd > probe.size) ranges += probe.size.toLong() until headEnd
        return ranges
    }

    private class Layout(val mediaStart: Long, val indexStart: Long?)

    private fun matroska(d: ByteArray): Layout? {
        if (readId(d, 0)?.first != EBML_HEADER) return null
        var p = element(d, 0)?.let { it.dataStart + it.size } ?: return null
        val segment = element(d, p.toInt()) ?: return null
        if (segment.id != SEGMENT) return null
        val segmentData = segment.dataStart
        var cues: Long? = null
        p = segmentData
        while (true) {
            // An element ending past the probe can put p beyond Int range.
            if (p >= d.size) return Layout(p, cues)
            val e = element(d, p.toInt()) ?: return Layout(p, cues)
            if (e.id == CLUSTER || e.size < 0) return Layout(p, cues)
            if (e.id == SEEK_HEAD) seekPosition(d, e, CUES)?.let { cues = segmentData + it }
            p = e.dataStart + e.size
        }
    }

    private fun seekPosition(d: ByteArray, seekHead: Element, wanted: Long): Long? {
        var p = seekHead.dataStart
        val end = minOf(seekHead.dataStart + seekHead.size, d.size.toLong())
        while (p < end) {
            val seek = element(d, p.toInt()) ?: return null
            var q = seek.dataStart
            var id: Long? = null
            var position: Long? = null
            while (q < seek.dataStart + seek.size && q < d.size) {
                val child = element(d, q.toInt()) ?: break
                val value = uint(d, child.dataStart.toInt(), child.size.toInt())
                if (child.id == SEEK_ID) id = value
                if (child.id == SEEK_POSITION) position = value
                q = child.dataStart + child.size
            }
            if (id == wanted) return position
            p = seek.dataStart + seek.size
        }
        return null
    }

    private fun mp4(d: ByteArray): Layout? {
        if (d.size < 8 || String(d, 4, 4, Charsets.ISO_8859_1) != "ftyp") return null
        var p = 0L
        var moovEnd: Long? = null
        while (p + 8 <= d.size) {
            var size = uint(d, p.toInt(), 4)
            val type = String(d, p.toInt() + 4, 4, Charsets.ISO_8859_1)
            var header = 8L
            if (size == 1L) {
                if (p + 16 > d.size) return null
                size = uint(d, p.toInt() + 8, 8)
                header = 16
            }
            if (size == 0L || size < header) return null
            when (type) {
                "moov" -> moovEnd = p + size
                // With the moov ahead of the media, the head covers both.
                // Without it, the moov follows the media at the end.
                "mdat" -> return if (moovEnd != null) {
                    Layout(maxOf(moovEnd, p + header), null)
                } else {
                    Layout(p + header, p + size)
                }
            }
            p += size
        }
        return Layout(moovEnd ?: p, null)
    }

    private class Element(val id: Long, val dataStart: Long, val size: Long)

    private fun element(d: ByteArray, at: Int): Element? {
        val (id, idLength) = readId(d, at) ?: return null
        val (size, sizeLength, unknown) = readSize(d, at + idLength) ?: return null
        return Element(id, (at + idLength + sizeLength).toLong(), if (unknown) -1 else size)
    }

    private fun readId(d: ByteArray, at: Int): Pair<Long, Int>? {
        val length = vintLength(d, at) ?: return null
        if (length > 4 || at + length > d.size) return null
        return uint(d, at, length) to length
    }

    private fun readSize(d: ByteArray, at: Int): Triple<Long, Int, Boolean>? {
        val length = vintLength(d, at) ?: return null
        if (at + length > d.size) return null
        val marker = 0x80 ushr (length - 1)
        var value = (d[at].toInt() and 0xFF and (marker - 1)).toLong()
        var allOnes = value == (marker - 1).toLong()
        for (i in 1 until length) {
            val b = d[at + i].toInt() and 0xFF
            value = (value shl 8) or b.toLong()
            allOnes = allOnes && b == 0xFF
        }
        return Triple(value, length, allOnes)
    }

    private fun vintLength(d: ByteArray, at: Int): Int? {
        if (at >= d.size) return null
        val first = d[at].toInt() and 0xFF
        if (first == 0) return null
        return Integer.numberOfLeadingZeros(first) - 23
    }

    private fun uint(d: ByteArray, at: Int, length: Int): Long {
        var value = 0L
        for (i in 0 until minOf(length, d.size - at)) value = (value shl 8) or (d[at + i].toLong() and 0xFF)
        return value
    }

    private const val EBML_HEADER = 0x1A45DFA3L
    private const val SEGMENT = 0x18538067L
    private const val SEEK_HEAD = 0x114D9B74L
    private const val SEEK_ID = 0x53ABL
    private const val SEEK_POSITION = 0x53ACL
    private const val CUES = 0x1C53BB6BL
    private const val CLUSTER = 0x1F43B675L
}
