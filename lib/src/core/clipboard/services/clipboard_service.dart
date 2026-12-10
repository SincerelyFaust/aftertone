import 'package:flutter/services.dart';

/// Access to the platform clipboard, independent of feature content.
class ClipboardService {
  const new();

  Future<void> copyText(String text) =>
      Clipboard.setData(ClipboardData(text: text));
}
