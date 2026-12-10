import 'dart:io';

import 'package:image_ffmpeg/image_ffmpeg.dart';

/// Prints the size and format of the image files given as arguments.
Future<void> main(List<String> args) async {
  for (final path in args) {
    final info = await ImageFfmpeg.probeImage(await File(path).readAsBytes());
    print('$path: ${info.format} ${info.width}x${info.height}');
  }
}
