package org.moonfin.nativevideo

import androidx.media3.common.MimeTypes
import androidx.media3.exoplayer.mediacodec.MediaCodecInfo
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector

internal const val VC1_ALIAS_MIME = "video/vc1"

/**
 * Decoder types to offer for a track type that no decoder declares.
 *
 * - Media3 tags VC-1 tracks video/wvc1 and only matches decoders declared under
 *   that name, so some MediaTek TVs that list their VC-1 decoder as video/VC1
 *   never get to use it.
 * - Media3 tags MPEG-4 Part 2 in Matroska's V_MS/VFW/FOURCC form with the DIVX
 *   FourCC video/divx, which no Android decoder declares. It is the same
 *   bitstream that the MPEG-4 decoders take as video/mp4v-es, and the one
 *   Media3's AVI extractor already hands them.
 */
private val VIDEO_DECODER_ALIASES = mapOf(
    MimeTypes.VIDEO_VC1 to VC1_ALIAS_MIME,
    MimeTypes.VIDEO_DIVX to MimeTypes.VIDEO_MP4V,
)

/**
 * When nothing answers to a track's type, offers the decoders of its alias
 * (see [VIDEO_DECODER_ALIASES]) under that type. The codec is still configured
 * with the type it declared.
 */
internal class VideoAliasMediaCodecSelector(
    private val delegate: MediaCodecSelector,
) : MediaCodecSelector {
    override fun getDecoderInfos(
        mimeType: String,
        requiresSecureDecoder: Boolean,
        requiresTunnelingDecoder: Boolean,
    ): List<MediaCodecInfo> {
        val infos = delegate.getDecoderInfos(
            mimeType,
            requiresSecureDecoder,
            requiresTunnelingDecoder,
        )
        val alias = VIDEO_DECODER_ALIASES[mimeType]
        if (infos.isNotEmpty() || alias == null) return infos
        return delegate.getDecoderInfos(
            alias,
            requiresSecureDecoder,
            requiresTunnelingDecoder,
        ).map { info ->
            MediaCodecInfo.newInstance(
                info.name,
                mimeType,
                info.codecMimeType,
                info.capabilities,
                info.hardwareAccelerated,
                info.softwareOnly,
                info.vendor,
                !info.adaptive,
                info.secure,
            )
        }
    }
}
