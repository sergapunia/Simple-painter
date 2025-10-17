import 'dart:io';
import 'package:share_plus/share_plus.dart';

class ShareService {
  static Future<void> shareImage(File file) async {
    if (!file.existsSync()) return;
    final xFile = XFile(file.path);
    await SharePlus.instance.share(
      ShareParams(
        files: [xFile],
        text: 'Посмотри что я нарисовал в Simple Paint',
      ),
    );
  }
}
