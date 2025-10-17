import 'package:flutter/material.dart';
import 'package:painter_test_project/src/modules/painter/domain/models/driwing_point.dart';

// Пэинтер рисующий на холсте.

class DrawingPainter extends CustomPainter {
  final List<DriwingPoint> points;
  final bool isEmpty;

  DrawingPainter(this.points, this.isEmpty);

  @override
  void paint(Canvas canvas, Size size) {
    if (isEmpty) {
      canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);
    }
    DriwingPoint? previous;
    for (final current in points) {
      if (current.point != null && previous?.point != null) {
        final paint = Paint()
          ..color = current.color
          ..strokeWidth = current.strokeWidth
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        canvas.drawLine(previous!.point!, current.point!, paint);
      }
      previous = current;
    }
  }

  @override
  bool shouldRepaint(DrawingPainter oldDelegate) => true;
}
