import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

/// Native document pickers. Access is granted by the system picker, not by
/// broad storage or photo permissions.
class FileService {
  const new();

  Future<({String name, Uint8List bytes})?> pickJson({
    required int maxBytes,
  }) async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (file == null) return null;
    final length = await file.length();
    if (length != null && length > maxBytes) {
      throw const FormatException('File is too large');
    }
    final bytes = BytesBuilder();
    await for (final chunk in file.readAsByteStream()) {
      if (bytes.length + chunk.length > maxBytes) {
        throw const FormatException('File is too large');
      }
      bytes.add(chunk);
    }
    return (name: file.name, bytes: bytes.takeBytes());
  }

  Future<bool> saveJson(Uint8List bytes, {required String name}) async {
    final saved = await FilePicker.saveFile(
      fileName: name,
      bytes: bytes,
      mimeType: 'application/json',
    );
    return saved != null;
  }
}
