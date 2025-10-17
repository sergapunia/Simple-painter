import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';

class FileFunctionsRepo {
  // Метод для преобразование холста в байты изображерния
  static Future<Uint8List?> saveUint8FromPainter(
    List<DriwingPoint> points,
    File? image,
  ) async {
    const double width = 400;
    const double height = 600;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    if (image != null) {
      final bytes = await image.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final ui.Image bgImage = frame.image;
      canvas.drawImageRect(
        bgImage,
        Rect.fromLTWH(
          0,
          0,
          bgImage.width.toDouble(),
          bgImage.height.toDouble(),
        ),
        Rect.fromLTWH(0, 0, width, height),
        Paint(),
      );
    } else {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, width, height),
        Paint()..color = Colors.white,
      );
    }

    Paint paint = Paint()..style = PaintingStyle.stroke;
    Offset? previousPoint;
    for (final drawingPoint in points) {
      paint.color = drawingPoint.color;
      paint.strokeWidth = drawingPoint.strokeWidth;

      if (drawingPoint.point != null && previousPoint != null) {
        canvas.drawLine(previousPoint, drawingPoint.point!, paint);
      }
      previousPoint = drawingPoint.point;
    }

    final picture = recorder.endRecording();
    final ui.Image img = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return null;
    final Uint8List buffer = byteData.buffer.asUint8List();
    return buffer;
  }
}
