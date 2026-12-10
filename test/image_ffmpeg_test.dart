import 'dart:typed_data';

import 'package:image_ffmpeg/image_ffmpeg.dart';
import 'package:telosnex_ffmpeg/telosnex_ffmpeg.dart' as telosnex;
import 'package:test/test.dart';

void main() {
  test('the old names are the telosnex_ffmpeg types', () {
    expect(ImageFfmpeg, telosnex.TelosnexFfmpeg);
    expect(ImageFfmpegWeb, telosnex.TelosnexFfmpegWeb);
  });

  test(
    'ImageFfmpeg encodes, probes and decodes through telosnex_ffmpeg',
    () async {
      final pixels = Uint8List(4 * 3 * 4);
      for (var i = 0; i < pixels.length; i += 4) {
        pixels.setAll(i, [200, 40, 10, 255]);
      }
      final png = await ImageFfmpeg.encodePng(
        RgbaImage(width: 4, height: 3, stride: 16, bytes: pixels),
      );
      final info = await ImageFfmpeg.probeImage(png);
      expect(info.format, ImageFormat.png);
      expect([info.width, info.height], [4, 3]);
      final decoded = await ImageFfmpeg.decodeImage(png);
      expect(decoded.bytes.sublist(0, 4), [200, 40, 10, 255]);
      expect((await ImageFfmpeg.capabilities).canDecodeAudio, isTrue);
    },
  );
}
