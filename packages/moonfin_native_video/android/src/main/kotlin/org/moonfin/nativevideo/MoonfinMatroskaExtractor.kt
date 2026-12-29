package org.moonfin.nativevideo

import android.util.SparseArray
import androidx.annotation.OptIn
import androidx.media3.common.C
import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
import androidx.media3.common.util.ParsableByteArray
import androidx.media3.common.util.UnstableApi
import androidx.media3.common.util.Util
import androidx.media3.extractor.Extractor
import androidx.media3.extractor.ExtractorInput
import androidx.media3.extractor.ExtractorOutput
import androidx.media3.extractor.ExtractorsFactory
import androidx.media3.extractor.ForwardingExtractor
import androidx.media3.extractor.PositionHolder
import androidx.media3.extractor.TrackOutput
import androidx.media3.extractor.mkv.EbmlProcessor
import androidx.media3.extractor.mkv.MatroskaExtractor
import androidx.media3.extractor.text.SubtitleParser
import io.github.peerless2012.ass.media.AssHandler
import io.github.peerless2012.ass.media.type.AssRenderType
import java.io.EOFException
import java.util.regex.Pattern

/**
 * The Matroska extractor with Moonfin additions on top of media3's.
 *
 * It captures Dolby Vision block additions. A dual layer profile 7 MKV keeps
 * its enhancement layer and RPU in BlockAdditional elements, which the stock
 * extractor discards, so without this hook the DoVi compat chain never sees
 * an RPU to convert in those files.
 *
 * It tolerates zlib compressed PGS subtitle tracks. The stock extractor
 * rejects the whole file over any compression other than header stripping,
 * even though media3's own PGS parser inflates zlib samples on its own, so
 * those tracks are waved through and the parser downstream does the rest.
 *
 * It tags DivX and Xvid video stored the AVI way (V_MS/VFW/FOURCC) as
 * video/mp4v-es, like media3's AVI extractor does. The stock extractor says
 * video/divx or video/x-unknown, which no decoder takes.
 *
 * It also carries the ASS attachment and dialogue handling from ass-media's
 * AssMatroskaExtractor. That class is final and this subclass needs the same
 * seat, so its behavior lives here instead, kept line for line where possible
 * so library updates stay easy to mirror.
 */
