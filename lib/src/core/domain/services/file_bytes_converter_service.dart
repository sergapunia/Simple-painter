import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

// Сервис для работы с файлами.
// Преобразование их в байты и наоборот, для сохранения в Firebase строками.

class FileBytesConverterService {

  static Future<List<String>?> saveFileAsBytesChanks(File file) async {
    try {
      String base64Str = await _saveFileAsBytes(file);
      const int chunkSize = 500000;
      List<String> chunks = [];
      for (int i = 0; i < base64Str.length; i += chunkSize) {
        chunks.add(
          base64Str.substring(
            i,
            i + chunkSize > base64Str.length ? base64Str.length : i + chunkSize,
          ),
        );
      }
      return chunks;
    } catch (e) {
      return null;
    }
  }

  static Future<File?> loadFileFromBytesChanks(List<String>? chunks) async {
    if (chunks != null && chunks.isNotEmpty) {
      try {
        String base64Str = chunks.join();
        return await _loadFileFromBytes(base64Str);
      } catch (e) {
        log('Error loading from chunks: $e');
        return null;
      }
    }
    return null;
  }

  static Future<File> convertUint8ListToFile(
    Uint8List bytes, {
    String? fileName,
  }) async {
    final directory = await getTemporaryDirectory();
    final imagePath =
        '${directory.path}/${fileName ?? 'shared_image_${DateTime.now().millisecondsSinceEpoch}'}.png';
    final file = File(imagePath);
    await file.writeAsBytes(bytes);
    return file;
  }

    static Future<String> _saveFileAsBytes(File file) async {
    final bytes = await file.readAsBytes();
    final base64String = base64Encode(bytes);
    return base64String;
  }

  static Future<File?> _loadFileFromBytes(String? base64String) async {
    if (base64String != null) {
      final bytes = base64Decode(base64String);
      final tempDir = await Directory.systemTemp.createTemp();
      final file = File(
        '${tempDir.path}/restored_image_${DateTime.now().microsecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(bytes);
      return file;
    }
    return null;
  }
}
