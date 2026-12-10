# image_ffmpeg

The image API of [telosnex_ffmpeg](https://pub.dev/packages/telosnex_ffmpeg)
under its `image_ffmpeg` names. `telosnex_ffmpeg` is the same package,
renamed, with audio decoding added.

Since 1.2.0, this package has no native or Wasm code of its own. It depends on
`telosnex_ffmpeg`, which builds or downloads the FFmpeg library for each
platform and the web. `ImageFfmpeg` is a type alias of `TelosnexFfmpeg`, and
`ImageFfmpegWeb` is a type alias of `TelosnexFfmpegWeb`. All other types have
the same names in both packages.

```dart
import 'package:image_ffmpeg/image_ffmpeg.dart';

final info = await ImageFfmpeg.probeImage(bytes);
final rgba = await ImageFfmpeg.decodeImage(bytes, maxWidth: 512, maxHeight: 512);
```

New code can depend on `telosnex_ffmpeg` directly. Its README has the full
API, the supported formats and the platform notes.

## Changes from 1.1

- The C library is `telosnex_ffmpeg` and its functions start with
  `telosnex_ffmpeg_`. `package:image_ffmpeg/image_ffmpeg_bindings_generated.dart`
  is removed; use `package:telosnex_ffmpeg/telosnex_ffmpeg_bindings_generated.dart`.
- On Flutter web, the build puts the web files in `web/kiln/telosnex_ffmpeg/`
  of the app. You can delete `web/kiln/image_ffmpeg/`.
- Plain Dart browser apps serve the four files from `lib/web/` of
  `telosnex_ffmpeg`, and point `ImageFfmpegWeb.workerUri` at
  `telosnex_ffmpeg_worker.mjs`.
