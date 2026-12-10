/// The image API of `telosnex_ffmpeg` under the names of `image_ffmpeg`.
///
/// `image_ffmpeg` 1.2 has no native or Wasm code of its own. It depends on
/// `telosnex_ffmpeg`, which builds or downloads the FFmpeg library.
/// [ImageFfmpeg] is [TelosnexFfmpeg], so it also has the audio API, and
/// [ImageFfmpegWeb] is [TelosnexFfmpegWeb].
library;

import 'package:telosnex_ffmpeg/telosnex_ffmpeg.dart';

export 'package:telosnex_ffmpeg/telosnex_ffmpeg.dart'
    show
        AudioCodec,
        BoxAverageAlphaMode,
        EncodedImage,
        FfmpegCapabilities,
        FfmpegException,
        FfmpegRuntime,
        ImageCrop,
        ImageFillRect,
        ImageFormat,
        ImageInfo,
        ImageOrientation,
        ImageOutput,
        JpegChroma,
        JpegImageOutput,
        PcmAudio,
        PngImageOutput,
        RgbaImage,
        ScaleFilter,
        TelosnexFfmpeg,
        TelosnexFfmpegWeb;

/// The old name of [TelosnexFfmpeg].
typedef ImageFfmpeg = TelosnexFfmpeg;

/// The old name of [TelosnexFfmpegWeb].
typedef ImageFfmpegWeb = TelosnexFfmpegWeb;
