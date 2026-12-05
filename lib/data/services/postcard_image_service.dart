import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:path/path.dart' as p;

String postcardId() {
  final random = Random.secure();
  return List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
}

class PostcardImageService {
  const PostcardImageService(this.root);
  final String root;

  Future<String> write(String postcard, Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    try {
      final encoded = await frame.image.toByteData(format: ui.ImageByteFormat.png);
      if (encoded == null) throw StateError('Unable to encode image');
      final relative = p.posix.join('images', 'postcards', postcard, '${postcardId()}.png');
      final file = File(p.joinAll([root, ...relative.split('/')]));
      await file.parent.create(recursive: true);
      try {
        await file.writeAsBytes(encoded.buffer.asUint8List(encoded.offsetInBytes, encoded.lengthInBytes), flush: true);
      } catch (_) {
        if (await file.exists()) await file.delete();
        rethrow;
      }
      return relative;
    } finally {
      frame.image.dispose();
      codec.dispose();
    }
  }

  Future<void> delete(String relative) async {
    if (relative.isEmpty || p.posix.isAbsolute(relative) || relative.contains('\\') || relative.split('/').contains('..') || !relative.startsWith('images/postcards/')) return;
    final file = File(p.joinAll([root, ...relative.split('/')]));
    if (await file.exists()) await file.delete();
  }
}