@UnstableApi
class MoonfinMatroskaExtractor(
    subtitleParserFactory: SubtitleParser.Factory,
    private val assHandler: AssHandler,
    private val assDialogue: AssDialogueQueue,
    private val onAssDialogueLoaded: (() -> Unit)? = null,
) : MatroskaExtractor(subtitleParserFactory) {

    /**
     * Receives the raw bytes of every block addition on a Dolby Vision video
     * track, along with the track number its output was created with and the
     * NAL length field size its samples use. The buffer is reused between
     * calls, so the listener has to consume it before returning.
     */
    var doviBlockAdditionalListener:
        ((trackNumber: Int, nalLengthFieldSize: Int, data: ByteArray, length: Int) -> Unit)? = null

    private var doviBlockAdditional = ByteArray(0)

    private var currentAttachmentName: String? = null
    private var currentAttachmentMime: String? = null

    /**
     * Where the Segment's content ends, or [C.INDEX_UNSET] while unknown. A
     * Segment of unknown size never gets one. The extractor survives seeks,
     * so this stays known after the reader's element stack is reset.
     */
    internal var segmentEndPosition = C.INDEX_UNSET.toLong()
        private set

    internal val subtitleSample = subtitleSampleField.get(this) as ParsableByteArray

    /**
     * Does what [MatroskaExtractor.read] does when the input ends cleanly.
     * A TrueHD track holds its samples back in groups of 16, and the last
     * group only goes out here.
     */
    internal fun outputPendingSampleMetadata() {
        @Suppress("UNCHECKED_CAST")
        val tracks = tracksField.get(this) as SparseArray<Track>
        for (i in 0 until tracks.size()) {
            val track = tracks.valueAt(i)
            checkNotNull(track.output)
            track.outputPendingSampleMetadata()
        }
    }

    override fun handleBlockAdditionalData(
        track: Track,
        blockAdditionalId: Int,
        input: ExtractorInput,
        contentSize: Int,
    ) {
        val listener = doviBlockAdditionalListener
        // Only a track that declared a Dolby Vision configuration carries an
        // enhancement layer worth reading. Kotlin treats the field as never
        // null, so the nullable local is what keeps the check.
        val dolbyVisionConfig: ByteArray? = track.dolbyVisionConfigBytes
        if (listener == null ||
            track.type != C.TRACK_TYPE_VIDEO ||
            dolbyVisionConfig == null
        ) {
            super.handleBlockAdditionalData(track, blockAdditionalId, input, contentSize)
            return
        }
        if (doviBlockAdditional.size < contentSize) {
            doviBlockAdditional = ByteArray(contentSize)
        }
        input.readFully(doviBlockAdditional, 0, contentSize)
        listener(track.number, track.nalUnitLengthFieldLength, doviBlockAdditional, contentSize)
    }

    override fun integerElement(id: Int, value: Long) {
        // Only PGS gets waved through. Every other track type keeps the
        // stock rejection, since nothing downstream could decompress it.
        if (id == ID_CONTENT_COMPRESSION_ALGORITHM &&
            value == CONTENT_COMP_ALGO_ZLIB &&
            getCurrentTrack(id).codecId == CODEC_ID_PGS
        ) {
            return
        }
        super.integerElement(id, value)
    }

    override fun getElementType(id: Int): Int {
        return when (id) {
            ID_ATTACHMENTS -> EbmlProcessor.ELEMENT_TYPE_MASTER
            ID_ATTACHED_FILE -> EbmlProcessor.ELEMENT_TYPE_MASTER
            ID_FILE_NAME -> EbmlProcessor.ELEMENT_TYPE_STRING
            ID_FILE_MIME_TYPE -> EbmlProcessor.ELEMENT_TYPE_STRING
            ID_FILE_DATA -> EbmlProcessor.ELEMENT_TYPE_BINARY
            else -> super.getElementType(id)
        }
    }

    override fun isLevel1Element(id: Int): Boolean {
        return super.isLevel1Element(id) || id == ID_ATTACHMENTS
    }

    override fun startMasterElement(id: Int, contentPosition: Long, contentSize: Long) {
        when (id) {
            ID_EBML -> {
                if (assHandler.renderType != AssRenderType.CUES) {
                    val currentOutput = extractorOutputField.get(this) as ExtractorOutput
                    if (currentOutput !is AssDialogueExtractorOutput) {
                        extractorOutputField.set(
                            this,
                            AssDialogueExtractorOutput(
                                currentOutput, assDialogue, this, onAssDialogueLoaded,
                            ),
                        )
                    }
                }
                super.startMasterElement(id, contentPosition, contentSize)
            }
            ID_SEGMENT -> {
                super.startMasterElement(id, contentPosition, contentSize)
                segmentEndPosition =
                    if (contentSize > 0 && !isUnknownEbmlSize(contentSize)) {
                        contentPosition + contentSize
                    } else {
                        C.INDEX_UNSET.toLong()
                    }
            }
            ID_ATTACHED_FILE -> clearAttachment()
            else -> super.startMasterElement(id, contentPosition, contentSize)
        }
    }

    override fun endMasterElement(id: Int) {
        when (id) {
            ID_VIDEO -> {
                // The overlay renderer needs the video dimensions very early.
                val track = getCurrentTrack(id)
                assHandler.setVideoSize(track.width, track.height)
                super.endMasterElement(id)
            }
            ID_TRACK_ENTRY -> {
                val track = getCurrentTrack(id)
                super.endMasterElement(id)
                // The format only goes out at the end of the track list.
                if (track.codecId == CODEC_ID_FOURCC) {
                    track.format = mpeg4FourCcFormat(track.format, track.codecPrivate)
                }
            }
            ID_ATTACHED_FILE -> clearAttachment()
            else -> super.endMasterElement(id)
        }
    }

    override fun stringElement(id: Int, value: String) {
        when (id) {
            ID_FILE_NAME -> currentAttachmentName = value
            ID_FILE_MIME_TYPE -> currentAttachmentMime = value
            else -> super.stringElement(id, value)
        }
    }

    override fun binaryElement(id: Int, contentSize: Int, input: ExtractorInput) {
        when (id) {
            ID_FILE_DATA -> {
                val attachmentName = requireNotNull(currentAttachmentName)
                val attachmentMime = requireNotNull(currentAttachmentMime)

                if (attachmentMime in fontMimeTypes) {
                    val data = ByteArray(contentSize)
                    input.readFully(data, 0, contentSize)
                    // ass_add_font reallocs the library font table, so it must
                    // not run while the overlay is inside ass_render_frame.
                    synchronized(assHandler) { assHandler.addFont(attachmentName, data) }
                } else {
                    input.skipFully(contentSize)
                }
            }
            else -> super.binaryElement(id, contentSize, input)
        }
    }

    private fun clearAttachment() {
        currentAttachmentName = null
        currentAttachmentMime = null
    }

    companion object {
        const val ID_CONTENT_COMPRESSION_ALGORITHM = 0x4254
        const val CONTENT_COMP_ALGO_ZLIB = 0L
        const val CODEC_ID_PGS = "S_HDMV/PGS"

        const val ID_EBML = 0x1A45DFA3
        const val ID_SEGMENT = 0x18538067
        const val ID_VIDEO = 0xE0
        const val ID_TRACK_ENTRY = 0xAE
        const val CODEC_ID_FOURCC = "V_MS/VFW/FOURCC"
        const val ID_ATTACHMENTS = 0x1941A469
        const val ID_ATTACHED_FILE = 0x61A7
        const val ID_FILE_NAME = 0x466E
        const val ID_FILE_MIME_TYPE = 0x4660
        const val ID_FILE_DATA = 0x465C

        // An EBML size with every value bit set, at any of its 8 widths, means
        // the size is unknown, as in a live or still-recording file.
        fun isUnknownEbmlSize(size: Long): Boolean =
            (1..8).any { width -> size == (1L shl (7 * width)) - 1 }

        val fontMimeTypes = listOf(
            "font/ttf",
            "font/otf",
            "font/sfnt",
            "font/woff",
            "font/woff2",
            "application/font-sfnt",
            "application/font-woff",
            "application/x-truetype-font",
            "application/vnd.ms-opentype",
            "application/x-font-ttf",
        )

        val extractorOutputField =
            MatroskaExtractor::class.java.getDeclaredField("extractorOutput").apply {
                isAccessible = true
            }
        val subtitleSampleField =
            MatroskaExtractor::class.java.getDeclaredField("subtitleSample").apply {
                isAccessible = true
            }
        val tracksField =
            MatroskaExtractor::class.java.getDeclaredField("tracks").apply {
                isAccessible = true
            }
    }
}

