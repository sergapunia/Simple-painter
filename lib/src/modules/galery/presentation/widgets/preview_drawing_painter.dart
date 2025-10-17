import 'package:flutter/material.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';

// Пыинтер , отрисовывающий изображения в галерее. Отличается от стандартного,
//рисуещего на холсте тем,что учитывает оригинальный размер холста и подстраивает координаты точек под контейнер изображения в галерее

class PreviewDrawingPainter extends CustomPainter {
  final List<DriwingPoint> points;
  final bool isEmpty;
  final Size originalSize;
  PreviewDrawingPainter(this.points, this.isEmpty, this.originalSize);

  @override
  void paint(Canvas canvas, Size size) {
    if (isEmpty) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    }
    if (points.isEmpty) return;
    final scaleX = size.width / originalSize.width;
    final scaleY = size.height / originalSize.height;
    final scale = scaleX < scaleY ? scaleX : scaleY;
    final offsetX = (size.width - originalSize.width * scale) / 2;
    final offsetY = (size.height - originalSize.height * scale) / 2;
    DriwingPoint? previous;
    for (final current in points) {
      if (current.point != null && previous?.point != null) {
        final scaledPrevious = Offset(
          previous!.point!.dx * scale + offsetX,
          previous.point!.dy * scale + offsetY,
        );
        final scaledCurrent = Offset(
          current.point!.dx * scale + offsetX,
          current.point!.dy * scale + offsetY,
        );
        final paint = Paint()
          ..color = current.color
          ..strokeWidth = current.strokeWidth * scale
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        canvas.drawLine(scaledPrevious, scaledCurrent, paint);
      }
      previous = current;
    }
  }

  @override
  bool shouldRepaint(PreviewDrawingPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.isEmpty != isEmpty ||
        oldDelegate.originalSize != originalSize;
  }
}
