import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Encodes a mounted, painted RepaintBoundary as PNG bytes.
/// The caller owns the boundary and is responsible for making it visible.
class WidgetImageRenderer {
  const new();

  Future<Uint8List> capturePng(
    GlobalKey<State<StatefulWidget>> key, {
    double pixelRatio = 1,
  }) async {
    await WidgetsBinding.instance.endOfFrame;
    final boundary = key.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary ||
        !boundary.attached ||
        !boundary.hasSize ||
        boundary.size.isEmpty) {
      throw StateError('Image boundary is unavailable');
    }

    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) throw StateError('PNG encoding failed');
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    } finally {
      image.dispose();
    }
  }
}