private const val BITMAP_INFO_HEADER_SIZE = 40
private const val BITMAP_INFO_FOURCC_OFFSET = 16

/**
 * The FourCCs of MPEG-4 Part 2 video. 3VID and DIV1 are left out, since they
 * can also be Microsoft's MPEG-4 v3 and v1, which an MPEG-4 decoder can't play.
 */
internal val MPEG4_PART2_FOURCCS = setOf(
    "DIVX", "DX50", "FMP4", "XVID",
    "XVIX", "MP4V", "MP4S", "M4S2", "3IV2", "UMP4",
)

/**
 * [format] as video/mp4v-es when [codecPrivate], a BITMAPINFOHEADER and any
 * codec data after it, names an MPEG-4 Part 2 FourCC.
 */
internal fun mpeg4FourCcFormat(format: Format, codecPrivate: ByteArray): Format {
    val fourCc = String(codecPrivate, BITMAP_INFO_FOURCC_OFFSET, 4, Charsets.US_ASCII)
    if (fourCc.uppercase() !in MPEG4_PART2_FOURCCS) return format
    return format.buildUpon()
        .setSampleMimeType(MimeTypes.VIDEO_MP4V)
        .setInitializationData(listOfNotNull(mpeg4VolHeader(codecPrivate)))
        .build()
}

/**
 * The codec data from its first start code on, or null without a VOL header
 * (start codes 20 to 2F). Some files keep that header only here and won't
 * decode without it, and data without one would get in the way of the stream's.
 */
private fun mpeg4VolHeader(codecPrivate: ByteArray): ByteArray? {
    val startCodes = (BITMAP_INFO_HEADER_SIZE..codecPrivate.size - 4).filter {
        codecPrivate[it] == 0.toByte() &&
            codecPrivate[it + 1] == 0.toByte() &&
            codecPrivate[it + 2] == 1.toByte()
    }
    if (startCodes.none { codecPrivate[it + 3] in 0x20..0x2F }) return null
    return codecPrivate.copyOfRange(startCodes.first(), codecPrivate.size)
}

/** Swaps media3's Matroska extractor for [MoonfinMatroskaExtractor]. */
@OptIn(UnstableApi::class)
fun ExtractorsFactory.withMoonfinMkvSupport(
    assSubtitleParserFactory: SubtitleParser.Factory,
    assHandler: AssHandler,
    assDialogue: AssDialogueQueue,
    onAssDialogueLoaded: (() -> Unit)? = null,
): ExtractorsFactory {
    return ExtractorsFactory {
        val extractors = createExtractors()
        extractors.forEachIndexed { index, extractor ->
            if (extractor is MatroskaExtractor) {
                // Must keep the extractor order.
                extractors[index] = TrailingDataTolerantExtractor(
                    MoonfinMatroskaExtractor(
                        assSubtitleParserFactory, assHandler, assDialogue, onAssDialogueLoaded,
                    ),
                )
            }
        }
        extractors
    }
}

/**
 * Ends the file where its Segment ends, the way ffmpeg does.
 *
 * Some MKVs carry a few stray bytes after the Segment, like a line break left
 * by a tool that appended to the file. The stock reader keeps parsing past the
 * Segment, takes those bytes for the start of another element and runs off
 * the end of the file. That EOFException is an I/O error, so the loader
 * retries the same spot until playback fails, close to the end of the video.
 *
 * Running out of file once the Segment is over loses nothing, so it is
 * reported as a normal end of input. An EOFException inside the Segment, from
 * a file that really is cut short, is still thrown.
 */
@UnstableApi
internal class TrailingDataTolerantExtractor(
    private val delegate: MoonfinMatroskaExtractor,
) : ForwardingExtractor(delegate) {
    override fun read(input: ExtractorInput, seekPosition: PositionHolder): Int {
        return try {
            super.read(input, seekPosition)
        } catch (e: EOFException) {
            val segmentEnd = delegate.segmentEndPosition
            if (segmentEnd == C.INDEX_UNSET.toLong() || input.position < segmentEnd) throw e
            delegate.outputPendingSampleMetadata()
            Extractor.RESULT_END_OF_INPUT
        }
    }
}

/**
 * Wraps every subtitle track so its ASS dialogue reaches the overlay renderer.
 * Mirrors ass-media's AssSubtitleExtractorOutput, retyped to the extractor above.
 */
@UnstableApi
private class AssDialogueExtractorOutput(
    private val delegate: ExtractorOutput,
    private val assDialogue: AssDialogueQueue,
    private val extractor: MoonfinMatroskaExtractor,
    private val onAssDialogueLoaded: (() -> Unit)?,
) : ExtractorOutput by delegate {
    override fun track(id: Int, type: Int): TrackOutput {
        return if (type == C.TRACK_TYPE_TEXT) {
            // Whether the subtitle track is ASS is unknown at this point, so
            // every subtitle track gets wrapped.
            AssDialogueTrackOutput(
                delegate.track(id, type), assDialogue, extractor, onAssDialogueLoaded,
            )
        } else {
            delegate.track(id, type)
        }
    }
}

/**
 * Reads the timing and dialogue out of each ASS sample for the overlay
 * renderer. Parses like ass-media's AssTrackOutput, but queues the line
 * rather than waiting for the libass lock.
 */
@UnstableApi
private class AssDialogueTrackOutput(
    private val delegate: TrackOutput,
    private val assDialogue: AssDialogueQueue,
    private val extractor: MoonfinMatroskaExtractor,
    private val onAssDialogueLoaded: (() -> Unit)?,
) : TrackOutput by delegate {

    private var isAss = false

    private var trackId: String? = null

    private var epoch = 0

    override fun format(format: Format) {
        if (format.sampleMimeType == MimeTypes.TEXT_SSA || format.codecs == MimeTypes.TEXT_SSA) {
            isAss = true
            trackId = format.id
            epoch = assDialogue.epoch
        }
        delegate.format(format)
    }

    override fun sampleMetadata(
        timeUs: Long,
        flags: Int,
        size: Int,
        offset: Int,
        cryptoData: TrackOutput.CryptoData?,
    ) {
        if (isAss && timeUs != C.TIME_UNSET) {
            val sample = extractor.subtitleSample
            val endIndex = findTokenIndex(sample.data, 1)
            val lineIndex = findTokenIndex(sample.data, 2)

            val rawDuration = sample.data.decodeToString(endIndex, lineIndex - 1)
            val durationUs = parseTimecodeUs(rawDuration)

            assDialogue.add(
                epoch = epoch,
                trackId = trackId,
                startMs = timeUs / 1000,
                durationMs = durationUs / 1000,
                data = sample.data,
                offset = lineIndex,
                length = sample.limit() - lineIndex,
            )
            onAssDialogueLoaded?.invoke()
        }
        delegate.sampleMetadata(timeUs, flags, size, offset, cryptoData)
    }

    private fun parseTimecodeUs(timeString: String): Long {
        val matcher = SSA_TIMECODE_PATTERN.matcher(timeString.trim { it <= ' ' })
        if (!matcher.matches()) {
            return C.TIME_UNSET
        }
        var timestampUs =
            Util.castNonNull(matcher.group(1)).toLong() * 60 * 60 * C.MICROS_PER_SECOND
        timestampUs += Util.castNonNull(matcher.group(2)).toLong() * 60 * C.MICROS_PER_SECOND
        timestampUs += Util.castNonNull(matcher.group(3)).toLong() * C.MICROS_PER_SECOND
        timestampUs += Util.castNonNull(matcher.group(4)).toLong() * 10000
        return timestampUs
    }

    private fun findTokenIndex(array: ByteArray, tokenNumber: Int): Int {
        if (tokenNumber == 0) return 0
        var tokensFound = 0
        array.forEachIndexed { index, byte ->
            if (byte == COMMA && ++tokensFound == tokenNumber) {
                return index + 1
            }
        }
        return 0
    }

    private companion object {
        val SSA_TIMECODE_PATTERN: Pattern =
            Pattern.compile("""(?:(\d+):)?(\d+):(\d+)[:.](\d+)""")

        const val COMMA = ','.code.toByte()
    }
}
